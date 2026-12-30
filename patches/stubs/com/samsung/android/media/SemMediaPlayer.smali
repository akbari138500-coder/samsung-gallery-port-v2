# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public Lcom/samsung/android/media/SemMediaPlayer;
.super Ljava/lang/Object;


.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getCurrentFrame(II)Landroid/graphics/Bitmap;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getCurrentFrame(III)Landroid/graphics/Bitmap;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getCurrentPosition()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getDuration()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getLastRenderedVideoPosition()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getPlaybackParams()Landroid/media/PlaybackParams;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getSuperSlowRegions()[Lcom/samsung/android/media/SemMediaPlayer$SuperSlowRegion;
    .locals 2
    const/4 v0, 0x0
    new-array v0, v0, [Lcom/samsung/android/media/SemMediaPlayer$SuperSlowRegion;
    return-object v0
.end method

.method public getTrackInfo()[Lcom/samsung/android/media/SemMediaPlayer$TrackInfo;
    .locals 2
    const/4 v0, 0x0
    new-array v0, v0, [Lcom/samsung/android/media/SemMediaPlayer$TrackInfo;
    return-object v0
.end method

.method public init(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 2
    return-void
.end method

.method public init(Ljava/io/FileDescriptor;)V
    .locals 2
    return-void
.end method

.method public init(Ljava/io/FileDescriptor;JJ)V
    .locals 2
    return-void
.end method

.method public isPlaying()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public pause()V
    .locals 2
    return-void
.end method

.method public release()V
    .locals 2
    return-void
.end method

.method public reset()V
    .locals 2
    return-void
.end method

.method public seekTo(I)V
    .locals 2
    return-void
.end method

.method public seekTo(II)V
    .locals 2
    return-void
.end method

.method public setAudioVolumeFade(IIIII)V
    .locals 2
    return-void
.end method

.method public setBackgroundMusic(Lcom/samsung/android/media/SemBackgroundMusic;)V
    .locals 2
    return-void
.end method

.method public setDisplay(Landroid/view/SurfaceHolder;)V
    .locals 2
    return-void
.end method

.method public setDynamicViewingConfigurations(Ljava/util/List;)V
    .locals 2
    return-void
.end method

.method public setDynamicViewingConfigurations(Ljava/util/List;Z)V
    .locals 2
    return-void
.end method

.method public setLooping(Z)V
    .locals 2
    return-void
.end method

.method public setOnErrorListener(Lcom/samsung/android/media/SemMediaPlayer$OnErrorListener;)V
    .locals 2
    return-void
.end method

.method public setOnInfoListener(Lcom/samsung/android/media/SemMediaPlayer$OnInfoListener;)V
    .locals 2
    return-void
.end method

.method public setOnInitCompleteListener(Lcom/samsung/android/media/SemMediaPlayer$OnInitCompleteListener;)V
    .locals 2
    return-void
.end method

.method public setOnPlaybackCompleteListener(Lcom/samsung/android/media/SemMediaPlayer$OnPlaybackCompleteListener;)V
    .locals 2
    return-void
.end method

.method public setOnVideoSizeChangedListener(Lcom/samsung/android/media/SemMediaPlayer$OnVideoSizeChangedListener;)V
    .locals 2
    return-void
.end method

.method public setParameter(II)Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public setParameter(ILjava/lang/String;)Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public setPlaybackEffect(II)V
    .locals 2
    return-void
.end method

.method public setPlaybackParams(Landroid/media/PlaybackParams;)V
    .locals 2
    return-void
.end method

.method public setPlaybackRange(II)V
    .locals 2
    return-void
.end method

.method public setSurface(Landroid/view/Surface;)V
    .locals 2
    return-void
.end method

.method public setVideoFilter(Ljava/lang/String;I)V
    .locals 2
    return-void
.end method

.method public setVideoFrc(IFZ)V
    .locals 2
    return-void
.end method

.method public setVolume(FF)V
    .locals 2
    return-void
.end method

.method public start()V
    .locals 2
    return-void
.end method

