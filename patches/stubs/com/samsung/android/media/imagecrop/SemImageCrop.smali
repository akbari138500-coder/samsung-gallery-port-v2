# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public Lcom/samsung/android/media/imagecrop/SemImageCrop;
.super Ljava/lang/Object;


.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public crop(Ljava/io/FileDescriptor;Landroid/graphics/Rect;)Lcom/samsung/android/media/imagecrop/SemCroppedImageInfo;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public static getInstance()Lcom/samsung/android/media/imagecrop/SemImageCrop;
    .locals 2
    new-instance v0, Lcom/samsung/android/media/imagecrop/SemImageCrop;
    invoke-direct {v0}, Lcom/samsung/android/media/imagecrop/SemImageCrop;-><init>()V
    return-object v0
.end method

.method public getSupportedFormat()[I
    .locals 2
    const/4 v0, 0x0
    new-array v0, v0, [I
    return-object v0
.end method

