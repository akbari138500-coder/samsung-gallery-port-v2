# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public final enum Lcom/samsung/android/allshare/ERROR;
.super Ljava/lang/Enum;
.annotation system Ldalvik/annotation/Signature;
    value = { "Ljava/lang/Enum<", "Lcom/samsung/android/allshare/ERROR;", ">;" }
.end annotation

.field public static final enum CONTENT_NOT_AVAILABLE:Lcom/samsung/android/allshare/ERROR;
.field public static final enum FAIL:Lcom/samsung/android/allshare/ERROR;
.field public static final enum PERMISSION_NOT_ALLOWED:Lcom/samsung/android/allshare/ERROR;
.field public static final enum SUCCESS:Lcom/samsung/android/allshare/ERROR;
.field private static final synthetic $VALUES:[Lcom/samsung/android/allshare/ERROR;

.method static constructor <clinit>()V
    .locals 3
    new-instance v0, Lcom/samsung/android/allshare/ERROR;
    const-string v1, "CONTENT_NOT_AVAILABLE"
    const/4 v2, 0x0
    invoke-direct {v0, v1, v2}, Lcom/samsung/android/allshare/ERROR;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/samsung/android/allshare/ERROR;->CONTENT_NOT_AVAILABLE:Lcom/samsung/android/allshare/ERROR;
    new-instance v0, Lcom/samsung/android/allshare/ERROR;
    const-string v1, "FAIL"
    const/4 v2, 0x1
    invoke-direct {v0, v1, v2}, Lcom/samsung/android/allshare/ERROR;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/samsung/android/allshare/ERROR;->FAIL:Lcom/samsung/android/allshare/ERROR;
    new-instance v0, Lcom/samsung/android/allshare/ERROR;
    const-string v1, "PERMISSION_NOT_ALLOWED"
    const/4 v2, 0x2
    invoke-direct {v0, v1, v2}, Lcom/samsung/android/allshare/ERROR;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/samsung/android/allshare/ERROR;->PERMISSION_NOT_ALLOWED:Lcom/samsung/android/allshare/ERROR;
    new-instance v0, Lcom/samsung/android/allshare/ERROR;
    const-string v1, "SUCCESS"
    const/4 v2, 0x3
    invoke-direct {v0, v1, v2}, Lcom/samsung/android/allshare/ERROR;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/samsung/android/allshare/ERROR;->SUCCESS:Lcom/samsung/android/allshare/ERROR;
    const/4 v0, 0x4
    new-array v0, v0, [Lcom/samsung/android/allshare/ERROR;
    sget-object v1, Lcom/samsung/android/allshare/ERROR;->CONTENT_NOT_AVAILABLE:Lcom/samsung/android/allshare/ERROR;
    const/4 v2, 0x0
    aput-object v1, v0, v2
    sget-object v1, Lcom/samsung/android/allshare/ERROR;->FAIL:Lcom/samsung/android/allshare/ERROR;
    const/4 v2, 0x1
    aput-object v1, v0, v2
    sget-object v1, Lcom/samsung/android/allshare/ERROR;->PERMISSION_NOT_ALLOWED:Lcom/samsung/android/allshare/ERROR;
    const/4 v2, 0x2
    aput-object v1, v0, v2
    sget-object v1, Lcom/samsung/android/allshare/ERROR;->SUCCESS:Lcom/samsung/android/allshare/ERROR;
    const/4 v2, 0x3
    aput-object v1, v0, v2
    sput-object v0, Lcom/samsung/android/allshare/ERROR;->$VALUES:[Lcom/samsung/android/allshare/ERROR;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/samsung/android/allshare/ERROR;
    .locals 2
    const-class v0, Lcom/samsung/android/allshare/ERROR;
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/samsung/android/allshare/ERROR;
    return-object v0
.end method

.method public static values()[Lcom/samsung/android/allshare/ERROR;
    .locals 1
    sget-object v0, Lcom/samsung/android/allshare/ERROR;->$VALUES:[Lcom/samsung/android/allshare/ERROR;
    invoke-virtual {v0}, [Lcom/samsung/android/allshare/ERROR;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/samsung/android/allshare/ERROR;
    return-object v0
.end method

