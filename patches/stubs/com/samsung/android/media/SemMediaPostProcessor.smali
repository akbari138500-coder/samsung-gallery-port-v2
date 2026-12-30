# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public Lcom/samsung/android/media/SemMediaPostProcessor;
.super Ljava/lang/Object;


.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public configure(Lcom/samsung/android/media/SemMediaPostProcessor$ProcessingFormat;Landroid/view/Surface;)V
    .locals 2
    return-void
.end method

.method public static createByType(I)Lcom/samsung/android/media/SemMediaPostProcessor;
    .locals 2
    new-instance v0, Lcom/samsung/android/media/SemMediaPostProcessor;
    invoke-direct {v0}, Lcom/samsung/android/media/SemMediaPostProcessor;-><init>()V
    return-object v0
.end method

.method public createInputSurface()Landroid/view/Surface;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public dequeueOutputBuffer(Lcom/samsung/android/media/SemMediaPostProcessor$BufferInfo;J)Ljava/nio/ByteBuffer;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public release()V
    .locals 2
    return-void
.end method

.method public renderAndReleaseOutputBuffer(IJJ)V
    .locals 2
    return-void
.end method

.method public signalEndOfInputStream()V
    .locals 2
    return-void
.end method

