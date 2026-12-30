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

.field private dbRows:I


# direct methods
.method static constructor <clinit>()V
    .locals 25

    .line 60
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

    .line 75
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

    .line 97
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

    .line 148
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

    .line 201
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

    .line 494
    nop

    .line 495
    const-string v0, "no such column: ([A-Za-z0-9_$.]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->NO_COL:Ljava/util/regex/Pattern;

    .line 496
    nop

    .line 497
    const-string v0, "no such table: ([A-Za-z0-9_$]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->NO_TABLE:Ljava/util/regex/Pattern;

    .line 498
    const-string v0, "(?i)\\b(?:from|join)\\s+([A-Za-z_]\\w*)(?:\\s+(?:as\\s+)?([A-Za-z_]\\w*))?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->ALIAS:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 52
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 55
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    .line 56
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbGeneration:J

    .line 57
    const/4 v0, 0x0

    iput v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    return-void
.end method

.method private static bindStr(Landroid/database/sqlite/SQLiteStatement;ILjava/lang/String;)V
    .locals 0

    .line 377
    if-nez p2, :cond_0

    invoke-virtual {p0, p1}, Landroid/database/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1, p2}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 378
    :goto_0
    return-void
.end method

.method private static createFilesSql()Ljava/lang/String;
    .locals 12

    .line 217
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 218
    sget-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_0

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

    goto :goto_0

    .line 219
    :cond_0
    const/4 v1, 0x2

    new-array v2, v1, [[Ljava/lang/String;

    sget-object v4, Lcom/mahdi/galleryport/SecMediaProvider;->SEC_COLS:[Ljava/lang/String;

    aput-object v4, v2, v3

    sget-object v4, Lcom/mahdi/galleryport/SecMediaProvider;->DUNDER_COLS:[Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v4, v2, v5

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v1, :cond_3

    aget-object v6, v2, v4

    .line 220
    array-length v7, v6

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v7, :cond_2

    aget-object v9, v6, v8

    .line 221
    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    aget-object v10, v10, v3

    .line 222
    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11, v9}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_1

    .line 223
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

    .line 220
    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 219
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 227
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CREATE TABLE files ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 228
    nop

    .line 229
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 230
    if-nez v5, :cond_4

    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    :cond_4
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 232
    nop

    .line 233
    const/4 v5, 0x0

    goto :goto_3

    .line 234
    :cond_5
    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private fillComputed(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 2

    .line 384
    :try_start_0
    const-string v0, "UPDATE files SET datetime=COALESCE(NULLIF(CAST(datetime AS INTEGER),0),CAST(date_modified AS INTEGER)*1000,CAST(date_added AS INTEGER)*1000), __dateTaken=datetime, __deleteType=0, __storageType=0, __relativePath=relative_path, __dateAdded=COALESCE(CAST(date_added AS INTEGER),0), __size=COALESCE(CAST(_size AS INTEGER),0), __mimeType=mime_type, __latitude=CAST(latitude AS REAL), __longitude=CAST(longitude AS REAL), __isFavourite=COALESCE(CAST(is_favorite AS INTEGER),0), __ownerPackage=owner_package_name, __originPath=_data, __originTitle=_display_name, thumb_path=COALESCE(thumb_path,_data), cover_path=COALESCE(cover_path,_data), __albumID=COALESCE(CAST(bucket_id AS INTEGER),0), __albumName=bucket_display_name, __fileDuration=COALESCE(CAST(duration AS INTEGER),0), __secMediaId=COALESCE(CAST(_id AS INTEGER),0)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 399
    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "SecMediaProvider"

    const-string v1, "fill __ cols failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 400
    :goto_0
    return-void
.end method

.method private heal(Ljava/lang/String;Ljava/util/Map;)Z
    .locals 11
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

    .line 537
    const-string v0, " "

    const-string v1, " ADD COLUMN "

    const-string v2, "ALTER TABLE "

    const-string v3, "no such index: ([A-Za-z0-9_$]+)"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 538
    invoke-virtual {v3, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 539
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    const-string v5, "[A-Za-z_]\\w*"

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_1

    .line 540
    invoke-virtual {v3, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 541
    invoke-virtual {p1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    return v6

    .line 543
    :cond_0
    :try_start_0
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
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 545
    return v7

    .line 546
    :catch_0
    move-exception p1

    return v6

    .line 548
    :cond_1
    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->NO_COL:Ljava/util/regex/Pattern;

    invoke-virtual {v3, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 549
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 550
    invoke-virtual {v3, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 551
    nop

    .line 552
    const/16 v3, 0x2e

    invoke-virtual {p1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 553
    const-string v4, "files"

    if-ltz v3, :cond_2

    .line 554
    invoke-virtual {p1, v6, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 555
    add-int/2addr v3, v7

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 556
    invoke-interface {p2, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    .line 558
    :cond_2
    invoke-virtual {p1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_3

    return v6

    .line 559
    :cond_3
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->numericName(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    const-string p2, "INTEGER DEFAULT 0"

    goto :goto_0

    :cond_4
    const-string p2, "TEXT"

    .line 563
    :goto_0
    :try_start_1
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
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 565
    return v7

    .line 566
    :catch_1
    move-exception v3

    .line 567
    nop

    .line 568
    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->TABLES:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_1
    if-ge v6, v4, :cond_5

    aget-object v8, v3, v6

    .line 570
    :try_start_2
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
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 572
    nop

    .line 573
    const/4 v5, 0x1

    goto :goto_2

    :catch_2
    move-exception v8

    .line 568
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 575
    :cond_5
    return v5

    .line 577
    :cond_6
    sget-object p2, Lcom/mahdi/galleryport/SecMediaProvider;->NO_TABLE:Ljava/util/regex/Pattern;

    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 578
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p2

    if-eqz p2, :cond_8

    .line 579
    invoke-virtual {p1, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 580
    invoke-virtual {p1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_7

    return v6

    .line 582
    :cond_7
    :try_start_3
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
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 587
    return v7

    .line 588
    :catch_3
    move-exception p1

    .line 589
    return v6

    .line 592
    :cond_8
    return v6
.end method

.method private insertRows(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;)V
    .locals 28

    .line 307
    move-object/from16 v1, p2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 308
    sget-object v2, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_0

    aget-object v6, v2, v5

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 309
    :cond_0
    const/16 v2, 0x11

    new-array v3, v2, [Ljava/lang/String;

    const-string v5, "__id"

    aput-object v5, v3, v4

    const-string v5, "__absID"

    const/4 v6, 0x1

    aput-object v5, v3, v6

    const-string v5, "__year"

    const/4 v7, 0x2

    aput-object v5, v3, v7

    const-string v5, "__dateTaken"

    const/4 v7, 0x3

    aput-object v5, v3, v7

    const-string v5, "__dateModified"

    const/4 v7, 0x4

    aput-object v5, v3, v7

    const-string v5, "__Title"

    const/4 v7, 0x5

    aput-object v5, v3, v7

    const-string v5, "__absPath"

    const/4 v7, 0x6

    aput-object v5, v3, v7

    const-string v5, "__volumeName"

    const/4 v7, 0x7

    aput-object v5, v3, v7

    const-string v5, "__bucketID"

    const/16 v7, 0x8

    aput-object v5, v3, v7

    const-string v5, "__Type"

    const/16 v7, 0x9

    aput-object v5, v3, v7

    const-string v5, "__width"

    const/16 v7, 0xa

    aput-object v5, v3, v7

    const-string v5, "__height"

    const/16 v7, 0xb

    aput-object v5, v3, v7

    const-string v5, "__orientation"

    const/16 v7, 0xc

    aput-object v5, v3, v7

    const-string v5, "__mediaType"

    const/16 v7, 0xd

    aput-object v5, v3, v7

    const-string v5, "sec_media_id"

    const/16 v7, 0xe

    aput-object v5, v3, v7

    const-string v5, "media_id"

    const/16 v7, 0xf

    aput-object v5, v3, v7

    const-string v5, "datetime"

    const/16 v7, 0x10

    aput-object v5, v3, v7

    .line 313
    const/4 v5, 0x0

    :goto_1
    if-ge v5, v2, :cond_1

    aget-object v7, v3, v5

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 314
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 315
    const/4 v3, 0x0

    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_2

    const-string v5, "?,"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 316
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    sub-int/2addr v3, v6

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 317
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "INSERT INTO files ("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lcom/mahdi/galleryport/SecMediaProvider;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ") VALUES ("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 321
    sget-object v2, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v2, v2

    new-array v2, v2, [I

    .line 322
    const/4 v3, 0x0

    :goto_3
    sget-object v5, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v5, v5

    if-ge v3, v5, :cond_3

    .line 323
    sget-object v5, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    aget-object v5, v5, v3

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    aput v5, v2, v3

    .line 322
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 325
    :cond_3
    const-string v3, "_id"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 326
    const-string v5, "date_taken"

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 327
    const-string v7, "date_modified"

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 328
    const-string v8, "_display_name"

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 329
    const-string v9, "_data"

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 330
    const-string v10, "bucket_id"

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 331
    const-string v11, "media_type"

    invoke-interface {v1, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 332
    const-string v12, "width"

    invoke-interface {v1, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 333
    const-string v13, "height"

    invoke-interface {v1, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    .line 334
    const-string v14, "orientation"

    invoke-interface {v1, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 335
    move-object/from16 v15, p1

    invoke-virtual {v15, v0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v15

    .line 336
    nop

    .line 338
    :goto_4
    :try_start_0
    invoke-interface/range {p2 .. p2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 339
    invoke-virtual {v15}, Landroid/database/sqlite/SQLiteStatement;->clearBindings()V

    .line 340
    const/4 v0, 0x0

    :goto_5
    sget-object v6, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v6, v6

    if-ge v0, v6, :cond_6

    .line 341
    aget v6, v2, v0

    .line 342
    if-ltz v6, :cond_5

    invoke-interface {v1, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v17

    if-eqz v17, :cond_4

    move-object/from16 v17, v2

    goto :goto_6

    .line 343
    :cond_4
    move-object/from16 v17, v2

    add-int/lit8 v2, v0, 0x1

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v2, v6}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    goto :goto_7

    .line 342
    :cond_5
    move-object/from16 v17, v2

    :goto_6
    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v15, v2}, Landroid/database/sqlite/SQLiteStatement;->bindNull(I)V

    .line 340
    :goto_7
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v2, v17

    const/4 v6, 0x1

    goto :goto_5

    .line 345
    :cond_6
    move-object/from16 v17, v2

    const-wide/16 v18, 0x0

    if-ltz v3, :cond_7

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v20

    move v6, v3

    move-wide/from16 v2, v20

    goto :goto_8

    :cond_7
    move v6, v3

    move-wide/from16 v2, v18

    .line 346
    :goto_8
    if-ltz v5, :cond_8

    invoke-interface {v1, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-nez v0, :cond_8

    .line 347
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v20

    move/from16 p1, v6

    move-wide/from16 v26, v20

    move/from16 v20, v5

    move-wide/from16 v5, v26

    goto :goto_9

    :cond_8
    move/from16 v20, v5

    move/from16 p1, v6

    move-wide/from16 v5, v18

    .line 348
    :goto_9
    if-ltz v7, :cond_9

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-nez v0, :cond_9

    .line 349
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v21

    move-wide/from16 v26, v21

    move/from16 v21, v13

    move/from16 v22, v14

    move-wide/from16 v13, v26

    goto :goto_a

    :cond_9
    move/from16 v21, v13

    move/from16 v22, v14

    move-wide/from16 v13, v18

    .line 350
    :goto_a
    sget-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v0, v0

    .line 351
    const/16 v16, 0x1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v15, v0, v2, v3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 352
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v15, v0, v2, v3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 353
    add-int/lit8 v0, v0, 0x1

    cmp-long v23, v5, v18

    if-lez v23, :cond_a

    move/from16 v23, v7

    invoke-static {v5, v6}, Lcom/mahdi/galleryport/SecMediaProvider;->yearOf(J)I

    move-result v7

    move-wide/from16 v24, v2

    int-to-long v2, v7

    goto :goto_b

    :cond_a
    move-wide/from16 v24, v2

    move/from16 v23, v7

    move-wide/from16 v2, v18

    :goto_b
    invoke-virtual {v15, v0, v2, v3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 354
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v15, v0, v5, v6}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 355
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v15, v0, v13, v14}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 356
    add-int/lit8 v0, v0, 0x1

    const/4 v2, 0x0

    if-ltz v8, :cond_b

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_c

    :cond_b
    move-object v3, v2

    :goto_c
    invoke-static {v15, v0, v3}, Lcom/mahdi/galleryport/SecMediaProvider;->bindStr(Landroid/database/sqlite/SQLiteStatement;ILjava/lang/String;)V

    .line 357
    add-int/lit8 v0, v0, 0x1

    if-ltz v9, :cond_c

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    :cond_c
    invoke-static {v15, v0, v2}, Lcom/mahdi/galleryport/SecMediaProvider;->bindStr(Landroid/database/sqlite/SQLiteStatement;ILjava/lang/String;)V

    .line 358
    add-int/lit8 v0, v0, 0x1

    const-string v2, "external_primary"

    invoke-virtual {v15, v0, v2}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 359
    add-int/lit8 v0, v0, 0x1

    if-ltz v10, :cond_d

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    goto :goto_d

    :cond_d
    move-wide/from16 v2, v18

    :goto_d
    invoke-virtual {v15, v0, v2, v3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 360
    add-int/lit8 v0, v0, 0x1

    if-ltz v11, :cond_e

    invoke-interface {v1, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    int-to-long v2, v2

    goto :goto_e

    :cond_e
    move-wide/from16 v2, v18

    :goto_e
    invoke-virtual {v15, v0, v2, v3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 361
    add-int/lit8 v0, v0, 0x1

    if-ltz v12, :cond_f

    invoke-interface {v1, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    int-to-long v2, v2

    goto :goto_f

    :cond_f
    move-wide/from16 v2, v18

    :goto_f
    invoke-virtual {v15, v0, v2, v3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 362
    add-int/lit8 v0, v0, 0x1

    if-ltz v21, :cond_10

    move/from16 v2, v21

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    int-to-long v13, v3

    goto :goto_10

    :cond_10
    move/from16 v2, v21

    move-wide/from16 v13, v18

    :goto_10
    invoke-virtual {v15, v0, v13, v14}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 363
    add-int/lit8 v0, v0, 0x1

    if-ltz v22, :cond_11

    move/from16 v3, v22

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    int-to-long v13, v7

    goto :goto_11

    :cond_11
    move/from16 v3, v22

    move-wide/from16 v13, v18

    :goto_11
    invoke-virtual {v15, v0, v13, v14}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 364
    add-int/lit8 v0, v0, 0x1

    if-ltz v11, :cond_12

    invoke-interface {v1, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    int-to-long v13, v7

    goto :goto_12

    :cond_12
    move-wide/from16 v13, v18

    :goto_12
    invoke-virtual {v15, v0, v13, v14}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 365
    add-int/lit8 v0, v0, 0x1

    move-wide/from16 v13, v24

    invoke-virtual {v15, v0, v13, v14}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 366
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v15, v0, v13, v14}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 367
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v15, v0, v5, v6}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 368
    :try_start_1
    invoke-virtual {v15}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    :catch_0
    move-exception v0

    .line 369
    :goto_13
    move v13, v2

    move v14, v3

    move-object/from16 v2, v17

    move/from16 v5, v20

    move/from16 v7, v23

    const/4 v6, 0x1

    move/from16 v3, p1

    goto/16 :goto_4

    .line 371
    :cond_13
    invoke-virtual {v15}, Landroid/database/sqlite/SQLiteStatement;->close()V

    .line 372
    nop

    .line 373
    move-object/from16 v1, p0

    iput v4, v1, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    .line 374
    return-void

    .line 371
    :catchall_0
    move-exception v0

    move-object/from16 v1, p0

    invoke-virtual {v15}, Landroid/database/sqlite/SQLiteStatement;->close()V

    .line 372
    goto :goto_15

    :goto_14
    throw v0

    :goto_15
    goto :goto_14
.end method

.method private static join(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 738
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 739
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 740
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 741
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private mapPath(Ljava/lang/String;)Landroid/net/Uri;
    .locals 4

    .line 665
    const-string v0, "/images/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 666
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://media/external/images/media"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 667
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 666
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 669
    :cond_0
    const-string v0, "/video/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 670
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://media/external/video/media"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 671
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 670
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 673
    :cond_1
    const-string v0, "/files"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "content://media/external/file"

    if-eqz v1, :cond_2

    .line 674
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 675
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 674
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 677
    :cond_2
    const-string v0, "/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_4

    .line 678
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 679
    const-string v0, "/raw_sql"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-object v3

    .line 680
    :cond_3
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

    .line 682
    :cond_4
    const-string v0, "/gallery/picker"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 683
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 685
    :cond_5
    return-object v3
.end method

.method private static materialise(Landroid/database/Cursor;)Landroid/database/Cursor;
    .locals 7

    .line 449
    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;

    move-result-object v0

    .line 450
    new-instance v1, Landroid/database/MatrixCursor;

    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {v1, v0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    .line 451
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 452
    array-length v2, v0

    new-array v2, v2, [Ljava/lang/Object;

    .line 453
    const/4 v4, 0x0

    :goto_1
    array-length v5, v0

    if-ge v4, v5, :cond_0

    .line 454
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getType(I)I

    move-result v5

    packed-switch v5, :pswitch_data_0

    .line 464
    const/4 v5, 0x0

    aput-object v5, v2, v4

    goto :goto_2

    .line 460
    :pswitch_0
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v5

    aput-object v5, v2, v4

    goto :goto_2

    .line 462
    :pswitch_1
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    goto :goto_2

    .line 458
    :pswitch_2
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v2, v4

    goto :goto_2

    .line 456
    :pswitch_3
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v2, v4

    .line 453
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 467
    :cond_0
    invoke-virtual {v1, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 468
    goto :goto_0

    .line 469
    :cond_1
    nop

    .line 471
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 469
    return-object v1

    .line 471
    :catchall_0
    move-exception v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 472
    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private mediaGeneration()J
    .locals 4

    .line 238
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const-wide/16 v2, -0x1

    if-ge v0, v1, :cond_0

    return-wide v2

    .line 240
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "external"

    invoke-static {v0, v1}, Landroid/provider/MediaStore;->getGeneration(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 241
    :catch_0
    move-exception v0

    .line 242
    return-wide v2
.end method

.method private declared-synchronized mirror()Landroid/database/sqlite/SQLiteDatabase;
    .locals 15

    monitor-enter p0

    .line 247
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 248
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mediaGeneration()J

    move-result-wide v2

    .line 249
    iget-object v4, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-wide/16 v5, 0x0

    if-eqz v4, :cond_1

    cmp-long v4, v2, v5

    if-ltz v4, :cond_1

    iget-wide v7, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbGeneration:J

    cmp-long v4, v2, v7

    if-nez v4, :cond_1

    iget-wide v7, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    sub-long v7, v0, v7

    const-wide/32 v9, 0x493e0

    cmp-long v4, v7, v9

    if-gez v4, :cond_1

    iget v4, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    if-gtz v4, :cond_0

    iget-wide v7, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    sub-long v7, v0, v7

    const-wide/16 v9, 0x3a98

    cmp-long v4, v7, v9

    if-gez v4, :cond_1

    .line 252
    :cond_0
    iget-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit p0

    return-object v0

    .line 254
    :cond_1
    :try_start_1
    iget-object v4, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v4, :cond_2

    cmp-long v4, v2, v5

    if-gez v4, :cond_2

    iget-wide v4, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    sub-long v4, v0, v4

    const-wide/32 v6, 0xea60

    cmp-long v8, v4, v6

    if-gez v8, :cond_2

    iget-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    return-object v0

    .line 255
    :cond_2
    const/4 v4, 0x0

    :try_start_2
    invoke-static {v4}, Landroid/database/sqlite/SQLiteDatabase;->create(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5

    .line 256
    invoke-static {}, Lcom/mahdi/galleryport/SecMediaProvider;->createFilesSql()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 257
    sget-object v6, Lcom/mahdi/galleryport/SecMediaProvider;->AUX_TABLES:[Ljava/lang/String;

    array-length v7, v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    if-ge v9, v7, :cond_3

    aget-object v10, v6, v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 258
    :try_start_3
    invoke-virtual {v5, v10}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 260
    goto :goto_1

    .line 258
    :catch_0
    move-exception v11

    .line 259
    :try_start_4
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
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 257
    :goto_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 262
    :cond_3
    nop

    .line 264
    :try_start_5
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    const-string v6, "external"

    .line 265
    invoke-static {v6}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    sget-object v11, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    const-string v12, "media_type IN (1,3)"

    .line 264
    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-virtual/range {v9 .. v14}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 277
    goto :goto_2

    .line 267
    :catch_1
    move-exception v6

    .line 271
    :try_start_6
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    const-string v6, "external"

    .line 272
    invoke-static {v6}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    const-string v12, "media_type IN (1,3)"

    .line 271
    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-virtual/range {v9 .. v14}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 276
    goto :goto_2

    .line 274
    :catch_2
    move-exception v6

    .line 275
    :try_start_7
    const-string v7, "SecMediaProvider"

    const-string v9, "mirror query failed (permission?)"

    invoke-static {v7, v9, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 278
    :goto_2
    if-eqz v4, :cond_4

    .line 279
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 281
    :try_start_8
    invoke-direct {p0, v5, v4}, Lcom/mahdi/galleryport/SecMediaProvider;->insertRows(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;)V

    .line 282
    invoke-direct {p0, v5}, Lcom/mahdi/galleryport/SecMediaProvider;->fillComputed(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 283
    invoke-direct {p0, v5}, Lcom/mahdi/galleryport/SecMediaProvider;->populateAlbums(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 284
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_3
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 288
    :try_start_9
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 289
    :goto_3
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 290
    goto :goto_5

    .line 288
    :catchall_0
    move-exception v0

    goto :goto_4

    .line 285
    :catch_3
    move-exception v6

    .line 286
    :try_start_a
    const-string v7, "SecMediaProvider"

    const-string v9, "mirror fill failed"

    invoke-static {v7, v9, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 288
    :try_start_b
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    goto :goto_3

    :goto_4
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 289
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 290
    throw v0

    .line 292
    :cond_4
    :goto_5
    iget-object v6, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 293
    iput-object v5, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 294
    iput-wide v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    .line 295
    iput-wide v2, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbGeneration:J

    .line 296
    if-nez v4, :cond_5

    goto :goto_6

    :cond_5
    iget v8, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I

    :goto_6
    iput v8, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbRows:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 300
    if-eqz v6, :cond_6

    if-eq v6, v5, :cond_6

    .line 301
    :try_start_c
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_4
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    goto :goto_7

    :catch_4
    move-exception v0

    .line 303
    :cond_6
    :goto_7
    :try_start_d
    iget-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    monitor-exit p0

    return-object v0

    .line 246
    :catchall_1
    move-exception v0

    monitor-exit p0

    goto :goto_9

    :goto_8
    throw v0

    :goto_9
    goto :goto_8
.end method

.method private static numericName(Ljava/lang/String;)Z
    .locals 1

    .line 596
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 597
    const-string v0, "is_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "__is"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 598
    const-string v0, "_id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 599
    const-string v0, "count"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "type"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 600
    const-string v0, "time"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "date"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 601
    const-string v0, "size"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "width"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 602
    const-string v0, "height"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "duration"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 603
    const-string v0, "order"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "level"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 604
    const-string v0, "status"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "score"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 605
    const-string v0, "group"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "hide"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 606
    const-string v0, "favorite"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "favourite"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 607
    const-string v0, "deleted"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "cloud"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 608
    const-string v0, "year"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "orientation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 597
    :goto_1
    return p0
.end method

.method private static parseSelectColumns(Ljava/lang/String;)[Ljava/lang/String;
    .locals 10

    .line 615
    const-string v0, "_id"

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_0
    const-string v3, "(?is)select\\s+(.*?)\\s+from\\s"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 616
    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 617
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-nez v3, :cond_0

    new-array p0, v2, [Ljava/lang/String;

    aput-object v0, p0, v1

    return-object p0

    .line 618
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 619
    nop

    .line 620
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 621
    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v5, p0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    if-ge v6, v5, :cond_4

    aget-char v8, p0, v6

    .line 622
    const/16 v9, 0x28

    if-ne v8, v9, :cond_1

    add-int/lit8 v7, v7, 0x1

    .line 623
    :cond_1
    const/16 v9, 0x29

    if-ne v8, v9, :cond_2

    add-int/lit8 v7, v7, -0x1

    .line 624
    :cond_2
    const/16 v9, 0x2c

    if-ne v8, v9, :cond_3

    if-nez v7, :cond_3

    .line 625
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 626
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_1

    .line 628
    :cond_3
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 621
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 631
    :cond_4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 632
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 633
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 634
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 635
    const-string v5, "(?is)\\bas\\s+([A-Za-z_]\\w*)$"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    .line 636
    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 637
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 638
    invoke-virtual {v5, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 639
    :cond_5
    const-string v5, "[A-Za-z_]\\w*(\\.[A-Za-z_]\\w*)?"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 640
    const/16 v5, 0x2e

    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    .line 641
    if-ltz v5, :cond_6

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    :cond_6
    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 643
    :cond_7
    :goto_3
    goto :goto_2

    .line 644
    :cond_8
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_9

    new-array p0, v2, [Ljava/lang/String;

    aput-object v0, p0, v1

    return-object p0

    .line 645
    :cond_9
    new-array v3, v1, [Ljava/lang/String;

    invoke-interface {p0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 646
    :catch_0
    move-exception p0

    .line 647
    new-array p0, v2, [Ljava/lang/String;

    aput-object v0, p0, v1

    return-object p0
.end method

.method private populateAlbums(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 9

    .line 403
    const-string v0, " "

    const-string v1, "(__bucketID, __absPath, __Title, folder_id, folder_name, default_cover_path, cover_path, album_order, album_count, __ishide, __dateModified, __albumLevel, __albumType, __volumeName)"

    .line 407
    const-string v2, "SELECT CAST(bucket_id AS INTEGER), \'/storage/emulated/0/\' || TRIM(COALESCE(relative_path,\'\'),\'/\'), bucket_display_name, NULL, NULL, MAX(_data), MAX(_data), 0, COUNT(*), 0, MAX(COALESCE(CAST(date_modified AS INTEGER),0)), 0, 1, \'external_primary\' FROM files WHERE bucket_id IS NOT NULL GROUP BY bucket_id, bucket_display_name"

    .line 415
    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "mxalbum"

    aput-object v6, v4, v5

    const-string v6, "album"

    const/4 v7, 0x1

    aput-object v6, v4, v7

    :goto_0
    if-ge v5, v3, :cond_0

    aget-object v6, v4, v5

    .line 416
    :try_start_0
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
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 418
    goto :goto_1

    :catch_0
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

    .line 415
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 420
    :cond_0
    return-void
.end method

.method private declared-synchronized rawSql(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6

    monitor-enter p0

    .line 505
    :try_start_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 506
    sget-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->ALIAS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 507
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 508
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 509
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 510
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "where"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 511
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "on"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 512
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "left"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 513
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "inner"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 514
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "group"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 515
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "order"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 516
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 519
    :cond_1
    const/4 v1, 0x0

    :goto_1
    const/16 v2, 0x3c

    if-ge v1, v2, :cond_4

    .line 520
    nop

    .line 522
    const/4 v2, 0x0

    :try_start_1
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 523
    invoke-static {v2}, Lcom/mahdi/galleryport/SecMediaProvider;->materialise(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 524
    :catch_0
    move-exception v3

    .line 525
    if-eqz v2, :cond_2

    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catch_1
    move-exception v2

    .line 526
    :cond_2
    :goto_2
    :try_start_3
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 527
    invoke-direct {p0, v2, v0}, Lcom/mahdi/galleryport/SecMediaProvider;->heal(Ljava/lang/String;Ljava/util/Map;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 528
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

    .line 529
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->parseSelectColumns(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object p1

    .line 519
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 533
    :cond_4
    :try_start_4
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->parseSelectColumns(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-object p1

    .line 504
    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method private static safeCursor([Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9

    .line 476
    const-string v0, "_id"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p0, :cond_7

    array-length v3, p0

    if-nez v3, :cond_0

    goto :goto_2

    .line 479
    :cond_0
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 480
    array-length v4, p0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_5

    aget-object v6, p0, v5

    .line 481
    if-nez v6, :cond_1

    goto :goto_1

    .line 482
    :cond_1
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 483
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    const-string v8, " as "

    invoke-virtual {v7, v8}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v7

    .line 484
    if-ltz v7, :cond_2

    add-int/lit8 v7, v7, 0x4

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 485
    :cond_2
    const/16 v7, 0x2e

    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    .line 486
    if-ltz v7, :cond_3

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 487
    :cond_3
    const-string v7, "[^A-Za-z0-9_]"

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 488
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    invoke-virtual {v3, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 480
    :cond_4
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 490
    :cond_5
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_6

    new-instance p0, Landroid/database/MatrixCursor;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    invoke-direct {p0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p0

    .line 491
    :cond_6
    new-instance p0, Landroid/database/MatrixCursor;

    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/LinkedHashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p0

    .line 477
    :cond_7
    :goto_2
    new-instance p0, Landroid/database/MatrixCursor;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    invoke-direct {p0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p0
.end method

.method private static yearOf(J)I
    .locals 1

    .line 732
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 733
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 734
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 0

    .line 653
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    return-object p1
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 2

    .line 706
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 707
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return v0

    .line 709
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 710
    invoke-virtual {v1, p1, p2, p3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 709
    return p1

    .line 711
    :catch_0
    move-exception p1

    .line 712
    const-string p2, "SecMediaProvider"

    const-string p3, "delete failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 713
    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    .line 689
    const-string p1, "vnd.android.cursor.dir/secmedia"

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 2

    .line 694
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 695
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return-object v0

    .line 697
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 698
    :catch_0
    move-exception p1

    .line 699
    const-string p2, "SecMediaProvider"

    const-string v1, "insert failed"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 700
    return-object v0
.end method

.method public onCreate()Z
    .locals 1

    .line 212
    const/4 v0, 0x1

    return v0
.end method

.method public openFile(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 659
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-direct {p0, v0}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 660
    if-eqz v0, :cond_1

    .line 661
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v0, p2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    return-object p1

    .line 660
    :cond_1
    new-instance p2, Ljava/io/FileNotFoundException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6

    .line 425
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 427
    :goto_0
    :try_start_0
    const-string v1, "raw_sql"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 428
    if-eqz p3, :cond_2

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_1

    goto :goto_1

    .line 431
    :cond_1
    invoke-direct {p0, p3, p4}, Lcom/mahdi/galleryport/SecMediaProvider;->rawSql(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1

    .line 429
    :cond_2
    :goto_1
    invoke-static {p2}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1

    .line 433
    :cond_3
    invoke-direct {p0, v0}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 434
    if-eqz v1, :cond_4

    .line 435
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

    .line 438
    if-eqz p4, :cond_4

    invoke-static {p4}, Lcom/mahdi/galleryport/SecMediaProvider;->materialise(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 442
    :cond_4
    goto :goto_2

    .line 440
    :catch_0
    move-exception p4

    .line 441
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

    .line 443
    :goto_2
    invoke-static {p2}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 2

    .line 720
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 721
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return v0

    .line 723
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 724
    invoke-virtual {v1, p1, p2, p3, p4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 723
    return p1

    .line 725
    :catch_0
    move-exception p1

    .line 726
    const-string p2, "SecMediaProvider"

    const-string p3, "update failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 727
    return v0
.end method
