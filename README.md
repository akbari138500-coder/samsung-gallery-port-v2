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
