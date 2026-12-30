# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public final enum Lcom/samsung/android/allshare/Device$DeviceDomain;
.super Ljava/lang/Enum;
.annotation system Ldalvik/annotation/Signature;
    value = { "Ljava/lang/Enum<", "Lcom/samsung/android/allshare/Device$DeviceDomain;", ">;" }
.end annotation

.field public static final enum LOCAL_NETWORK:Lcom/samsung/android/allshare/Device$DeviceDomain;
.field private static final synthetic $VALUES:[Lcom/samsung/android/allshare/Device$DeviceDomain;

.method static constructor <clinit>()V
    .locals 3
    new-instance v0, Lcom/samsung/android/allshare/Device$DeviceDomain;
    const-string v1, "LOCAL_NETWORK"
    const/4 v2, 0x0
    invoke-direct {v0, v1, v2}, Lcom/samsung/android/allshare/Device$DeviceDomain;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/samsung/android/allshare/Device$DeviceDomain;->LOCAL_NETWORK:Lcom/samsung/android/allshare/Device$DeviceDomain;
    const/4 v0, 0x1
    new-array v0, v0, [Lcom/samsung/android/allshare/Device$DeviceDomain;
    sget-object v1, Lcom/samsung/android/allshare/Device$DeviceDomain;->LOCAL_NETWORK:Lcom/samsung/android/allshare/Device$DeviceDomain;
    const/4 v2, 0x0
    aput-object v1, v0, v2
    sput-object v0, Lcom/samsung/android/allshare/Device$DeviceDomain;->$VALUES:[Lcom/samsung/android/allshare/Device$DeviceDomain;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/samsung/android/allshare/Device$DeviceDomain;
    .locals 2
    const-class v0, Lcom/samsung/android/allshare/Device$DeviceDomain;
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/samsung/android/allshare/Device$DeviceDomain;
    return-object v0
.end method

.method public static values()[Lcom/samsung/android/allshare/Device$DeviceDomain;
    .locals 1
    sget-object v0, Lcom/samsung/android/allshare/Device$DeviceDomain;->$VALUES:[Lcom/samsung/android/allshare/Device$DeviceDomain;
    invoke-virtual {v0}, [Lcom/samsung/android/allshare/Device$DeviceDomain;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/samsung/android/allshare/Device$DeviceDomain;
    return-object v0
.end method

