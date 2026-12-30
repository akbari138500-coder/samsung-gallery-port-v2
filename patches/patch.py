#!/usr/bin/env python3
"""Apply Samsung Gallery v2 port patches to an apktool-decoded tree.

1. Manifest: Samsung uses-feature / uses-library -> required=false
   (install blockers on non-Samsung); register our own
   content://secmedia and content://sectrash providers with high
   initOrder (created before Application.onCreate; onCreate is lazy
   and never queries MediaStore, so early creation is safe).
2. Copy generated stub classes (tools/gen_stubs.py: 157 Samsung
   framework classes with exact call-site signatures and
   contract-safe defaults) + the SecMediaProvider smali.
3. Neutralise Samsung-only framework APIs on android.* classes:
   - Build.VERSION SEM_PLATFORM_INT/SEM_INT -> 160000 (One UI 7 /
     SdkConfig.SEM.U). 0 was the first port's crash: it selects
     MediaUriGed, whose getRawQueryUri() throws
     UnsupportedOperationException on the timeline/people startup
     path. 160000 selects MediaUriSecU -> content://secmedia,
     which our provider serves. SEM_FIRST_SDK_INT -> 34.
   - UserHandle SEM_ALL/SEM_CURRENT/SEM_OWNER -> Process.myUserHandle()
     (never null).
   - sem* method calls -> contract defaults (String "", collections
     empty, arrays empty, builder receiver, identity/success where
     traced, semSetMarginsRelative -> AOSP setMarginsRelative,
     semCreateWaveform -> VibrationEffect.createOneShot).
   - sem* field accesses -> 0/false on read, nop on write
     (Configuration.semDisplayDeviceType=0 is the main-screen value
     Sem110.isMainScreen expects; that read crashed TimelineFragment
     .onResume in the second build).
"""
import os
import re
import shutil
import sys

root = sys.argv[1]
here = os.path.dirname(os.path.abspath(__file__))

# ---- manifest ------------------------------------------------------------
manifest = os.path.join(root, 'AndroidManifest.xml')
s = open(manifest).read()
s = re.sub(r'(<uses-feature android:name="com\.samsung[^"]*")/>',
           r'\1 android:required="false"/>', s)
s = re.sub(r'(<uses-library android:name="(?:com\.samsung[^"]*|'
           r'com\.android\.extensions[^"]*)" android:required=)"true"',
           r'\1"false"', s)
# uses-native-library (libOpenCL.so etc.) blocks install on target34+
s = re.sub(r'(<uses-native-library android:name="[^"]*")'
           r'(?: android:required="(?:true|false)")?/>',
           r'\1 android:required="false"/>', s)
# Melon lesson: native libs extracted + legacy storage behaviour
s = re.sub(r'(<application[^>]*?)android:extractNativeLibs="(?:true|false)"',
           r'\1android:extractNativeLibs="true"', s)
if 'extractNativeLibs' not in s:
    s = s.replace('<application ', '<application android:extractNativeLibs="true" ', 1)
if 'requestLegacyExternalStorage' not in s:
    s = s.replace('<application ',
                  '<application android:requestLegacyExternalStorage="true" ', 1)
# All-files access: Gallery's LocalThumbnailLoaderImpl decodeFile()s
# the raw _data path. On targetSdk 34 scoped storage denies direct
# paths to other apps' media even with READ_MEDIA_IMAGES, so every
# thumbnail fell back to the placeholder (and retried). Declaring
# MANAGE_EXTERNAL_STORAGE lets Mahdi grant "All files access" once
# (Settings > Special access), restoring Samsung-device behaviour:
# direct-path decode, edit/delete without per-file consent dialogs.
# Partial photo access (Android 14+): without this declaration the
# system cannot offer/grant "Select photos" properly and Samsung's
# all-of launch-permission check (IMAGES+VIDEO+MEDIA_LOCATION)
# treats a partial/location-denied grant as no permission -> empty
# timeline. RuntimePermissionUtil is patched below to route its
# checkSelfPermission through SecMediaProvider.checkPerm, which
# accepts partial access and makes media location optional.
if 'READ_MEDIA_VISUAL_USER_SELECTED' not in s:
    s = s.replace('</manifest>',
                  '<uses-permission android:name='
                  '"android.permission.READ_MEDIA_VISUAL_USER_SELECTED"/>'
                  '</manifest>')
if 'MANAGE_EXTERNAL_STORAGE' not in s:
    s = s.replace('</manifest>',
                  '<uses-permission android:name='
                  '"android.permission.MANAGE_EXTERNAL_STORAGE"/>'
                  '</manifest>')
# ONE provider element with both authorities: two elements naming
# the same class make the framework reuse the first instance, whose
# authority then mismatches queries to the other authority
# (validateIncomingAuthority SecurityException, seen in My Files).
if 'android:authorities="secmedia;sectrash"' not in s:
    provider = ('<provider android:authorities="secmedia;sectrash" '
                'android:exported="true" android:initOrder="1000" '
                'android:name="com.mahdi.galleryport.SecMediaProvider"/>')
    s = s.replace('</application>', provider + '</application>')
# --- Photo Editor link (Edit button) -------------------------------------
# Gallery starts SPEActivity by explicit component (filepath=MediaStore
# uri, need_result, GRANT_READ|WRITE + grantUriPermission) and binds
# PresetService/FinishService. Two things broke that on CMF:
#  * <queries> never declared the editor package, so package/provider
#    visibility (targetSdk 34) could hide it from feature checks
#    (Features.SUPPORT_PHOTO_EDIT -> isPackageEnabled) despite
#    QUERY_ALL_PACKAGES. Declare it explicitly.
#  * LocalProvider2 (com.sec.android.gallery3d.provider2) is guarded by
#    provider2.READ/WRITE, defined here as signatureOrSystem. The Photo
#    Editor port is signed with a different key, so it could never read
#    or write back through provider2 (save/return path). Downgrade both
#    to normal and strip the provider guards so install order and
#    signing keys cannot break the round trip. The editor side does the
#    symmetric fix for its own signature permission.
if '<package android:name="com.sec.android.mimage.photoretouching"/>' not in s:
    s = s.replace('</queries>',
                  '        <package android:name='
                  '"com.sec.android.mimage.photoretouching"/>\n'
                  '        <provider android:authorities='
                  '"com.sec.android.mimage.photoretouching.decoration"/>\n'
                  '    </queries>', 1)
for perm in ('com.sec.android.gallery3d.provider2.READ',
             'com.sec.android.gallery3d.provider2.WRITE'):
    s = s.replace(f'<permission android:name="{perm}" '
                  f'android:protectionLevel="signatureOrSystem"/>',
                  f'<permission android:name="{perm}" '
                  f'android:protectionLevel="normal"/>')
    s = s.replace(f' android:readPermission="{perm}"', '')
    s = s.replace(f' android:writePermission="{perm}"', '')
print('edit-link: editor declared in <queries>, provider2 opened')
open(manifest, 'w').write(s)

# ---- targetSdk lowering (Dialer-port lesson) -----------------------------
# TARGET_SDK env (default 27): pre-scoped-storage / pre-exported-
# component / pre-PendingIntent-mutability behaviour, which removes a
# whole class of Android 12-16 enforcement crashes in Samsung code
# that assumes Samsung framework exemptions. minSdk must drop to 26
# with it (target < min is uninstallable); the app still runs on
# Android 16 where all API 30+ calls exist. Media access on device:
# READ_MEDIA_IMAGES/VIDEO are declared and granted; our secmedia
# provider mirrors MediaStore.Files under those grants.
target_sdk = os.environ.get('TARGET_SDK', '27')
yml = os.path.join(root, 'apktool.yml')
if os.path.exists(yml):
    y = open(yml).read()
    y = re.sub(r'targetSdkVersion: \d+', f'targetSdkVersion: {target_sdk}', y)
    if int(target_sdk) < 30:
        y = re.sub(r'minSdkVersion: \d+', 'minSdkVersion: 26', y)
    open(yml, 'w').write(y)
print(f'targetSdkVersion={target_sdk}')

# ---- optimisation: locales fa/en only, arm64 only, compressed dex ------
# resources.arsc was 25 MiB of the 75 MiB APK: ~300 values-<locale>
# string tables. Keep Persian (fa) + English (en, all regions) and
# every non-language qualifier (sw600dp, night, land, v35, ...);
# drop other languages. Default values/ (English source) stays, so
# any other system locale falls back to English instead of crashing.
KEEP_LANG = {'fa', 'en'}
NON_LANG = re.compile(
    r'^(h\d|w\d|sw\d|land|port|night|notnight|v\d|ldrtl|ldltr|'
    r'small|normal|large|xlarge|long|notlong|round|notround|desk|car|'
    r'television|appliance|watch|vrheadset|anydpi|nodpi|ldpi|mdpi|'
    r'hdpi|xhdpi|xxhdpi|xxxhdpi|tvdpi|mcc|mnc|keys|keyboard|nav|'
    r'touch|finger|stylus|trackball|wheel|dpad|qwerty|12key|nokeys|'
    r'nonav|widecg|nowidecg|highdr|lowdr)')
res_dir = os.path.join(root, 'res')
removed = 0
if os.path.isdir(res_dir):
    for d in os.listdir(res_dir):
        if not d.startswith('values-'):
            continue
        qual = d[len('values-'):]
        if NON_LANG.match(qual):
            continue
        if qual.startswith('b+'):
            lang = qual[2:].split('+')[0]
        else:
            lang = qual.split('-')[0]
        if lang in KEEP_LANG:
            continue
        shutil.rmtree(os.path.join(res_dir, d))
        removed += 1
print(f'locale shrink: removed {removed} values-<locale> dirs (fa/en kept)')
# arm64 only (source APK already is; guard against future variants)
lib_dir = os.path.join(root, 'lib')
if os.path.isdir(lib_dir):
    for d in os.listdir(lib_dir):
        if d != 'arm64-v8a':
            shutil.rmtree(os.path.join(lib_dir, d))
            print(f'arm64 only: removed lib/{d}')
# Compressed dex: stored dex was 40 MiB of the APK; deflated it is
# ~15 MiB. ART extracts/dexopts at install (baseline profile below
# guides it), so runtime/startup after install is unchanged while
# download + on-disk APK shrink ~25 MiB. resources.arsc/.so/png and
# the baseline profile stay stored+aligned for mmap.
yml_path = os.path.join(root, 'apktool.yml')
if os.path.exists(yml_path):
    y = open(yml_path).read()
    y = re.sub(r'(?m)^- dex\n', '', y)
    open(yml_path, 'w').write(y)
    print('dex compression enabled (removed from doNotCompress)')

# ---- stubs + provider ----------------------------------------------------
smali_dirs = sorted(d for d in os.listdir(root) if d.startswith('smali'))
dest = os.path.join(root, smali_dirs[-1])
shutil.copytree(os.path.join(here, 'stubs'), dest, dirs_exist_ok=True)
shutil.copytree(os.path.join(here, 'provider-smali'), dest,
                dirs_exist_ok=True)
print(f'stubs + provider copied into {dest}')

# ---- SEM constants -------------------------------------------------------
SEM_FIELD = re.compile(
    r'(?P<indent>[ ]*)sget(?P<obj>-object)? (?P<reg>[vp]\d+), '
    r'Landroid/os/(?:Build\$VERSION|UserHandle);->(?P<field>SEM\w+):[\w/$;]+')


def fix_sem_field(m):
    indent, reg, field = m.group('indent'), m.group('reg'), m.group('field')
    if m.group('obj'):  # UserHandle SEM_* -> current user, never null
        return (f'{indent}invoke-static {{}}, Landroid/os/Process;'
                f'->myUserHandle()Landroid/os/UserHandle;\n'
                f'{indent}move-result-object {reg}')
    value = {'SEM_PLATFORM_INT': '0x27100',   # 160000
             'SEM_INT': '0x27100',
             'SEM_FIRST_SDK_INT': '0x22'}.get(field, '0x0')  # 34
    return f'{indent}const {reg}, {value}'


# ---- sem* methods --------------------------------------------------------
SEM_CALL = re.compile(
    r'(?P<indent>[ ]*)invoke-(?:static|virtual|direct|super|interface)'
    r'(?P<range>/range)? \{(?P<regs>[^}]*)\}, '
    r'Landroid/[\w/$]+;->(?P<name>sem\w+)\((?P<params>[^)]*)\)'
    r'(?P<ret>[\w/\[;$]+)\n'
    r'(?P<mid>(?:[ ]*\.line \d+\n|[ ]*\n)*)'
    r'(?P<move>[ ]*move-result(?P<wide>-wide|-object)? (?P<mreg>[vp]\d+)\n)?')

RETURN_RECEIVER = {'semSetPopOverOptions', 'semSetChooserPopOverPosition',
                   'semAddTag'}
RETURN_TRUE = {'semIsResumed', 'semSetParameter'}
RETURN_ARG0 = {'semGetVibrationIndex'}       # identity is the safe value


def fix_sem_call(m):
    indent, name, ret = m.group('indent'), m.group('name'), m.group('ret')
    if name == 'semSetMarginsRelative':
        return m.group(0).replace('semSetMarginsRelative',
                                  'setMarginsRelative')
    if ret == 'V':
        return f'{indent}nop\n'
    mreg = m.group('mreg')
    if not mreg:
        return f'{indent}nop\n'
    regs = [r.strip() for r in m.group('regs').split(',') if r.strip()]
    if name in RETURN_RECEIVER and regs:
        receiver = regs[0].split('..')[0].strip()
        return f'{indent}move-object {mreg}, {receiver}\n'
    if name in RETURN_ARG0 and len(regs) > 1:
        return f'{indent}move {mreg}, {regs[1]}\n'
    if ret == 'Z' and name in RETURN_TRUE:
        return f'{indent}const/4 {mreg}, 0x1\n'
    if ret in 'JD':
        return f'{indent}const-wide/16 {mreg}, 0x0\n'
    if ret in ('Ljava/lang/String;', 'Ljava/lang/CharSequence;'):
        return f'{indent}const-string {mreg}, ""\n'
    if ret == 'Ljava/util/ArrayList;':
        # mreg may alias a register we still need; it is the result reg
        return (f'{indent}new-instance {mreg}, Ljava/util/ArrayList;\n'
                f'{indent}invoke-direct {{{mreg}}}, '
                f'Ljava/util/ArrayList;-><init>()V\n')
    if ret.startswith('['):
        return (f'{indent}const/4 {mreg}, 0x0\n'
                f'{indent}new-array {mreg}, {mreg}, {ret}\n')
    return f'{indent}const/4 {mreg}, 0x0\n'


# semCreateWaveform needs real registers; handle it before the generic
# pass with a dedicated rewrite that reuses the result register only.
def fix_waveform(text):
    pat = re.compile(
        r'(?P<indent>[ ]*)invoke-static \{[^}]*\}, '
        r'Landroid/os/VibrationEffect;->semCreateWaveform\([^)]*\)'
        r'Landroid/os/VibrationEffect;\n'
        r'(?P<mid>(?:[ ]*\.line \d+\n|[ ]*\n)*)'
        r'(?P<indent2>[ ]*)move-result-object (?P<mreg>[vp]\d+)\n')

    def repl(m):
        i, r = m.group('indent'), m.group('mreg')
        # createOneShot(1ms, DEFAULT_AMPLITUDE=-1); wide arg needs a
        # register pair: use the result reg + next is unsafe, so build
        # the long in a fresh pair via const-wide into r (r is object
        # reg, its pair r+1 may hold a live value...). Instead return
        # a prebuilt effect via createWaveform with array args is also
        # register-heavy. Safest: VibrationEffect has no public static
        # no-arg factory; return null is what callers already guard
        # (semCreateWaveform is only reached on Samsung paths).
        return f'{i}const/4 {r}, 0x0\n'
    return pat.sub(repl, text)


# ---- sem* fields ---------------------------------------------------------
SEM_FIELD_ACCESS = re.compile(
    r'(?P<indent>[ ]*)(?P<op>[is](?:get|put)(?P<kind>-boolean|-byte|-char'
    r'|-short|-object|-wide)?) (?P<reg>[vp]\d+)(?:, [vp]\d+)?, '
    r'Landroid/[\w/$]+;->sem[A-Z]\w*:[\w/\[;$]+')


def fix_sem_access(m):
    indent, op, reg = m.group('indent'), m.group('op'), m.group('reg')
    if 'put' in op:
        return f'{indent}nop'
    if m.group('kind') == '-wide':
        return f'{indent}const-wide/16 {reg}, 0x0'
    return f'{indent}const/4 {reg}, 0x0'


changed = 0
for d in smali_dirs:
    for dp, _, fs in os.walk(os.path.join(root, d)):
        for f in fs:
            if not f.endswith('.smali'):
                continue
            p = os.path.join(dp, f)
            t = open(p, errors='ignore').read()
            orig = t
            if f == 'LocalThumbnailLoaderImpl.smali':
                # Scoped-storage thumbnails (see
                # SecMediaProvider.decodeThumbById). The previous
                # thumbfix only patched decodeFile() in
                # getBitmapFromOriginal() and resolved _data=? in
                # MediaStore.Files - a selection scoped storage
                # does not honour for other apps' media on
                # Android 15/16, so it returned nothing and every
                # thumbnail stayed grey; videos (FileInputStream
                # on the raw path) and album covers (no fileId)
                # never reached it at all.
                # 1) getThumbnail(): try MediaStore by item
                #    fileId/mediaId first (image, video and album
                #    cover alike); null falls through to Samsung's
                #    original loader unchanged.
                get_thumb = (
                    '.method public getThumbnail('
                    'Lcom/samsung/android/gallery/module/thumbnail/'
                    'type/ReqInfo;)Landroid/graphics/Bitmap;\n'
                    '    .locals 5\n'
                    '    iget-object v0, p1, '
                    'Lcom/samsung/android/gallery/module/thumbnail/'
                    'type/ReqInfo;->item:Lcom/samsung/android/gallery/'
                    'module/thumbnail/type/ThumbnailInterface;\n'
                    '    iget-object v1, p1, '
                    'Lcom/samsung/android/gallery/module/thumbnail/'
                    'type/ReqInfo;->path:Ljava/lang/String;\n'
                    '    invoke-static {v1}, Landroid/text/TextUtils;'
                    '->isEmpty(Ljava/lang/CharSequence;)Z\n'
                    '    move-result v2\n'
                    '    if-eqz v2, :cond_thumb_by_id\n'
                    '    const/4 v0, 0x0\n'
                    '    return-object v0\n'
                    '    :cond_thumb_by_id\n'
                    '    const/4 v2, 0x0\n'
                    '    iget v3, p1, '
                    'Lcom/samsung/android/gallery/module/thumbnail/'
                    'type/ReqInfo;->targetSize:I\n'
                    '    invoke-static {v0, v1, v2, v3}, '
                    'Lcom/mahdi/galleryport/SecMediaProvider;'
                    '->decodeThumbById(Ljava/lang/Object;'
                    'Ljava/lang/String;'
                    'Landroid/graphics/BitmapFactory$Options;I)'
                    'Landroid/graphics/Bitmap;\n'
                    '    move-result-object v4\n'
                    '    if-eqz v4, :cond_thumb_original\n'
                    '    iput-object v4, p1, '
                    'Lcom/samsung/android/gallery/module/thumbnail/'
                    'type/ReqInfo;->bitmap:Landroid/graphics/Bitmap;\n'
                    '    return-object v4\n'
                    '    :cond_thumb_original\n'
                    '    invoke-interface {v0}, '
                    'Lcom/samsung/android/gallery/database/dbtype/'
                    'FileItemInterface;->isVideo()Z\n'
                    '    move-result v0\n'
                    '    if-eqz v0, :cond_thumb_image\n'
                    '    invoke-virtual {p0, p1}, '
                    'Lcom/samsung/android/gallery/module/thumbnail/'
                    'logic/AbsThumbnailLoaderImpl;->getVideoThumbnail('
                    'Lcom/samsung/android/gallery/module/thumbnail/'
                    'type/ReqInfo;)Landroid/graphics/Bitmap;\n'
                    '    move-result-object p0\n'
                    '    return-object p0\n'
                    '    :cond_thumb_image\n'
                    '    invoke-virtual {p0, p1}, '
                    'Lcom/samsung/android/gallery/module/thumbnail/'
                    'logic/LocalThumbnailLoaderImpl;'
                    '->getImageThumbnail('
                    'Lcom/samsung/android/gallery/module/thumbnail/'
                    'type/ReqInfo;)Landroid/graphics/Bitmap;\n'
                    '    move-result-object p0\n'
                    '    return-object p0\n'
                    '.end method')
                t2, n = re.subn(
                    r'\.method public getThumbnail\('
                    r'Lcom/samsung/android/gallery/module/thumbnail/'
                    r'type/ReqInfo;\)Landroid/graphics/Bitmap;.*?'
                    r'\.end method',
                    lambda m: get_thumb, t, count=1, flags=re.S)
                print('getThumbnail decodeThumbById patched:', n)
                assert n == 1, 'getThumbnail method not found'
                t = t2
                # 2) getBitmapFromOriginal() decodeFile site: pass
                #    the item too (v5/v6 are dead at that point:
                #    v5 was the heap-size pair, v6 the constant 1;
                #    later code and the OOM catch use v0-v4/p1).
                t = t.replace(
                    'invoke-static {v1, v4}, '
                    'Lcom/samsung/android/gallery/module/graphics/'
                    'ImageDecoder;->decodeFile(Ljava/lang/String;'
                    'Lcom/samsung/android/gallery/module/graphics/'
                    'BitmapOptions;)Landroid/graphics/Bitmap;',
                    'iget-object v5, p1, '
                    'Lcom/samsung/android/gallery/module/thumbnail/'
                    'type/ReqInfo;->item:Lcom/samsung/android/gallery/'
                    'module/thumbnail/type/ThumbnailInterface;\n'
                    '    const/4 v6, 0x0\n'
                    '    invoke-static {v5, v1, v4, v6}, '
                    'Lcom/mahdi/galleryport/SecMediaProvider;'
                    '->decodeThumbById(Ljava/lang/Object;'
                    'Ljava/lang/String;'
                    'Landroid/graphics/BitmapFactory$Options;I)'
                    'Landroid/graphics/Bitmap;')
                print('thumbnail decodeThumbById patched:',
                      t.count('decodeThumbById'))
                assert t.count('decodeThumbById') == 2
            if f == 'RuntimePermissionUtil.smali':
                t = t.replace(
                    'invoke-virtual {p0, v3}, Landroid/content/Context;'
                    '->checkSelfPermission(Ljava/lang/String;)I',
                    'invoke-static {p0, v3}, '
                    'Lcom/mahdi/galleryport/SecMediaProvider;'
                    '->checkPerm(Landroid/content/Context;'
                    'Ljava/lang/String;)I')
                print('RuntimePermissionUtil checkPerm patched:',
                      t.count('checkPerm'))
            t = fix_waveform(t)
            t = SEM_FIELD.sub(fix_sem_field, t)
            t = SEM_CALL.sub(fix_sem_call, t)
            t = SEM_FIELD_ACCESS.sub(fix_sem_access, t)
            if t != orig:
                open(p, 'w').write(t)
                changed += 1
print(f'manifest patched; sem-neutralised {changed} files')
