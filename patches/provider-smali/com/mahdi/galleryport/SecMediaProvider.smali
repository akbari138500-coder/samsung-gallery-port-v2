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


# instance fields
.field private db:Landroid/database/sqlite/SQLiteDatabase;

.field private dbBuiltAt:J

.field private dbGeneration:J

.field private dbPermState:Ljava/lang/String;

.field private dbRows:I


# direct methods
.method static constructor <clinit>()V
    .registers 25

    .line 63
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

    .line 78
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

    const-string v23, "is_cloud INTEGER DEFAULT 0"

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

    .line 100
    const/16 v0, 0x40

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

    const-string v23, "__storageType INTEGER DEFAULT 0"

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

    const-string v23, "__originPath TEXT"

    const/16 v24, 0x2e

    aput-object v23, v0, v24

    const-string v23, "__originTitle TEXT"

    const/16 v24, 0x2f

    aput-object v23, v0, v24

    const-string v23, "__filterData TEXT"

    const/16 v24, 0x30

    aput-object v23, v0, v24

    const-string v23, "__dynamicViewInfo TEXT"

    const/16 v24, 0x31

    aput-object v23, v0, v24

    const-string v23, "__bestImage INTEGER DEFAULT 0"

    const/16 v24, 0x32

    aput-object v23, v0, v24

    const-string v23, "__burstGroupID INTEGER DEFAULT 0"

    const/16 v24, 0x33

    aput-object v23, v0, v24

    const-string v23, "__GroupMediaID INTEGER DEFAULT 0"

    const/16 v24, 0x34

    aput-object v23, v0, v24

    const-string v23, "__GroupMediaBest INTEGER DEFAULT 0"

    const/16 v24, 0x35

    aput-object v23, v0, v24

    const-string v23, "__cloudServerId TEXT"

    const/16 v24, 0x36

    aput-object v23, v0, v24

    const-string v23, "__cloudTP TEXT"

    const/16 v24, 0x37

    aput-object v23, v0, v24

    const-string v23, "__cloudOriginalSize INTEGER DEFAULT 0"

    const/16 v24, 0x38

    aput-object v23, v0, v24

    const-string v23, "__cloudId TEXT"

    const/16 v24, 0x39

    aput-object v23, v0, v24

    const-string v23, "__cloudCachedPath TEXT"

    const/16 v24, 0x3a

    aput-object v23, v0, v24

    const-string v23, "__cloudBackupState INTEGER DEFAULT 0"

    const/16 v24, 0x3b

    aput-object v23, v0, v24

    const-string v23, "__cloudRevision INTEGER DEFAULT 0"

    const/16 v24, 0x3c

    aput-object v23, v0, v24

    const-string v23, "__cloudServerPath TEXT"

    const/16 v24, 0x3d

    aput-object v23, v0, v24

    const-string v23, "__cloudOriginalBinaryHash TEXT"

    const/16 v24, 0x3e

    aput-object v23, v0, v24

    const-string v23, "__cloudOriginalBinarySize INTEGER DEFAULT 0"

    const/16 v24, 0x3f

    aput-object v23, v0, v24

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->DUNDER_COLS:[Ljava/lang/String;

    .line 151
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

    .line 204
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

    .line 615
    nop

    .line 616
    const-string v0, "no such column: ([A-Za-z0-9_$.]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->NO_COL:Ljava/util/regex/Pattern;

    .line 617
    nop

    .line 618
    const-string v0, "no such table: ([A-Za-z0-9_$]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->NO_TABLE:Ljava/util/regex/Pattern;

    .line 619
    const-string v0, "(?i)\\b(?:from|join)\\s+([A-Za-z_]\\w*)(?:\\s+(?:as\\s+)?([A-Za-z_]\\w*))?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->ALIAS:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 54
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 57
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    .line 58
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbGeneration:J

    .line 59
    const/4 v0, 0x0

    iput v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    .line 60
    const-string v0, ""

    iput-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbPermState:Ljava/lang/String;

    return-void
.end method

.method private static bindStr(Landroid/database/sqlite/SQLiteStatement;ILjava/lang/String;)V
    .registers 3

    .line 497
    if-nez p2, :cond_6

    invoke-virtual {p0, p1}, Landroid/database/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_9

    :cond_6
    invoke-virtual {p0, p1, p2}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 498
    :goto_9
    return-void
.end method

.method public static checkPerm(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5

    .line 226
    const-string v0, "android.permission.ACCESS_MEDIA_LOCATION"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 227
    return v1

    .line 229
    :cond_a
    invoke-virtual {p0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    .line 230
    if-nez v0, :cond_11

    return v0

    .line 231
    :cond_11
    const-string v2, "android.permission.READ_MEDIA_IMAGES"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_21

    .line 232
    const-string v2, "android.permission.READ_MEDIA_VIDEO"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_30

    :cond_21
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt p1, v2, :cond_30

    .line 234
    const-string p1, "android.permission.READ_MEDIA_VISUAL_USER_SELECTED"

    invoke-virtual {p0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_30

    .line 237
    return v1

    .line 239
    :cond_30
    return v0
.end method

.method private static createFilesSql()Ljava/lang/String;
    .registers 12

    .line 269
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 270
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

    .line 271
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

    .line 272
    array-length v7, v6

    const/4 v8, 0x0

    :goto_3e
    if-ge v8, v7, :cond_6f

    aget-object v9, v6, v8

    .line 273
    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    aget-object v10, v10, v3

    .line 274
    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11, v9}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_6c

    .line 275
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

    .line 272
    :cond_6c
    add-int/lit8 v8, v8, 0x1

    goto :goto_3e

    .line 271
    :cond_6f
    add-int/lit8 v4, v4, 0x1

    goto :goto_38

    .line 279
    :cond_72
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CREATE TABLE files ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 280
    nop

    .line 281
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

    .line 282
    if-nez v5, :cond_95

    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 283
    :cond_95
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 284
    nop

    .line 285
    const/4 v5, 0x0

    goto :goto_82

    .line 286
    :cond_9b
    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private fillComputed(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 4

    .line 504
    :try_start_0
    const-string v0, "UPDATE files SET datetime=COALESCE(NULLIF(CAST(datetime AS INTEGER),0),CAST(date_modified AS INTEGER)*1000,CAST(date_added AS INTEGER)*1000), __dateTaken=datetime, __deleteType=0, __storageType=0, __relativePath=relative_path, __dateAdded=COALESCE(CAST(date_added AS INTEGER),0), __size=COALESCE(CAST(_size AS INTEGER),0), __mimeType=mime_type, __latitude=CAST(latitude AS REAL), __longitude=CAST(longitude AS REAL), __isFavourite=COALESCE(CAST(is_favorite AS INTEGER),0), __ownerPackage=owner_package_name, __originPath=_data, __originTitle=_display_name, thumb_path=COALESCE(thumb_path,_data), cover_path=COALESCE(cover_path,_data), __albumID=COALESCE(CAST(bucket_id AS INTEGER),0), __albumName=bucket_display_name, __fileDuration=COALESCE(CAST(duration AS INTEGER),0), __secMediaId=COALESCE(CAST(_id AS INTEGER),0)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 519
    const-string v0, "UPDATE files SET __year=CAST(strftime(\'%Y\', datetime/1000, \'unixepoch\', \'localtime\') AS INTEGER) WHERE (__year IS NULL OR __year=0) AND datetime>0"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    .line 520
    goto :goto_13

    :catch_b
    move-exception p1

    const-string v0, "SecMediaProvider"

    const-string v1, "fill __ cols failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 521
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

    .line 658
    const-string v0, " "

    const-string v1, " ADD COLUMN "

    const-string v2, "ALTER TABLE "

    const-string v3, "no such index: ([A-Za-z0-9_$]+)"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 659
    invoke-virtual {v3, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 660
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    const-string v5, "[A-Za-z_]\\w*"

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_48

    .line 661
    invoke-virtual {v3, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 662
    invoke-virtual {p1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_25

    return v6

    .line 664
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

    .line 666
    return v7

    .line 667
    :catch_46
    move-exception p1

    return v6

    .line 669
    :cond_48
    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->NO_COL:Ljava/util/regex/Pattern;

    invoke-virtual {v3, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 670
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_f2

    .line 671
    invoke-virtual {v3, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 672
    nop

    .line 673
    const/16 v3, 0x2e

    invoke-virtual {p1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 674
    const-string v4, "files"

    if-ltz v3, :cond_7d

    .line 675
    invoke-virtual {p1, v6, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 676
    add-int/2addr v3, v7

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 677
    invoke-interface {p2, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7d

    invoke-interface {p2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    .line 679
    :cond_7d
    invoke-virtual {p1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_84

    return v6

    .line 680
    :cond_84
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->numericName(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_8d

    const-string p2, "INTEGER DEFAULT 0"

    goto :goto_8f

    :cond_8d
    const-string p2, "TEXT"

    .line 684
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

    .line 686
    return v7

    .line 687
    :catch_b8
    move-exception v3

    .line 688
    nop

    .line 689
    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->TABLES:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_be
    if-ge v6, v4, :cond_f1

    aget-object v8, v3, v6

    .line 691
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

    .line 693
    nop

    .line 694
    const/4 v5, 0x1

    goto :goto_ee

    :catch_ed
    move-exception v8

    .line 689
    :goto_ee
    add-int/lit8 v6, v6, 0x1

    goto :goto_be

    .line 696
    :cond_f1
    return v5

    .line 698
    :cond_f2
    sget-object p2, Lcom/mahdi/galleryport/SecMediaProvider;->NO_TABLE:Ljava/util/regex/Pattern;

    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 699
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p2

    if-eqz p2, :cond_12c

    .line 700
    invoke-virtual {p1, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 701
    invoke-virtual {p1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_109

    return v6

    .line 703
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

    .line 708
    return v7

    .line 709
    :catch_12a
    move-exception p1

    .line 710
    return v6

    .line 713
    :cond_12c
    return v6
.end method

.method private insertRows(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;)V
    .registers 32

    .line 403
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 404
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

    .line 405
    :cond_18
    const/16 v3, 0x11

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

    .line 409
    const/4 v6, 0x0

    :goto_7a
    if-ge v6, v3, :cond_84

    aget-object v9, v4, v6

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_7a

    .line 410
    :cond_84
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 411
    const/4 v4, 0x0

    :goto_8a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_98

    const-string v6, "?,"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_8a

    .line 412
    :cond_98
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    sub-int/2addr v4, v7

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 413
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

    .line 417
    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v3, v3

    new-array v3, v3, [I

    .line 418
    const/4 v4, 0x0

    :goto_cd
    sget-object v6, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v6, v6

    if-ge v4, v6, :cond_df

    .line 419
    sget-object v6, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    aget-object v6, v6, v4

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    aput v6, v3, v4

    .line 418
    add-int/lit8 v4, v4, 0x1

    goto :goto_cd

    .line 421
    :cond_df
    const-string v4, "_id"

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 422
    const-string v6, "date_taken"

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 423
    const-string v9, "date_modified"

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 424
    const-string v10, "_display_name"

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 425
    const-string v11, "_data"

    invoke-interface {v2, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 426
    const-string v12, "bucket_id"

    invoke-interface {v2, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 427
    const-string v13, "media_type"

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    .line 428
    const-string v14, "width"

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 429
    const-string v15, "height"

    invoke-interface {v2, v15}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v15

    .line 430
    const-string v5, "orientation"

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 431
    move-object/from16 v7, p1

    invoke-virtual {v7, v0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v7

    .line 432
    nop

    .line 433
    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 435
    :goto_126
    :try_start_126
    invoke-interface/range {p2 .. p2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_12a
    .catchall {:try_start_126 .. :try_end_12a} :catchall_31e

    const-string v8, "SecMediaProvider"

    if-eqz v0, :cond_2f6

    .line 437
    :try_start_12e
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteStatement;->clearBindings()V

    .line 438
    const/4 v0, 0x0

    :goto_132
    sget-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v1, v1
    :try_end_135
    .catch Ljava/lang/Exception; {:try_start_12e .. :try_end_135} :catch_2cd
    .catchall {:try_start_12e .. :try_end_135} :catchall_2c9

    if-ge v0, v1, :cond_181

    .line 439
    :try_start_137
    aget v1, v3, v0

    .line 440
    if-ltz v1, :cond_164

    invoke-interface {v2, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v18
    :try_end_13f
    .catch Ljava/lang/Exception; {:try_start_137 .. :try_end_13f} :catch_177
    .catchall {:try_start_137 .. :try_end_13f} :catchall_2c9

    if-eqz v18, :cond_147

    move-object/from16 v18, v3

    move-object/from16 p1, v8

    const/4 v8, 0x4

    goto :goto_169

    .line 442
    :cond_147
    move-object/from16 v18, v3

    :try_start_149
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getType(I)I

    move-result v3
    :try_end_14d
    .catch Ljava/lang/Exception; {:try_start_149 .. :try_end_14d} :catch_162
    .catchall {:try_start_149 .. :try_end_14d} :catchall_2c9

    move-object/from16 p1, v8

    const/4 v8, 0x4

    if-ne v3, v8, :cond_158

    .line 451
    add-int/lit8 v1, v0, 0x1

    :try_start_154
    invoke-virtual {v7, v1}, Landroid/database/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_16e

    .line 453
    :cond_158
    add-int/lit8 v3, v0, 0x1

    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v3, v1}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    goto :goto_16e

    .line 484
    :catch_162
    move-exception v0

    goto :goto_17a

    .line 440
    :cond_164
    move-object/from16 v18, v3

    move-object/from16 p1, v8

    const/4 v8, 0x4

    .line 441
    :goto_169
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {v7, v1}, Landroid/database/sqlite/SQLiteStatement;->bindNull(I)V

    .line 438
    :goto_16e
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v1, p0

    move-object/from16 v8, p1

    move-object/from16 v3, v18

    goto :goto_132

    .line 484
    :catch_177
    move-exception v0

    move-object/from16 v18, v3

    :goto_17a
    move-object/from16 p1, v8

    const/4 v8, 0x4

    :goto_17d
    move/from16 v24, v4

    goto/16 :goto_2d4

    .line 456
    :cond_181
    move-object/from16 v18, v3

    move-object/from16 p1, v8

    const/4 v8, 0x4

    const-wide/16 v0, 0x0

    if-ltz v4, :cond_193

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    move-wide/from16 v21, v19

    goto :goto_195

    .line 484
    :catch_191
    move-exception v0

    goto :goto_17d

    .line 456
    :cond_193
    move-wide/from16 v21, v0

    .line 457
    :goto_195
    if-ltz v6, :cond_1a2

    invoke-interface {v2, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_1a2

    .line 458
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    goto :goto_1a4

    :cond_1a2
    move-wide/from16 v19, v0

    .line 462
    :goto_1a4
    cmp-long v3, v19, v0

    if-lez v3, :cond_1b8

    const-wide v23, 0x174876e800L

    cmp-long v3, v19, v23

    if-gez v3, :cond_1b8

    const-wide/16 v23, 0x3e8

    mul-long v19, v19, v23

    move-wide/from16 v25, v19

    goto :goto_1ba

    .line 463
    :cond_1b8
    move-wide/from16 v25, v19

    :goto_1ba
    if-ltz v9, :cond_1ca

    invoke-interface {v2, v9}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_1ca

    .line 464
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19
    :try_end_1c6
    .catch Ljava/lang/Exception; {:try_start_154 .. :try_end_1c6} :catch_191
    .catchall {:try_start_154 .. :try_end_1c6} :catchall_2c9

    move v3, v9

    move-wide/from16 v8, v19

    goto :goto_1cc

    :cond_1ca
    move v3, v9

    move-wide v8, v0

    .line 465
    :goto_1cc
    :try_start_1cc
    sget-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v0, v0
    :try_end_1cf
    .catch Ljava/lang/Exception; {:try_start_1cc .. :try_end_1cf} :catch_2c3
    .catchall {:try_start_1cc .. :try_end_1cf} :catchall_2c9

    .line 466
    const/4 v1, 0x1

    add-int/2addr v0, v1

    move-wide/from16 v1, v21

    :try_start_1d3
    invoke-virtual {v7, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 467
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V
    :try_end_1db
    .catch Ljava/lang/Exception; {:try_start_1d3 .. :try_end_1db} :catch_2b8
    .catchall {:try_start_1d3 .. :try_end_1db} :catchall_2c9

    .line 468
    add-int/lit8 v0, v0, 0x1

    move-wide/from16 v21, v1

    move-wide/from16 v1, v25

    const-wide/16 v19, 0x0

    cmp-long v23, v1, v19

    if-lez v23, :cond_1fb

    move/from16 v23, v3

    :try_start_1e9
    invoke-static {v1, v2}, Lcom/mahdi/galleryport/SecMediaProvider;->yearOf(J)I

    move-result v3
    :try_end_1ed
    .catch Ljava/lang/Exception; {:try_start_1e9 .. :try_end_1ed} :catch_1f1
    .catchall {:try_start_1e9 .. :try_end_1ed} :catchall_2c9

    move/from16 v24, v4

    int-to-long v3, v3

    goto :goto_201

    .line 484
    :catch_1f1
    move-exception v0

    move/from16 v24, v4

    :goto_1f4
    move-object/from16 v4, p2

    :goto_1f6
    move v3, v10

    move/from16 v21, v11

    goto/16 :goto_2da

    .line 468
    :cond_1fb
    move/from16 v23, v3

    move/from16 v24, v4

    move-wide/from16 v3, v19

    :goto_201
    :try_start_201
    invoke-virtual {v7, v0, v3, v4}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 469
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 470
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v8, v9}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V
    :try_end_20e
    .catch Ljava/lang/Exception; {:try_start_201 .. :try_end_20e} :catch_2b5
    .catchall {:try_start_201 .. :try_end_20e} :catchall_2c9

    .line 471
    add-int/lit8 v0, v0, 0x1

    if-ltz v10, :cond_21f

    move-object/from16 v4, p2

    move-wide/from16 v8, v21

    :try_start_216
    invoke-interface {v4, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v3, v21

    goto :goto_224

    .line 484
    :catch_21d
    move-exception v0

    goto :goto_1f6

    .line 471
    :cond_21f
    move-object/from16 v4, p2

    move-wide/from16 v8, v21

    const/4 v3, 0x0

    :goto_224
    invoke-static {v7, v0, v3}, Lcom/mahdi/galleryport/SecMediaProvider;->bindStr(Landroid/database/sqlite/SQLiteStatement;ILjava/lang/String;)V

    .line 472
    add-int/lit8 v0, v0, 0x1

    if-ltz v11, :cond_230

    invoke-interface {v4, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_231

    :cond_230
    const/4 v3, 0x0

    :goto_231
    invoke-static {v7, v0, v3}, Lcom/mahdi/galleryport/SecMediaProvider;->bindStr(Landroid/database/sqlite/SQLiteStatement;ILjava/lang/String;)V

    .line 473
    add-int/lit8 v0, v0, 0x1

    const-string v3, "external_primary"

    invoke-virtual {v7, v0, v3}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 474
    add-int/lit8 v0, v0, 0x1

    if-ltz v12, :cond_24b

    invoke-interface {v4, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v21
    :try_end_243
    .catch Ljava/lang/Exception; {:try_start_216 .. :try_end_243} :catch_21d
    .catchall {:try_start_216 .. :try_end_243} :catchall_2c9

    move v3, v10

    move-wide/from16 v27, v21

    move/from16 v21, v11

    move-wide/from16 v10, v27

    goto :goto_250

    :cond_24b
    move v3, v10

    move/from16 v21, v11

    move-wide/from16 v10, v19

    :goto_250
    :try_start_250
    invoke-virtual {v7, v0, v10, v11}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 475
    add-int/lit8 v0, v0, 0x1

    if-ltz v13, :cond_25d

    invoke-interface {v4, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    int-to-long v10, v10

    goto :goto_25f

    :cond_25d
    move-wide/from16 v10, v19

    :goto_25f
    invoke-virtual {v7, v0, v10, v11}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 476
    add-int/lit8 v0, v0, 0x1

    if-ltz v14, :cond_26c

    invoke-interface {v4, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    int-to-long v10, v10

    goto :goto_26e

    :cond_26c
    move-wide/from16 v10, v19

    :goto_26e
    invoke-virtual {v7, v0, v10, v11}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 477
    add-int/lit8 v0, v0, 0x1

    if-ltz v15, :cond_27b

    invoke-interface {v4, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    int-to-long v10, v10

    goto :goto_27d

    :cond_27b
    move-wide/from16 v10, v19

    :goto_27d
    invoke-virtual {v7, v0, v10, v11}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 478
    add-int/lit8 v0, v0, 0x1

    if-ltz v5, :cond_28a

    invoke-interface {v4, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    int-to-long v10, v10

    goto :goto_28c

    :cond_28a
    move-wide/from16 v10, v19

    :goto_28c
    invoke-virtual {v7, v0, v10, v11}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 479
    add-int/lit8 v0, v0, 0x1

    if-ltz v13, :cond_299

    invoke-interface {v4, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    int-to-long v10, v10

    goto :goto_29b

    :cond_299
    move-wide/from16 v10, v19

    :goto_29b
    invoke-virtual {v7, v0, v10, v11}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 480
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v8, v9}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 481
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v8, v9}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 482
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v7, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 483
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J
    :try_end_2b0
    .catch Ljava/lang/Exception; {:try_start_250 .. :try_end_2b0} :catch_2b3
    .catchall {:try_start_250 .. :try_end_2b0} :catchall_2c9

    add-int/lit8 v16, v16, 0x1

    goto :goto_2e7

    .line 484
    :catch_2b3
    move-exception v0

    goto :goto_2da

    :catch_2b5
    move-exception v0

    goto/16 :goto_1f4

    :catch_2b8
    move-exception v0

    move/from16 v23, v3

    move/from16 v24, v4

    move v3, v10

    move/from16 v21, v11

    move-object/from16 v4, p2

    goto :goto_2da

    :catch_2c3
    move-exception v0

    move/from16 v23, v3

    move/from16 v24, v4

    goto :goto_2d6

    .line 490
    :catchall_2c9
    move-exception v0

    move-object/from16 v3, p0

    goto :goto_320

    .line 484
    :catch_2cd
    move-exception v0

    move-object/from16 v18, v3

    move/from16 v24, v4

    move-object/from16 p1, v8

    :goto_2d4
    move/from16 v23, v9

    :goto_2d6
    move v3, v10

    move/from16 v21, v11

    move-object v4, v2

    .line 486
    :goto_2da
    move/from16 v1, v17

    add-int/lit8 v17, v1, 0x1

    if-nez v1, :cond_2e7

    :try_start_2e0
    const-string v1, "mirror row skipped"

    move-object/from16 v2, p1

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2e7
    .catchall {:try_start_2e0 .. :try_end_2e7} :catchall_2c9

    .line 487
    :cond_2e7
    :goto_2e7
    move-object/from16 v1, p0

    move v10, v3

    move-object v2, v4

    move-object/from16 v3, v18

    move/from16 v11, v21

    move/from16 v9, v23

    move/from16 v4, v24

    const/4 v8, 0x4

    goto/16 :goto_126

    .line 490
    :cond_2f6
    move-object v2, v8

    move/from16 v1, v17

    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteStatement;->close()V

    .line 491
    nop

    .line 492
    move-object/from16 v3, p0

    iget v0, v3, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    add-int v0, v0, v16

    iput v0, v3, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    .line 493
    if-lez v1, :cond_31d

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

    .line 494
    :cond_31d
    return-void

    .line 490
    :catchall_31e
    move-exception v0

    move-object v3, v1

    :goto_320
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteStatement;->close()V

    .line 491
    goto :goto_325

    :goto_324
    throw v0

    :goto_325
    goto :goto_324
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

    .line 859
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 860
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

    .line 861
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 862
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private mapPath(Ljava/lang/String;)Landroid/net/Uri;
    .registers 6

    .line 786
    const-string v0, "/images/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 787
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://media/external/images/media"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 788
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 787
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 790
    :cond_28
    const-string v0, "/video/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 791
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://media/external/video/media"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 792
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 791
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 794
    :cond_50
    const-string v0, "/files"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "content://media/external/file"

    if-eqz v1, :cond_78

    .line 795
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 796
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 795
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 798
    :cond_78
    const-string v0, "/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_a8

    .line 799
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 800
    const-string v0, "/raw_sql"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_92

    return-object v3

    .line 801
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

    .line 803
    :cond_a8
    const-string v0, "/gallery/picker"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b5

    .line 804
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 806
    :cond_b5
    return-object v3
.end method

.method private static materialise(Landroid/database/Cursor;)Landroid/database/Cursor;
    .registers 8

    .line 570
    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;

    move-result-object v0

    .line 571
    new-instance v1, Landroid/database/MatrixCursor;

    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {v1, v0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    .line 572
    :goto_12
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_54

    .line 573
    array-length v2, v0

    new-array v2, v2, [Ljava/lang/Object;

    .line 574
    const/4 v4, 0x0

    :goto_1c
    array-length v5, v0

    if-ge v4, v5, :cond_50

    .line 575
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getType(I)I

    move-result v5

    packed-switch v5, :pswitch_data_60

    .line 585
    const/4 v5, 0x0

    aput-object v5, v2, v4

    goto :goto_4d

    .line 581
    :pswitch_2a
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v5

    aput-object v5, v2, v4

    goto :goto_4d

    .line 583
    :pswitch_31
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    goto :goto_4d

    .line 579
    :pswitch_38
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v2, v4

    goto :goto_4d

    .line 577
    :pswitch_43
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v2, v4

    .line 574
    :goto_4d
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    .line 588
    :cond_50
    invoke-virtual {v1, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_53
    .catchall {:try_start_0 .. :try_end_53} :catchall_59

    .line 589
    goto :goto_12

    .line 590
    :cond_54
    nop

    .line 592
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 590
    return-object v1

    .line 592
    :catchall_59
    move-exception v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 593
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

    .line 290
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const-wide/16 v2, -0x1

    if-ge v0, v1, :cond_9

    return-wide v2

    .line 292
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

    .line 293
    :catch_14
    move-exception v0

    .line 294
    return-wide v2
.end method

.method private declared-synchronized mirror()Landroid/database/sqlite/SQLiteDatabase;
    .registers 16

    monitor-enter p0

    .line 299
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 300
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mediaGeneration()J

    move-result-wide v2

    .line 301
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->permState()Ljava/lang/String;

    move-result-object v4

    .line 308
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

    .line 312
    :cond_3e
    iget-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_40
    .catchall {:try_start_1 .. :try_end_40} :catchall_12b

    monitor-exit p0

    return-object v0

    .line 314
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

    .line 315
    iget-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_63
    .catchall {:try_start_42 .. :try_end_63} :catchall_12b

    monitor-exit p0

    return-object v0

    .line 316
    :cond_65
    const/4 v5, 0x0

    :try_start_66
    invoke-static {v5}, Landroid/database/sqlite/SQLiteDatabase;->create(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5

    .line 317
    invoke-static {}, Lcom/mahdi/galleryport/SecMediaProvider;->createFilesSql()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 318
    sget-object v6, Lcom/mahdi/galleryport/SecMediaProvider;->AUX_TABLES:[Ljava/lang/String;

    array-length v7, v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_76
    if-ge v9, v7, :cond_9a

    aget-object v10, v6, v9
    :try_end_7a
    .catchall {:try_start_66 .. :try_end_7a} :catchall_12b

    .line 319
    :try_start_7a
    invoke-virtual {v5, v10}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_7a .. :try_end_7d} :catch_7e
    .catchall {:try_start_7a .. :try_end_7d} :catchall_12b

    .line 321
    goto :goto_97

    .line 319
    :catch_7e
    move-exception v11

    .line 320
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

    .line 318
    :goto_97
    add-int/lit8 v9, v9, 0x1

    goto :goto_76

    .line 323
    :cond_9a
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->queryMedia()Ljava/util/List;

    move-result-object v6

    .line 324
    iput v8, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    .line 325
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_a3
    .catchall {:try_start_7f .. :try_end_a3} :catchall_12b

    .line 327
    :try_start_a3
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_a7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_ca

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/database/Cursor;
    :try_end_b3
    .catch Ljava/lang/Exception; {:try_start_a3 .. :try_end_b3} :catch_d6
    .catchall {:try_start_a3 .. :try_end_b3} :catchall_d4

    .line 328
    :try_start_b3
    invoke-direct {p0, v5, v7}, Lcom/mahdi/galleryport/SecMediaProvider;->insertRows(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;)V
    :try_end_b6
    .catch Ljava/lang/Exception; {:try_start_b3 .. :try_end_b6} :catch_bc
    .catchall {:try_start_b3 .. :try_end_b6} :catchall_ba

    .line 330
    :goto_b6
    :try_start_b6
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    :try_end_b9
    .catch Ljava/lang/Exception; {:try_start_b6 .. :try_end_b9} :catch_d6
    .catchall {:try_start_b6 .. :try_end_b9} :catchall_d4

    goto :goto_c5

    :catchall_ba
    move-exception v6

    goto :goto_c6

    .line 329
    :catch_bc
    move-exception v8

    :try_start_bd
    const-string v9, "SecMediaProvider"

    const-string v10, "mirror insert failed"

    invoke-static {v9, v10, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_c4
    .catchall {:try_start_bd .. :try_end_c4} :catchall_ba

    goto :goto_b6

    .line 331
    :goto_c5
    goto :goto_a7

    .line 330
    :goto_c6
    :try_start_c6
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    throw v6

    .line 332
    :cond_ca
    invoke-direct {p0, v5}, Lcom/mahdi/galleryport/SecMediaProvider;->fillComputed(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 333
    invoke-direct {p0, v5}, Lcom/mahdi/galleryport/SecMediaProvider;->populateAlbums(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 334
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_d3
    .catch Ljava/lang/Exception; {:try_start_c6 .. :try_end_d3} :catch_d6
    .catchall {:try_start_c6 .. :try_end_d3} :catchall_d4

    goto :goto_de

    .line 338
    :catchall_d4
    move-exception v0

    goto :goto_127

    .line 335
    :catch_d6
    move-exception v6

    .line 336
    :try_start_d7
    const-string v7, "SecMediaProvider"

    const-string v8, "mirror fill failed"

    invoke-static {v7, v8, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_de
    .catchall {:try_start_d7 .. :try_end_de} :catchall_d4

    .line 338
    :goto_de
    :try_start_de
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 339
    nop

    .line 340
    const-string v6, "SecMediaProvider"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "mirror built rows="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " perm="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " gen="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    iget-object v6, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 343
    iput-object v5, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 344
    iput-wide v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    .line 345
    iput-wide v2, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbGeneration:J

    .line 346
    iput-object v4, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbPermState:Ljava/lang/String;
    :try_end_11a
    .catchall {:try_start_de .. :try_end_11a} :catchall_12b

    .line 350
    if-eqz v6, :cond_123

    if-eq v6, v5, :cond_123

    .line 351
    :try_start_11e
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_121
    .catch Ljava/lang/Exception; {:try_start_11e .. :try_end_121} :catch_122
    .catchall {:try_start_11e .. :try_end_121} :catchall_12b

    goto :goto_123

    :catch_122
    move-exception v0

    .line 353
    :cond_123
    :goto_123
    :try_start_123
    iget-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_125
    .catchall {:try_start_123 .. :try_end_125} :catchall_12b

    monitor-exit p0

    return-object v0

    .line 338
    :goto_127
    :try_start_127
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 339
    throw v0
    :try_end_12b
    .catchall {:try_start_127 .. :try_end_12b} :catchall_12b

    .line 298
    :catchall_12b
    move-exception v0

    monitor-exit p0

    goto :goto_12f

    :goto_12e
    throw v0

    :goto_12f
    goto :goto_12e
.end method

.method private static numericName(Ljava/lang/String;)Z
    .registers 2

    .line 717
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 718
    const-string v0, "is_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "__is"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 719
    const-string v0, "_id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 720
    const-string v0, "count"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "type"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 721
    const-string v0, "time"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "date"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 722
    const-string v0, "size"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "width"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 723
    const-string v0, "height"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "duration"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 724
    const-string v0, "order"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "level"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 725
    const-string v0, "status"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "score"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 726
    const-string v0, "group"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "hide"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 727
    const-string v0, "favorite"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "favourite"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 728
    const-string v0, "deleted"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "cloud"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 729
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

    .line 718
    :goto_c8
    return p0
.end method

.method private static parseSelectColumns(Ljava/lang/String;)[Ljava/lang/String;
    .registers 11

    .line 736
    const-string v0, "_id"

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_4
    const-string v3, "(?is)select\\s+(.*?)\\s+from\\s"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 737
    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 738
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-nez v3, :cond_19

    new-array p0, v2, [Ljava/lang/String;

    aput-object v0, p0, v1

    return-object p0

    .line 739
    :cond_19
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 740
    nop

    .line 741
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 742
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

    .line 743
    const/16 v9, 0x28

    if-ne v8, v9, :cond_39

    add-int/lit8 v7, v7, 0x1

    .line 744
    :cond_39
    const/16 v9, 0x29

    if-ne v8, v9, :cond_3f

    add-int/lit8 v7, v7, -0x1

    .line 745
    :cond_3f
    const/16 v9, 0x2c

    if-ne v8, v9, :cond_50

    if-nez v7, :cond_50

    .line 746
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 747
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_53

    .line 749
    :cond_50
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 742
    :goto_53
    add-int/lit8 v6, v6, 0x1

    goto :goto_2f

    .line 752
    :cond_56
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 753
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 754
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_66
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 755
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 756
    const-string v5, "(?is)\\bas\\s+([A-Za-z_]\\w*)$"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    .line 757
    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 758
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_8e

    .line 759
    invoke-virtual {v5, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a7

    .line 760
    :cond_8e
    const-string v5, "[A-Za-z_]\\w*(\\.[A-Za-z_]\\w*)?"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a7

    .line 761
    const/16 v5, 0x2e

    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    .line 762
    if-ltz v5, :cond_a4

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    :cond_a4
    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 764
    :cond_a7
    :goto_a7
    goto :goto_66

    .line 765
    :cond_a8
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_b3

    new-array p0, v2, [Ljava/lang/String;

    aput-object v0, p0, v1

    return-object p0

    .line 766
    :cond_b3
    new-array v3, v1, [Ljava/lang/String;

    invoke-interface {p0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;
    :try_end_bb
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_bb} :catch_bc

    return-object p0

    .line 767
    :catch_bc
    move-exception p0

    .line 768
    new-array p0, v2, [Ljava/lang/String;

    aput-object v0, p0, v1

    return-object p0
.end method

.method private permState()Ljava/lang/String;
    .registers 9

    .line 243
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 244
    if-nez v0, :cond_9

    const-string v0, "?"

    return-object v0

    .line 245
    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 246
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

    .line 251
    nop

    .line 252
    nop

    .line 251
    invoke-virtual {v0, v7}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v7

    if-nez v7, :cond_36

    .line 252
    goto :goto_38

    :cond_36
    const/16 v4, 0x30

    .line 251
    :goto_38
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 246
    add-int/lit8 v5, v5, 0x1

    goto :goto_25

    .line 255
    :cond_3e
    :try_start_3e
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-eqz v0, :cond_45

    .line 256
    goto :goto_47

    :cond_45
    const/16 v4, 0x30

    .line 255
    :goto_47
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_4a} :catch_4b

    .line 257
    goto :goto_51

    :catch_4b
    move-exception v0

    const/16 v0, 0x3f

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 258
    :goto_51
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private populateAlbums(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 11

    .line 524
    const-string v0, " "

    const-string v1, "(__bucketID, __absPath, __Title, folder_id, folder_name, default_cover_path, cover_path, album_order, album_count, __ishide, __dateModified, __albumLevel, __albumType, __volumeName)"

    .line 528
    const-string v2, "SELECT CAST(bucket_id AS INTEGER), \'/storage/emulated/0/\' || TRIM(COALESCE(relative_path,\'\'),\'/\'), bucket_display_name, NULL, NULL, MAX(_data), MAX(_data), 0, COUNT(*), 0, MAX(COALESCE(CAST(date_modified AS INTEGER),0)), 0, 1, \'external_primary\' FROM files WHERE bucket_id IS NOT NULL GROUP BY bucket_id, bucket_display_name"

    .line 536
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

    .line 537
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

    .line 539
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

    .line 536
    :goto_57
    add-int/lit8 v5, v5, 0x1

    goto :goto_13

    .line 541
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

    .line 366
    const-string v0, "SecMediaProvider"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 367
    const-string v2, "external"

    invoke-static {v2}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 368
    nop

    .line 370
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

    .line 379
    goto :goto_3d

    .line 372
    :catch_22
    move-exception v3

    .line 374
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

    .line 378
    goto :goto_3d

    .line 376
    :catch_36
    move-exception v2

    .line 377
    const-string v3, "Files mirror query failed (permission?)"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v2, 0x0

    .line 380
    :goto_3d
    if-eqz v2, :cond_49

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v3

    if-lez v3, :cond_49

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1

    .line 381
    :cond_49
    if-eqz v2, :cond_4e

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 382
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

    .line 386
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

    .line 388
    if-eqz v6, :cond_76

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_5f .. :try_end_76} :catch_77

    .line 397
    :cond_76
    goto :goto_a6

    .line 389
    :catch_77
    move-exception v6

    .line 391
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

    .line 393
    if-eqz v6, :cond_8e

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_8e} :catch_8f

    .line 396
    :cond_8e
    goto :goto_a6

    .line 394
    :catch_8f
    move-exception v6

    .line 395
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

    .line 382
    :goto_a6
    add-int/lit8 v5, v5, 0x1

    goto :goto_5b

    .line 399
    :cond_a9
    return-object v1
.end method

.method private declared-synchronized rawSql(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .registers 9

    monitor-enter p0

    .line 626
    :try_start_1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 627
    sget-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->ALIAS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 628
    :cond_c
    :goto_c
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_81

    .line 629
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 630
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_c

    .line 631
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "where"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 632
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "on"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 633
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "left"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 634
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "inner"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 635
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "group"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 636
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "order"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 637
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_80
    .catchall {:try_start_1 .. :try_end_80} :catchall_e5

    goto :goto_c

    .line 640
    :cond_81
    const/4 v1, 0x0

    :goto_82
    const/16 v2, 0x3c

    if-ge v1, v2, :cond_db

    .line 641
    nop

    .line 643
    const/4 v2, 0x0

    :try_start_88
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 644
    invoke-static {v2}, Lcom/mahdi/galleryport/SecMediaProvider;->materialise(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_88 .. :try_end_94} :catch_96
    .catchall {:try_start_88 .. :try_end_94} :catchall_e5

    monitor-exit p0

    return-object p1

    .line 645
    :catch_96
    move-exception v3

    .line 646
    if-eqz v2, :cond_9e

    :try_start_99
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_9c
    .catch Ljava/lang/Exception; {:try_start_99 .. :try_end_9c} :catch_9d
    .catchall {:try_start_99 .. :try_end_9c} :catchall_e5

    goto :goto_9e

    :catch_9d
    move-exception v2

    .line 647
    :cond_9e
    :goto_9e
    :try_start_9e
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 648
    invoke-direct {p0, v2, v0}, Lcom/mahdi/galleryport/SecMediaProvider;->heal(Ljava/lang/String;Ljava/util/Map;)Z

    move-result v3

    if-nez v3, :cond_d8

    .line 649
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

    .line 650
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->parseSelectColumns(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_d6
    .catchall {:try_start_9e .. :try_end_d6} :catchall_e5

    monitor-exit p0

    return-object p1

    .line 640
    :cond_d8
    add-int/lit8 v1, v1, 0x1

    goto :goto_82

    .line 654
    :cond_db
    :try_start_db
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->parseSelectColumns(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_e3
    .catchall {:try_start_db .. :try_end_e3} :catchall_e5

    monitor-exit p0

    return-object p1

    .line 625
    :catchall_e5
    move-exception p1

    monitor-exit p0

    goto :goto_e9

    :goto_e8
    throw p1

    :goto_e9
    goto :goto_e8
.end method

.method private static safeCursor([Ljava/lang/String;)Landroid/database/Cursor;
    .registers 10

    .line 597
    const-string v0, "_id"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p0, :cond_72

    array-length v3, p0

    if-nez v3, :cond_a

    goto :goto_72

    .line 600
    :cond_a
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 601
    array-length v4, p0

    const/4 v5, 0x0

    :goto_11
    if-ge v5, v4, :cond_54

    aget-object v6, p0, v5

    .line 602
    if-nez v6, :cond_18

    goto :goto_51

    .line 603
    :cond_18
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 604
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    const-string v8, " as "

    invoke-virtual {v7, v8}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v7

    .line 605
    if-ltz v7, :cond_32

    add-int/lit8 v7, v7, 0x4

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 606
    :cond_32
    const/16 v7, 0x2e

    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    .line 607
    if-ltz v7, :cond_40

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 608
    :cond_40
    const-string v7, "[^A-Za-z0-9_]"

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 609
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_51

    invoke-virtual {v3, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 601
    :cond_51
    :goto_51
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 611
    :cond_54
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_64

    new-instance p0, Landroid/database/MatrixCursor;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    invoke-direct {p0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p0

    .line 612
    :cond_64
    new-instance p0, Landroid/database/MatrixCursor;

    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/LinkedHashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p0

    .line 598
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

    .line 853
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 854
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 855
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 4

    .line 774
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    return-object p1
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 6

    .line 827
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

    .line 828
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return v0

    .line 830
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 831
    invoke-virtual {v1, p1, p2, p3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_21} :catch_22

    .line 830
    return p1

    .line 832
    :catch_22
    move-exception p1

    .line 833
    const-string p2, "SecMediaProvider"

    const-string p3, "delete failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 834
    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    .line 810
    const-string p1, "vnd.android.cursor.dir/secmedia"

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 5

    .line 815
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

    .line 816
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return-object v0

    .line 818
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

    .line 819
    :catch_22
    move-exception p1

    .line 820
    const-string p2, "SecMediaProvider"

    const-string v1, "insert failed"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 821
    return-object v0
.end method

.method public onCreate()Z
    .registers 2

    .line 264
    const/4 v0, 0x1

    return v0
.end method

.method public openFile(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 780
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

    .line 781
    if-eqz v0, :cond_20

    .line 782
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v0, p2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    return-object p1

    .line 781
    :cond_20
    new-instance p2, Ljava/io/FileNotFoundException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 12

    .line 546
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string v0, ""

    goto :goto_d

    :cond_9
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 548
    :goto_d
    :try_start_d
    const-string v1, "raw_sql"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 549
    if-eqz p3, :cond_27

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_22

    goto :goto_27

    .line 552
    :cond_22
    invoke-direct {p0, p3, p4}, Lcom/mahdi/galleryport/SecMediaProvider;->rawSql(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1

    .line 550
    :cond_27
    :goto_27
    invoke-static {p2}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1

    .line 554
    :cond_2c
    invoke-direct {p0, v0}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 555
    if-eqz v1, :cond_49

    .line 556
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

    .line 559
    if-eqz p4, :cond_49

    invoke-static {p4}, Lcom/mahdi/galleryport/SecMediaProvider;->materialise(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_48} :catch_4a

    return-object p1

    .line 563
    :cond_49
    goto :goto_6d

    .line 561
    :catch_4a
    move-exception p4

    .line 562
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

    .line 564
    :goto_6d
    invoke-static {p2}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 7

    .line 841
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

    .line 842
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return v0

    .line 844
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 845
    invoke-virtual {v1, p1, p2, p3, p4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_21} :catch_22

    .line 844
    return p1

    .line 846
    :catch_22
    move-exception p1

    .line 847
    const-string p2, "SecMediaProvider"

    const-string p3, "update failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 848
    return v0
.end method
