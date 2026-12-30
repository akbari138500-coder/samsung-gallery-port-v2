# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public Lcom/samsung/android/media/SemBitmapRegionDecoder;
.super Ljava/lang/Object;


.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getHeight()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getWidth()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public isRecycled()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public static newInstance(Ljava/lang/String;)Lcom/samsung/android/media/SemBitmapRegionDecoder;
    .locals 2
    new-instance v0, Lcom/samsung/android/media/SemBitmapRegionDecoder;
    invoke-direct {v0}, Lcom/samsung/android/media/SemBitmapRegionDecoder;-><init>()V
    return-object v0
.end method

.method public static newInstance([BII)Lcom/samsung/android/media/SemBitmapRegionDecoder;
    .locals 2
    new-instance v0, Lcom/samsung/android/media/SemBitmapRegionDecoder;
    invoke-direct {v0}, Lcom/samsung/android/media/SemBitmapRegionDecoder;-><init>()V
    return-object v0
.end method

.method public recycle()V
    .locals 2
    return-void
.end method

