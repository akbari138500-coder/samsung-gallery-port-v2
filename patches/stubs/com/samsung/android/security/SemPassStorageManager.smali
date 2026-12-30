# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public Lcom/samsung/android/security/SemPassStorageManager;
.super Ljava/lang/Object;


.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public create(I)I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public static getInstance()Lcom/samsung/android/security/SemPassStorageManager;
    .locals 2
    new-instance v0, Lcom/samsung/android/security/SemPassStorageManager;
    invoke-direct {v0}, Lcom/samsung/android/security/SemPassStorageManager;-><init>()V
    return-object v0
.end method

.method public getPath(I)Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method

.method public isUnlocked(I)Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public prepareStorage()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public unlock(I)I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

