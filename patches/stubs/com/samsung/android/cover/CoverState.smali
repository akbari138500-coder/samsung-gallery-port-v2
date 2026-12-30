# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public Lcom/samsung/android/cover/CoverState;
.super Ljava/lang/Object;

.field public attached:Z
.field public color:I
.field public fakeCover:Z
.field public fotaMode:I
.field public heightPixel:I
.field public model:I
.field public switchState:Z
.field public type:I
.field public widthPixel:I

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getSmartCoverAppUri()Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method

.method public getVisibleRect()Landroid/graphics/Rect;
    .locals 2
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V
    return-object v0
.end method

