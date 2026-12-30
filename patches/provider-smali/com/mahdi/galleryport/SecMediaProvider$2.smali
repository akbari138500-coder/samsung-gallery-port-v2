.class Lcom/mahdi/galleryport/SecMediaProvider$2;
.super Landroid/database/ContentObserver;
.source "SecMediaProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahdi/galleryport/SecMediaProvider;->onCreate()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahdi/galleryport/SecMediaProvider;


# direct methods
.method constructor <init>(Lcom/mahdi/galleryport/SecMediaProvider;Landroid/os/Handler;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 585
    iput-object p1, p0, Lcom/mahdi/galleryport/SecMediaProvider$2;->this$0:Lcom/mahdi/galleryport/SecMediaProvider;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 5

    .line 587
    iget-object p1, p0, Lcom/mahdi/galleryport/SecMediaProvider$2;->this$0:Lcom/mahdi/galleryport/SecMediaProvider;

    monitor-enter p1

    .line 588
    :try_start_3
    iget-object p2, p0, Lcom/mahdi/galleryport/SecMediaProvider$2;->this$0:Lcom/mahdi/galleryport/SecMediaProvider;

    const-wide/16 v0, 0x0

    # setter for: Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J
    invoke-static {p2, v0, v1}, Lcom/mahdi/galleryport/SecMediaProvider;->access$102(Lcom/mahdi/galleryport/SecMediaProvider;J)J

    .line 589
    iget-object p2, p0, Lcom/mahdi/galleryport/SecMediaProvider$2;->this$0:Lcom/mahdi/galleryport/SecMediaProvider;

    const-wide/16 v0, -0x1

    # setter for: Lcom/mahdi/galleryport/SecMediaProvider;->dbGeneration:J
    invoke-static {p2, v0, v1}, Lcom/mahdi/galleryport/SecMediaProvider;->access$202(Lcom/mahdi/galleryport/SecMediaProvider;J)J

    .line 590
    monitor-exit p1
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_33

    .line 591
    iget-object p1, p0, Lcom/mahdi/galleryport/SecMediaProvider$2;->this$0:Lcom/mahdi/galleryport/SecMediaProvider;

    # getter for: Lcom/mahdi/galleryport/SecMediaProvider;->notifyHandler:Landroid/os/Handler;
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->access$400(Lcom/mahdi/galleryport/SecMediaProvider;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/mahdi/galleryport/SecMediaProvider$2;->this$0:Lcom/mahdi/galleryport/SecMediaProvider;

    # getter for: Lcom/mahdi/galleryport/SecMediaProvider;->notifyRunnable:Ljava/lang/Runnable;
    invoke-static {p2}, Lcom/mahdi/galleryport/SecMediaProvider;->access$300(Lcom/mahdi/galleryport/SecMediaProvider;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 592
    iget-object p1, p0, Lcom/mahdi/galleryport/SecMediaProvider$2;->this$0:Lcom/mahdi/galleryport/SecMediaProvider;

    # getter for: Lcom/mahdi/galleryport/SecMediaProvider;->notifyHandler:Landroid/os/Handler;
    invoke-static {p1}, Lcom/mahdi/galleryport/SecMediaProvider;->access$400(Lcom/mahdi/galleryport/SecMediaProvider;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/mahdi/galleryport/SecMediaProvider$2;->this$0:Lcom/mahdi/galleryport/SecMediaProvider;

    # getter for: Lcom/mahdi/galleryport/SecMediaProvider;->notifyRunnable:Ljava/lang/Runnable;
    invoke-static {p2}, Lcom/mahdi/galleryport/SecMediaProvider;->access$300(Lcom/mahdi/galleryport/SecMediaProvider;)Ljava/lang/Runnable;

    move-result-object p2

    const-wide/16 v0, 0x1f4

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 593
    return-void

    .line 590
    :catchall_33
    move-exception p2

    :try_start_34
    monitor-exit p1
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    throw p2
.end method
