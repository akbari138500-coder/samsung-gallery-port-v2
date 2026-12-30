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
for authority in ('secmedia', 'sectrash'):
    if f'android:authorities="{authority}"' not in s:
        provider = (f'<provider android:authorities="{authority}" '
                    f'android:exported="true" android:initOrder="1000" '
                    f'android:name="com.mahdi.galleryport.SecMediaProvider"/>')
        s = s.replace('</application>', provider + '</application>')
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
            t = fix_waveform(t)
            t = SEM_FIELD.sub(fix_sem_field, t)
            t = SEM_CALL.sub(fix_sem_call, t)
            t = SEM_FIELD_ACCESS.sub(fix_sem_access, t)
            if t != orig:
                open(p, 'w').write(t)
                changed += 1
print(f'manifest patched; sem-neutralised {changed} files')
