.class public Lcom/mahdi/galleryport/SecMediaProvider;
.super Landroid/content/ContentProvider;
.source "SecMediaProvider.java"


# static fields
.field private static final ALBUM_SCHEMA:Ljava/lang/String; = "(_id INTEGER PRIMARY KEY, __bucketID INTEGER, __absPath TEXT, __Title TEXT, folder_id INTEGER, folder_name TEXT, default_cover_path TEXT, cover_path TEXT, cover_rect TEXT, album_order INTEGER DEFAULT 0, album_count INTEGER DEFAULT 0, __ishide INTEGER DEFAULT 0, __sefFileType INTEGER DEFAULT 0, __isDrm INTEGER DEFAULT 0, __dateModified INTEGER DEFAULT 0, __albumLevel INTEGER DEFAULT 0, __albumType INTEGER DEFAULT 0, __volumeName TEXT, album_sync_status INTEGER DEFAULT 0, essential_album_order INTEGER DEFAULT 0, __albumShowInfo INTEGER DEFAULT 0, __albumDeleted INTEGER DEFAULT 0, __coverSyncRecordId TEXT, __coverSyncData TEXT, __coverSyncDirty INTEGER DEFAULT 0, __restoreTimestamp INTEGER DEFAULT 0, __parentAlbumId INTEGER DEFAULT 0)"

.field private static final ALIAS:Ljava/util/regex/Pattern;

.field private static final AUX_TABLES:[Ljava/lang/String;

.field private static final COLS:[Ljava/lang/String;

.field private static final DUNDER_COLS:[Ljava/lang/String;

.field private static final NO_COL:Ljava/util/regex/Pattern;

.field private static final NO_TABLE:Ljava/util/regex/Pattern;

.field private static final SEC_COLS:[Ljava/lang/String;

.field private static final TABLES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "SecMediaProvider"

.field private static appCtx:Landroid/content/Context;

.field private static final thumbUriCache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private db:Landroid/database/sqlite/SQLiteDatabase;

.field private dbBuiltAt:J

.field private dbGeneration:J

.field private dbPermState:Ljava/lang/String;

.field private dbRows:I

.field private final notifyHandler:Landroid/os/Handler;

.field private final notifyRunnable:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .registers 25

    .line 72
    const/16 v0, 0x2f

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "_id"

    aput-object v2, v0, v1

    const/4 v2, 0x1

    const-string v3, "_data"

    aput-object v3, v0, v2

    const/4 v3, 0x2

    const-string v4, "_size"

    aput-object v4, v0, v3

    const/4 v4, 0x3

    const-string v5, "_display_name"

    aput-object v5, v0, v4

    const/4 v5, 0x4

    const-string v6, "title"

    aput-object v6, v0, v5

    const/4 v6, 0x5

    const-string v7, "mime_type"

    aput-object v7, v0, v6

    const/4 v7, 0x6

    const-string v8, "date_added"

    aput-object v8, v0, v7

    const/4 v8, 0x7

    const-string v9, "date_modified"

    aput-object v9, v0, v8

    const/16 v9, 0x8

    const-string v10, "date_taken"

    aput-object v10, v0, v9

    const/16 v10, 0x9

    const-string v11, "media_type"

    aput-object v11, v0, v10

    const/16 v11, 0xa

    const-string v12, "bucket_id"

    aput-object v12, v0, v11

    const/16 v12, 0xb

    const-string v13, "bucket_display_name"

    aput-object v13, v0, v12

    const/16 v13, 0xc

    const-string v14, "width"

    aput-object v14, v0, v13

    const/16 v14, 0xd

    const-string v15, "height"

    aput-object v15, v0, v14

    const/16 v15, 0xe

    const-string v16, "duration"

    aput-object v16, v0, v15

    const/16 v16, 0xf

    const-string v17, "orientation"

    aput-object v17, v0, v16

    const/16 v17, 0x10

    const-string v18, "is_pending"

    aput-object v18, v0, v17

    const/16 v18, 0x11

    const-string v19, "is_trashed"

    aput-object v19, v0, v18

    const/16 v19, 0x12

    const-string v20, "relative_path"

    aput-object v20, v0, v19

    const/16 v20, 0x13

    const-string v21, "volume_name"

    aput-object v21, v0, v20

    const/16 v21, 0x14

    const-string v22, "latitude"

    aput-object v22, v0, v21

    const/16 v22, 0x15

    const-string v23, "longitude"

    aput-object v23, v0, v22

    const-string v23, "artist"

    const/16 v24, 0x16

    aput-object v23, v0, v24

    const-string v23, "album"

    const/16 v24, 0x17

    aput-object v23, v0, v24

    const-string v23, "composer"

    const/16 v24, 0x18

    aput-object v23, v0, v24

    const-string v23, "genre"

    const/16 v24, 0x19

    aput-object v23, v0, v24

    const-string v23, "year"

    const/16 v24, 0x1a

    aput-object v23, v0, v24

    const-string v23, "track"

    const/16 v24, 0x1b

    aput-object v23, v0, v24

    const-string v23, "resolution"

    const/16 v24, 0x1c

    aput-object v23, v0, v24

    const-string v23, "description"

    const/16 v24, 0x1d

    aput-object v23, v0, v24

    const-string v23, "datetaken"

    const/16 v24, 0x1e

    aput-object v23, v0, v24

    const-string v23, "mini_thumb_magic"

    const/16 v24, 0x1f

    aput-object v23, v0, v24

    const-string v23, "parent"

    const/16 v24, 0x20

    aput-object v23, v0, v24

    const-string v23, "storage_id"

    const/16 v24, 0x21

    aput-object v23, v0, v24

    const-string v23, "primary_directory"

    const/16 v24, 0x22

    aput-object v23, v0, v24

    const-string v23, "secondary_directory"

    const/16 v24, 0x23

    aput-object v23, v0, v24

    const-string v23, "owner_package_name"

    const/16 v24, 0x24

    aput-object v23, v0, v24

    const-string v23, "is_favorite"

    const/16 v24, 0x25

    aput-object v23, v0, v24

    const-string v23, "is_drm"

    const/16 v24, 0x26

    aput-object v23, v0, v24

    const-string v23, "generation_added"

    const/16 v24, 0x27

    aput-object v23, v0, v24

    const-string v23, "generation_modified"

    const/16 v24, 0x28

    aput-object v23, v0, v24

    const-string v23, "xmp"

    const/16 v24, 0x29

    aput-object v23, v0, v24

    const-string v23, "document_id"

    const/16 v24, 0x2a

    aput-object v23, v0, v24

    const-string v23, "instance_id"

    const/16 v24, 0x2b

    aput-object v23, v0, v24

    const-string v23, "original_document_id"

    const/16 v24, 0x2c

    aput-object v23, v0, v24

    const-string v23, "transcode_status"

    const/16 v24, 0x2d

    aput-object v23, v0, v24

    const-string v23, "special_format"

    const/16 v24, 0x2e

    aput-object v23, v0, v24

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    .line 87
    const/16 v0, 0x26

    new-array v0, v0, [Ljava/lang/String;

    const-string v23, "media_id INTEGER DEFAULT 0"

    aput-object v23, v0, v1

    const-string v23, "group_type INTEGER DEFAULT 0"

    aput-object v23, v0, v2

    const-string v23, "group_id INTEGER DEFAULT 0"

    aput-object v23, v0, v3

    const-string v23, "burst_group_id INTEGER DEFAULT 0"

    aput-object v23, v0, v4

    const-string v23, "best_image INTEGER DEFAULT 0"

    aput-object v23, v0, v5

    const-string v23, "is_hide INTEGER DEFAULT 0"

    aput-object v23, v0, v6

    const-string v23, "is_cloud INTEGER DEFAULT 1"

    aput-object v23, v0, v7

    const-string v23, "cloud_original_size INTEGER DEFAULT 0"

    aput-object v23, v0, v8

    const-string v23, "cloud_thumb_path TEXT"

    aput-object v23, v0, v9

    const-string v23, "sec_media_id INTEGER DEFAULT 0"

    aput-object v23, v0, v10

    const-string v23, "sef_file_type INTEGER DEFAULT 0"

    aput-object v23, v0, v11

    const-string v23, "revitalized_type INTEGER DEFAULT 0"

    aput-object v23, v0, v12

    const-string v23, "revitalized_path TEXT"

    aput-object v23, v0, v13

    const-string v23, "recent_primary INTEGER DEFAULT 0"

    aput-object v23, v0, v14

    const-string v23, "ai_cache TEXT"

    aput-object v23, v0, v15

    const-string v23, "datetime INTEGER DEFAULT 0"

    aput-object v23, v0, v16

    const-string v23, "date_touched INTEGER DEFAULT 0"

    aput-object v23, v0, v17

    const-string v23, "localtime INTEGER DEFAULT 0"

    aput-object v23, v0, v18

    const-string v23, "thumb_path TEXT"

    aput-object v23, v0, v19

    const-string v23, "cover_path TEXT"

    aput-object v23, v0, v20

    const-string v23, "location TEXT"

    aput-object v23, v0, v21

    const-string v23, "people_id INTEGER DEFAULT 0"

    aput-object v23, v0, v22

    const-string v23, "face_id INTEGER DEFAULT 0"

    const/16 v24, 0x16

    aput-object v23, v0, v24

    const-string v23, "story_id INTEGER DEFAULT 0"

    const/16 v24, 0x17

    aput-object v23, v0, v24

    const-string v23, "highlight_id INTEGER DEFAULT 0"

    const/16 v24, 0x18

    aput-object v23, v0, v24

    const-string v23, "is_screenshot INTEGER DEFAULT 0"

    const/16 v24, 0x19

    aput-object v23, v0, v24

    const-string v23, "is_recording INTEGER DEFAULT 0"

    const/16 v24, 0x1a

    aput-object v23, v0, v24

    const-string v23, "motion_photo INTEGER DEFAULT 0"

    const/16 v24, 0x1b

    aput-object v23, v0, v24

    const-string v23, "hdr INTEGER DEFAULT 0"

    const/16 v24, 0x1c

    aput-object v23, v0, v24

    const-string v23, "favorite INTEGER DEFAULT 0"

    const/16 v24, 0x1d

    aput-object v23, v0, v24

    const-string v23, "trash_time INTEGER DEFAULT 0"

    const/16 v24, 0x1e

    aput-object v23, v0, v24

    const-string v23, "deleted_time INTEGER DEFAULT 0"

    const/16 v24, 0x1f

    aput-object v23, v0, v24

    const-string v23, "sync_status INTEGER DEFAULT 0"

    const/16 v24, 0x20

    aput-object v23, v0, v24

    const-string v23, "cloud_id TEXT"

    const/16 v24, 0x21

    aput-object v23, v0, v24

    const-string v23, "hash TEXT"

    const/16 v24, 0x22

    aput-object v23, v0, v24

    const-string v23, "user_tag TEXT"

    const/16 v24, 0x23

    aput-object v23, v0, v24

    const-string v23, "_data_draft TEXT"

    const/16 v24, 0x24

    aput-object v23, v0, v24

    const-string v23, "essential_group INTEGER DEFAULT 0"

    const/16 v24, 0x25

    aput-object v23, v0, v24

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->SEC_COLS:[Ljava/lang/String;

    .line 109
    const/16 v0, 0x42

    new-array v0, v0, [Ljava/lang/String;

    const-string v23, "__id INTEGER DEFAULT 0"

    aput-object v23, v0, v1

    const-string v23, "__absID INTEGER DEFAULT 0"

    aput-object v23, v0, v2

    const-string v23, "__year INTEGER DEFAULT 0"

    aput-object v23, v0, v3

    const-string v23, "__dateTaken INTEGER DEFAULT 0"

    aput-object v23, v0, v4

    const-string v23, "__dateModified INTEGER DEFAULT 0"

    aput-object v23, v0, v5

    const-string v23, "__dateAdded INTEGER DEFAULT 0"

    aput-object v23, v0, v6

    const-string v23, "__Title TEXT"

    aput-object v23, v0, v7

    const-string v23, "__absPath TEXT"

    aput-object v23, v0, v8

    const-string v23, "__volumeName TEXT"

    aput-object v23, v0, v9

    const-string v23, "__bucketID INTEGER DEFAULT 0"

    aput-object v23, v0, v10

    const-string v23, "__Type INTEGER DEFAULT 0"

    aput-object v23, v0, v11

    const-string v23, "__deleteType INTEGER DEFAULT 0"

    aput-object v23, v0, v12

    const-string v23, "__deleteTime INTEGER DEFAULT 0"

    aput-object v23, v0, v13

    const-string v23, "__width INTEGER DEFAULT 0"

    aput-object v23, v0, v14

    const-string v23, "__height INTEGER DEFAULT 0"

    aput-object v23, v0, v15

    const-string v23, "__orientation INTEGER DEFAULT 0"

    aput-object v23, v0, v16

    const-string v23, "__mediaType INTEGER DEFAULT 0"

    aput-object v23, v0, v17

    const-string v23, "__storageType INTEGER DEFAULT 1"

    aput-object v23, v0, v18

    const-string v23, "__ishide INTEGER DEFAULT 0"

    aput-object v23, v0, v19

    const-string v23, "__sefFileType INTEGER DEFAULT 0"

    aput-object v23, v0, v20

    const-string v23, "__sefFileSubType INTEGER DEFAULT 0"

    aput-object v23, v0, v21

    const-string v23, "__isDrm INTEGER DEFAULT 0"

    aput-object v23, v0, v22

    const-string v23, "__analyze_info TEXT"

    const/16 v24, 0x16

    aput-object v23, v0, v24

    const-string v23, "__media_cache TEXT"

    const/16 v24, 0x17

    aput-object v23, v0, v24

    const-string v23, "__albumType INTEGER DEFAULT 0"

    const/16 v24, 0x18

    aput-object v23, v0, v24

    const-string v23, "__albumID INTEGER DEFAULT 0"

    const/16 v24, 0x19

    aput-object v23, v0, v24

    const-string v23, "__albumName TEXT"

    const/16 v24, 0x1a

    aput-object v23, v0, v24

    const-string v23, "__albumLevel INTEGER DEFAULT 0"

    const/16 v24, 0x1b

    aput-object v23, v0, v24

    const-string v23, "__albumDeleted INTEGER DEFAULT 0"

    const/16 v24, 0x1c

    aput-object v23, v0, v24

    const-string v23, "__albumShowInfo INTEGER DEFAULT 0"

    const/16 v24, 0x1d

    aput-object v23, v0, v24

    const-string v23, "__parentAlbumId INTEGER DEFAULT 0"

    const/16 v24, 0x1e

    aput-object v23, v0, v24

    const-string v23, "__ownerPackage TEXT"

    const/16 v24, 0x1f

    aput-object v23, v0, v24

    const-string v23, "__relativePath TEXT"

    const/16 v24, 0x20

    aput-object v23, v0, v24

    const-string v23, "__isFavourite INTEGER DEFAULT 0"

    const/16 v24, 0x21

    aput-object v23, v0, v24

    const-string v23, "__isHdr10Video INTEGER DEFAULT 0"

    const/16 v24, 0x22

    aput-object v23, v0, v24

    const-string v23, "__motionPhotoViewMode INTEGER DEFAULT 0"

    const/16 v24, 0x23

    aput-object v23, v0, v24

    const-string v23, "__fileDuration INTEGER DEFAULT 0"

    const/16 v24, 0x24

    aput-object v23, v0, v24

    const-string v23, "__latitude REAL"

    const/16 v24, 0x25

    aput-object v23, v0, v24

    const-string v23, "__longitude REAL"

    const/16 v24, 0x26

    aput-object v23, v0, v24

    const-string v23, "__Address TEXT"

    const/16 v24, 0x27

    aput-object v23, v0, v24

    const-string v23, "__countryCode TEXT"

    const/16 v24, 0x28

    aput-object v23, v0, v24

    const-string v23, "__size INTEGER DEFAULT 0"

    const/16 v24, 0x29

    aput-object v23, v0, v24

    const-string v23, "__mimeType TEXT"

    const/16 v24, 0x2a

    aput-object v23, v0, v24

    const-string v23, "__hash TEXT"

    const/16 v24, 0x2b

    aput-object v23, v0, v24

    const-string v23, "__secMediaId INTEGER DEFAULT 0"

    const/16 v24, 0x2c

    aput-object v23, v0, v24

    const-string v23, "__volumeValid INTEGER DEFAULT 1"

    const/16 v24, 0x2d

    aput-object v23, v0, v24

    const-string v23, "__fileMediaId INTEGER DEFAULT 0"

    const/16 v24, 0x2e

    aput-object v23, v0, v24

    const-string v23, "__mediaId INTEGER DEFAULT 0"

    const/16 v24, 0x2f

    aput-object v23, v0, v24

    const-string v23, "__originPath TEXT"

    const/16 v24, 0x30

    aput-object v23, v0, v24

    const-string v23, "__originTitle TEXT"

    const/16 v24, 0x31

    aput-object v23, v0, v24

    const-string v23, "__filterData TEXT"

    const/16 v24, 0x32

    aput-object v23, v0, v24

    const-string v23, "__dynamicViewInfo TEXT"

    const/16 v24, 0x33

    aput-object v23, v0, v24

    const-string v23, "__bestImage INTEGER DEFAULT 0"

    const/16 v24, 0x34

    aput-object v23, v0, v24

    const-string v23, "__burstGroupID INTEGER DEFAULT 0"

    const/16 v24, 0x35

    aput-object v23, v0, v24

    const-string v23, "__GroupMediaID INTEGER DEFAULT 0"

    const/16 v24, 0x36

    aput-object v23, v0, v24

    const-string v23, "__GroupMediaBest INTEGER DEFAULT 0"

    const/16 v24, 0x37

    aput-object v23, v0, v24

    const-string v23, "__cloudServerId TEXT"

    const/16 v24, 0x38

    aput-object v23, v0, v24

    const-string v23, "__cloudTP TEXT"

    const/16 v24, 0x39

    aput-object v23, v0, v24

    const-string v23, "__cloudOriginalSize INTEGER DEFAULT 0"

    const/16 v24, 0x3a

    aput-object v23, v0, v24

    const-string v23, "__cloudId TEXT"

    const/16 v24, 0x3b

    aput-object v23, v0, v24

    const-string v23, "__cloudCachedPath TEXT"

    const/16 v24, 0x3c

    aput-object v23, v0, v24

    const-string v23, "__cloudBackupState INTEGER DEFAULT 0"

    const/16 v24, 0x3d

    aput-object v23, v0, v24

    const-string v23, "__cloudRevision INTEGER DEFAULT 0"

    const/16 v24, 0x3e

    aput-object v23, v0, v24

    const-string v23, "__cloudServerPath TEXT"

    const/16 v24, 0x3f

    aput-object v23, v0, v24

    const-string v23, "__cloudOriginalBinaryHash TEXT"

    const/16 v24, 0x40

    aput-object v23, v0, v24

    const-string v23, "__cloudOriginalBinarySize INTEGER DEFAULT 0"

    const/16 v24, 0x41

    aput-object v23, v0, v24

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->DUNDER_COLS:[Ljava/lang/String;

    .line 161
    const/16 v0, 0x1b

    new-array v0, v0, [Ljava/lang/String;

    const-string v23, "CREATE TABLE group_contents (sec_media_id INTEGER DEFAULT 0, group_type INTEGER DEFAULT 0, group_id INTEGER DEFAULT 0, best_image INTEGER DEFAULT 0, bucket_id INTEGER DEFAULT 0)"

    aput-object v23, v0, v1

    const-string v23, "CREATE TABLE cloud (sec_media_id INTEGER DEFAULT 0, _id INTEGER DEFAULT 0, cloud_id TEXT)"

    aput-object v23, v0, v2

    const-string v23, "CREATE TABLE highlight (sec_media_id INTEGER DEFAULT 0, _id INTEGER DEFAULT 0)"

    aput-object v23, v0, v3

    const-string v23, "CREATE TABLE story_map (sec_media_id INTEGER DEFAULT 0, story_id INTEGER DEFAULT 0, fk_file_id INTEGER DEFAULT 0, fk_story_id INTEGER DEFAULT 0)"

    aput-object v23, v0, v4

    const-string v23, "CREATE TABLE story (_id INTEGER PRIMARY KEY, story_id INTEGER DEFAULT 0, title TEXT, cover_path TEXT)"

    aput-object v23, v0, v5

    const-string v23, "CREATE TABLE hide_album (bucket_id INTEGER DEFAULT 0, is_hide INTEGER DEFAULT 0)"

    aput-object v23, v0, v6

    const-string v23, "CREATE TABLE hide_rule (sec_media_id INTEGER DEFAULT 0, is_hide INTEGER DEFAULT 0, group_id INTEGER DEFAULT 0)"

    aput-object v23, v0, v7

    const-string v23, "CREATE TABLE location (sec_media_id INTEGER DEFAULT 0, addr TEXT, latitude REAL, longitude REAL)"

    aput-object v23, v0, v8

    const-string v23, "CREATE TABLE location_view (sec_media_id INTEGER DEFAULT 0, addr TEXT, latitude REAL, longitude REAL)"

    aput-object v23, v0, v9

    const-string v23, "CREATE TABLE analyze_info (sec_media_id INTEGER DEFAULT 0, info TEXT)"

    aput-object v23, v0, v10

    const-string v23, "CREATE TABLE album (_id INTEGER PRIMARY KEY, __bucketID INTEGER, __absPath TEXT, __Title TEXT, folder_id INTEGER, folder_name TEXT, default_cover_path TEXT, cover_path TEXT, cover_rect TEXT, album_order INTEGER DEFAULT 0, album_count INTEGER DEFAULT 0, __ishide INTEGER DEFAULT 0, __sefFileType INTEGER DEFAULT 0, __isDrm INTEGER DEFAULT 0, __dateModified INTEGER DEFAULT 0, __albumLevel INTEGER DEFAULT 0, __albumType INTEGER DEFAULT 0, __volumeName TEXT, album_sync_status INTEGER DEFAULT 0, essential_album_order INTEGER DEFAULT 0, __albumShowInfo INTEGER DEFAULT 0, __albumDeleted INTEGER DEFAULT 0, __coverSyncRecordId TEXT, __coverSyncData TEXT, __coverSyncDirty INTEGER DEFAULT 0, __restoreTimestamp INTEGER DEFAULT 0, __parentAlbumId INTEGER DEFAULT 0)"

    aput-object v23, v0, v11

    const-string v23, "CREATE TABLE mxalbum (_id INTEGER PRIMARY KEY, __bucketID INTEGER, __absPath TEXT, __Title TEXT, folder_id INTEGER, folder_name TEXT, default_cover_path TEXT, cover_path TEXT, cover_rect TEXT, album_order INTEGER DEFAULT 0, album_count INTEGER DEFAULT 0, __ishide INTEGER DEFAULT 0, __sefFileType INTEGER DEFAULT 0, __isDrm INTEGER DEFAULT 0, __dateModified INTEGER DEFAULT 0, __albumLevel INTEGER DEFAULT 0, __albumType INTEGER DEFAULT 0, __volumeName TEXT, album_sync_status INTEGER DEFAULT 0, essential_album_order INTEGER DEFAULT 0, __albumShowInfo INTEGER DEFAULT 0, __albumDeleted INTEGER DEFAULT 0, __coverSyncRecordId TEXT, __coverSyncData TEXT, __coverSyncDirty INTEGER DEFAULT 0, __restoreTimestamp INTEGER DEFAULT 0, __parentAlbumId INTEGER DEFAULT 0)"

    aput-object v23, v0, v12

    const-string v23, "CREATE TABLE people (sec_media_id INTEGER DEFAULT 0, people_id INTEGER DEFAULT 0, name TEXT, group_id INTEGER DEFAULT 0)"

    aput-object v23, v0, v13

    const-string v23, "CREATE TABLE persons (sec_media_id INTEGER DEFAULT 0, people_id INTEGER DEFAULT 0, name TEXT, group_id INTEGER DEFAULT 0)"

    aput-object v23, v0, v14

    const-string v23, "CREATE TABLE faces (_id INTEGER PRIMARY KEY, sec_media_id INTEGER DEFAULT 0, group_id INTEGER DEFAULT 0, data TEXT, bucket_id INTEGER DEFAULT 0)"

    aput-object v23, v0, v15

    const-string v23, "CREATE TABLE faces_group (group_id INTEGER DEFAULT 0, name TEXT)"

    aput-object v23, v0, v16

    const-string v23, "CREATE TABLE scene (sec_media_id INTEGER DEFAULT 0, scene_id INTEGER DEFAULT 0, scene_name TEXT)"

    aput-object v23, v0, v17

    const-string v23, "CREATE TABLE scene_map (sec_media_id INTEGER DEFAULT 0, scene_id INTEGER DEFAULT 0)"

    aput-object v23, v0, v18

    const-string v23, "CREATE TABLE scene_tag (sec_media_id INTEGER DEFAULT 0, scene_id INTEGER DEFAULT 0, tag_id INTEGER DEFAULT 0)"

    aput-object v23, v0, v19

    const-string v23, "CREATE TABLE cluster_rect (sec_media_id INTEGER DEFAULT 0, group_id INTEGER DEFAULT 0)"

    aput-object v23, v0, v20

    const-string v23, "CREATE TABLE usertag (sec_media_id INTEGER DEFAULT 0, tag TEXT)"

    aput-object v23, v0, v21

    const-string v23, "CREATE TABLE relationship (sec_media_id INTEGER DEFAULT 0, people_id INTEGER DEFAULT 0, relationship INTEGER DEFAULT 0)"

    aput-object v23, v0, v22

    const-string v23, "CREATE TABLE trash (_id INTEGER DEFAULT 0, __width INTEGER DEFAULT 0, __height INTEGER DEFAULT 0)"

    const/16 v24, 0x16

    aput-object v23, v0, v24

    const-string v23, "CREATE TABLE log (_id INTEGER PRIMARY KEY, __category INTEGER DEFAULT 0, __timestamp TEXT, hash TEXT, volume TEXT, __log TEXT)"

    const/16 v24, 0x17

    aput-object v23, v0, v24

    const-string v23, "CREATE INDEX datetime_id_idx ON files (datetime, _id)"

    const/16 v24, 0x18

    aput-object v23, v0, v24

    const-string v23, "CREATE INDEX bucket_id_idx ON files (bucket_id)"

    const/16 v24, 0x19

    aput-object v23, v0, v24

    const-string v23, "CREATE INDEX media_type_idx ON files (media_type)"

    const/16 v24, 0x1a

    aput-object v23, v0, v24

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->AUX_TABLES:[Ljava/lang/String;

    .line 214
    const/16 v0, 0x19

    new-array v0, v0, [Ljava/lang/String;

    const-string v23, "files"

    aput-object v23, v0, v1

    const-string v1, "group_contents"

    aput-object v1, v0, v2

    const-string v1, "cloud"

    aput-object v1, v0, v3

    const-string v1, "highlight"

    aput-object v1, v0, v4

    const-string v1, "story_map"

    aput-object v1, v0, v5

    const-string v1, "story"

    aput-object v1, v0, v6

    const-string v1, "hide_album"

    aput-object v1, v0, v7

    const-string v1, "hide_rule"

    aput-object v1, v0, v8

    const-string v1, "location"

    aput-object v1, v0, v9

    const-string v1, "location_view"

    aput-object v1, v0, v10

    const-string v1, "analyze_info"

    aput-object v1, v0, v11

    const-string v1, "album"

    aput-object v1, v0, v12

    const-string v1, "mxalbum"

    aput-object v1, v0, v13

    const-string v1, "people"

    aput-object v1, v0, v14

    const-string v1, "persons"

    aput-object v1, v0, v15

    const-string v1, "faces"

    aput-object v1, v0, v16

    const-string v1, "faces_group"

    aput-object v1, v0, v17

    const-string v1, "scene"

    aput-object v1, v0, v18

    const-string v1, "scene_map"

    aput-object v1, v0, v19

    const-string v1, "scene_tag"

    aput-object v1, v0, v20

    const-string v1, "cluster_rect"

    aput-object v1, v0, v21

    const-string v1, "usertag"

    aput-object v1, v0, v22

    const-string v1, "relationship"

    const/16 v2, 0x16

    aput-object v1, v0, v2

    const-string v1, "trash"

    const/16 v2, 0x17

    aput-object v1, v0, v2

    const-string v1, "log"

    const/16 v2, 0x18

    aput-object v1, v0, v2

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->TABLES:[Ljava/lang/String;

    .line 236
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->thumbUriCache:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1022
    nop

    .line 1023
    const-string v0, "no such column: ([A-Za-z0-9_$.]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->NO_COL:Ljava/util/regex/Pattern;

    .line 1024
    nop

    .line 1025
    const-string v0, "no such table: ([A-Za-z0-9_$]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->NO_TABLE:Ljava/util/regex/Pattern;

    .line 1026
    const-string v0, "(?i)\\b(?:from|join)\\s+([A-Za-z_]\\w*)(?:\\s+(?:as\\s+)?([A-Za-z_]\\w*))?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->ALIAS:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 63
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 66
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    .line 67
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbGeneration:J

    .line 68
    const/4 v0, 0x0

    iput v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    .line 69
    const-string v0, ""

    iput-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbPermState:Ljava/lang/String;

    .line 569
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->notifyHandler:Landroid/os/Handler;

    .line 570
    new-instance v0, Lcom/mahdi/galleryport/SecMediaProvider$1;

    invoke-direct {v0, p0}, Lcom/mahdi/galleryport/SecMediaProvider$1;-><init>(Lcom/mahdi/galleryport/SecMediaProvider;)V

    iput-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->notifyRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/mahdi/galleryport/SecMediaProvider;)V
    .registers 1

    .line 63
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->notifySecMedia()V

    return-void
.end method

.method static synthetic access$102(Lcom/mahdi/galleryport/SecMediaProvider;J)J
    .registers 3

    .line 63
    iput-wide p1, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    return-wide p1
.end method

.method static synthetic access$202(Lcom/mahdi/galleryport/SecMediaProvider;J)J
    .registers 3

    .line 63
    iput-wide p1, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbGeneration:J

    return-wide p1
.end method

.method static synthetic access$300(Lcom/mahdi/galleryport/SecMediaProvider;)Ljava/lang/Runnable;
    .registers 1

    .line 63
    iget-object p0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->notifyRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$400(Lcom/mahdi/galleryport/SecMediaProvider;)Landroid/os/Handler;
    .registers 1

    .line 63
    iget-object p0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->notifyHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private static bindStr(Landroid/database/sqlite/SQLiteStatement;ILjava/lang/String;)V
    .registers 3

    .line 861
    if-nez p2, :cond_6

    invoke-virtual {p0, p1}, Landroid/database/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_9

    :cond_6
    invoke-virtual {p0, p1, p2}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 862
    :goto_9
    return-void
.end method

.method private static callBool(Ljava/lang/Object;Ljava/lang/String;)Z
    .registers 5

    .line 518
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 520
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v1, v0, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 521
    instance-of p1, p0, Ljava/lang/Boolean;

    if-eqz p1, :cond_21

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_1e
    .catchall {:try_start_4 .. :try_end_1e} :catchall_22

    if-eqz p0, :cond_21

    const/4 v0, 0x1

    :cond_21
    return v0

    .line 522
    :catchall_22
    move-exception p0

    return v0
.end method

.method private static callLong(Ljava/lang/Object;Ljava/lang/String;)J
    .registers 7

    .line 510
    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    return-wide v0

    .line 512
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v2, p1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 513
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_20

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_21

    :cond_20
    return-wide v0

    .line 514
    :catchall_21
    move-exception p0

    return-wide v0
.end method

.method private static callString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 526
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 528
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 529
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_1c

    check-cast p0, Ljava/lang/String;
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_1d

    move-object v0, p0

    :cond_1c
    return-object v0

    .line 530
    :catchall_1d
    move-exception p0

    return-object v0
.end method

.method public static checkPerm(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5

    .line 534
    const-string v0, "android.permission.ACCESS_MEDIA_LOCATION"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 535
    return v1

    .line 537
    :cond_a
    invoke-virtual {p0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    .line 538
    if-nez v0, :cond_11

    return v0

    .line 539
    :cond_11
    const-string v2, "android.permission.READ_MEDIA_IMAGES"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_21

    .line 540
    const-string v2, "android.permission.READ_MEDIA_VIDEO"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_30

    :cond_21
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt p1, v2, :cond_30

    .line 542
    const-string p1, "android.permission.READ_MEDIA_VISUAL_USER_SELECTED"

    invoke-virtual {p0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_30

    .line 545
    return v1

    .line 547
    :cond_30
    return v0
.end method

.method private static createFilesSql()Ljava/lang/String;
    .registers 12

    .line 623
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 624
    sget-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a
    if-ge v4, v2, :cond_2b

    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " TEXT"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v6, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 625
    :cond_2b
    const/4 v1, 0x2

    new-array v2, v1, [[Ljava/lang/String;

    sget-object v4, Lcom/mahdi/galleryport/SecMediaProvider;->SEC_COLS:[Ljava/lang/String;

    aput-object v4, v2, v3

    sget-object v4, Lcom/mahdi/galleryport/SecMediaProvider;->DUNDER_COLS:[Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v4, v2, v5

    const/4 v4, 0x0

    :goto_38
    if-ge v4, v1, :cond_72

    aget-object v6, v2, v4

    .line 626
    array-length v7, v6

    const/4 v8, 0x0

    :goto_3e
    if-ge v8, v7, :cond_6f

    aget-object v9, v6, v8

    .line 627
    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    aget-object v10, v10, v3

    .line 628
    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11, v9}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_6c

    .line 629
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "duplicate column dropped: "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "SecMediaProvider"

    invoke-static {v10, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    :cond_6c
    add-int/lit8 v8, v8, 0x1

    goto :goto_3e

    .line 625
    :cond_6f
    add-int/lit8 v4, v4, 0x1

    goto :goto_38

    .line 633
    :cond_72
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CREATE TABLE files ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 634
    nop

    .line 635
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_82
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 636
    if-nez v5, :cond_95

    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 637
    :cond_95
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 638
    nop

    .line 639
    const/4 v5, 0x0

    goto :goto_82

    .line 640
    :cond_9b
    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static decodeStream(Landroid/content/Context;Landroid/net/Uri;Landroid/graphics/BitmapFactory$Options;I)Landroid/graphics/Bitmap;
    .registers 10

    .line 368
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 369
    const/4 v2, 0x1

    if-eqz p2, :cond_15

    .line 370
    iget v3, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 371
    iget-object v3, p2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    iput-object v3, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 373
    :cond_15
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    if-gt v3, v2, :cond_49

    .line 374
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 376
    iput-boolean v2, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 377
    nop

    .line 378
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_73

    .line 379
    if-nez v4, :cond_2c

    return-object v0

    .line 381
    :cond_2c
    :try_start_2c
    invoke-static {v4, v0, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_44

    .line 382
    :try_start_2f
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 383
    nop

    .line 384
    :goto_33
    iget v4, v3, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    mul-int/lit8 v5, v2, 0x2

    div-int/2addr v4, v5

    if-lt v4, p3, :cond_41

    iget v4, v3, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v4, v5

    if-lt v4, p3, :cond_41

    .line 385
    move v2, v5

    goto :goto_33

    .line 386
    :cond_41
    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_49

    .line 382
    :catchall_44
    move-exception p0

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    throw p0

    .line 388
    :cond_49
    :goto_49
    nop

    .line 389
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_52
    .catchall {:try_start_2f .. :try_end_52} :catchall_73

    .line 390
    if-nez p0, :cond_55

    return-object v0

    .line 392
    :cond_55
    :try_start_55
    invoke-static {p0, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 393
    if-eqz p2, :cond_69

    if-eqz p1, :cond_69

    .line 394
    iget p3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iput p3, p2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 395
    iget p3, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iput p3, p2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 396
    iget-object p3, v1, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    iput-object p3, p2, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;
    :try_end_69
    .catchall {:try_start_55 .. :try_end_69} :catchall_6e

    .line 398
    :cond_69
    nop

    .line 399
    :try_start_6a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 398
    return-object p1

    .line 399
    :catchall_6e
    move-exception p1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    throw p1
    :try_end_73
    .catchall {:try_start_6a .. :try_end_73} :catchall_73

    .line 400
    :catchall_73
    move-exception p0

    .line 401
    return-object v0
.end method

.method public static decodeThumb(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    .registers 4

    .line 333
    const/4 v0, 0x0

    const/16 v1, 0x200

    invoke-static {v0, p0, p1, v1}, Lcom/mahdi/galleryport/SecMediaProvider;->decodeThumbById(Ljava/lang/Object;Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static decodeThumbById(Ljava/lang/Object;Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;I)Landroid/graphics/Bitmap;
    .registers 26

    .line 272
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    sget-object v2, Lcom/mahdi/galleryport/SecMediaProvider;->appCtx:Landroid/content/Context;

    .line 273
    const/4 v3, 0x0

    if-nez v2, :cond_a

    return-object v3

    .line 274
    :cond_a
    const-string v4, "getFileId"

    invoke-static {v0, v4}, Lcom/mahdi/galleryport/SecMediaProvider;->callLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v4

    .line 275
    const-string v6, "getMediaId"

    invoke-static {v0, v6}, Lcom/mahdi/galleryport/SecMediaProvider;->callLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v6

    .line 276
    const-string v8, "isVideo"

    invoke-static {v0, v8}, Lcom/mahdi/galleryport/SecMediaProvider;->callBool(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v8

    .line 277
    const-string v9, "getMimeType"

    invoke-static {v0, v9}, Lcom/mahdi/galleryport/SecMediaProvider;->callString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 278
    const/4 v10, 0x1

    if-eqz v9, :cond_2e

    const-string v11, "video/"

    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2e

    const/4 v8, 0x1

    .line 279
    :cond_2e
    if-nez p1, :cond_37

    const-string v11, "getPath"

    invoke-static {v0, v11}, Lcom/mahdi/galleryport/SecMediaProvider;->callString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_39

    :cond_37
    move-object/from16 v0, p1

    .line 280
    :goto_39
    if-lez p3, :cond_3e

    move/from16 v11, p3

    goto :goto_40

    :cond_3e
    const/16 v11, 0x200

    .line 281
    :goto_40
    const/16 v12, 0x400

    if-eqz v1, :cond_4a

    iget v13, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    if-le v13, v10, :cond_4a

    const/16 v11, 0x400

    .line 282
    :cond_4a
    const/16 v13, 0x100

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    invoke-static {v13, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 284
    const-string v12, "SecMediaProvider"

    const/4 v13, 0x0

    cmp-long v14, v4, v6

    if-nez v14, :cond_60

    .line 285
    :try_start_5b
    new-array v10, v10, [J

    aput-wide v4, v10, v13

    goto :goto_68

    :cond_60
    const/4 v14, 0x2

    new-array v14, v14, [J

    aput-wide v4, v14, v13

    aput-wide v6, v14, v10

    move-object v10, v14

    .line 286
    :goto_68
    array-length v14, v10
    :try_end_69
    .catchall {:try_start_5b .. :try_end_69} :catchall_1be

    const/4 v15, 0x0

    :goto_6a
    const-string v13, "x"

    const-string v3, " "

    if-ge v15, v14, :cond_e8

    move-wide/from16 v16, v6

    :try_start_72
    aget-wide v6, v10, v15

    .line 287
    const-wide/16 v18, 0x0

    cmp-long v20, v6, v18

    if-gtz v20, :cond_81

    move-object/from16 v20, v9

    move-object/from16 v18, v10

    move/from16 v19, v14

    goto :goto_db

    .line 288
    :cond_81
    move-object/from16 v18, v10

    invoke-static {v6, v7, v8}, Lcom/mahdi/galleryport/SecMediaProvider;->idUris(JZ)[Landroid/net/Uri;

    move-result-object v10

    move/from16 v19, v14

    array-length v14, v10

    move-object/from16 v20, v9

    const/4 v9, 0x0

    :goto_8d
    if-ge v9, v14, :cond_db

    move/from16 p1, v14

    aget-object v14, v10, v9

    .line 289
    invoke-static {v2, v14, v11}, Lcom/mahdi/galleryport/SecMediaProvider;->loadThumb(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;

    move-result-object v21

    .line 290
    if-eqz v21, :cond_d6

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "thumbById ok id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 292
    invoke-virtual {v14}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 293
    invoke-virtual/range {v21 .. v21}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual/range {v21 .. v21}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 291
    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    return-object v21

    .line 288
    :cond_d6
    add-int/lit8 v9, v9, 0x1

    move/from16 v14, p1

    goto :goto_8d

    .line 286
    :cond_db
    :goto_db
    add-int/lit8 v15, v15, 0x1

    move-wide/from16 v6, v16

    move-object/from16 v10, v18

    move/from16 v14, v19

    move-object/from16 v9, v20

    const/4 v3, 0x0

    const/4 v13, 0x0

    goto :goto_6a

    .line 298
    :cond_e8
    move-wide/from16 v16, v6

    move-object/from16 v20, v9

    invoke-static {v2, v0, v8}, Lcom/mahdi/galleryport/SecMediaProvider;->resolveByPath(Landroid/content/Context;Ljava/lang/String;Z)Landroid/net/Uri;

    move-result-object v6

    .line 299
    if-eqz v6, :cond_15e

    .line 300
    invoke-static {v2, v6, v11}, Lcom/mahdi/galleryport/SecMediaProvider;->loadThumb(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 301
    if-eqz v7, :cond_127

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "thumbById ok byPath uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 303
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 302
    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    return-object v7

    .line 306
    :cond_127
    if-nez v8, :cond_15e

    .line 307
    invoke-static {v2, v6, v1, v11}, Lcom/mahdi/galleryport/SecMediaProvider;->decodeStream(Landroid/content/Context;Landroid/net/Uri;Landroid/graphics/BitmapFactory$Options;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 308
    if-eqz v2, :cond_15e

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "thumbById ok byStream uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 310
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 309
    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    return-object v2

    .line 315
    :cond_15e
    if-eqz v0, :cond_172

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_172

    .line 316
    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 317
    if-eqz v1, :cond_172

    return-object v1

    .line 319
    :cond_172
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "thumbById fail fileId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mediaId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v16

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " video="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mime="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pathHash="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 321
    if-nez v0, :cond_1ad

    const/4 v13, 0x0

    goto :goto_1b1

    :cond_1ad
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v13

    :goto_1b1
    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 319
    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1bc
    .catchall {:try_start_72 .. :try_end_1bc} :catchall_1be

    .line 322
    const/4 v1, 0x0

    return-object v1

    .line 323
    :catchall_1be
    move-exception v0

    .line 325
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "thumbById error fileId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 326
    const/4 v1, 0x0

    return-object v1
.end method

.method private fillComputed(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 4

    .line 883
    :try_start_0
    const-string v0, "UPDATE files SET datetime=COALESCE(NULLIF(CAST(datetime AS INTEGER),0),CAST(date_modified AS INTEGER)*1000,CAST(date_added AS INTEGER)*1000), __dateTaken=datetime, __deleteType=0, __storageType=1, is_cloud=1, __relativePath=relative_path, __dateAdded=COALESCE(CAST(date_added AS INTEGER),0), __size=COALESCE(CAST(_size AS INTEGER),0), __mimeType=mime_type, __latitude=CAST(latitude AS REAL), __longitude=CAST(longitude AS REAL), __isFavourite=COALESCE(CAST(is_favorite AS INTEGER),0), __ownerPackage=owner_package_name, __originPath=_data, __originTitle=_display_name, thumb_path=COALESCE(thumb_path,_data), cover_path=COALESCE(cover_path,_data), __albumID=COALESCE(CAST(bucket_id AS INTEGER),0), __albumName=bucket_display_name, __fileDuration=COALESCE(CAST(duration AS INTEGER),0), __secMediaId=COALESCE(CAST(_id AS INTEGER),0)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 898
    const-string v0, "UPDATE files SET __year=CAST(strftime(\'%Y\', datetime/1000, \'unixepoch\', \'localtime\') AS INTEGER) WHERE (__year IS NULL OR __year=0) AND datetime>0"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    .line 899
    goto :goto_13

    :catch_b
    move-exception p1

    const-string v0, "SecMediaProvider"

    const-string v1, "fill __ cols failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 900
    :goto_13
    return-void
.end method

.method private heal(Ljava/lang/String;Ljava/util/Map;)Z
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 1070
    const-string v0, " "

    const-string v1, " ADD COLUMN "

    const-string v2, "ALTER TABLE "

    const-string v3, "no such index: ([A-Za-z0-9_$]+)"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 1071
    invoke-virtual {v3, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 1072
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    const-string v5, "[A-Za-z_]\\w*"

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_48

    .line 1073
    invoke-virtual {v3, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 1074
    invoke-virtual {p1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_25

    return v6

    .line 1076
    :cond_25
    :try_start_25
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CREATE INDEX IF NOT EXISTS "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ON files (datetime, _id)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_45} :catch_46

    .line 1078
    return v7

    .line 1079
    :catch_46
    move-exception p1

    return v6

    .line 1081
    :cond_48
    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->NO_COL:Ljava/util/regex/Pattern;

    invoke-virtual {v3, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 1082
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_f2

    .line 1083
    invoke-virtual {v3, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 1084
    nop

    .line 1085
    const/16 v3, 0x2e

    invoke-virtual {p1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 1086
    const-string v4, "files"

    if-ltz v3, :cond_7d

    .line 1087
    invoke-virtual {p1, v6, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 1088
    add-int/2addr v3, v7

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 1089
    invoke-interface {p2, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7d

    invoke-interface {p2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    .line 1091
    :cond_7d
    invoke-virtual {p1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_84

    return v6

    .line 1092
    :cond_84
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->numericName(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_8d

    const-string p2, "INTEGER DEFAULT 0"

    goto :goto_8f

    :cond_8d
    const-string p2, "TEXT"

    .line 1096
    :goto_8f
    :try_start_8f
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_b7
    .catch Ljava/lang/Exception; {:try_start_8f .. :try_end_b7} :catch_b8

    .line 1098
    return v7

    .line 1099
    :catch_b8
    move-exception v3

    .line 1100
    nop

    .line 1101
    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->TABLES:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_be
    if-ge v6, v4, :cond_f1

    aget-object v8, v3, v6

    .line 1103
    :try_start_c2
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_ea
    .catch Ljava/lang/Exception; {:try_start_c2 .. :try_end_ea} :catch_ed

    .line 1105
    nop

    .line 1106
    const/4 v5, 0x1

    goto :goto_ee

    :catch_ed
    move-exception v8

    .line 1101
    :goto_ee
    add-int/lit8 v6, v6, 0x1

    goto :goto_be

    .line 1108
    :cond_f1
    return v5

    .line 1110
    :cond_f2
    sget-object p2, Lcom/mahdi/galleryport/SecMediaProvider;->NO_TABLE:Ljava/util/regex/Pattern;

    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 1111
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p2

    if-eqz p2, :cond_12c

    .line 1112
    invoke-virtual {p1, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 1113
    invoke-virtual {p1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_109

    return v6

    .line 1115
    :cond_109
    :try_start_109
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CREATE TABLE IF NOT EXISTS "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (_id INTEGER DEFAULT 0, sec_media_id INTEGER DEFAULT 0, __id INTEGER DEFAULT 0, __absID INTEGER DEFAULT 0)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_129
    .catch Ljava/lang/Exception; {:try_start_109 .. :try_end_129} :catch_12a

    .line 1120
    return v7

    .line 1121
    :catch_12a
    move-exception p1

    .line 1122
    return v6

    .line 1125
    :cond_12c
    return v6
.end method

.method private static idUris(JZ)[Landroid/net/Uri;
    .registers 8

    .line 337
    sget-object v0, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 339
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    .line 337
    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 340
    sget-object v1, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 342
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    .line 340
    invoke-static {v1, v2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 343
    nop

    .line 344
    const-string v2, "external"

    invoke-static {v2}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 345
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    .line 343
    invoke-static {v2, p0}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 348
    const/4 p1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    if-eqz p2, :cond_32

    new-array p2, v4, [Landroid/net/Uri;

    aput-object v1, p2, v3

    aput-object v0, p2, v2

    aput-object p0, p2, p1

    goto :goto_3a

    .line 349
    :cond_32
    new-array p2, v4, [Landroid/net/Uri;

    aput-object v0, p2, v3

    aput-object v1, p2, v2

    aput-object p0, p2, p1

    .line 348
    :goto_3a
    return-object p2
.end method

.method private insertRows(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;)V
    .registers 32

    .line 762
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 763
    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_e
    if-ge v6, v4, :cond_18

    aget-object v7, v3, v6

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_e

    .line 764
    :cond_18
    const/16 v3, 0x13

    new-array v4, v3, [Ljava/lang/String;

    const-string v6, "__id"

    aput-object v6, v4, v5

    const-string v6, "__absID"

    const/4 v7, 0x1

    aput-object v6, v4, v7

    const-string v6, "__year"

    const/4 v8, 0x2

    aput-object v6, v4, v8

    const-string v6, "__dateTaken"

    const/4 v8, 0x3

    aput-object v6, v4, v8

    const-string v6, "__dateModified"

    const/4 v8, 0x4

    aput-object v6, v4, v8

    const-string v6, "__Title"

    const/4 v9, 0x5

    aput-object v6, v4, v9

    const-string v6, "__absPath"

    const/4 v9, 0x6

    aput-object v6, v4, v9

    const-string v6, "__volumeName"

    const/4 v9, 0x7

    aput-object v6, v4, v9

    const-string v6, "__bucketID"

    const/16 v9, 0x8

    aput-object v6, v4, v9

    const-string v6, "__Type"

    const/16 v9, 0x9

    aput-object v6, v4, v9

    const-string v6, "__width"

    const/16 v9, 0xa

    aput-object v6, v4, v9

    const-string v6, "__height"

    const/16 v9, 0xb

    aput-object v6, v4, v9

    const-string v6, "__orientation"

    const/16 v9, 0xc

    aput-object v6, v4, v9

    const-string v6, "__mediaType"

    const/16 v9, 0xd

    aput-object v6, v4, v9

    const-string v6, "sec_media_id"

    const/16 v9, 0xe

    aput-object v6, v4, v9

    const-string v6, "media_id"

    const/16 v9, 0xf

    aput-object v6, v4, v9

    const-string v6, "datetime"

    const/16 v9, 0x10

    aput-object v6, v4, v9

    const-string v6, "__fileMediaId"

    const/16 v9, 0x11

    aput-object v6, v4, v9

    const-string v6, "__mediaId"

    const/16 v9, 0x12

    aput-object v6, v4, v9

    .line 769
    const/4 v6, 0x0

    :goto_86
    if-ge v6, v3, :cond_90

    aget-object v9, v4, v6

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_86

    .line 770
    :cond_90
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 771
    const/4 v4, 0x0

    :goto_96
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_a4

    const-string v6, "?,"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_96

    .line 772
    :cond_a4
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    sub-int/2addr v4, v7

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 773
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "INSERT INTO files ("

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v0}, Lcom/mahdi/galleryport/SecMediaProvider;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ") VALUES ("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 777
    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v3, v3

    new-array v3, v3, [I

    .line 778
    const/4 v4, 0x0

    :goto_d9
    sget-object v6, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v6, v6

    if-ge v4, v6, :cond_eb

    .line 779
    sget-object v6, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    aget-object v6, v6, v4

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    aput v6, v3, v4

    .line 778
    add-int/lit8 v4, v4, 0x1

    goto :goto_d9

    .line 781
    :cond_eb
    const-string v4, "_id"

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 782
    const-string v6, "date_taken"

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 783
    const-string v9, "date_modified"

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 784
    const-string v10, "_display_name"

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 785
    const-string v11, "_data"

    invoke-interface {v2, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 786
    const-string v12, "bucket_id"

    invoke-interface {v2, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 787
    const-string v13, "media_type"

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    .line 788
    const-string v14, "width"

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 789
    const-string v15, "height"

    invoke-interface {v2, v15}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v15

    .line 790
    const-string v5, "orientation"

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 791
    move-object/from16 v7, p1

    invoke-virtual {v7, v0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v7

    .line 792
    nop

    .line 793
    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 795
    :goto_132
    :try_start_132
    invoke-interface/range {p2 .. p2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_136
    .catchall {:try_start_132 .. :try_end_136} :catchall_334

    const-string v8, "SecMediaProvider"

    if-eqz v0, :cond_30c

    .line 797
    :try_start_13a
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteStatement;->clearBindings()V

    .line 798
    const/4 v0, 0x0

    :goto_13e
    sget-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v1, v1
    :try_end_141
    .catch Ljava/lang/Exception; {:try_start_13a .. :try_end_141} :catch_2e3
    .catchall {:try_start_13a .. :try_end_141} :catchall_2df

    if-ge v0, v1, :cond_18d

    .line 799
    :try_start_143
    aget v1, v3, v0

    .line 800
    if-ltz v1, :cond_170

    invoke-interface {v2, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v18
    :try_end_14b
    .catch Ljava/lang/Exception; {:try_start_143 .. :try_end_14b} :catch_183
    .catchall {:try_start_143 .. :try_end_14b} :catchall_2df

    if-eqz v18, :cond_153

    move-object/from16 v18, v3

    move-object/from16 p1, v8

    const/4 v8, 0x4

    goto :goto_175

    .line 802
    :cond_153
    move-object/from16 v18, v3

    :try_start_155
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getType(I)I

    move-result v3
    :try_end_159
    .catch Ljava/lang/Exception; {:try_start_155 .. :try_end_159} :catch_16e
    .catchall {:try_start_155 .. :try_end_159} :catchall_2df

    move-object/from16 p1, v8

    const/4 v8, 0x4

    if-ne v3, v8, :cond_164

    .line 811
    add-int/lit8 v1, v0, 0x1

    :try_start_160
    invoke-virtual {v7, v1}, Landroid/database/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_17a

    .line 813
    :cond_164
    add-int/lit8 v3, v0, 0x1

    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v3, v1}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    goto :goto_17a

    .line 848
    :catch_16e
    move-exception v0

    goto :goto_186

    .line 800
    :cond_170
    move-object/from16 v18, v3

    move-object/from16 p1, v8

    const/4 v8, 0x4

    .line 801
    :goto_175
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {v7, v1}, Landroid/database/sqlite/SQLiteStatement;->bindNull(I)V

    .line 798
    :goto_17a
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v1, p0

    move-object/from16 v8, p1

    move-object/from16 v3, v18

    goto :goto_13e

    .line 848
    :catch_183
    move-exception v0

    move-object/from16 v18, v3

    :goto_186
    move-object/from16 p1, v8

    const/4 v8, 0x4

    :goto_189
    move/from16 v24, v4

    goto/16 :goto_2ea

    .line 816
    :cond_18d
    move-object/from16 v18, v3

    move-object/from16 p1, v8

    const/4 v8, 0x4

    const-wide/16 v0, 0x0

    if-ltz v4, :cond_19f

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    move-wide/from16 v21, v19

    goto :goto_1a1

    .line 848
    :catch_19d
    move-exception v0

    goto :goto_189

    .line 816
    :cond_19f
    move-wide/from16 v21, v0

    .line 817
    :goto_1a1
    if-ltz v6, :cond_1ae

    invoke-interface {v2, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_1ae

    .line 818
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    goto :goto_1b0

    :cond_1ae
    move-wide/from16 v19, v0

    .line 822
    :goto_1b0
    cmp-long v3, v19, v0

    if-lez v3, :cond_1c4

    const-wide v23, 0x174876e800L

    cmp-long v3, v19, v23

    if-gez v3, :cond_1c4

    const-wide/16 v23, 0x3e8

    mul-long v19, v19, v23

    move-wide/from16 v25, v19

    goto :goto_1c6

    .line 823
    :cond_1c4
    move-wide/from16 v25, v19

    :goto_1c6
    if-ltz v9, :cond_1d6

    invoke-interface {v2, v9}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_1d6

    .line 824
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19
    :try_end_1d2
    .catch Ljava/lang/Exception; {:try_start_160 .. :try_end_1d2} :catch_19d
    .catchall {:try_start_160 .. :try_end_1d2} :catchall_2df

    move v3, v9

    move-wide/from16 v8, v19

    goto :goto_1d8

    :cond_1d6
    move v3, v9

    move-wide v8, v0

    .line 825
    :goto_1d8
    :try_start_1d8
    sget-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v0, v0
    :try_end_1db
    .catch Ljava/lang/Exception; {:try_start_1d8 .. :try_end_1db} :catch_2d9
    .catchall {:try_start_1d8 .. :try_end_1db} :catchall_2df

    .line 826
    const/4 v1, 0x1

    add-int/2addr v0, v1

    move-wide/from16 v1, v21

    :try_start_1df
    invoke-virtual {v7, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 827
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V
    :try_end_1e7
    .catch Ljava/lang/Exception; {:try_start_1df .. :try_end_1e7} :catch_2ce
    .catchall {:try_start_1df .. :try_end_1e7} :catchall_2df

    .line 828
    add-int/lit8 v0, v0, 0x1

    move-wide/from16 v21, v1

    move-wide/from16 v1, v25

    const-wide/16 v19, 0x0

    cmp-long v23, v1, v19

    if-lez v23, :cond_207

    move/from16 v23, v3

    :try_start_1f5
    invoke-static {v1, v2}, Lcom/mahdi/galleryport/SecMediaProvider;->yearOf(J)I

    move-result v3
    :try_end_1f9
    .catch Ljava/lang/Exception; {:try_start_1f5 .. :try_end_1f9} :catch_1fd
    .catchall {:try_start_1f5 .. :try_end_1f9} :catchall_2df

    move/from16 v24, v4

    int-to-long v3, v3

    goto :goto_20d

    .line 848
    :catch_1fd
    move-exception v0

    move/from16 v24, v4

    :goto_200
    move-object/from16 v4, p2

    :goto_202
    move v3, v10

    move/from16 v21, v11

    goto/16 :goto_2f0

    .line 828
    :cond_207
    move/from16 v23, v3

    move/from16 v24, v4

    move-wide/from16 v3, v19

    :goto_20d
    :try_start_20d
    invoke-virtual {v7, v0, v3, v4}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 829
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 830
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v8, v9}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V
    :try_end_21a
    .catch Ljava/lang/Exception; {:try_start_20d .. :try_end_21a} :catch_2cb
    .catchall {:try_start_20d .. :try_end_21a} :catchall_2df

    .line 831
    add-int/lit8 v0, v0, 0x1

    if-ltz v10, :cond_22b

    move-object/from16 v4, p2

    move-wide/from16 v8, v21

    :try_start_222
    invoke-interface {v4, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v3, v21

    goto :goto_230

    .line 848
    :catch_229
    move-exception v0

    goto :goto_202

    .line 831
    :cond_22b
    move-object/from16 v4, p2

    move-wide/from16 v8, v21

    const/4 v3, 0x0

    :goto_230
    invoke-static {v7, v0, v3}, Lcom/mahdi/galleryport/SecMediaProvider;->bindStr(Landroid/database/sqlite/SQLiteStatement;ILjava/lang/String;)V

    .line 832
    add-int/lit8 v0, v0, 0x1

    if-ltz v11, :cond_23c

    invoke-interface {v4, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_23d

    :cond_23c
    const/4 v3, 0x0

    :goto_23d
    invoke-static {v7, v0, v3}, Lcom/mahdi/galleryport/SecMediaProvider;->bindStr(Landroid/database/sqlite/SQLiteStatement;ILjava/lang/String;)V

    .line 833
    add-int/lit8 v0, v0, 0x1

    const-string v3, "external_primary"

    invoke-virtual {v7, v0, v3}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 834
    add-int/lit8 v0, v0, 0x1

    if-ltz v12, :cond_257

    invoke-interface {v4, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v21
    :try_end_24f
    .catch Ljava/lang/Exception; {:try_start_222 .. :try_end_24f} :catch_229
    .catchall {:try_start_222 .. :try_end_24f} :catchall_2df

    move v3, v10

    move-wide/from16 v27, v21

    move/from16 v21, v11

    move-wide/from16 v10, v27

    goto :goto_25c

    :cond_257
    move v3, v10

    move/from16 v21, v11

    move-wide/from16 v10, v19

    :goto_25c
    :try_start_25c
    invoke-virtual {v7, v0, v10, v11}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 835
    add-int/lit8 v0, v0, 0x1

    if-ltz v13, :cond_269

    invoke-interface {v4, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    int-to-long v10, v10

    goto :goto_26b

    :cond_269
    move-wide/from16 v10, v19

    :goto_26b
    invoke-virtual {v7, v0, v10, v11}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 836
    add-int/lit8 v0, v0, 0x1

    if-ltz v14, :cond_278

    invoke-interface {v4, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    int-to-long v10, v10

    goto :goto_27a

    :cond_278
    move-wide/from16 v10, v19

    :goto_27a
    invoke-virtual {v7, v0, v10, v11}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 837
    add-int/lit8 v0, v0, 0x1

    if-ltz v15, :cond_287

    invoke-interface {v4, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    int-to-long v10, v10

    goto :goto_289

    :cond_287
    move-wide/from16 v10, v19

    :goto_289
    invoke-virtual {v7, v0, v10, v11}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 838
    add-int/lit8 v0, v0, 0x1

    if-ltz v5, :cond_296

    invoke-interface {v4, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    int-to-long v10, v10

    goto :goto_298

    :cond_296
    move-wide/from16 v10, v19

    :goto_298
    invoke-virtual {v7, v0, v10, v11}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 839
    add-int/lit8 v0, v0, 0x1

    if-ltz v13, :cond_2a5

    invoke-interface {v4, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    int-to-long v10, v10

    goto :goto_2a7

    :cond_2a5
    move-wide/from16 v10, v19

    :goto_2a7
    invoke-virtual {v7, v0, v10, v11}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 840
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v8, v9}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 841
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v8, v9}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 842
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 845
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v8, v9}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 846
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v8, v9}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 847
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J
    :try_end_2c6
    .catch Ljava/lang/Exception; {:try_start_25c .. :try_end_2c6} :catch_2c9
    .catchall {:try_start_25c .. :try_end_2c6} :catchall_2df

    add-int/lit8 v16, v16, 0x1

    goto :goto_2fd

    .line 848
    :catch_2c9
    move-exception v0

    goto :goto_2f0

    :catch_2cb
    move-exception v0

    goto/16 :goto_200

    :catch_2ce
    move-exception v0

    move/from16 v23, v3

    move/from16 v24, v4

    move v3, v10

    move/from16 v21, v11

    move-object/from16 v4, p2

    goto :goto_2f0

    :catch_2d9
    move-exception v0

    move/from16 v23, v3

    move/from16 v24, v4

    goto :goto_2ec

    .line 854
    :catchall_2df
    move-exception v0

    move-object/from16 v3, p0

    goto :goto_336

    .line 848
    :catch_2e3
    move-exception v0

    move-object/from16 v18, v3

    move/from16 v24, v4

    move-object/from16 p1, v8

    :goto_2ea
    move/from16 v23, v9

    :goto_2ec
    move v3, v10

    move/from16 v21, v11

    move-object v4, v2

    .line 850
    :goto_2f0
    move/from16 v1, v17

    add-int/lit8 v17, v1, 0x1

    if-nez v1, :cond_2fd

    :try_start_2f6
    const-string v1, "mirror row skipped"

    move-object/from16 v2, p1

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2fd
    .catchall {:try_start_2f6 .. :try_end_2fd} :catchall_2df

    .line 851
    :cond_2fd
    :goto_2fd
    move-object/from16 v1, p0

    move v10, v3

    move-object v2, v4

    move-object/from16 v3, v18

    move/from16 v11, v21

    move/from16 v9, v23

    move/from16 v4, v24

    const/4 v8, 0x4

    goto/16 :goto_132

    .line 854
    :cond_30c
    move-object v2, v8

    move/from16 v1, v17

    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteStatement;->close()V

    .line 855
    nop

    .line 856
    move-object/from16 v3, p0

    iget v0, v3, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    add-int v0, v0, v16

    iput v0, v3, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    .line 857
    if-lez v1, :cond_333

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mirror rows skipped="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 858
    :cond_333
    return-void

    .line 854
    :catchall_334
    move-exception v0

    move-object v3, v1

    :goto_336
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteStatement;->close()V

    .line 855
    goto :goto_33b

    :goto_33a
    throw v0

    :goto_33b
    goto :goto_33a
.end method

.method private static join(Ljava/util/List;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1272
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 1273
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1274
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static loadThumb(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;
    .registers 6

    .line 353
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x0

    if-ge v0, v1, :cond_8

    return-object v2

    .line 355
    :cond_8
    :try_start_8
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    new-instance v0, Landroid/util/Size;

    invoke-direct {v0, p2, p2}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {p0, p1, v0, v2}, Landroid/content/ContentResolver;->loadThumbnail(Landroid/net/Uri;Landroid/util/Size;Landroid/os/CancellationSignal;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 357
    if-eqz p0, :cond_25

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    if-lez p1, :cond_25

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1
    :try_end_21
    .catchall {:try_start_8 .. :try_end_21} :catchall_24

    if-lez p1, :cond_25

    .line 358
    return-object p0

    .line 360
    :catchall_24
    move-exception p0

    :cond_25
    nop

    .line 361
    return-object v2
.end method

.method private mapPath(Ljava/lang/String;)Landroid/net/Uri;
    .registers 6

    .line 1198
    const-string v0, "/images/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 1199
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://media/external/images/media"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1200
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1199
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 1202
    :cond_28
    const-string v0, "/video/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 1203
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://media/external/video/media"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1204
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1203
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 1206
    :cond_50
    const-string v0, "/files"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "content://media/external/file"

    if-eqz v1, :cond_78

    .line 1207
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1208
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1207
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 1210
    :cond_78
    const-string v0, "/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_a8

    .line 1211
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 1212
    const-string v0, "/raw_sql"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_92

    return-object v3

    .line 1213
    :cond_92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 1215
    :cond_a8
    const-string v0, "/gallery/picker"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b5

    .line 1216
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 1218
    :cond_b5
    return-object v3
.end method

.method private static materialise(Landroid/database/Cursor;)Landroid/database/Cursor;
    .registers 8

    .line 977
    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;

    move-result-object v0

    .line 978
    new-instance v1, Landroid/database/MatrixCursor;

    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {v1, v0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    .line 979
    :goto_12
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_54

    .line 980
    array-length v2, v0

    new-array v2, v2, [Ljava/lang/Object;

    .line 981
    const/4 v4, 0x0

    :goto_1c
    array-length v5, v0

    if-ge v4, v5, :cond_50

    .line 982
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getType(I)I

    move-result v5

    packed-switch v5, :pswitch_data_60

    .line 992
    const/4 v5, 0x0

    aput-object v5, v2, v4

    goto :goto_4d

    .line 988
    :pswitch_2a
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v5

    aput-object v5, v2, v4

    goto :goto_4d

    .line 990
    :pswitch_31
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    goto :goto_4d

    .line 986
    :pswitch_38
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v2, v4

    goto :goto_4d

    .line 984
    :pswitch_43
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v2, v4

    .line 981
    :goto_4d
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    .line 995
    :cond_50
    invoke-virtual {v1, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_53
    .catchall {:try_start_0 .. :try_end_53} :catchall_59

    .line 996
    goto :goto_12

    .line 997
    :cond_54
    nop

    .line 999
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 997
    return-object v1

    .line 999
    :catchall_59
    move-exception v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 1000
    goto :goto_5f

    :goto_5e
    throw v0

    :goto_5f
    goto :goto_5e

    :pswitch_data_60
    .packed-switch 0x1
        :pswitch_43
        :pswitch_38
        :pswitch_31
        :pswitch_2a
    .end packed-switch
.end method

.method private mediaGeneration()J
    .registers 5

    .line 644
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const-wide/16 v2, -0x1

    if-ge v0, v1, :cond_9

    return-wide v2

    .line 646
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "external"

    invoke-static {v0, v1}, Landroid/provider/MediaStore;->getGeneration(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_13} :catch_14

    return-wide v0

    .line 647
    :catch_14
    move-exception v0

    .line 648
    return-wide v2
.end method

.method private declared-synchronized mirror()Landroid/database/sqlite/SQLiteDatabase;
    .registers 16

    monitor-enter p0

    .line 653
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 654
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mediaGeneration()J

    move-result-wide v2

    .line 655
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->permState()Ljava/lang/String;

    move-result-object v4

    .line 662
    iget-object v5, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-wide/16 v6, 0x0

    if-eqz v5, :cond_42

    iget-object v5, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbPermState:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_42

    cmp-long v5, v2, v6

    if-ltz v5, :cond_42

    iget-wide v8, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbGeneration:J

    cmp-long v5, v2, v8

    if-nez v5, :cond_42

    iget-wide v8, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    sub-long v8, v0, v8

    const-wide/32 v10, 0x493e0

    cmp-long v5, v8, v10

    if-gez v5, :cond_42

    iget v5, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    if-gtz v5, :cond_3e

    iget-wide v8, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    sub-long v8, v0, v8

    const-wide/16 v10, 0x7d0

    cmp-long v5, v8, v10

    if-gez v5, :cond_42

    .line 666
    :cond_3e
    iget-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_40
    .catchall {:try_start_1 .. :try_end_40} :catchall_141

    monitor-exit p0

    return-object v0

    .line 668
    :cond_42
    :try_start_42
    iget-object v5, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v5, :cond_65

    iget-object v5, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbPermState:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_65

    cmp-long v5, v2, v6

    if-gez v5, :cond_65

    iget-wide v5, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    sub-long v5, v0, v5

    const-wide/32 v7, 0xea60

    cmp-long v9, v5, v7

    if-gez v9, :cond_65

    iget v5, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    if-lez v5, :cond_65

    .line 669
    iget-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_63
    .catchall {:try_start_42 .. :try_end_63} :catchall_141

    monitor-exit p0

    return-object v0

    .line 670
    :cond_65
    const/4 v5, 0x0

    :try_start_66
    invoke-static {v5}, Landroid/database/sqlite/SQLiteDatabase;->create(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5

    .line 671
    invoke-static {}, Lcom/mahdi/galleryport/SecMediaProvider;->createFilesSql()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 672
    sget-object v6, Lcom/mahdi/galleryport/SecMediaProvider;->AUX_TABLES:[Ljava/lang/String;

    array-length v7, v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_76
    if-ge v9, v7, :cond_9a

    aget-object v10, v6, v9
    :try_end_7a
    .catchall {:try_start_66 .. :try_end_7a} :catchall_141

    .line 673
    :try_start_7a
    invoke-virtual {v5, v10}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_7a .. :try_end_7d} :catch_7e
    .catchall {:try_start_7a .. :try_end_7d} :catchall_141

    .line 675
    goto :goto_97

    .line 673
    :catch_7e
    move-exception v11

    .line 674
    :try_start_7f
    const-string v12, "SecMediaProvider"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "aux table failed: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v12, v10, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 672
    :goto_97
    add-int/lit8 v9, v9, 0x1

    goto :goto_76

    .line 677
    :cond_9a
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->queryMedia()Ljava/util/List;

    move-result-object v6

    .line 678
    iget v7, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    .line 679
    iput v8, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    .line 680
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_a5
    .catchall {:try_start_7f .. :try_end_a5} :catchall_141

    .line 682
    :try_start_a5
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_a9
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_cc

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/database/Cursor;
    :try_end_b5
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_b5} :catch_d8
    .catchall {:try_start_a5 .. :try_end_b5} :catchall_d6

    .line 683
    :try_start_b5
    invoke-direct {p0, v5, v8}, Lcom/mahdi/galleryport/SecMediaProvider;->insertRows(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;)V
    :try_end_b8
    .catch Ljava/lang/Exception; {:try_start_b5 .. :try_end_b8} :catch_be
    .catchall {:try_start_b5 .. :try_end_b8} :catchall_bc

    .line 685
    :goto_b8
    :try_start_b8
    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_bb
    .catch Ljava/lang/Exception; {:try_start_b8 .. :try_end_bb} :catch_d8
    .catchall {:try_start_b8 .. :try_end_bb} :catchall_d6

    goto :goto_c7

    :catchall_bc
    move-exception v6

    goto :goto_c8

    .line 684
    :catch_be
    move-exception v9

    :try_start_bf
    const-string v10, "SecMediaProvider"

    const-string v11, "mirror insert failed"

    invoke-static {v10, v11, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_c6
    .catchall {:try_start_bf .. :try_end_c6} :catchall_bc

    goto :goto_b8

    .line 686
    :goto_c7
    goto :goto_a9

    .line 685
    :goto_c8
    :try_start_c8
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    throw v6

    .line 687
    :cond_cc
    invoke-direct {p0, v5}, Lcom/mahdi/galleryport/SecMediaProvider;->fillComputed(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 688
    invoke-direct {p0, v5}, Lcom/mahdi/galleryport/SecMediaProvider;->populateAlbums(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 689
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_d5
    .catch Ljava/lang/Exception; {:try_start_c8 .. :try_end_d5} :catch_d8
    .catchall {:try_start_c8 .. :try_end_d5} :catchall_d6

    goto :goto_e0

    .line 693
    :catchall_d6
    move-exception v0

    goto :goto_13d

    .line 690
    :catch_d8
    move-exception v6

    .line 691
    :try_start_d9
    const-string v8, "SecMediaProvider"

    const-string v9, "mirror fill failed"

    invoke-static {v8, v9, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_e0
    .catchall {:try_start_d9 .. :try_end_e0} :catchall_d6

    .line 693
    :goto_e0
    :try_start_e0
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 694
    nop

    .line 695
    const-string v6, "SecMediaProvider"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "mirror built rows="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " perm="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " gen="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 697
    iget v6, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    if-eq v6, v7, :cond_126

    .line 698
    iget-object v6, p0, Lcom/mahdi/galleryport/SecMediaProvider;->notifyHandler:Landroid/os/Handler;

    iget-object v7, p0, Lcom/mahdi/galleryport/SecMediaProvider;->notifyRunnable:Ljava/lang/Runnable;

    invoke-virtual {v6, v7}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 699
    iget-object v6, p0, Lcom/mahdi/galleryport/SecMediaProvider;->notifyHandler:Landroid/os/Handler;

    iget-object v7, p0, Lcom/mahdi/galleryport/SecMediaProvider;->notifyRunnable:Ljava/lang/Runnable;

    const-wide/16 v8, 0x1f4

    invoke-virtual {v6, v7, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 701
    :cond_126
    iget-object v6, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 702
    iput-object v5, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 703
    iput-wide v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    .line 704
    iput-wide v2, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbGeneration:J

    .line 705
    iput-object v4, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbPermState:Ljava/lang/String;
    :try_end_130
    .catchall {:try_start_e0 .. :try_end_130} :catchall_141

    .line 709
    if-eqz v6, :cond_139

    if-eq v6, v5, :cond_139

    .line 710
    :try_start_134
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_137
    .catch Ljava/lang/Exception; {:try_start_134 .. :try_end_137} :catch_138
    .catchall {:try_start_134 .. :try_end_137} :catchall_141

    goto :goto_139

    :catch_138
    move-exception v0

    .line 712
    :cond_139
    :goto_139
    :try_start_139
    iget-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_13b
    .catchall {:try_start_139 .. :try_end_13b} :catchall_141

    monitor-exit p0

    return-object v0

    .line 693
    :goto_13d
    :try_start_13d
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 694
    throw v0
    :try_end_141
    .catchall {:try_start_13d .. :try_end_141} :catchall_141

    .line 652
    :catchall_141
    move-exception v0

    monitor-exit p0

    goto :goto_145

    :goto_144
    throw v0

    :goto_145
    goto :goto_144
.end method

.method private notifySecMedia()V
    .registers 7

    .line 610
    const/4 v0, 0x4

    :try_start_1
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "content://secmedia/media"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "content://secmedia/media/raw_sql"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "content://secmedia/gallery/picker"

    const/4 v4, 0x2

    aput-object v2, v1, v4

    const-string v2, "content://sectrash/media"

    const/4 v4, 0x3

    aput-object v2, v1, v4

    :goto_17
    if-ge v3, v0, :cond_2f

    aget-object v2, v1, v3

    .line 615
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 616
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_2b} :catch_2e

    .line 610
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 618
    :catch_2e
    move-exception v0

    :cond_2f
    nop

    .line 619
    return-void
.end method

.method private static numericName(Ljava/lang/String;)Z
    .registers 2

    .line 1129
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 1130
    const-string v0, "is_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "__is"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 1131
    const-string v0, "_id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 1132
    const-string v0, "count"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "type"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 1133
    const-string v0, "time"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "date"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 1134
    const-string v0, "size"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "width"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 1135
    const-string v0, "height"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "duration"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 1136
    const-string v0, "order"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "level"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 1137
    const-string v0, "status"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "score"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 1138
    const-string v0, "group"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "hide"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 1139
    const-string v0, "favorite"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "favourite"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 1140
    const-string v0, "deleted"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "cloud"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 1141
    const-string v0, "year"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "orientation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_c5

    goto :goto_c7

    :cond_c5
    const/4 p0, 0x0

    goto :goto_c8

    :cond_c7
    :goto_c7
    const/4 p0, 0x1

    .line 1130
    :goto_c8
    return p0
.end method

.method private static parseSelectColumns(Ljava/lang/String;)[Ljava/lang/String;
    .registers 11

    .line 1148
    const-string v0, "_id"

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_4
    const-string v3, "(?is)select\\s+(.*?)\\s+from\\s"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 1149
    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 1150
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-nez v3, :cond_19

    new-array p0, v2, [Ljava/lang/String;

    aput-object v0, p0, v1

    return-object p0

    .line 1151
    :cond_19
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1152
    nop

    .line 1153
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 1154
    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v5, p0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_2f
    if-ge v6, v5, :cond_56

    aget-char v8, p0, v6

    .line 1155
    const/16 v9, 0x28

    if-ne v8, v9, :cond_39

    add-int/lit8 v7, v7, 0x1

    .line 1156
    :cond_39
    const/16 v9, 0x29

    if-ne v8, v9, :cond_3f

    add-int/lit8 v7, v7, -0x1

    .line 1157
    :cond_3f
    const/16 v9, 0x2c

    if-ne v8, v9, :cond_50

    if-nez v7, :cond_50

    .line 1158
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1159
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_53

    .line 1161
    :cond_50
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1154
    :goto_53
    add-int/lit8 v6, v6, 0x1

    goto :goto_2f

    .line 1164
    :cond_56
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1165
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 1166
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_66
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1167
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 1168
    const-string v5, "(?is)\\bas\\s+([A-Za-z_]\\w*)$"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    .line 1169
    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 1170
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_8e

    .line 1171
    invoke-virtual {v5, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a7

    .line 1172
    :cond_8e
    const-string v5, "[A-Za-z_]\\w*(\\.[A-Za-z_]\\w*)?"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a7

    .line 1173
    const/16 v5, 0x2e

    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    .line 1174
    if-ltz v5, :cond_a4

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    :cond_a4
    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1176
    :cond_a7
    :goto_a7
    goto :goto_66

    .line 1177
    :cond_a8
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_b3

    new-array p0, v2, [Ljava/lang/String;

    aput-object v0, p0, v1

    return-object p0

    .line 1178
    :cond_b3
    new-array v3, v1, [Ljava/lang/String;

    invoke-interface {p0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;
    :try_end_bb
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_bb} :catch_bc

    return-object p0

    .line 1179
    :catch_bc
    move-exception p0

    .line 1180
    new-array p0, v2, [Ljava/lang/String;

    aput-object v0, p0, v1

    return-object p0
.end method

.method private permState()Ljava/lang/String;
    .registers 9

    .line 551
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 552
    if-nez v0, :cond_9

    const-string v0, "?"

    return-object v0

    .line 553
    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 554
    const/4 v2, 0x4

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "android.permission.READ_MEDIA_IMAGES"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "android.permission.READ_MEDIA_VIDEO"

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-string v4, "android.permission.READ_MEDIA_VISUAL_USER_SELECTED"

    const/4 v6, 0x2

    aput-object v4, v3, v6

    const-string v4, "android.permission.READ_EXTERNAL_STORAGE"

    const/4 v6, 0x3

    aput-object v4, v3, v6

    :goto_25
    const/16 v4, 0x31

    const/16 v6, 0x30

    if-ge v5, v2, :cond_3e

    aget-object v7, v3, v5

    .line 559
    nop

    .line 560
    nop

    .line 559
    invoke-virtual {v0, v7}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v7

    if-nez v7, :cond_36

    .line 560
    goto :goto_38

    :cond_36
    const/16 v4, 0x30

    .line 559
    :goto_38
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 554
    add-int/lit8 v5, v5, 0x1

    goto :goto_25

    .line 563
    :cond_3e
    :try_start_3e
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-eqz v0, :cond_45

    .line 564
    goto :goto_47

    :cond_45
    const/16 v4, 0x30

    .line 563
    :goto_47
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_4a} :catch_4b

    .line 565
    goto :goto_51

    :catch_4b
    move-exception v0

    const/16 v0, 0x3f

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 566
    :goto_51
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private populateAlbums(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 11

    .line 916
    const-string v0, " "

    const-string v1, "(__bucketID, __absPath, __Title, folder_id, folder_name, default_cover_path, cover_path, cover_rect, album_order, album_count, __ishide, __dateModified, __albumLevel, __albumType, __volumeName)"

    .line 920
    const-string v2, "SELECT CAST(bucket_id AS INTEGER), \'/storage/emulated/0/\' || TRIM(COALESCE(relative_path,\'\'),\'/\'), bucket_display_name, NULL, NULL, _data, _data, \'0,0,1,1;\' || CAST(_id AS INTEGER) || \';\' || COALESCE(CAST(orientation AS INTEGER),0) || \';1;\' || COALESCE(CAST(media_type AS INTEGER),1) || \';\' || COALESCE(CAST(width AS INTEGER),0) || \';\' || COALESCE(CAST(height AS INTEGER),0) || \';\' || COALESCE(CAST(date_modified AS INTEGER),0) || \';0;\' || COALESCE(CAST(duration AS INTEGER),0) || \';\' || COALESCE(CAST(_size AS INTEGER),0) || \';\' || COALESCE(CAST(datetime AS INTEGER),0) || \';0;0\', 0, COUNT(*), 0, MAX(COALESCE(CAST(date_modified AS INTEGER),0)), 0, 1, \'external_primary\' FROM files WHERE bucket_id IS NOT NULL GROUP BY bucket_id, bucket_display_name"

    .line 938
    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "mxalbum"

    aput-object v6, v4, v5

    const-string v6, "album"

    const/4 v7, 0x1

    aput-object v6, v4, v7

    :goto_13
    if-ge v5, v3, :cond_5a

    aget-object v6, v4, v5

    .line 939
    :try_start_17
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "INSERT INTO "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_3d} :catch_3e

    .line 941
    goto :goto_57

    :catch_3e
    move-exception v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " populate failed"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v8, "SecMediaProvider"

    invoke-static {v8, v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 938
    :goto_57
    add-int/lit8 v5, v5, 0x1

    goto :goto_13

    .line 943
    :cond_5a
    return-void
.end method

.method private queryMedia()Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/database/Cursor;",
            ">;"
        }
    .end annotation

    .line 725
    const-string v0, "SecMediaProvider"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 726
    const-string v2, "external"

    invoke-static {v2}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 727
    nop

    .line 729
    :try_start_e
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v5, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    const-string v6, "media_type IN (1,3)"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, v2

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_21} :catch_22

    .line 738
    goto :goto_3d

    .line 731
    :catch_22
    move-exception v3

    .line 733
    :try_start_23
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v6, "media_type IN (1,3)"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    move-object v4, v2

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_35} :catch_36

    .line 737
    goto :goto_3d

    .line 735
    :catch_36
    move-exception v2

    .line 736
    const-string v3, "Files mirror query failed (permission?)"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v2, 0x0

    .line 739
    :goto_3d
    if-eqz v2, :cond_49

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v3

    if-lez v3, :cond_49

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1

    .line 740
    :cond_49
    if-eqz v2, :cond_4e

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 741
    :cond_4e
    const/4 v2, 0x2

    new-array v3, v2, [Landroid/net/Uri;

    sget-object v4, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    :goto_5b
    if-ge v5, v2, :cond_a9

    aget-object v4, v3, v5

    .line 745
    :try_start_5f
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    sget-object v8, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v9, 0x0

    move-object v7, v4

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 747
    if-eqz v6, :cond_76

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_5f .. :try_end_76} :catch_77

    .line 756
    :cond_76
    goto :goto_a6

    .line 748
    :catch_77
    move-exception v6

    .line 750
    :try_start_78
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v7, v4

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 752
    if-eqz v6, :cond_8e

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_8e} :catch_8f

    .line 755
    :cond_8e
    goto :goto_a6

    .line 753
    :catch_8f
    move-exception v6

    .line 754
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "collection mirror query failed "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 741
    :goto_a6
    add-int/lit8 v5, v5, 0x1

    goto :goto_5b

    .line 758
    :cond_a9
    return-object v1
.end method

.method private static queryOne(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    .registers 14

    .line 485
    nop

    .line 487
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 p0, 0x2

    new-array v3, p0, [Ljava/lang/String;

    const-string p0, "_id"

    const/4 v7, 0x0

    aput-object p0, v3, v7

    const-string p0, "_data"

    const/4 v8, 0x1

    aput-object p0, v3, v8

    const/4 v6, 0x0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_62

    .line 489
    if-nez p0, :cond_23

    .line 505
    if-eqz p0, :cond_22

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 489
    :cond_22
    return-object v0

    .line 490
    :cond_23
    move-object p2, v0

    .line 491
    :goto_24
    :try_start_24
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result p3

    if-eqz p3, :cond_53

    .line 492
    nop

    .line 493
    invoke-interface {p0, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    .line 492
    invoke-static {p1, p3}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    .line 494
    if-nez p2, :cond_3a

    move-object p2, p3

    .line 495
    :cond_3a
    invoke-interface {p0, v8}, Landroid/database/Cursor;->isNull(I)Z

    move-result v1

    if-eqz v1, :cond_42

    move-object v1, v0

    goto :goto_46

    :cond_42
    invoke-interface {p0, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 496
    :goto_46
    invoke-virtual {p4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_4a
    .catchall {:try_start_24 .. :try_end_4a} :catchall_60

    if-eqz v1, :cond_52

    .line 505
    if-eqz p0, :cond_51

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 496
    :cond_51
    return-object p3

    .line 497
    :cond_52
    goto :goto_24

    .line 501
    :cond_53
    :try_start_53
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p1
    :try_end_57
    .catchall {:try_start_53 .. :try_end_57} :catchall_60

    if-ne p1, v8, :cond_5a

    move-object v0, p2

    .line 505
    :cond_5a
    if-eqz p0, :cond_5f

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 501
    :cond_5f
    return-object v0

    .line 502
    :catchall_60
    move-exception p1

    goto :goto_64

    :catchall_62
    move-exception p0

    move-object p0, v0

    .line 503
    :goto_64
    nop

    .line 505
    if-eqz p0, :cond_6a

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 503
    :cond_6a
    return-object v0
.end method

.method private declared-synchronized rawSql(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .registers 10

    monitor-enter p0

    .line 1033
    :try_start_1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1034
    sget-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->ALIAS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 1035
    :cond_c
    :goto_c
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_81

    .line 1036
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1037
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_c

    .line 1038
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "where"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 1039
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "on"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 1040
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "left"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 1041
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "inner"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 1042
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "group"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 1043
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "order"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 1044
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_80
    .catchall {:try_start_1 .. :try_end_80} :catchall_110

    goto :goto_c

    .line 1047
    :cond_81
    const/4 v1, 0x0

    :goto_82
    const/16 v2, 0x3c

    if-ge v1, v2, :cond_106

    .line 1048
    nop

    .line 1050
    const/4 v2, 0x0

    :try_start_88
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 1051
    invoke-static {v2}, Lcom/mahdi/galleryport/SecMediaProvider;->materialise(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object v3

    .line 1054
    const-string v4, "SecMediaProvider"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "raw_sql rows="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " sqlHash="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1055
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1054
    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_be
    .catch Ljava/lang/Exception; {:try_start_88 .. :try_end_be} :catch_c0
    .catchall {:try_start_88 .. :try_end_be} :catchall_110

    .line 1056
    monitor-exit p0

    return-object v3

    .line 1057
    :catch_c0
    move-exception v3

    .line 1058
    if-eqz v2, :cond_c8

    :try_start_c3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_c6
    .catch Ljava/lang/Exception; {:try_start_c3 .. :try_end_c6} :catch_c7
    .catchall {:try_start_c3 .. :try_end_c6} :catchall_110

    goto :goto_c8

    :catch_c7
    move-exception v2

    .line 1059
    :cond_c8
    :goto_c8
    :try_start_c8
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1060
    invoke-direct {p0, v2, v0}, Lcom/mahdi/galleryport/SecMediaProvider;->heal(Ljava/lang/String;Ljava/util/Map;)Z

    move-result v3

    if-nez v3, :cond_102

    .line 1061
    const-string p2, "SecMediaProvider"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "raw_sql failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " sql="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1062
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->parseSelectColumns(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_100
    .catchall {:try_start_c8 .. :try_end_100} :catchall_110

    monitor-exit p0

    return-object p1

    .line 1047
    :cond_102
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_82

    .line 1066
    :cond_106
    :try_start_106
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->parseSelectColumns(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_10e
    .catchall {:try_start_106 .. :try_end_10e} :catchall_110

    monitor-exit p0

    return-object p1

    .line 1032
    :catchall_110
    move-exception p1

    monitor-exit p0

    goto :goto_114

    :goto_113
    throw p1

    :goto_114
    goto :goto_113
.end method

.method private static relativePathOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 461
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "/storage/emulated/0/"

    aput-object v3, v1, v2

    const/4 v3, 0x1

    const-string v4, "/sdcard/"

    aput-object v4, v1, v3

    const-string v4, "/storage/self/primary/"

    const/4 v5, 0x2

    aput-object v4, v1, v5

    .line 463
    const/4 v4, 0x0

    :goto_13
    const/16 v5, 0x2f

    if-ge v4, v0, :cond_38

    aget-object v6, v1, v4

    .line 464
    invoke-virtual {p0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_35

    .line 465
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 466
    invoke-virtual {p0, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 467
    if-lez v0, :cond_32

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_34

    :cond_32
    const-string p0, ""

    :goto_34
    return-object p0

    .line 463
    :cond_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    .line 471
    :cond_38
    const-string v0, "/storage/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5e

    .line 472
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 473
    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 474
    if-lez v0, :cond_5e

    .line 475
    add-int/2addr v0, v3

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 476
    invoke-virtual {p0, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 477
    if-lez v0, :cond_5e

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 480
    :cond_5e
    const/4 p0, 0x0

    return-object p0
.end method

.method private static resolveByPath(Landroid/content/Context;Ljava/lang/String;Z)Landroid/net/Uri;
    .registers 16

    .line 414
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 415
    :cond_4
    sget-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->thumbUriCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    .line 416
    if-eqz v1, :cond_f

    return-object v1

    .line 417
    :cond_f
    const/16 v1, 0x2f

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 418
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_22

    return-object v0

    .line 419
    :cond_22
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->relativePathOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 420
    const-string v4, "external"

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x0

    if-eqz p2, :cond_3e

    .line 421
    new-array p2, v5, [Landroid/net/Uri;

    sget-object v5, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    aput-object v5, p2, v7

    sget-object v5, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    aput-object v5, p2, v2

    .line 423
    invoke-static {v4}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    aput-object v4, p2, v6

    goto :goto_4e

    .line 424
    :cond_3e
    new-array p2, v5, [Landroid/net/Uri;

    sget-object v5, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    aput-object v5, p2, v7

    sget-object v5, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    aput-object v5, p2, v2

    .line 426
    invoke-static {v4}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    aput-object v4, p2, v6

    .line 427
    :goto_4e
    if-eqz v3, :cond_8e

    .line 428
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/String;

    aput-object v3, v5, v7

    aput-object v4, v5, v2

    const/4 v3, 0x0

    :goto_6a
    if-ge v3, v6, :cond_8e

    aget-object v4, v5, v3

    .line 429
    array-length v8, p2

    const/4 v9, 0x0

    :goto_70
    if-ge v9, v8, :cond_8b

    aget-object v10, p2, v9

    .line 430
    new-array v11, v6, [Ljava/lang/String;

    aput-object v1, v11, v7

    aput-object v4, v11, v2

    const-string v12, "_display_name=? AND relative_path=?"

    invoke-static {p0, v10, v12, v11, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->queryOne(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    .line 433
    if-eqz v10, :cond_88

    .line 434
    sget-object p0, Lcom/mahdi/galleryport/SecMediaProvider;->thumbUriCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1, v10}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 435
    return-object v10

    .line 429
    :cond_88
    add-int/lit8 v9, v9, 0x1

    goto :goto_70

    .line 428
    :cond_8b
    add-int/lit8 v3, v3, 0x1

    goto :goto_6a

    .line 440
    :cond_8e
    array-length v3, p2

    const/4 v4, 0x0

    :goto_90
    if-ge v4, v3, :cond_a9

    aget-object v5, p2, v4

    .line 441
    new-array v6, v2, [Ljava/lang/String;

    aput-object v1, v6, v7

    const-string v8, "_display_name=?"

    invoke-static {p0, v5, v8, v6, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->queryOne(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 443
    if-eqz v5, :cond_a6

    .line 444
    sget-object p0, Lcom/mahdi/galleryport/SecMediaProvider;->thumbUriCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1, v5}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    return-object v5

    .line 440
    :cond_a6
    add-int/lit8 v4, v4, 0x1

    goto :goto_90

    .line 448
    :cond_a9
    array-length v1, p2

    const/4 v3, 0x0

    :goto_ab
    if-ge v3, v1, :cond_c4

    aget-object v4, p2, v3

    .line 449
    new-array v5, v2, [Ljava/lang/String;

    aput-object p1, v5, v7

    const-string v6, "_data=?"

    invoke-static {p0, v4, v6, v5, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->queryOne(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 451
    if-eqz v4, :cond_c1

    .line 452
    sget-object p0, Lcom/mahdi/galleryport/SecMediaProvider;->thumbUriCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 453
    return-object v4

    .line 448
    :cond_c1
    add-int/lit8 v3, v3, 0x1

    goto :goto_ab

    .line 456
    :cond_c4
    return-object v0
.end method

.method private static safeCursor([Ljava/lang/String;)Landroid/database/Cursor;
    .registers 10

    .line 1004
    const-string v0, "_id"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p0, :cond_72

    array-length v3, p0

    if-nez v3, :cond_a

    goto :goto_72

    .line 1007
    :cond_a
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1008
    array-length v4, p0

    const/4 v5, 0x0

    :goto_11
    if-ge v5, v4, :cond_54

    aget-object v6, p0, v5

    .line 1009
    if-nez v6, :cond_18

    goto :goto_51

    .line 1010
    :cond_18
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 1011
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    const-string v8, " as "

    invoke-virtual {v7, v8}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v7

    .line 1012
    if-ltz v7, :cond_32

    add-int/lit8 v7, v7, 0x4

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 1013
    :cond_32
    const/16 v7, 0x2e

    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    .line 1014
    if-ltz v7, :cond_40

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 1015
    :cond_40
    const-string v7, "[^A-Za-z0-9_]"

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1016
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_51

    invoke-virtual {v3, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 1008
    :cond_51
    :goto_51
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 1018
    :cond_54
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_64

    new-instance p0, Landroid/database/MatrixCursor;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    invoke-direct {p0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p0

    .line 1019
    :cond_64
    new-instance p0, Landroid/database/MatrixCursor;

    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/LinkedHashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p0

    .line 1005
    :cond_72
    :goto_72
    new-instance p0, Landroid/database/MatrixCursor;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    invoke-direct {p0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p0
.end method

.method private static yearOf(J)I
    .registers 3

    .line 1265
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1266
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1267
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 4

    .line 1186
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    return-object p1
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 6

    .line 1239
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string p1, ""

    goto :goto_d

    :cond_9
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_d
    invoke-direct {p0, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 1240
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return v0

    .line 1242
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 1243
    invoke-virtual {v1, p1, p2, p3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_21} :catch_22

    .line 1242
    return p1

    .line 1244
    :catch_22
    move-exception p1

    .line 1245
    const-string p2, "SecMediaProvider"

    const-string p3, "delete failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1246
    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    .line 1222
    const-string p1, "vnd.android.cursor.dir/secmedia"

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 5

    .line 1227
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string p1, ""

    goto :goto_d

    :cond_9
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_d
    invoke-direct {p0, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 1228
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return-object v0

    .line 1230
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_21} :catch_22

    return-object p1

    .line 1231
    :catch_22
    move-exception p1

    .line 1232
    const-string p2, "SecMediaProvider"

    const-string v1, "insert failed"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1233
    return-object v0
.end method

.method public onCreate()Z
    .registers 8

    .line 575
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->appCtx:Landroid/content/Context;

    .line 585
    :cond_10
    const/4 v0, 0x1

    :try_start_11
    new-instance v1, Lcom/mahdi/galleryport/SecMediaProvider$2;

    iget-object v2, p0, Lcom/mahdi/galleryport/SecMediaProvider;->notifyHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, v2}, Lcom/mahdi/galleryport/SecMediaProvider$2;-><init>(Lcom/mahdi/galleryport/SecMediaProvider;Landroid/os/Handler;)V

    .line 595
    const-string v2, "external"

    .line 596
    invoke-static {v2}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x3

    new-array v4, v3, [Landroid/net/Uri;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    sget-object v2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    aput-object v2, v4, v0

    sget-object v2, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v6, 0x2

    aput-object v2, v4, v6

    .line 595
    nop

    :goto_2e
    if-ge v5, v3, :cond_40

    aget-object v2, v4, v5

    .line 599
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    .line 600
    invoke-virtual {v6, v2, v0, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_3d} :catch_41

    .line 595
    add-int/lit8 v5, v5, 0x1

    goto :goto_2e

    .line 604
    :cond_40
    goto :goto_49

    .line 602
    :catch_41
    move-exception v1

    .line 603
    const-string v2, "SecMediaProvider"

    const-string v3, "MediaStore observer register failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 605
    :goto_49
    return v0
.end method

.method public openFile(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 1192
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string v0, ""

    goto :goto_d

    :cond_9
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    :goto_d
    invoke-direct {p0, v0}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1193
    if-eqz v0, :cond_20

    .line 1194
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v0, p2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    return-object p1

    .line 1193
    :cond_20
    new-instance p2, Ljava/io/FileNotFoundException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 12

    .line 948
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string v0, ""

    goto :goto_d

    :cond_9
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 950
    :goto_d
    :try_start_d
    const-string v1, "raw_sql"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_40

    .line 951
    if-eqz p3, :cond_3b

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_22

    goto :goto_3b

    .line 954
    :cond_22
    invoke-direct {p0, p3, p4}, Lcom/mahdi/galleryport/SecMediaProvider;->rawSql(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_26} :catch_5e

    .line 956
    :try_start_26
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string p3, "content://secmedia/media"

    .line 957
    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    .line 956
    invoke-interface {p1, p2, p3}, Landroid/database/Cursor;->setNotificationUri(Landroid/content/ContentResolver;Landroid/net/Uri;)V
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_37} :catch_38

    goto :goto_39

    .line 958
    :catch_38
    move-exception p2

    :goto_39
    nop

    .line 959
    return-object p1

    .line 952
    :cond_3b
    :goto_3b
    :try_start_3b
    invoke-static {p2}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1

    .line 961
    :cond_40
    invoke-direct {p0, v0}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 962
    if-eqz v1, :cond_5d

    .line 963
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p4

    .line 966
    if-eqz p4, :cond_5d

    invoke-static {p4}, Lcom/mahdi/galleryport/SecMediaProvider;->materialise(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_5c} :catch_5e

    return-object p1

    .line 970
    :cond_5d
    goto :goto_81

    .line 968
    :catch_5e
    move-exception p4

    .line 969
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "query failed "

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p5, " sel="

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "SecMediaProvider"

    invoke-static {p3, p1, p4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 971
    :goto_81
    invoke-static {p2}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 7

    .line 1253
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string p1, ""

    goto :goto_d

    :cond_9
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_d
    invoke-direct {p0, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 1254
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return v0

    .line 1256
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 1257
    invoke-virtual {v1, p1, p2, p3, p4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_21} :catch_22

    .line 1256
    return p1

    .line 1258
    :catch_22
    move-exception p1

    .line 1259
    const-string p2, "SecMediaProvider"

    const-string p3, "update failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1260
    return v0
.end method
