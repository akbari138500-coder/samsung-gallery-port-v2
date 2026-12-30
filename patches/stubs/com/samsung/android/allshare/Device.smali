# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public Lcom/samsung/android/allshare/Device;
.super Ljava/lang/Object;


.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getDeviceDomain()Lcom/samsung/android/allshare/Device$DeviceDomain;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getDeviceType()Lcom/samsung/android/allshare/Device$DeviceType;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getID()Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method

.method public getIPAddress()Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method

.method public getIcon()Landroid/net/Uri;
    .locals 2
    const-string v0, "content://secmedia"
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    return-object v0
.end method

.method public getModelName()Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method

.method public getNIC()Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method

.method public getProductCapInfo(Lcom/samsung/android/allshare/Device$InformationType;)Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method

