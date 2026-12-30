# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public interface abstract Lcom/samsung/android/cover/ICoverManager;
.super Ljava/lang/Object;


.method public addLedNotification(Landroid/os/Bundle;)V
    .locals 2
    return-void
.end method

.method public disableCoverManager(ZLandroid/os/IBinder;Ljava/lang/String;)V
    .locals 2
    return-void
.end method

.method public disableLcdOffByCover(Landroid/os/IBinder;Landroid/content/ComponentName;)Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public enableLcdOffByCover(Landroid/os/IBinder;Landroid/content/ComponentName;)Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getCoverState()Lcom/samsung/android/cover/CoverState;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public isCoverManagerDisabled()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public registerCallback(Landroid/os/IBinder;Landroid/content/ComponentName;)V
    .locals 2
    return-void
.end method

.method public registerListenerCallback(Landroid/os/IBinder;Landroid/content/ComponentName;I)V
    .locals 2
    return-void
.end method

.method public registerNfcTouchListenerCallback(ILandroid/os/IBinder;Landroid/content/ComponentName;)V
    .locals 2
    return-void
.end method

.method public removeLedNotification(Landroid/os/Bundle;)V
    .locals 2
    return-void
.end method

.method public sendDataToCover(I[B)V
    .locals 2
    return-void
.end method

.method public sendDataToNfcLedCover(I[B)V
    .locals 2
    return-void
.end method

.method public sendSystemEvent(Landroid/os/Bundle;)V
    .locals 2
    return-void
.end method

.method public unregisterCallback(Landroid/os/IBinder;)Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public unregisterNfcTouchListenerCallback(Landroid/os/IBinder;)Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

