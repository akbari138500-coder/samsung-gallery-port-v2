# Samsung Gallery port v2 (from scratch)

Ports Samsung Gallery **16.0.00.47** (`com.sec.android.gallery3d`,
arm64, APKMirror 2026-12-17, SHA-256
`39f25e852324201fd1f9d1bebd6bb732b938120a15d5a97a4b5251cc90fe8424`,
Samsung Corporation cert) to non-Samsung phones (target: CMF Phone 1,
Android 16 arm64).

## Why v2
The first port crashed three ways, each root-caused from bugreports:
1. `SEM_PLATFORM_INT=0` selected `MediaUriGed`, whose
   `getRawQueryUri()` throws `UnsupportedOperationException` on the
   timeline/people startup path.
2. `Configuration.semDisplayDeviceType` field read in
   `TimelineFragment.onResume` → `NoSuchFieldError`.
3. The secmedia provider's `CREATE TABLE` had duplicate columns
   (`__storageType`/`__analyze_info`), so SQLite rejected it and every
   raw_sql cursor came back empty.

## v2 approach
- `tools/gen_stubs.py` re-audits the fresh APK: every dex reference
  (types, invoke-*, field access, `.super`/`.implements`, annotation
  elements, `.enum` constants, reflection class-name strings).
  **157** missing Samsung-framework classes get generated stubs with
  exact call-site signatures and contract-safe defaults (caller
  default args, `""`, empty collections/arrays, builder receiver,
  real enums, initialised `INSTANCE` singletons, listener interfaces
  with concrete default methods, AIDL `$Stub` extends `Binder`,
  `AppFunctionService` extends `Service`, routines annotations as
  real annotation types). See `AUDIT.md`.
- `patches/patch.py`: Samsung uses-feature/uses-library →
  `required=false`; `SEM_PLATFORM_INT=160000` (One UI 7 path →
  `MediaUriSecU` → `content://secmedia`); `UserHandle.SEM_*` →
  `Process.myUserHandle()`; 68 distinct `sem*` methods and all `sem*`
  fields on `android.*` neutralised with traced defaults;
  `targetSdkVersion` lowered to 27/28 (CI matrix, smoke decides;
  minSdk 26 with it) to drop Android 12–16 enforcement behaviours
  Samsung code does not expect.
- `patches/provider/.../SecMediaProvider.java`: own
  `content://secmedia` + `content://sectrash` provider (initOrder
  1000, lazy onCreate). Deduplicated schema (asserted unique),
  MediaStore.Files mirror with Samsung columns defaulted numeric-0
  (never NULL), album/mxalbum one row per MediaStore folder,
  people/faces/story tables present-but-empty, results materialised
  into `MatrixCursor` inside the provider, self-healing missing
  columns/tables via FROM/JOIN alias resolution, shaped empty cursor
  on failure instead of throwing into Gallery.
- `tools/closure.py` verifies the **built** APK: zero missing
  Samsung/Sem class references, zero remaining `sem*`/`SEM_*`
  framework accesses.
- CI builds targetSdk 27 and 28 variants and smoke-tests each on an
  API 35 google_apis x86_64 emulator (ARM translation runs the
  arm64-only APK): install with grants, seed Pictures, launch,
  screenshot + UI dump + logcat, process-alive and
  `FATAL EXCEPTION` checks, relaunch after force-stop. Delivery
  requires a passing smoke run. Caveat: emulator ≠ CMF Phone 1
  (Android 16, Nothing OS, real media library/permissions); a green
  smoke proves launch + first-screen timeline path, not full
  device behaviour.

## Known broken (expected)
Samsung Cloud/account sync, Galaxy AI, Secure Folder/private album,
Smart View/DLNA, Bixby/routines execution, editor add-ons calling
Samsung services, trash integration beyond the stub provider.
Re-signed with a port key (not Samsung's), so signature-gated
Samsung features will not work.

## Build
Push → Actions → *Build + smoke Samsung Gallery port v2* → artifacts
per targetSdk. Repo secrets `KEYSTORE_B64` + `KEYSTORE_PASS` keep
signing stable for update-in-place; without them CI uses an ephemeral
key and warns.

## Optimised build (2026-12-30, targetSdk 34 only)
Profile of the previous 75.3 MiB APK: dex 40.0 MiB (stored),
resources.arsc 25.0 MiB (stored, ~300 locales), res 5.0 MiB,
arm64 libs 3.9 MiB, assets 0.2 MiB. Slowness was not the dex:
(1) SecMediaProvider rebuilt its whole MediaStore mirror every
15 s (O(library) per timeline query after expiry, 45
getColumnIndex calls per row); (2) thumbnails decodeFile() the raw
_data path, which scoped storage denies on targetSdk 34 without
all-files access, so they fell back to placeholders and retried.
Fixes, features/Persian kept:
- Provider mirror is MediaStore-generation-gated (exact reuse until
  media changes, 5 min cap), compiled-statement inserts, column
  indices resolved once, limited projection with fallback, old
  in-memory DB closed, thumb_path/cover_path fall back to _data.
- MANAGE_EXTERNAL_STORAGE declared: grant "All files access" once
  (Settings > Special access) for direct-path thumbnails and
  edit/delete without per-file consent. Without the grant the app
  still runs on READ_MEDIA_IMAGES, thumbnails may placeholder.
- Locales shrunk to fa + en (all en regions); other system locales
  fall back to default English. Non-language qualifiers kept.
- Dex compressed (40 -> ~15 MiB; ART dexopts at install guided by
  Samsung's bundled baseline profile, kept stored+aligned with
  resources.arsc/.so/png). arm64-v8a only (already was; guarded).
- zipalign -p 4 (page-aligned .so), v1 signing off (minSdk 30;
  drops ~0.35 MiB of JAR signature files), v2+v3 on.
- Signing continuity: CI signs with repo secrets KEYSTORE_B64 /
  KEYSTORE_PASS when present (same key = update in place); without
  them each CI run mints an ephemeral key and the APK will NOT
  update over a previous install (uninstall first, data lost).
  Verify the cert SHA-256 printed in the Sign step before shipping.

## Photo-discovery fix (2026-12-30, real phone found no photos)
Root cause: MediaStore `xmp` is a BLOB on real camera/edited JPEGs.
The mirror bound every column with `getString()`, which throws
"Unable to convert BLOB to string"; the exception escaped the row
loop and rolled back the whole mirror transaction, so the timeline
was empty on a real library. CI seeds were PNGs inserted manually
(xmp NULL), so smoke passed. Fixes:
- Blob columns mirror as NULL (timeline never needs xmp payload),
  per-row insert isolation (one bad row cannot empty the mirror),
  `date_taken` seconds→ms normalisation, `__year` backfilled from
  the effective datetime.
- Permission realism: `READ_MEDIA_VISUAL_USER_SELECTED` declared;
  Samsung's all-of launch check (IMAGES+VIDEO+ACCESS_MEDIA_LOCATION)
  is routed through `SecMediaProvider.checkPerm`, so partial
  ("Select photos") access and denied media-location no longer
  read as "no permission". Mirror cache is permission-state-aware
  (grants don't bump the MediaStore generation) and an empty
  mirror is cached only 2 s. Files-collection failure/empty falls
  back to Images+Video collections.
- CI smoke now seeds 12 DCIM/Camera + 6 Pictures JPEGs carrying
  XMP APP1 segments (scanner populates xmp BLOB) + 2 PNGs, installs
  WITHOUT `-g`/all-files appop, grants only READ_MEDIA_IMAGES/
  VIDEO/VISUAL (no ACCESS_MEDIA_LOCATION, no MANAGE_EXTERNAL_
  STORAGE - real-phone conditions), and asserts MediaStore count,
  secmedia `files` total ≥20, Camera bucket ≥12, albums ≥2, and a
  non-empty timeline after relaunch.

## Photo Editor Edit link fix (2026-12-30)
Edit starts `com.sec.android.mimage.photoretouching/.SPEActivity`
explicitly (`filepath`=MediaStore URI, `service`, `need_result`,
GRANT_READ|WRITE + grantUriPermission) and binds PresetService /
FinishService. The ports use different signing keys, so the editor's
`signatureOrSystem` permission blocked Gallery from its services and
several activities, FinishService was missing from the editor, and
this app never declared the editor in `<queries>`; symmetrically
LocalProvider2's provider2 READ/WRITE (`signatureOrSystem`, defined
here) blocked the editor's save/return path. Fixes: editor +
decoration provider declared in `<queries>` here; provider2
permissions downgraded to normal and provider guards stripped.
Editor side (samsung-photoeditor-port): its signature permission
downgraded/stripped, FinishService stub added, Gallery/secmedia in
`<queries>`, media gate relaxed to images-only. Smoke lives in the
editor repo (`tools/smoke.sh`, both APKs, Gallery-style Edit intent).

## Thumbnail grey-placeholder fix (2026-12-30, after thumbfix)
Thumbnails stayed grey on the CMF Phone 1 (Android 16, targetSdk 34,
READ_MEDIA_IMAGES granted, no All-files access) after the first
thumbfix. Root causes, all in the decode path, none in the dataset
(timeline rows were present):
- The first thumbfix only patched `decodeFile()` in
  `getBitmapFromOriginal()` and resolved the file by querying
  MediaStore.Files with selection `_data=?` - the one selection
  scoped storage does not honour for other apps' media on
  Android 15/16, so resolution returned no row.
- Videos never reached it: `getVideoThumbnail()` opens
  `FileInputStream(path)`, which throws under scoped storage.
- Album covers never reached it either: album items get their
  fileId from `cover_rect` (`MediaItemBuilder.setAlbumCover`
  parses `rect;fileId;orientation;storageType;mediaType;...`),
  and our album rows left `cover_rect` NULL, so cover items had
  fileId 0 and only a raw path. `__fileMediaId` was likewise
  never populated, so `getMediaId()` was 0 for every item.
Primary root cause, found from CI logcat once the seeds were
colourful and the screenshot was pixel-checked: `__storageType`
was 0 = `StorageType.None` (Local is 1; Samsung selects
`A.is_cloud AS __storageType`, so `is_cloud` must be 1), so no loader in the
thumbnail chain supported any item; requests fell through to
`StreamThumbnailLoaderImpl`, logged "is not supported", and the
grey placeholder showed. The first thumbfix patched a loader that
was never invoked. `is_cloud`/`__storageType` are now 1.
Fix: `LocalThumbnailLoaderImpl.getThumbnail()` calls
`SecMediaProvider.decodeThumbById(item, path, null, targetSize)`
first - image, video and album cover alike. It reads
`getFileId()`/`getMediaId()` by reflection (both are the MediaStore
`_id` in our mirror) and `loadThumbnail()`s the MediaStore
Images/Video URI directly; fallbacks are display-name +
relative_path query, display-name query verified against `_data`,
legacy `_data=?`, `openInputStream` decode, and direct file decode
when readable. Null falls through to Samsung's original loader.
Album rows now carry a coherent cover (most-recent item) with
`cover_rect` encoding its id/orientation/type/size, and the mirror
populates `__fileMediaId`/`__mediaId`. CI seeds are now saturated
800x600 PNGs (plus 2 XMP JPEGs for the mirror regression) and the
smoke pixel-checks timeline + Albums screenshots
(`tools/pixel_check.py`: saturated-pixel fraction + hue count) and
asserts `thumbById ok` log lines - the old 1x1 white seeds could
not distinguish grey placeholders from real thumbnails.
