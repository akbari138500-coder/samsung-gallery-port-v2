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


# direct methods
.method static constructor <clinit>()V
    .registers 25

    .line 56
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

    .line 71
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

    .line 93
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

    .line 144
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

    .line 194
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

    .line 436
    nop

    .line 437
    const-string v0, "no such column: ([A-Za-z0-9_$.]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->NO_COL:Ljava/util/regex/Pattern;

    .line 438
    nop

    .line 439
    const-string v0, "no such table: ([A-Za-z0-9_$]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->NO_TABLE:Ljava/util/regex/Pattern;

    .line 440
    const-string v0, "(?i)\\b(?:from|join)\\s+([A-Za-z_]\\w*)(?:\\s+(?:as\\s+)?([A-Za-z_]\\w*))?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->ALIAS:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 50
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 53
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    return-void
.end method

.method private static createFilesSql()Ljava/lang/String;
    .registers 12

    .line 210
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 211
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

    .line 212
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

    .line 213
    array-length v7, v6

    const/4 v8, 0x0

    :goto_3e
    if-ge v8, v7, :cond_6f

    aget-object v9, v6, v8

    .line 214
    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    aget-object v10, v10, v3

    .line 215
    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11, v9}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_6c

    .line 216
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

    .line 213
    :cond_6c
    add-int/lit8 v8, v8, 0x1

    goto :goto_3e

    .line 212
    :cond_6f
    add-int/lit8 v4, v4, 0x1

    goto :goto_38

    .line 220
    :cond_72
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CREATE TABLE files ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 221
    nop

    .line 222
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

    .line 223
    if-nez v5, :cond_95

    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    :cond_95
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    nop

    .line 226
    const/4 v5, 0x0

    goto :goto_82

    .line 227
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

    .line 327
    :try_start_0
    const-string v0, "UPDATE files SET datetime=COALESCE(NULLIF(CAST(datetime AS INTEGER),0),CAST(date_modified AS INTEGER)*1000,CAST(date_added AS INTEGER)*1000), __dateTaken=datetime, __deleteType=0, __storageType=0, __relativePath=relative_path, __dateAdded=COALESCE(CAST(date_added AS INTEGER),0), __size=COALESCE(CAST(_size AS INTEGER),0), __mimeType=mime_type, __latitude=CAST(latitude AS REAL), __longitude=CAST(longitude AS REAL), __isFavourite=COALESCE(CAST(is_favorite AS INTEGER),0), __ownerPackage=owner_package_name, __originPath=_data, __originTitle=_display_name, __albumID=COALESCE(CAST(bucket_id AS INTEGER),0), __albumName=bucket_display_name, __fileDuration=COALESCE(CAST(duration AS INTEGER),0), __secMediaId=COALESCE(CAST(_id AS INTEGER),0)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    .line 341
    goto :goto_e

    :catch_6
    move-exception p1

    const-string v0, "SecMediaProvider"

    const-string v1, "fill __ cols failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 342
    :goto_e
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

    .line 479
    const-string v0, " "

    const-string v1, " ADD COLUMN "

    const-string v2, "ALTER TABLE "

    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->NO_COL:Ljava/util/regex/Pattern;

    invoke-virtual {v3, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 480
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    const-string v5, "[A-Za-z_]\\w*"

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_b4

    .line 481
    invoke-virtual {v3, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 482
    nop

    .line 483
    const/16 v3, 0x2e

    invoke-virtual {p1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 484
    const-string v4, "files"

    if-ltz v3, :cond_3f

    .line 485
    invoke-virtual {p1, v6, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 486
    add-int/2addr v3, v7

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 487
    invoke-interface {p2, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3f

    invoke-interface {p2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    .line 489
    :cond_3f
    invoke-virtual {p1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_46

    return v6

    .line 490
    :cond_46
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->numericName(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4f

    const-string p2, "INTEGER DEFAULT 0"

    goto :goto_51

    :cond_4f
    const-string p2, "TEXT"

    .line 494
    :goto_51
    :try_start_51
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
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_79} :catch_7a

    .line 496
    return v7

    .line 497
    :catch_7a
    move-exception v3

    .line 498
    nop

    .line 499
    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->TABLES:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_80
    if-ge v6, v4, :cond_b3

    aget-object v8, v3, v6

    .line 501
    :try_start_84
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
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_ac} :catch_af

    .line 503
    nop

    .line 504
    const/4 v5, 0x1

    goto :goto_b0

    :catch_af
    move-exception v8

    .line 499
    :goto_b0
    add-int/lit8 v6, v6, 0x1

    goto :goto_80

    .line 506
    :cond_b3
    return v5

    .line 508
    :cond_b4
    sget-object p2, Lcom/mahdi/galleryport/SecMediaProvider;->NO_TABLE:Ljava/util/regex/Pattern;

    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 509
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p2

    if-eqz p2, :cond_ee

    .line 510
    invoke-virtual {p1, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 511
    invoke-virtual {p1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_cb

    return v6

    .line 513
    :cond_cb
    :try_start_cb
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
    :try_end_eb
    .catch Ljava/lang/Exception; {:try_start_cb .. :try_end_eb} :catch_ec

    .line 518
    return v7

    .line 519
    :catch_ec
    move-exception p1

    .line 520
    return v6

    .line 523
    :cond_ee
    return v6
.end method

.method private insertRows(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;)V
    .registers 29

    .line 268
    move-object/from16 v1, p2

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 269
    sget-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v3, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_c
    if-ge v5, v3, :cond_16

    aget-object v6, v0, v5

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_c

    .line 270
    :cond_16
    const/16 v0, 0x11

    new-array v3, v0, [Ljava/lang/String;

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

    .line 274
    const/4 v5, 0x0

    :goto_78
    if-ge v5, v0, :cond_82

    aget-object v7, v3, v5

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_78

    .line 275
    :cond_82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 276
    const/4 v3, 0x0

    :goto_88
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_96

    const-string v5, "?,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_88

    .line 277
    :cond_96
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    sub-int/2addr v3, v6

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 278
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "INSERT INTO files ("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Lcom/mahdi/galleryport/SecMediaProvider;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ") VALUES ("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 280
    const-string v0, "_id"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 281
    const-string v0, "date_taken"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 282
    const-string v0, "date_modified"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 283
    const-string v0, "_display_name"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 284
    const-string v0, "_data"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 285
    const-string v0, "bucket_id"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 286
    const-string v0, "media_type"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 287
    const-string v0, "width"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 288
    const-string v0, "height"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    .line 289
    const-string v0, "orientation"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 290
    :goto_101
    invoke-interface/range {p2 .. p2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_22f

    .line 291
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Object;

    .line 292
    const/4 v15, 0x0

    :goto_10e
    sget-object v4, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v4, v4

    const/16 v16, 0x0

    if-ge v15, v4, :cond_130

    .line 293
    sget-object v4, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    aget-object v4, v4, v15

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 294
    if-ltz v4, :cond_12a

    invoke-interface {v1, v4}, Landroid/database/Cursor;->isNull(I)Z

    move-result v17

    if-eqz v17, :cond_126

    goto :goto_12a

    :cond_126
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v16

    :cond_12a
    :goto_12a
    aput-object v16, v0, v15

    .line 292
    add-int/lit8 v15, v15, 0x1

    const/4 v4, 0x0

    goto :goto_10e

    .line 296
    :cond_130
    const-wide/16 v17, 0x0

    if-ltz v5, :cond_139

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    goto :goto_13b

    :cond_139
    move-wide/from16 v19, v17

    .line 297
    :goto_13b
    if-ltz v6, :cond_148

    invoke-interface {v1, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-nez v4, :cond_148

    .line 298
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v21

    goto :goto_14a

    :cond_148
    move-wide/from16 v21, v17

    .line 299
    :goto_14a
    if-ltz v7, :cond_157

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-nez v4, :cond_157

    .line 300
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v23

    goto :goto_159

    :cond_157
    move-wide/from16 v23, v17

    .line 301
    :goto_159
    sget-object v4, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v4, v4

    .line 302
    add-int/lit8 v15, v4, 0x1

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v25

    aput-object v25, v0, v4

    .line 303
    add-int/lit8 v4, v15, 0x1

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v25

    aput-object v25, v0, v15

    .line 304
    add-int/lit8 v15, v4, 0x1

    cmp-long v25, v21, v17

    if-lez v25, :cond_177

    invoke-static/range {v21 .. v22}, Lcom/mahdi/galleryport/SecMediaProvider;->yearOf(J)I

    move-result v25

    goto :goto_179

    :cond_177
    const/16 v25, 0x0

    :goto_179
    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    aput-object v25, v0, v4

    .line 305
    add-int/lit8 v4, v15, 0x1

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v25

    aput-object v25, v0, v15

    .line 306
    add-int/lit8 v15, v4, 0x1

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v23

    aput-object v23, v0, v4

    .line 307
    add-int/lit8 v4, v15, 0x1

    if-ltz v8, :cond_198

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v23

    goto :goto_19a

    :cond_198
    move-object/from16 v23, v16

    :goto_19a
    aput-object v23, v0, v15

    .line 308
    add-int/lit8 v15, v4, 0x1

    if-ltz v9, :cond_1a4

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v16

    :cond_1a4
    aput-object v16, v0, v4

    .line 309
    add-int/lit8 v4, v15, 0x1

    const-string v16, "external_primary"

    aput-object v16, v0, v15

    .line 310
    add-int/lit8 v15, v4, 0x1

    if-ltz v10, :cond_1b4

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v17

    :cond_1b4
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    aput-object v16, v0, v4

    .line 311
    add-int/lit8 v4, v15, 0x1

    if-ltz v11, :cond_1c3

    invoke-interface {v1, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    goto :goto_1c5

    :cond_1c3
    const/16 v16, 0x0

    :goto_1c5
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v0, v15

    .line 312
    add-int/lit8 v15, v4, 0x1

    if-ltz v12, :cond_1d4

    invoke-interface {v1, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    goto :goto_1d6

    :cond_1d4
    const/16 v16, 0x0

    :goto_1d6
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v0, v4

    .line 313
    add-int/lit8 v4, v15, 0x1

    if-ltz v13, :cond_1e5

    invoke-interface {v1, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    goto :goto_1e7

    :cond_1e5
    const/16 v16, 0x0

    :goto_1e7
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v0, v15

    .line 314
    add-int/lit8 v15, v4, 0x1

    if-ltz v14, :cond_1f6

    invoke-interface {v1, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    goto :goto_1f8

    :cond_1f6
    const/16 v16, 0x0

    :goto_1f8
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v0, v4

    .line 315
    add-int/lit8 v4, v15, 0x1

    if-ltz v11, :cond_207

    invoke-interface {v1, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    goto :goto_209

    :cond_207
    const/16 v16, 0x0

    :goto_209
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v0, v15

    .line 316
    add-int/lit8 v15, v4, 0x1

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    aput-object v16, v0, v4

    .line 317
    add-int/lit8 v4, v15, 0x1

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    aput-object v16, v0, v15

    .line 318
    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    aput-object v15, v0, v4

    .line 319
    move-object/from16 v4, p1

    :try_start_227
    invoke-virtual {v4, v3, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_22a
    .catch Ljava/lang/Exception; {:try_start_227 .. :try_end_22a} :catch_22b

    goto :goto_22c

    :catch_22b
    move-exception v0

    .line 320
    :goto_22c
    const/4 v4, 0x0

    goto/16 :goto_101

    .line 321
    :cond_22f
    return-void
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

    .line 669
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 670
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

    .line 671
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 672
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private mapPath(Ljava/lang/String;)Landroid/net/Uri;
    .registers 6

    .line 596
    const-string v0, "/images/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 597
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://media/external/images/media"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 598
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 597
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 600
    :cond_28
    const-string v0, "/video/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 601
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://media/external/video/media"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 602
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 601
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 604
    :cond_50
    const-string v0, "/files"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "content://media/external/file"

    if-eqz v1, :cond_78

    .line 605
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 606
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 605
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 608
    :cond_78
    const-string v0, "/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_a8

    .line 609
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 610
    const-string v0, "/raw_sql"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_92

    return-object v3

    .line 611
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

    .line 613
    :cond_a8
    const-string v0, "/gallery/picker"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b5

    .line 614
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 616
    :cond_b5
    return-object v3
.end method

.method private static materialise(Landroid/database/Cursor;)Landroid/database/Cursor;
    .registers 8

    .line 391
    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;

    move-result-object v0

    .line 392
    new-instance v1, Landroid/database/MatrixCursor;

    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {v1, v0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    .line 393
    :goto_12
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_54

    .line 394
    array-length v2, v0

    new-array v2, v2, [Ljava/lang/Object;

    .line 395
    const/4 v4, 0x0

    :goto_1c
    array-length v5, v0

    if-ge v4, v5, :cond_50

    .line 396
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getType(I)I

    move-result v5

    packed-switch v5, :pswitch_data_60

    .line 406
    const/4 v5, 0x0

    aput-object v5, v2, v4

    goto :goto_4d

    .line 402
    :pswitch_2a
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v5

    aput-object v5, v2, v4

    goto :goto_4d

    .line 404
    :pswitch_31
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    goto :goto_4d

    .line 400
    :pswitch_38
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v2, v4

    goto :goto_4d

    .line 398
    :pswitch_43
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v2, v4

    .line 395
    :goto_4d
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    .line 409
    :cond_50
    invoke-virtual {v1, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_53
    .catchall {:try_start_0 .. :try_end_53} :catchall_59

    .line 410
    goto :goto_12

    .line 411
    :cond_54
    nop

    .line 413
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 411
    return-object v1

    .line 413
    :catchall_59
    move-exception v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 414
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

.method private declared-synchronized mirror()Landroid/database/sqlite/SQLiteDatabase;
    .registers 13

    monitor-enter p0

    .line 231
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 232
    iget-object v2, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v2, :cond_17

    iget-wide v2, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3a98

    cmp-long v6, v2, v4

    if-gez v6, :cond_17

    iget-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_a1

    monitor-exit p0

    return-object v0

    .line 233
    :cond_17
    const/4 v2, 0x0

    :try_start_18
    invoke-static {v2}, Landroid/database/sqlite/SQLiteDatabase;->create(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    .line 234
    invoke-static {}, Lcom/mahdi/galleryport/SecMediaProvider;->createFilesSql()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 235
    sget-object v4, Lcom/mahdi/galleryport/SecMediaProvider;->AUX_TABLES:[Ljava/lang/String;

    array-length v5, v4

    const/4 v6, 0x0

    :goto_27
    if-ge v6, v5, :cond_4b

    aget-object v7, v4, v6
    :try_end_2b
    .catchall {:try_start_18 .. :try_end_2b} :catchall_a1

    .line 236
    :try_start_2b
    invoke-virtual {v3, v7}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2e} :catch_2f
    .catchall {:try_start_2b .. :try_end_2e} :catchall_a1

    .line 238
    goto :goto_48

    .line 236
    :catch_2f
    move-exception v8

    .line 237
    :try_start_30
    const-string v9, "SecMediaProvider"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "aux table failed: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v9, v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_48
    .catchall {:try_start_30 .. :try_end_48} :catchall_a1

    .line 235
    :goto_48
    add-int/lit8 v6, v6, 0x1

    goto :goto_27

    .line 240
    :cond_4b
    nop

    .line 242
    :try_start_4c
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v4, "external"

    .line 243
    invoke-static {v4}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    const-string v8, "media_type IN (1,3)"

    .line 242
    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_63} :catch_64
    .catchall {:try_start_4c .. :try_end_63} :catchall_a1

    .line 247
    goto :goto_6c

    .line 245
    :catch_64
    move-exception v4

    .line 246
    :try_start_65
    const-string v5, "SecMediaProvider"

    const-string v6, "mirror query failed (permission?)"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 248
    :goto_6c
    if-eqz v2, :cond_99

    .line 249
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_71
    .catchall {:try_start_65 .. :try_end_71} :catchall_a1

    .line 251
    :try_start_71
    invoke-direct {p0, v3, v2}, Lcom/mahdi/galleryport/SecMediaProvider;->insertRows(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;)V

    .line 252
    invoke-direct {p0, v3}, Lcom/mahdi/galleryport/SecMediaProvider;->fillComputed(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 253
    invoke-direct {p0, v3}, Lcom/mahdi/galleryport/SecMediaProvider;->populateAlbums(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 254
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_7d} :catch_86
    .catchall {:try_start_71 .. :try_end_7d} :catchall_84

    .line 258
    :try_start_7d
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 259
    :goto_80
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_83
    .catchall {:try_start_7d .. :try_end_83} :catchall_a1

    .line 260
    goto :goto_99

    .line 258
    :catchall_84
    move-exception v0

    goto :goto_92

    .line 255
    :catch_86
    move-exception v4

    .line 256
    :try_start_87
    const-string v5, "SecMediaProvider"

    const-string v6, "mirror fill failed"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_8e
    .catchall {:try_start_87 .. :try_end_8e} :catchall_84

    .line 258
    :try_start_8e
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    goto :goto_80

    :goto_92
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 259
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 260
    throw v0

    .line 262
    :cond_99
    :goto_99
    iput-object v3, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 263
    iput-wide v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    .line 264
    iget-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_9f
    .catchall {:try_start_8e .. :try_end_9f} :catchall_a1

    monitor-exit p0

    return-object v0

    .line 230
    :catchall_a1
    move-exception v0

    monitor-exit p0

    goto :goto_a5

    :goto_a4
    throw v0

    :goto_a5
    goto :goto_a4
.end method

.method private static numericName(Ljava/lang/String;)Z
    .registers 2

    .line 527
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 528
    const-string v0, "is_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "__is"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 529
    const-string v0, "_id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 530
    const-string v0, "count"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "type"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 531
    const-string v0, "time"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "date"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 532
    const-string v0, "size"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "width"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 533
    const-string v0, "height"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "duration"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 534
    const-string v0, "order"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "level"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 535
    const-string v0, "status"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "score"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 536
    const-string v0, "group"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "hide"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 537
    const-string v0, "favorite"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "favourite"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 538
    const-string v0, "deleted"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "cloud"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 539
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

    .line 528
    :goto_c8
    return p0
.end method

.method private static parseSelectColumns(Ljava/lang/String;)[Ljava/lang/String;
    .registers 11

    .line 546
    const-string v0, "_id"

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_4
    const-string v3, "(?is)select\\s+(.*?)\\s+from\\s"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 547
    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 548
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-nez v3, :cond_19

    new-array p0, v2, [Ljava/lang/String;

    aput-object v0, p0, v1

    return-object p0

    .line 549
    :cond_19
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 550
    nop

    .line 551
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 552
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

    .line 553
    const/16 v9, 0x28

    if-ne v8, v9, :cond_39

    add-int/lit8 v7, v7, 0x1

    .line 554
    :cond_39
    const/16 v9, 0x29

    if-ne v8, v9, :cond_3f

    add-int/lit8 v7, v7, -0x1

    .line 555
    :cond_3f
    const/16 v9, 0x2c

    if-ne v8, v9, :cond_50

    if-nez v7, :cond_50

    .line 556
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 557
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_53

    .line 559
    :cond_50
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 552
    :goto_53
    add-int/lit8 v6, v6, 0x1

    goto :goto_2f

    .line 562
    :cond_56
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 563
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 564
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_66
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 565
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 566
    const-string v5, "(?is)\\bas\\s+([A-Za-z_]\\w*)$"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    .line 567
    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 568
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_8e

    .line 569
    invoke-virtual {v5, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a7

    .line 570
    :cond_8e
    const-string v5, "[A-Za-z_]\\w*(\\.[A-Za-z_]\\w*)?"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a7

    .line 571
    const/16 v5, 0x2e

    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    .line 572
    if-ltz v5, :cond_a4

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    :cond_a4
    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 574
    :cond_a7
    :goto_a7
    goto :goto_66

    .line 575
    :cond_a8
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_b3

    new-array p0, v2, [Ljava/lang/String;

    aput-object v0, p0, v1

    return-object p0

    .line 576
    :cond_b3
    new-array v3, v1, [Ljava/lang/String;

    invoke-interface {p0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;
    :try_end_bb
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_bb} :catch_bc

    return-object p0

    .line 577
    :catch_bc
    move-exception p0

    .line 578
    new-array p0, v2, [Ljava/lang/String;

    aput-object v0, p0, v1

    return-object p0
.end method

.method private populateAlbums(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 11

    .line 345
    const-string v0, " "

    const-string v1, "(__bucketID, __absPath, __Title, folder_id, folder_name, default_cover_path, cover_path, album_order, album_count, __ishide, __dateModified, __albumLevel, __albumType, __volumeName)"

    .line 349
    const-string v2, "SELECT CAST(bucket_id AS INTEGER), \'/storage/emulated/0/\' || TRIM(COALESCE(relative_path,\'\'),\'/\'), bucket_display_name, NULL, NULL, MAX(_data), MAX(_data), 0, COUNT(*), 0, MAX(COALESCE(CAST(date_modified AS INTEGER),0)), 0, 1, \'external_primary\' FROM files WHERE bucket_id IS NOT NULL GROUP BY bucket_id, bucket_display_name"

    .line 357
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

    .line 358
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

    .line 360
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

    .line 357
    :goto_57
    add-int/lit8 v5, v5, 0x1

    goto :goto_13

    .line 362
    :cond_5a
    return-void
.end method

.method private declared-synchronized rawSql(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .registers 9

    monitor-enter p0

    .line 447
    :try_start_1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 448
    sget-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->ALIAS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 449
    :cond_c
    :goto_c
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_81

    .line 450
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_c

    .line 452
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "where"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 453
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "on"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 454
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "left"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 455
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "inner"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 456
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "group"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 457
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "order"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 458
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

    .line 461
    :cond_81
    const/4 v1, 0x0

    :goto_82
    const/16 v2, 0x3c

    if-ge v1, v2, :cond_db

    .line 462
    nop

    .line 464
    const/4 v2, 0x0

    :try_start_88
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 465
    invoke-static {v2}, Lcom/mahdi/galleryport/SecMediaProvider;->materialise(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_88 .. :try_end_94} :catch_96
    .catchall {:try_start_88 .. :try_end_94} :catchall_e5

    monitor-exit p0

    return-object p1

    .line 466
    :catch_96
    move-exception v3

    .line 467
    if-eqz v2, :cond_9e

    :try_start_99
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_9c
    .catch Ljava/lang/Exception; {:try_start_99 .. :try_end_9c} :catch_9d
    .catchall {:try_start_99 .. :try_end_9c} :catchall_e5

    goto :goto_9e

    :catch_9d
    move-exception v2

    .line 468
    :cond_9e
    :goto_9e
    :try_start_9e
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 469
    invoke-direct {p0, v2, v0}, Lcom/mahdi/galleryport/SecMediaProvider;->heal(Ljava/lang/String;Ljava/util/Map;)Z

    move-result v3

    if-nez v3, :cond_d8

    .line 470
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

    .line 471
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->parseSelectColumns(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_d6
    .catchall {:try_start_9e .. :try_end_d6} :catchall_e5

    monitor-exit p0

    return-object p1

    .line 461
    :cond_d8
    add-int/lit8 v1, v1, 0x1

    goto :goto_82

    .line 475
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

    .line 446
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

    .line 418
    const-string v0, "_id"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p0, :cond_72

    array-length v3, p0

    if-nez v3, :cond_a

    goto :goto_72

    .line 421
    :cond_a
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 422
    array-length v4, p0

    const/4 v5, 0x0

    :goto_11
    if-ge v5, v4, :cond_54

    aget-object v6, p0, v5

    .line 423
    if-nez v6, :cond_18

    goto :goto_51

    .line 424
    :cond_18
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 425
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    const-string v8, " as "

    invoke-virtual {v7, v8}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v7

    .line 426
    if-ltz v7, :cond_32

    add-int/lit8 v7, v7, 0x4

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 427
    :cond_32
    const/16 v7, 0x2e

    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    .line 428
    if-ltz v7, :cond_40

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 429
    :cond_40
    const-string v7, "[^A-Za-z0-9_]"

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 430
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_51

    invoke-virtual {v3, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 422
    :cond_51
    :goto_51
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 432
    :cond_54
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_64

    new-instance p0, Landroid/database/MatrixCursor;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    invoke-direct {p0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p0

    .line 433
    :cond_64
    new-instance p0, Landroid/database/MatrixCursor;

    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/LinkedHashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p0

    .line 419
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

    .line 663
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 664
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 665
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 4

    .line 584
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    return-object p1
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 6

    .line 637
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

    .line 638
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return v0

    .line 640
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 641
    invoke-virtual {v1, p1, p2, p3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_21} :catch_22

    .line 640
    return p1

    .line 642
    :catch_22
    move-exception p1

    .line 643
    const-string p2, "SecMediaProvider"

    const-string p3, "delete failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 644
    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    .line 620
    const-string p1, "vnd.android.cursor.dir/secmedia"

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 5

    .line 625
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

    .line 626
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return-object v0

    .line 628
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

    .line 629
    :catch_22
    move-exception p1

    .line 630
    const-string p2, "SecMediaProvider"

    const-string v1, "insert failed"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 631
    return-object v0
.end method

.method public onCreate()Z
    .registers 2

    .line 205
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

    .line 590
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

    .line 591
    if-eqz v0, :cond_20

    .line 592
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v0, p2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    return-object p1

    .line 591
    :cond_20
    new-instance p2, Ljava/io/FileNotFoundException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 12

    .line 367
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string v0, ""

    goto :goto_d

    :cond_9
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 369
    :goto_d
    :try_start_d
    const-string v1, "raw_sql"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 370
    if-eqz p3, :cond_27

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_22

    goto :goto_27

    .line 373
    :cond_22
    invoke-direct {p0, p3, p4}, Lcom/mahdi/galleryport/SecMediaProvider;->rawSql(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1

    .line 371
    :cond_27
    :goto_27
    invoke-static {p2}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1

    .line 375
    :cond_2c
    invoke-direct {p0, v0}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 376
    if-eqz v1, :cond_49

    .line 377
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

    .line 380
    if-eqz p4, :cond_49

    invoke-static {p4}, Lcom/mahdi/galleryport/SecMediaProvider;->materialise(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_48} :catch_4a

    return-object p1

    .line 384
    :cond_49
    goto :goto_6d

    .line 382
    :catch_4a
    move-exception p4

    .line 383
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

    .line 385
    :goto_6d
    invoke-static {p2}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 7

    .line 651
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

    .line 652
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return v0

    .line 654
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 655
    invoke-virtual {v1, p1, p2, p3, p4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_21} :catch_22

    .line 654
    return p1

    .line 656
    :catch_22
    move-exception p1

    .line 657
    const-string p2, "SecMediaProvider"

    const-string p3, "update failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 658
    return v0
.end method
