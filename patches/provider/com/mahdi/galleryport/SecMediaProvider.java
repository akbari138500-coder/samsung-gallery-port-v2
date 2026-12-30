package com.mahdi.galleryport;

import android.content.ContentProvider;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.ContentValues;
import android.database.ContentObserver;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteStatement;
import android.os.Build;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.provider.MediaStore;
import android.util.Log;
import android.util.Size;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import java.io.File;
import java.io.InputStream;
import java.util.concurrent.ConcurrentHashMap;

import java.io.FileNotFoundException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * content://secmedia (+ content://sectrash) provider for non-Samsung
 * devices. Samsung Gallery 16 (SEM_PLATFORM_INT=160000 path) queries
 * Samsung's MediaProvider at startup for timeline / people / albums
 * through a raw_sql endpoint; on AOSP that authority does not exist.
 *
 * Design (v2, from scratch):
 *  - Schema built from a deduplicated column set: a duplicate column
 *    makes CREATE TABLE throw, which silently emptied every cursor in
 *    the first port. Column names are asserted unique before exec.
 *  - raw_sql mirrors MediaStore.Files (images+videos) into an
 *    in-memory SQLite DB with Samsung's extra columns defaulted
 *    (numeric defaults 0, never NULL, so "__deleteType != 2" style
 *    filters keep rows), album/mxalbum populated one row per
 *    MediaStore bucket (folder), people/faces/story tables present
 *    but empty.
 *  - Results are materialised into a MatrixCursor inside the provider
 *    (schema errors surface here, not in the app; no live SQLite
 *    cursor crosses binder).
 *  - Self-healing: "no such column/table" adds the missing column
 *    (typed by name, INTEGER DEFAULT 0 for numeric-looking names) to
 *    the table resolved through the query's FROM/JOIN aliases, or
 *    creates the table, then retries. Unknown paths and failures
 *    return an empty cursor with the requested/parsed projection
 *    instead of throwing into Gallery.
 *  - Standard media paths forward to MediaStore.
 */
public class SecMediaProvider extends ContentProvider {
    private static final String TAG = "SecMediaProvider";
    private SQLiteDatabase db;
    private long dbBuiltAt = 0;
    private long dbGeneration = -1;
    private int dbRows = 0;
    private String dbPermState = "";

    /** MediaStore.Files columns mirrored verbatim (Android 11+). */
    private static final String[] COLS = {
        "_id", "_data", "_size", "_display_name", "title", "mime_type",
        "date_added", "date_modified", "date_taken", "media_type",
        "bucket_id", "bucket_display_name", "width", "height", "duration",
        "orientation", "is_pending", "is_trashed", "relative_path",
        "volume_name", "latitude", "longitude", "artist", "album",
        "composer", "genre", "year", "track", "resolution", "description",
        "datetaken", "mini_thumb_magic", "parent", "storage_id",
        "primary_directory", "secondary_directory", "owner_package_name",
        "is_favorite", "is_drm", "generation_added", "generation_modified",
        "xmp", "document_id", "instance_id", "original_document_id",
        "transcode_status", "special_format"
    };

    /** Samsung-only files columns referenced by Gallery SQL; defaulted. */
    private static final String[] SEC_COLS = {
        "media_id INTEGER DEFAULT 0", "group_type INTEGER DEFAULT 0",
        "group_id INTEGER DEFAULT 0", "burst_group_id INTEGER DEFAULT 0",
        "best_image INTEGER DEFAULT 0", "is_hide INTEGER DEFAULT 0",
        "is_cloud INTEGER DEFAULT 1", "cloud_original_size INTEGER DEFAULT 0",
        "cloud_thumb_path TEXT", "sec_media_id INTEGER DEFAULT 0",
        "sef_file_type INTEGER DEFAULT 0", "revitalized_type INTEGER DEFAULT 0",
        "revitalized_path TEXT", "recent_primary INTEGER DEFAULT 0",
        "ai_cache TEXT", "datetime INTEGER DEFAULT 0",
        "date_touched INTEGER DEFAULT 0", "localtime INTEGER DEFAULT 0",
        "thumb_path TEXT", "cover_path TEXT", "location TEXT",
        "people_id INTEGER DEFAULT 0", "face_id INTEGER DEFAULT 0",
        "story_id INTEGER DEFAULT 0", "highlight_id INTEGER DEFAULT 0",
        "is_screenshot INTEGER DEFAULT 0", "is_recording INTEGER DEFAULT 0",
        "motion_photo INTEGER DEFAULT 0", "hdr INTEGER DEFAULT 0",
        "favorite INTEGER DEFAULT 0", "trash_time INTEGER DEFAULT 0",
        "deleted_time INTEGER DEFAULT 0", "sync_status INTEGER DEFAULT 0",
        "cloud_id TEXT", "hash TEXT", "user_tag TEXT",
        "_data_draft TEXT", "essential_group INTEGER DEFAULT 0"
    };

    /** Samsung "__" computed columns (each name exactly once). */
    private static final String[] DUNDER_COLS = {
        "__id INTEGER DEFAULT 0", "__absID INTEGER DEFAULT 0",
        "__year INTEGER DEFAULT 0", "__dateTaken INTEGER DEFAULT 0",
        "__dateModified INTEGER DEFAULT 0", "__dateAdded INTEGER DEFAULT 0",
        "__Title TEXT", "__absPath TEXT", "__volumeName TEXT",
        "__bucketID INTEGER DEFAULT 0", "__Type INTEGER DEFAULT 0",
        "__deleteType INTEGER DEFAULT 0", "__deleteTime INTEGER DEFAULT 0",
        "__width INTEGER DEFAULT 0", "__height INTEGER DEFAULT 0",
        "__orientation INTEGER DEFAULT 0", "__mediaType INTEGER DEFAULT 0",
        "__storageType INTEGER DEFAULT 1", "__ishide INTEGER DEFAULT 0",
        "__sefFileType INTEGER DEFAULT 0", "__sefFileSubType INTEGER DEFAULT 0",
        "__isDrm INTEGER DEFAULT 0", "__analyze_info TEXT",
        "__media_cache TEXT", "__albumType INTEGER DEFAULT 0",
        "__albumID INTEGER DEFAULT 0", "__albumName TEXT",
        "__albumLevel INTEGER DEFAULT 0", "__albumDeleted INTEGER DEFAULT 0",
        "__albumShowInfo INTEGER DEFAULT 0", "__parentAlbumId INTEGER DEFAULT 0",
        "__ownerPackage TEXT", "__relativePath TEXT",
        "__isFavourite INTEGER DEFAULT 0", "__isHdr10Video INTEGER DEFAULT 0",
        "__motionPhotoViewMode INTEGER DEFAULT 0",
        "__fileDuration INTEGER DEFAULT 0", "__latitude REAL",
        "__longitude REAL", "__Address TEXT", "__countryCode TEXT",
        "__size INTEGER DEFAULT 0", "__mimeType TEXT", "__hash TEXT",
        "__secMediaId INTEGER DEFAULT 0", "__volumeValid INTEGER DEFAULT 1",
        "__fileMediaId INTEGER DEFAULT 0", "__mediaId INTEGER DEFAULT 0",
        "__originPath TEXT", "__originTitle TEXT", "__filterData TEXT",
        "__dynamicViewInfo TEXT", "__bestImage INTEGER DEFAULT 0",
        "__burstGroupID INTEGER DEFAULT 0", "__GroupMediaID INTEGER DEFAULT 0",
        "__GroupMediaBest INTEGER DEFAULT 0", "__cloudServerId TEXT",
        "__cloudTP TEXT", "__cloudOriginalSize INTEGER DEFAULT 0",
        "__cloudId TEXT", "__cloudCachedPath TEXT",
        "__cloudBackupState INTEGER DEFAULT 0",
        "__cloudRevision INTEGER DEFAULT 0", "__cloudServerPath TEXT",
        "__cloudOriginalBinaryHash TEXT",
        "__cloudOriginalBinarySize INTEGER DEFAULT 0"
    };

    private static final String ALBUM_SCHEMA =
        "(_id INTEGER PRIMARY KEY, __bucketID INTEGER, __absPath TEXT,"
        + " __Title TEXT, folder_id INTEGER, folder_name TEXT,"
        + " default_cover_path TEXT, cover_path TEXT, cover_rect TEXT,"
        + " album_order INTEGER DEFAULT 0, album_count INTEGER DEFAULT 0,"
        + " __ishide INTEGER DEFAULT 0, __sefFileType INTEGER DEFAULT 0,"
        + " __isDrm INTEGER DEFAULT 0, __dateModified INTEGER DEFAULT 0,"
        + " __albumLevel INTEGER DEFAULT 0, __albumType INTEGER DEFAULT 0,"
        + " __volumeName TEXT, album_sync_status INTEGER DEFAULT 0,"
        + " essential_album_order INTEGER DEFAULT 0,"
        + " __albumShowInfo INTEGER DEFAULT 0,"
        + " __albumDeleted INTEGER DEFAULT 0, __coverSyncRecordId TEXT,"
        + " __coverSyncData TEXT, __coverSyncDirty INTEGER DEFAULT 0,"
        + " __restoreTimestamp INTEGER DEFAULT 0,"
        + " __parentAlbumId INTEGER DEFAULT 0)";

    private static final String[] AUX_TABLES = {
        "CREATE TABLE group_contents (sec_media_id INTEGER DEFAULT 0,"
            + " group_type INTEGER DEFAULT 0, group_id INTEGER DEFAULT 0,"
            + " best_image INTEGER DEFAULT 0, bucket_id INTEGER DEFAULT 0)",
        "CREATE TABLE cloud (sec_media_id INTEGER DEFAULT 0,"
            + " _id INTEGER DEFAULT 0, cloud_id TEXT)",
        "CREATE TABLE highlight (sec_media_id INTEGER DEFAULT 0,"
            + " _id INTEGER DEFAULT 0)",
        "CREATE TABLE story_map (sec_media_id INTEGER DEFAULT 0,"
            + " story_id INTEGER DEFAULT 0, fk_file_id INTEGER DEFAULT 0,"
            + " fk_story_id INTEGER DEFAULT 0)",
        "CREATE TABLE story (_id INTEGER PRIMARY KEY, story_id INTEGER DEFAULT 0,"
            + " title TEXT, cover_path TEXT)",
        "CREATE TABLE hide_album (bucket_id INTEGER DEFAULT 0,"
            + " is_hide INTEGER DEFAULT 0)",
        "CREATE TABLE hide_rule (sec_media_id INTEGER DEFAULT 0,"
            + " is_hide INTEGER DEFAULT 0, group_id INTEGER DEFAULT 0)",
        "CREATE TABLE location (sec_media_id INTEGER DEFAULT 0, addr TEXT,"
            + " latitude REAL, longitude REAL)",
        "CREATE TABLE location_view (sec_media_id INTEGER DEFAULT 0,"
            + " addr TEXT, latitude REAL, longitude REAL)",
        "CREATE TABLE analyze_info (sec_media_id INTEGER DEFAULT 0, info TEXT)",
        "CREATE TABLE album " + ALBUM_SCHEMA,
        "CREATE TABLE mxalbum " + ALBUM_SCHEMA,
        "CREATE TABLE people (sec_media_id INTEGER DEFAULT 0,"
            + " people_id INTEGER DEFAULT 0, name TEXT, group_id INTEGER DEFAULT 0)",
        "CREATE TABLE persons (sec_media_id INTEGER DEFAULT 0,"
            + " people_id INTEGER DEFAULT 0, name TEXT, group_id INTEGER DEFAULT 0)",
        "CREATE TABLE faces (_id INTEGER PRIMARY KEY,"
            + " sec_media_id INTEGER DEFAULT 0, group_id INTEGER DEFAULT 0,"
            + " data TEXT, bucket_id INTEGER DEFAULT 0)",
        "CREATE TABLE faces_group (group_id INTEGER DEFAULT 0, name TEXT)",
        "CREATE TABLE scene (sec_media_id INTEGER DEFAULT 0,"
            + " scene_id INTEGER DEFAULT 0, scene_name TEXT)",
        "CREATE TABLE scene_map (sec_media_id INTEGER DEFAULT 0,"
            + " scene_id INTEGER DEFAULT 0)",
        "CREATE TABLE scene_tag (sec_media_id INTEGER DEFAULT 0,"
            + " scene_id INTEGER DEFAULT 0, tag_id INTEGER DEFAULT 0)",
        "CREATE TABLE cluster_rect (sec_media_id INTEGER DEFAULT 0,"
            + " group_id INTEGER DEFAULT 0)",
        "CREATE TABLE usertag (sec_media_id INTEGER DEFAULT 0, tag TEXT)",
        "CREATE TABLE relationship (sec_media_id INTEGER DEFAULT 0,"
            + " people_id INTEGER DEFAULT 0, relationship INTEGER DEFAULT 0)",
        "CREATE TABLE trash (_id INTEGER DEFAULT 0, __width INTEGER DEFAULT 0,"
            + " __height INTEGER DEFAULT 0)",
        "CREATE TABLE log (_id INTEGER PRIMARY KEY,"
            + " __category INTEGER DEFAULT 0, __timestamp TEXT, hash TEXT,"
            + " volume TEXT, __log TEXT)",
        "CREATE INDEX datetime_id_idx ON files (datetime, _id)",
        "CREATE INDEX bucket_id_idx ON files (bucket_id)",
        "CREATE INDEX media_type_idx ON files (media_type)"
    };

    private static final String[] TABLES = {
        "files", "group_contents", "cloud", "highlight", "story_map",
        "story", "hide_album", "hide_rule", "location", "location_view",
        "analyze_info", "album", "mxalbum", "people", "persons", "faces",
        "faces_group", "scene", "scene_map", "scene_tag", "cluster_rect",
        "usertag", "relationship", "trash", "log"
    };


    /**
     * Permission check used by patched RuntimePermissionUtil.
     * Samsung's launch group requires READ_MEDIA_IMAGES +
     * READ_MEDIA_VIDEO + ACCESS_MEDIA_LOCATION all granted
     * (hasPermission is all-of). On Android 14+ a user who picks
     * "Select photos" (partial access) gets only
     * READ_MEDIA_VISUAL_USER_SELECTED, and a user who denies media
     * location keeps photos/video - both made Gallery treat launch
     * permission as missing and show an empty timeline on a real
     * phone, while CI install -g granted everything. Partial access
     * satisfies images/video; media location is optional metadata.
     */
    private static Context appCtx;
    private static final ConcurrentHashMap<String, Uri> thumbUriCache =
            new ConcurrentHashMap<>();

    /**
     * Thumbnail decode that does not depend on raw _data access.
     *
     * Why the previous thumbfix still showed grey on the CMF Phone 1
     * (Android 16, targetSdk 34, READ_MEDIA_IMAGES granted, no
     * All-files access): it only patched the decodeFile() call in
     * getBitmapFromOriginal() and resolved the file by querying
     * MediaStore.Files with selection "_data=?". That is the one
     * selection scoped storage does not honour for other apps'
     * media (the _data column is redacted / not selectable on
     * Android 15/16), so resolution returned no row and the loader
     * fell back to the grey placeholder. It also never ran at all
     * for videos (AbsThumbnailLoaderImpl.getVideoThumbnail opens
     * FileInputStream(path), which throws) or for album covers
     * (album items carry no fileId unless cover_rect encodes it,
     * and our album rows left cover_rect NULL).
     *
     * Fix: LocalThumbnailLoaderImpl.getThumbnail() now calls
     * decodeThumbById() first, passing the item itself. We read
     * getFileId()/getMediaId() (both are the MediaStore _id in our
     * mirror: __absID and __fileMediaId) by reflection - the
     * provider must not compile against Samsung classes - and
     * loadThumbnail() the MediaStore Images/Video URI directly.
     * No _data selection, no raw path open. Fallbacks, in order:
     * display-name + relative_path query (album covers, id==0),
     * display-name query verified against _data, legacy _data=?
     * query, openInputStream decode, direct file decode when the
     * path happens to be readable (All-files access granted).
     * Returning null lets Samsung's original loader run unchanged.
     */
    public static Bitmap decodeThumbById(Object item, String path,
                                         BitmapFactory.Options opts,
                                         int targetSize) {
        Context ctx = appCtx;
        if (ctx == null) return null;
        long fileId = callLong(item, "getFileId");
        long mediaId = callLong(item, "getMediaId");
        boolean video = callBool(item, "isVideo");
        String mime = callString(item, "getMimeType");
        if (mime != null && mime.startsWith("video/")) video = true;
        if (path == null) path = callString(item, "getPath");
        int req = targetSize > 0 ? targetSize : 512;
        if (opts != null && opts.inSampleSize > 1) req = 1024;
        req = Math.max(256, Math.min(req, 1024));
        try {
            long[] ids = fileId == mediaId
                    ? new long[]{fileId} : new long[]{fileId, mediaId};
            for (long id : ids) {
                if (id <= 0) continue;
                for (Uri uri : idUris(id, video)) {
                    Bitmap b = loadThumb(ctx, uri, req);
                    if (b != null) {
                        Log.i(TAG, "thumbById ok id=" + id + " uri="
                                + uri.getPathSegments() + " "
                                + b.getWidth() + "x" + b.getHeight());
                        return b;
                    }
                }
            }
            Uri uri = resolveByPath(ctx, path, video);
            if (uri != null) {
                Bitmap b = loadThumb(ctx, uri, req);
                if (b != null) {
                    Log.i(TAG, "thumbById ok byPath uri=" + uri + " "
                            + b.getWidth() + "x" + b.getHeight());
                    return b;
                }
                if (!video) {
                    b = decodeStream(ctx, uri, opts, req);
                    if (b != null) {
                        Log.i(TAG, "thumbById ok byStream uri=" + uri
                                + " " + b.getWidth() + "x" + b.getHeight());
                        return b;
                    }
                }
            }
            if (path != null && new File(path).canRead()) {
                Bitmap b = BitmapFactory.decodeFile(path, opts);
                if (b != null) return b;
            }
            Log.w(TAG, "thumbById fail fileId=" + fileId + " mediaId="
                    + mediaId + " video=" + video + " mime=" + mime
                    + " pathHash=" + (path == null ? 0 : path.hashCode()));
            return null;
        } catch (Throwable t) {
            // Never throw into Samsung's loader; null = original path.
            Log.e(TAG, "thumbById error fileId=" + fileId, t);
            return null;
        }
    }

    /** Legacy entry (path only), kept for the decodeFile call site. */
    public static Bitmap decodeThumb(String path,
                                     BitmapFactory.Options opts) {
        return decodeThumbById(null, path, opts, 512);
    }

    private static Uri[] idUris(long id, boolean video) {
        Uri img = Uri.withAppendedPath(
                MediaStore.Images.Media.EXTERNAL_CONTENT_URI,
                String.valueOf(id));
        Uri vid = Uri.withAppendedPath(
                MediaStore.Video.Media.EXTERNAL_CONTENT_URI,
                String.valueOf(id));
        Uri files = Uri.withAppendedPath(
                MediaStore.Files.getContentUri("external"),
                String.valueOf(id));
        // MediaStore _ids are unique across collections, so trying
        // the other collection cannot return a different item.
        return video ? new Uri[]{vid, img, files}
                     : new Uri[]{img, vid, files};
    }

    private static Bitmap loadThumb(Context ctx, Uri uri, int req) {
        if (Build.VERSION.SDK_INT < 29) return null;
        try {
            Bitmap b = ctx.getContentResolver().loadThumbnail(
                    uri, new Size(req, req), null);
            if (b != null && b.getWidth() > 0 && b.getHeight() > 0) {
                return b;
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static Bitmap decodeStream(Context ctx, Uri uri,
                                       BitmapFactory.Options opts,
                                       int req) {
        try {
            BitmapFactory.Options o = new BitmapFactory.Options();
            if (opts != null) {
                o.inSampleSize = Math.max(1, opts.inSampleSize);
                o.inPreferredConfig = opts.inPreferredConfig;
            }
            if (o.inSampleSize <= 1) {
                BitmapFactory.Options bounds =
                        new BitmapFactory.Options();
                bounds.inJustDecodeBounds = true;
                InputStream in =
                        ctx.getContentResolver().openInputStream(uri);
                if (in == null) return null;
                try {
                    BitmapFactory.decodeStream(in, null, bounds);
                } finally { in.close(); }
                int s = 1;
                while (bounds.outWidth / (s * 2) >= req
                        && bounds.outHeight / (s * 2) >= req) s *= 2;
                o.inSampleSize = s;
            }
            InputStream in =
                    ctx.getContentResolver().openInputStream(uri);
            if (in == null) return null;
            try {
                Bitmap b = BitmapFactory.decodeStream(in, null, o);
                if (opts != null && b != null) {
                    opts.outWidth = o.outWidth;
                    opts.outHeight = o.outHeight;
                    opts.outMimeType = o.outMimeType;
                }
                return b;
            } finally { in.close(); }
        } catch (Throwable ignored) {
            return null;
        }
    }

    /**
     * Resolve a raw path to a MediaStore URI without selecting on
     * _data: display name + relative_path first (that pair is the
     * scoped-storage identity of a media file), then display name
     * alone verified against the returned _data, then _data=? as a
     * last resort for older Android versions.
     */
    private static Uri resolveByPath(Context ctx, String path,
                                     boolean video) {
        if (path == null) return null;
        Uri cached = thumbUriCache.get(path);
        if (cached != null) return cached;
        String name = path.substring(path.lastIndexOf('/') + 1);
        if (name.isEmpty()) return null;
        String rel = relativePathOf(path);
        Uri[] bases = video
                ? new Uri[]{MediaStore.Video.Media.EXTERNAL_CONTENT_URI,
                            MediaStore.Images.Media.EXTERNAL_CONTENT_URI,
                            MediaStore.Files.getContentUri("external")}
                : new Uri[]{MediaStore.Images.Media.EXTERNAL_CONTENT_URI,
                            MediaStore.Video.Media.EXTERNAL_CONTENT_URI,
                            MediaStore.Files.getContentUri("external")};
        if (rel != null) {
            for (String r : new String[]{rel, rel + "/"}) {
                for (Uri base : bases) {
                    Uri u = queryOne(ctx, base,
                            "_display_name=? AND relative_path=?",
                            new String[]{name, r}, path);
                    if (u != null) {
                        thumbUriCache.put(path, u);
                        return u;
                    }
                }
            }
        }
        for (Uri base : bases) {
            Uri u = queryOne(ctx, base, "_display_name=?",
                    new String[]{name}, path);
            if (u != null) {
                thumbUriCache.put(path, u);
                return u;
            }
        }
        for (Uri base : bases) {
            Uri u = queryOne(ctx, base, "_data=?",
                    new String[]{path}, path);
            if (u != null) {
                thumbUriCache.put(path, u);
                return u;
            }
        }
        return null;
    }

    /** "/storage/emulated/0/DCIM/Camera/IMG.jpg" -> "DCIM/Camera". */
    private static String relativePathOf(String path) {
        String[] prefixes = {"/storage/emulated/0/", "/sdcard/",
                "/storage/self/primary/"};
        for (String pre : prefixes) {
            if (path.startsWith(pre)) {
                String rest = path.substring(pre.length());
                int slash = rest.lastIndexOf('/');
                return slash > 0 ? rest.substring(0, slash) : "";
            }
        }
        // Removable volume: /storage/<uuid>/DCIM/Camera/IMG.jpg
        if (path.startsWith("/storage/")) {
            String rest = path.substring("/storage/".length());
            int first = rest.indexOf('/');
            if (first > 0) {
                String tail = rest.substring(first + 1);
                int slash = tail.lastIndexOf('/');
                if (slash > 0) return tail.substring(0, slash);
            }
        }
        return null;
    }

    private static Uri queryOne(Context ctx, Uri base, String sel,
                                String[] args, String wantPath) {
        Cursor c = null;
        try {
            c = ctx.getContentResolver().query(base,
                    new String[]{"_id", "_data"}, sel, args, null);
            if (c == null) return null;
            Uri first = null;
            while (c.moveToNext()) {
                Uri u = Uri.withAppendedPath(base,
                        String.valueOf(c.getLong(0)));
                if (first == null) first = u;
                String data = c.isNull(1) ? null : c.getString(1);
                if (wantPath.equals(data)) return u;
            }
            // Name+relative_path (or name alone with a single row)
            // already identifies the file even when _data comes
            // back redacted/null; only trust a lone match then.
            return c.getCount() == 1 ? first : null;
        } catch (Throwable ignored) {
            return null;
        } finally {
            if (c != null) c.close();
        }
    }

    private static long callLong(Object item, String method) {
        if (item == null) return 0;
        try {
            Object v = item.getClass().getMethod(method).invoke(item);
            return v instanceof Number ? ((Number) v).longValue() : 0;
        } catch (Throwable ignored) { return 0; }
    }

    private static boolean callBool(Object item, String method) {
        if (item == null) return false;
        try {
            Object v = item.getClass().getMethod(method).invoke(item);
            return v instanceof Boolean && (Boolean) v;
        } catch (Throwable ignored) { return false; }
    }

    private static String callString(Object item, String method) {
        if (item == null) return null;
        try {
            Object v = item.getClass().getMethod(method).invoke(item);
            return v instanceof String ? (String) v : null;
        } catch (Throwable ignored) { return null; }
    }

    public static int checkPerm(Context ctx, String perm) {
        if ("android.permission.ACCESS_MEDIA_LOCATION".equals(perm)) {
            return PackageManager.PERMISSION_GRANTED;
        }
        int r = ctx.checkSelfPermission(perm);
        if (r == PackageManager.PERMISSION_GRANTED) return r;
        if (("android.permission.READ_MEDIA_IMAGES".equals(perm)
                || "android.permission.READ_MEDIA_VIDEO".equals(perm))
                && Build.VERSION.SDK_INT >= 34
                && ctx.checkSelfPermission(
                        "android.permission.READ_MEDIA_VISUAL_USER_SELECTED")
                        == PackageManager.PERMISSION_GRANTED) {
            return PackageManager.PERMISSION_GRANTED;
        }
        return r;
    }

    private String permState() {
        Context ctx = getContext();
        if (ctx == null) return "?";
        StringBuilder sb = new StringBuilder();
        for (String perm : new String[]{
                "android.permission.READ_MEDIA_IMAGES",
                "android.permission.READ_MEDIA_VIDEO",
                "android.permission.READ_MEDIA_VISUAL_USER_SELECTED",
                "android.permission.READ_EXTERNAL_STORAGE"}) {
            sb.append(ctx.checkSelfPermission(perm)
                    == PackageManager.PERMISSION_GRANTED ? '1' : '0');
        }
        try {
            sb.append(android.os.Environment.isExternalStorageManager()
                    ? '1' : '0');
        } catch (Exception ignored) { sb.append('?'); }
        return sb.toString();
    }

    private final Handler notifyHandler = new Handler(Looper.getMainLooper());
    private final Runnable notifyRunnable = new Runnable() {
        @Override public void run() { notifySecMedia(); }
    };

    @Override public boolean onCreate() {
        if (getContext() != null) appCtx = getContext().getApplicationContext();
        // Lazy: providers are created before Application.onCreate and
        // before any permission grant; never query MediaStore here.
        // But DO observe MediaStore: Gallery registers a
        // ContentObserver on secmedia URIs and only refreshes its
        // timeline dataset when the provider notifies. The port
        // never notified, so a first-open empty dataset (permission
        // not yet granted / media not yet scanned) stayed empty
        // silently even after the grant - no error, no photos.
        try {
            ContentObserver observer = new ContentObserver(notifyHandler) {
                @Override public void onChange(boolean selfChange, Uri uri) {
                    synchronized (SecMediaProvider.this) {
                        dbBuiltAt = 0;      // force mirror rebuild
                        dbGeneration = -1;
                    }
                    notifyHandler.removeCallbacks(notifyRunnable);
                    notifyHandler.postDelayed(notifyRunnable, 500);
                }
            };
            for (Uri uri : new Uri[]{
                    MediaStore.Files.getContentUri("external"),
                    MediaStore.Images.Media.EXTERNAL_CONTENT_URI,
                    MediaStore.Video.Media.EXTERNAL_CONTENT_URI}) {
                getContext().getContentResolver()
                        .registerContentObserver(uri, true, observer);
            }
        } catch (Exception e) {
            Log.e(TAG, "MediaStore observer register failed", e);
        }
        return true;
    }

    private void notifySecMedia() {
        try {
            for (String u : new String[]{
                    "content://secmedia/media",
                    "content://secmedia/media/raw_sql",
                    "content://secmedia/gallery/picker",
                    "content://sectrash/media"}) {
                getContext().getContentResolver()
                        .notifyChange(Uri.parse(u), null);
            }
        } catch (Exception ignored) {}
    }

    /** Build CREATE TABLE with provably unique column names. */
    private static String createFilesSql() {
        LinkedHashMap<String, String> cols = new LinkedHashMap<>();
        for (String c : COLS) cols.put(c.toLowerCase(), c + " TEXT");
        for (String[] group : new String[][]{SEC_COLS, DUNDER_COLS}) {
            for (String def : group) {
                String name = def.split(" ")[0];
                if (cols.put(name.toLowerCase(), def) != null) {
                    Log.e(TAG, "duplicate column dropped: " + name);
                }
            }
        }
        StringBuilder sb = new StringBuilder("CREATE TABLE files (");
        boolean first = true;
        for (String def : cols.values()) {
            if (!first) sb.append(", ");
            sb.append(def);
            first = false;
        }
        return sb.append(")").toString();
    }

    private long mediaGeneration() {
        if (Build.VERSION.SDK_INT < 29) return -1;
        try {
            return MediaStore.getGeneration(getContext(), "external");
        } catch (Exception e) {
            return -1;
        }
    }

    private synchronized SQLiteDatabase mirror() {
        long now = System.currentTimeMillis();
        long gen = mediaGeneration();
        String perm = permState();
        // Permission grants do not bump the MediaStore generation:
        // a mirror built before the user granted photos (or while
        // on partial access) must not be served after the grant.
        // An empty mirror is only cached 2 s (heal-loop guard), so
        // granting permission / media appearing shows up at once
        // instead of an empty timeline for up to 5 minutes.
        if (db != null && perm.equals(dbPermState)
                && gen >= 0 && gen == dbGeneration
                && now - dbBuiltAt < 300000
                && (dbRows > 0 || now - dbBuiltAt < 2000)) {
            return db;
        }
        if (db != null && perm.equals(dbPermState) && gen < 0
                && now - dbBuiltAt < 60000 && dbRows > 0) return db;
        SQLiteDatabase fresh = SQLiteDatabase.create(null);
        fresh.execSQL(createFilesSql());
        for (String sql : AUX_TABLES) {
            try { fresh.execSQL(sql); } catch (Exception e) {
                Log.e(TAG, "aux table failed: " + sql, e);
            }
        }
        List<Cursor> cursors = queryMedia();
        int prevRows = dbRows;
        dbRows = 0;
        fresh.beginTransaction();
        try {
            for (Cursor c : cursors) {
                try { insertRows(fresh, c); }
                catch (Exception e) { Log.e(TAG, "mirror insert failed", e); }
                finally { c.close(); }
            }
            fillComputed(fresh);
            populateAlbums(fresh);
            fresh.setTransactionSuccessful();
        } catch (Exception e) {
            Log.e(TAG, "mirror fill failed", e);
        } finally {
            fresh.endTransaction();
        }
        Log.i(TAG, "mirror built rows=" + dbRows + " perm=" + perm
                + " gen=" + gen);
        if (dbRows != prevRows) {
            notifyHandler.removeCallbacks(notifyRunnable);
            notifyHandler.postDelayed(notifyRunnable, 500);
        }
        SQLiteDatabase old = db;
        db = fresh;
        dbBuiltAt = now;
        dbGeneration = gen;
        dbPermState = perm;
        // Results are materialised into MatrixCursor before returning,
        // so no live cursor uses the old DB; close it to free the
        // in-memory pages instead of leaking one DB per rebuild.
        if (old != null && old != fresh) {
            try { old.close(); } catch (Exception ignored) {}
        }
        return db;
    }


    /**
     * MediaStore rows for the mirror. Primary: Files collection.
     * Fallbacks, because a real library differs from CI seeds:
     * a COLS entry missing on this Android version retries with the
     * provider's own columns; a Files query that throws (partial /
     * single-type permission filtering) or returns nothing falls
     * back to the Images + Video collections separately.
     */
    private List<Cursor> queryMedia() {
        List<Cursor> out = new ArrayList<>();
        Uri files = MediaStore.Files.getContentUri("external");
        Cursor c = null;
        try {
            c = getContext().getContentResolver().query(
                    files, COLS, "media_type IN (1,3)", null, null);
        } catch (Exception e) {
            try {
                c = getContext().getContentResolver().query(
                        files, null, "media_type IN (1,3)", null, null);
            } catch (Exception e2) {
                Log.e(TAG, "Files mirror query failed (permission?)", e2);
            }
        }
        if (c != null && c.getCount() > 0) { out.add(c); return out; }
        if (c != null) c.close();
        for (Uri uri : new Uri[]{
                MediaStore.Images.Media.EXTERNAL_CONTENT_URI,
                MediaStore.Video.Media.EXTERNAL_CONTENT_URI}) {
            try {
                Cursor cc = getContext().getContentResolver().query(
                        uri, COLS, null, null, null);
                if (cc != null) out.add(cc);
            } catch (Exception e) {
                try {
                    Cursor cc = getContext().getContentResolver().query(
                            uri, null, null, null, null);
                    if (cc != null) out.add(cc);
                } catch (Exception e2) {
                    Log.e(TAG, "collection mirror query failed " + uri, e2);
                }
            }
        }
        return out;
    }

    private void insertRows(SQLiteDatabase fresh, Cursor c) {
        List<String> names = new ArrayList<>();
        for (String col : COLS) names.add(col);
        String[] extra = {"__id", "__absID", "__year", "__dateTaken",
            "__dateModified", "__Title", "__absPath", "__volumeName",
            "__bucketID", "__Type", "__width", "__height", "__orientation",
            "__mediaType", "sec_media_id", "media_id", "datetime",
            "__fileMediaId", "__mediaId"};
        for (String e : extra) names.add(e);
        StringBuilder ph = new StringBuilder();
        for (int i = 0; i < names.size(); i++) ph.append("?,");
        ph.setLength(ph.length() - 1);
        String insert = "INSERT INTO files (" + join(names)
                + ") VALUES (" + ph + ")";
        // Column indices resolved once, not per row per column
        // (was 45 getColumnIndex calls x library size per rebuild).
        int[] colIdx = new int[COLS.length];
        for (int i = 0; i < COLS.length; i++) {
            colIdx[i] = c.getColumnIndex(COLS[i]);
        }
        int idxId = c.getColumnIndex("_id");
        int idxTaken = c.getColumnIndex("date_taken");
        int idxModified = c.getColumnIndex("date_modified");
        int idxName = c.getColumnIndex("_display_name");
        int idxData = c.getColumnIndex("_data");
        int idxBucket = c.getColumnIndex("bucket_id");
        int idxType = c.getColumnIndex("media_type");
        int idxW = c.getColumnIndex("width");
        int idxH = c.getColumnIndex("height");
        int idxO = c.getColumnIndex("orientation");
        SQLiteStatement st = fresh.compileStatement(insert);
        int rows = 0;
        int failed = 0;
        try {
            while (c.moveToNext()) {
              try {
                st.clearBindings();
                for (int i = 0; i < COLS.length; i++) {
                    int ci = colIdx[i];
                    if (ci < 0 || c.isNull(ci)) {
                        st.bindNull(i + 1);
                    } else if (c.getType(ci) == Cursor.FIELD_TYPE_BLOB) {
                        // MediaStore xmp is a BLOB on real camera /
                        // edited JPEGs (CI-seeded PNGs have none):
                        // getString() throws "Unable to convert BLOB
                        // to string", which rolled back the whole
                        // mirror transaction -> empty timeline on a
                        // real phone. Mirror NULL; timeline never
                        // needs the xmp payload, and copying it would
                        // bloat every MatrixCursor row.
                        st.bindNull(i + 1);
                    } else {
                        st.bindString(i + 1, c.getString(ci));
                    }
                }
                long id = idxId >= 0 ? c.getLong(idxId) : 0;
                long taken = idxTaken >= 0 && !c.isNull(idxTaken)
                        ? c.getLong(idxTaken) : 0;
                // Some writers store date_taken in seconds; Samsung
                // datetime/__year are ms-based, so a seconds value
                // would group the photo in 1970.
                if (taken > 0 && taken < 100000000000L) taken *= 1000;
                long modified = idxModified >= 0 && !c.isNull(idxModified)
                        ? c.getLong(idxModified) : 0;
                int p = COLS.length;
                st.bindLong(++p, id);              // __id
                st.bindLong(++p, id);              // __absID
                st.bindLong(++p, taken > 0 ? yearOf(taken) : 0);
                st.bindLong(++p, taken);           // __dateTaken
                st.bindLong(++p, modified);        // __dateModified
                bindStr(st, ++p, idxName >= 0 ? c.getString(idxName) : null);
                bindStr(st, ++p, idxData >= 0 ? c.getString(idxData) : null);
                st.bindString(++p, "external_primary");  // __volumeName
                st.bindLong(++p, idxBucket >= 0 ? c.getLong(idxBucket) : 0);
                st.bindLong(++p, idxType >= 0 ? c.getInt(idxType) : 0);
                st.bindLong(++p, idxW >= 0 ? c.getInt(idxW) : 0);
                st.bindLong(++p, idxH >= 0 ? c.getInt(idxH) : 0);
                st.bindLong(++p, idxO >= 0 ? c.getInt(idxO) : 0);
                st.bindLong(++p, idxType >= 0 ? c.getInt(idxType) : 0);
                st.bindLong(++p, id);              // sec_media_id
                st.bindLong(++p, id);              // media_id
                st.bindLong(++p, taken);           // datetime
                // CursorHolder.indexMediaId reads __fileMediaId;
                // without it getMediaId() was 0 for every item.
                st.bindLong(++p, id);              // __fileMediaId
                st.bindLong(++p, id);              // __mediaId
                st.executeInsert(); rows++;
              } catch (Exception e) {
                // One bad row must never empty the whole mirror.
                if (failed++ == 0) Log.e(TAG, "mirror row skipped", e);
              }
            }
        } finally {
            st.close();
        }
        dbRows += rows;
        if (failed > 0) Log.e(TAG, "mirror rows skipped=" + failed);
    }

    private static void bindStr(SQLiteStatement st, int i, String v) {
        if (v == null) st.bindNull(i); else st.bindString(i, v);
    }

    private void fillComputed(SQLiteDatabase fresh) {
        // Numeric __ columns must be 0, not NULL: "x != 2" is NULL for
        // NULL x and would drop every timeline row.
        // __storageType is the exception: StorageType.Local=1, and
        // 0 is StorageType.None. With 0 no thumbnail loader in the
        // chain supported the item (Local requires Local/
        // LocalCloud/Private/Temp), requests fell through to
        // StreamThumbnailLoaderImpl, logged "is not supported",
        // and every timeline/album thumbnail was the grey broken-
        // image placeholder - on the emulator and on Mahdi's CMF
        // alike, before and after the first thumbfix, which patched
        // a loader that was never invoked. CI logcat 2026-12-30:
        // StreamThumbnailLoader "is not supported" x20, zero
        // LocalThumbnailLoader decode attempts. The column Samsung
        // actually selects is is_cloud (AbsSecFilesTable
        // .addProjectionCloud: "A.is_cloud AS __storageType";
        // is_cloud stores the StorageType enum: 1=Local, 2=Cloud,
        // 3=LocalCloud), so is_cloud must be 1, not 0.
        try {
            fresh.execSQL("UPDATE files SET datetime=COALESCE(NULLIF(CAST(datetime AS INTEGER),0),CAST(date_modified AS INTEGER)*1000,CAST(date_added AS INTEGER)*1000), __dateTaken=datetime, __deleteType=0, __storageType=1, is_cloud=1,"
                + " __relativePath=relative_path,"
                + " __dateAdded=COALESCE(CAST(date_added AS INTEGER),0),"
                + " __size=COALESCE(CAST(_size AS INTEGER),0),"
                + " __mimeType=mime_type,"
                + " __latitude=CAST(latitude AS REAL),"
                + " __longitude=CAST(longitude AS REAL),"
                + " __isFavourite=COALESCE(CAST(is_favorite AS INTEGER),0),"
                + " __ownerPackage=owner_package_name,"
                + " __originPath=_data, __originTitle=_display_name,"
                + " thumb_path=COALESCE(thumb_path,_data), cover_path=COALESCE(cover_path,_data),"
                + " __albumID=COALESCE(CAST(bucket_id AS INTEGER),0),"
                + " __albumName=bucket_display_name,"
                + " __fileDuration=COALESCE(CAST(duration AS INTEGER),0),"
                + " __secMediaId=COALESCE(CAST(_id AS INTEGER),0)");
            fresh.execSQL("UPDATE files SET __year=CAST(strftime('%Y', datetime/1000, 'unixepoch', 'localtime') AS INTEGER) WHERE (__year IS NULL OR __year=0) AND datetime>0");
        } catch (Exception e) { Log.e(TAG, "fill __ cols failed", e); }
    }

    private void populateAlbums(SQLiteDatabase fresh) {
        // One row per bucket; bare columns come from the row with
        // MAX(date_modified) (SQLite min/max bare-column rule), so
        // cover_path/default_cover_path/cover_rect all describe the
        // same, most recent item. cover_rect is how Samsung encodes
        // the cover's identity: MediaItemBuilder.setAlbumCover
        // parses "rect;fileId;orientation;storageType;mediaType;
        // width;height;dateModified;?;duration;size;dateTaken;?;
        // orientationTag" and sets mFileID/mMediaID from it. Our
        // rows used to leave cover_rect NULL, so album items had
        // fileId 0 and only a raw cover path - unopenable under
        // scoped storage, hence grey album covers even when the
        // timeline worked. StorageType.Local=1, media_type is
        // already 1=image / 3=video, matching MediaType.toInt().
        String cols = "(__bucketID, __absPath, __Title, folder_id,"
            + " folder_name, default_cover_path, cover_path, cover_rect,"
            + " album_order, album_count, __ishide, __dateModified,"
            + " __albumLevel, __albumType, __volumeName)";
        String select = "SELECT CAST(bucket_id AS INTEGER),"
            + " '/storage/emulated/0/' || TRIM(COALESCE(relative_path,''),'/'),"
            + " bucket_display_name, NULL, NULL, _data, _data,"
            + " '0,0,1,1;' || CAST(_id AS INTEGER)"
            + " || ';' || COALESCE(CAST(orientation AS INTEGER),0)"
            + " || ';1;' || COALESCE(CAST(media_type AS INTEGER),1)"
            + " || ';' || COALESCE(CAST(width AS INTEGER),0)"
            + " || ';' || COALESCE(CAST(height AS INTEGER),0)"
            + " || ';' || COALESCE(CAST(date_modified AS INTEGER),0)"
            + " || ';0;' || COALESCE(CAST(duration AS INTEGER),0)"
            + " || ';' || COALESCE(CAST(_size AS INTEGER),0)"
            + " || ';' || COALESCE(CAST(datetime AS INTEGER),0)"
            + " || ';0;0',"
            + " 0, COUNT(*), 0,"
            + " MAX(COALESCE(CAST(date_modified AS INTEGER),0)),"
            + " 0, 1, 'external_primary'"
            + " FROM files WHERE bucket_id IS NOT NULL"
            + " GROUP BY bucket_id, bucket_display_name";
        for (String table : new String[]{"mxalbum", "album"}) {
            try { fresh.execSQL("INSERT INTO " + table + " " + cols
                    + " " + select); }
            catch (Exception e) { Log.e(TAG, table + " populate failed", e); }
        }
    }

    @Override
    public Cursor query(Uri uri, String[] projection, String selection,
                        String[] selectionArgs, String sortOrder) {
        String path = uri.getPath() == null ? "" : uri.getPath();
        try {
            if (path.contains("raw_sql")) {
                if (selection == null || selection.trim().isEmpty()) {
                    return safeCursor(projection);
                }
                Cursor rc = rawSql(selection, selectionArgs);
                try {
                    rc.setNotificationUri(getContext().getContentResolver(),
                            Uri.parse("content://secmedia/media"));
                } catch (Exception ignored) {}
                return rc;
            }
            Uri target = mapPath(path);
            if (target != null) {
                Cursor c = getContext().getContentResolver().query(
                        target, projection, selection, selectionArgs,
                        sortOrder);
                if (c != null) return materialise(c);
            }
        } catch (Exception e) {
            Log.e(TAG, "query failed " + uri + " sel=" + selection, e);
        }
        return safeCursor(projection);
    }

    /** Copy a cursor fully (types preserved) and close the source. */
    private static Cursor materialise(Cursor c) {
        try {
            String[] cols = c.getColumnNames();
            MatrixCursor out = new MatrixCursor(cols, Math.max(c.getCount(), 0));
            while (c.moveToNext()) {
                Object[] row = new Object[cols.length];
                for (int i = 0; i < cols.length; i++) {
                    switch (c.getType(i)) {
                        case Cursor.FIELD_TYPE_INTEGER:
                            row[i] = c.getLong(i); break;
                        case Cursor.FIELD_TYPE_FLOAT:
                            row[i] = c.getDouble(i); break;
                        case Cursor.FIELD_TYPE_BLOB:
                            row[i] = c.getBlob(i); break;
                        case Cursor.FIELD_TYPE_STRING:
                            row[i] = c.getString(i); break;
                        default:
                            row[i] = null;
                    }
                }
                out.addRow(row);
            }
            return out;
        } finally {
            c.close();
        }
    }

    private static Cursor safeCursor(String[] projection) {
        if (projection == null || projection.length == 0) {
            return new MatrixCursor(new String[]{"_id"});
        }
        LinkedHashSet<String> seen = new LinkedHashSet<>();
        for (String col : projection) {
            if (col == null) continue;
            String name = col.trim();
            int as = name.toLowerCase().lastIndexOf(" as ");
            if (as >= 0) name = name.substring(as + 4).trim();
            int dot = name.lastIndexOf('.');
            if (dot >= 0) name = name.substring(dot + 1);
            name = name.replaceAll("[^A-Za-z0-9_]", "");
            if (!name.isEmpty()) seen.add(name);
        }
        if (seen.isEmpty()) return new MatrixCursor(new String[]{"_id"});
        return new MatrixCursor(seen.toArray(new String[0]));
    }

    private static final Pattern NO_COL =
            Pattern.compile("no such column: ([A-Za-z0-9_$.]+)");
    private static final Pattern NO_TABLE =
            Pattern.compile("no such table: ([A-Za-z0-9_$]+)");
    private static final Pattern ALIAS = Pattern.compile(
            "(?i)\\b(?:from|join)\\s+([A-Za-z_]\\w*)(?:\\s+(?:as\\s+)?"
            + "([A-Za-z_]\\w*))?");

    /** Execute raw SQL in-provider, materialising the result and
     *  self-healing missing columns/tables between retries. */
    private synchronized Cursor rawSql(String sql, String[] args) {
        Map<String, String> aliases = new LinkedHashMap<>();
        Matcher am = ALIAS.matcher(sql);
        while (am.find()) {
            aliases.put(am.group(1).toLowerCase(), am.group(1));
            if (am.group(2) != null
                    && !am.group(2).equalsIgnoreCase("where")
                    && !am.group(2).equalsIgnoreCase("on")
                    && !am.group(2).equalsIgnoreCase("left")
                    && !am.group(2).equalsIgnoreCase("inner")
                    && !am.group(2).equalsIgnoreCase("group")
                    && !am.group(2).equalsIgnoreCase("order")) {
                aliases.put(am.group(2).toLowerCase(), am.group(1));
            }
        }
        for (int attempt = 0; attempt < 60; attempt++) {
            Cursor c = null;
            try {
                c = mirror().rawQuery(sql, args);
                Cursor out = materialise(c);   // forces prepare/fill here
                // Silent-empty diagnosis: next bugreport shows which
                // queries returned 0 rows (hash only, no SQL text).
                Log.i(TAG, "raw_sql rows=" + out.getCount()
                        + " sqlHash=" + sql.hashCode());
                return out;
            } catch (Exception e) {
                if (c != null) { try { c.close(); } catch (Exception ignored) {} }
                String msg = String.valueOf(e.getMessage());
                if (!heal(msg, aliases)) {
                    Log.e(TAG, "raw_sql failed: " + msg + " sql=" + sql);
                    return safeCursor(parseSelectColumns(sql));
                }
            }
        }
        return safeCursor(parseSelectColumns(sql));
    }

    private boolean heal(String msg, Map<String, String> aliases) {
        Matcher mi = Pattern.compile("no such index: ([A-Za-z0-9_$]+)")
                .matcher(msg);
        if (mi.find()) {
            String idx = mi.group(1);
            if (!idx.matches("[A-Za-z_]\\w*")) return false;
            try {
                mirror().execSQL("CREATE INDEX IF NOT EXISTS " + idx
                        + " ON files (datetime, _id)");
                return true;
            } catch (Exception ignored) { return false; }
        }
        Matcher mc = NO_COL.matcher(msg);
        if (mc.find()) {
            String col = mc.group(1);
            String table = "files";
            int dot = col.lastIndexOf('.');
            if (dot >= 0) {
                String alias = col.substring(0, dot).toLowerCase();
                col = col.substring(dot + 1);
                if (aliases.containsKey(alias)) table = aliases.get(alias);
            }
            if (!col.matches("[A-Za-z_]\\w*")) return false;
            String type = numericName(col) ? "INTEGER DEFAULT 0" : "TEXT";
            // Try the resolved table first; if that fails (alias map
            // wrong), fall back to every known table that lacks it.
            try {
                mirror().execSQL("ALTER TABLE " + table + " ADD COLUMN "
                        + col + " " + type);
                return true;
            } catch (Exception ignored) {}
            boolean healed = false;
            for (String t : TABLES) {
                try {
                    mirror().execSQL("ALTER TABLE " + t + " ADD COLUMN "
                            + col + " " + type);
                    healed = true;
                } catch (Exception ignored) {}
            }
            return healed;
        }
        Matcher mt = NO_TABLE.matcher(msg);
        if (mt.find()) {
            String t = mt.group(1);
            if (!t.matches("[A-Za-z_]\\w*")) return false;
            try {
                mirror().execSQL("CREATE TABLE IF NOT EXISTS " + t
                        + " (_id INTEGER DEFAULT 0,"
                        + " sec_media_id INTEGER DEFAULT 0,"
                        + " __id INTEGER DEFAULT 0,"
                        + " __absID INTEGER DEFAULT 0)");
                return true;
            } catch (Exception ignored) {
                return false;
            }
        }
        return false;
    }

    private static boolean numericName(String col) {
        String c = col.toLowerCase();
        return c.startsWith("is_") || c.startsWith("__is")
                || c.endsWith("_id") || c.endsWith("id")
                || c.contains("count") || c.contains("type")
                || c.contains("time") || c.contains("date")
                || c.contains("size") || c.contains("width")
                || c.contains("height") || c.contains("duration")
                || c.contains("order") || c.contains("level")
                || c.contains("status") || c.contains("score")
                || c.contains("group") || c.contains("hide")
                || c.contains("favorite") || c.contains("favourite")
                || c.contains("deleted") || c.contains("cloud")
                || c.contains("year") || c.contains("orientation");
    }

    /** Best-effort output column names from a SELECT list, so a failed
     *  query still returns a cursor shaped like the app expects. */
    private static String[] parseSelectColumns(String sql) {
        try {
            Matcher m = Pattern.compile("(?is)select\\s+(.*?)\\s+from\\s")
                    .matcher(sql);
            if (!m.find()) return new String[]{"_id"};
            List<String> cols = new ArrayList<>();
            int depth = 0;
            StringBuilder cur = new StringBuilder();
            for (char ch : m.group(1).toCharArray()) {
                if (ch == '(') depth++;
                if (ch == ')') depth--;
                if (ch == ',' && depth == 0) {
                    cols.add(cur.toString());
                    cur.setLength(0);
                } else {
                    cur.append(ch);
                }
            }
            cols.add(cur.toString());
            List<String> names = new ArrayList<>();
            for (String col : cols) {
                String s = col.trim();
                Matcher as = Pattern.compile("(?is)\\bas\\s+([A-Za-z_]\\w*)$")
                        .matcher(s);
                if (as.find()) {
                    names.add(as.group(1));
                } else if (s.matches("[A-Za-z_]\\w*(\\.[A-Za-z_]\\w*)?")) {
                    int dot = s.lastIndexOf('.');
                    names.add(dot >= 0 ? s.substring(dot + 1) : s);
                }
            }
            if (names.isEmpty()) return new String[]{"_id"};
            return names.toArray(new String[0]);
        } catch (Exception ignored) {
            return new String[]{"_id"};
        }
    }

    @Override
    public Bundle call(String method, String arg, Bundle extras) {
        return new Bundle();   // empty, never null
    }

    @Override
    public ParcelFileDescriptor openFile(Uri uri, String mode)
            throws FileNotFoundException {
        Uri target = mapPath(uri.getPath() == null ? "" : uri.getPath());
        if (target == null) throw new FileNotFoundException(String.valueOf(uri));
        return getContext().getContentResolver().openFileDescriptor(target, mode);
    }

    private Uri mapPath(String path) {
        if (path.startsWith("/images/media")) {
            return Uri.parse("content://media/external/images/media"
                    + path.substring("/images/media".length()));
        }
        if (path.startsWith("/video/media")) {
            return Uri.parse("content://media/external/video/media"
                    + path.substring("/video/media".length()));
        }
        if (path.startsWith("/files")) {
            return Uri.parse("content://media/external/file"
                    + path.substring("/files".length()));
        }
        if (path.startsWith("/media")) {
            String rest = path.substring("/media".length());
            if (rest.startsWith("/raw_sql")) return null;
            return Uri.parse("content://media/external/file" + rest);
        }
        if (path.startsWith("/gallery/picker")) {
            return Uri.parse("content://media/external/file");
        }
        return null;
    }

    @Override public String getType(Uri uri) {
        return "vnd.android.cursor.dir/secmedia";
    }

    @Override
    public Uri insert(Uri uri, ContentValues values) {
        Uri target = mapPath(uri.getPath() == null ? "" : uri.getPath());
        if (target == null) return null;
        try {
            return getContext().getContentResolver().insert(target, values);
        } catch (Exception e) {
            Log.e(TAG, "insert failed", e);
            return null;
        }
    }

    @Override
    public int delete(Uri uri, String selection, String[] selectionArgs) {
        Uri target = mapPath(uri.getPath() == null ? "" : uri.getPath());
        if (target == null) return 0;
        try {
            return getContext().getContentResolver()
                    .delete(target, selection, selectionArgs);
        } catch (Exception e) {
            Log.e(TAG, "delete failed", e);
            return 0;
        }
    }

    @Override
    public int update(Uri uri, ContentValues values, String selection,
                      String[] selectionArgs) {
        Uri target = mapPath(uri.getPath() == null ? "" : uri.getPath());
        if (target == null) return 0;
        try {
            return getContext().getContentResolver()
                    .update(target, values, selection, selectionArgs);
        } catch (Exception e) {
            Log.e(TAG, "update failed", e);
            return 0;
        }
    }

    private static int yearOf(long ms) {
        java.util.Calendar cal = java.util.Calendar.getInstance();
        cal.setTimeInMillis(ms);
        return cal.get(java.util.Calendar.YEAR);
    }

    private static String join(List<String> xs) {
        StringBuilder sb = new StringBuilder();
        for (String x : xs) sb.append(x).append(",");
        sb.setLength(sb.length() - 1);
        return sb.toString();
    }
}
