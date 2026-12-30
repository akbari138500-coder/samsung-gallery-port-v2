# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public final enum Lcom/samsung/android/allshare/ServiceConnector$ServiceState;
.super Ljava/lang/Enum;
.annotation system Ldalvik/annotation/Signature;
    value = { "Ljava/lang/Enum<", "Lcom/samsung/android/allshare/ServiceConnector$ServiceState;", ">;" }
.end annotation

.field public static final enum ENABLED:Lcom/samsung/android/allshare/ServiceConnector$ServiceState;
.field private static final synthetic $VALUES:[Lcom/samsung/android/allshare/ServiceConnector$ServiceState;

.method static constructor <clinit>()V
    .locals 3
    new-instance v0, Lcom/samsung/android/allshare/ServiceConnector$ServiceState;
    const-string v1, "ENABLED"
    const/4 v2, 0x0
    invoke-direct {v0, v1, v2}, Lcom/samsung/android/allshare/ServiceConnector$ServiceState;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/samsung/android/allshare/ServiceConnector$ServiceState;->ENABLED:Lcom/samsung/android/allshare/ServiceConnector$ServiceState;
    const/4 v0, 0x1
    new-array v0, v0, [Lcom/samsung/android/allshare/ServiceConnector$ServiceState;
    sget-object v1, Lcom/samsung/android/allshare/ServiceConnector$ServiceState;->ENABLED:Lcom/samsung/android/allshare/ServiceConnector$ServiceState;
    const/4 v2, 0x0
    aput-object v1, v0, v2
    sput-object v0, Lcom/samsung/android/allshare/ServiceConnector$ServiceState;->$VALUES:[Lcom/samsung/android/allshare/ServiceConnector$ServiceState;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/samsung/android/allshare/ServiceConnector$ServiceState;
    .locals 2
    const-class v0, Lcom/samsung/android/allshare/ServiceConnector$ServiceState;
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/samsung/android/allshare/ServiceConnector$ServiceState;
    return-object v0
.end method

.method public static values()[Lcom/samsung/android/allshare/ServiceConnector$ServiceState;
    .locals 1
    sget-object v0, Lcom/samsung/android/allshare/ServiceConnector$ServiceState;->$VALUES:[Lcom/samsung/android/allshare/ServiceConnector$ServiceState;
    invoke-virtual {v0}, [Lcom/samsung/android/allshare/ServiceConnector$ServiceState;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/samsung/android/allshare/ServiceConnector$ServiceState;
    return-object v0
.end method

