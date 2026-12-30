# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public final enum Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
.super Ljava/lang/Enum;
.annotation system Ldalvik/annotation/Signature;
    value = { "Ljava/lang/Enum<", "Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;", ">;" }
.end annotation

.field public static final enum CONTENT_CHANGED:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
.field public static final enum SHOWING:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
.field public static final enum STOPPED:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
.field private static final synthetic $VALUES:[Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;

.method static constructor <clinit>()V
    .locals 3
    new-instance v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    const-string v1, "CONTENT_CHANGED"
    const/4 v2, 0x0
    invoke-direct {v0, v1, v2}, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;->CONTENT_CHANGED:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    new-instance v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    const-string v1, "SHOWING"
    const/4 v2, 0x1
    invoke-direct {v0, v1, v2}, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;->SHOWING:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    new-instance v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    const-string v1, "STOPPED"
    const/4 v2, 0x2
    invoke-direct {v0, v1, v2}, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;->STOPPED:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    const/4 v0, 0x3
    new-array v0, v0, [Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    sget-object v1, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;->CONTENT_CHANGED:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    const/4 v2, 0x0
    aput-object v1, v0, v2
    sget-object v1, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;->SHOWING:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    const/4 v2, 0x1
    aput-object v1, v0, v2
    sget-object v1, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;->STOPPED:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    const/4 v2, 0x2
    aput-object v1, v0, v2
    sput-object v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;->$VALUES:[Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    .locals 2
    const-class v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    return-object v0
.end method

.method public static values()[Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    .locals 1
    sget-object v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;->$VALUES:[Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    invoke-virtual {v0}, [Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    return-object v0
.end method

