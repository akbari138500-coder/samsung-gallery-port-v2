# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public Lcom/samsung/android/motionphoto/core/MPSurfaceReader;
.super Ljava/lang/Object;


.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public acquireNextImage()Lcom/samsung/android/motionphoto/core/MPSurfaceReader$MPSurfaceImage;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public close()V
    .locals 2
    return-void
.end method

.method public getSurface()Landroid/view/Surface;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public static of(IIIIJ)Lcom/samsung/android/motionphoto/core/MPSurfaceReader;
    .locals 2
    new-instance v0, Lcom/samsung/android/motionphoto/core/MPSurfaceReader;
    invoke-direct {v0}, Lcom/samsung/android/motionphoto/core/MPSurfaceReader;-><init>()V
    return-object v0
.end method

.method public setOnImageAvailableListener(Lcom/samsung/android/motionphoto/core/MPSurfaceReader$OnImageAvailableListener;Landroid/os/Handler;)V
    .locals 2
    return-void
.end method

