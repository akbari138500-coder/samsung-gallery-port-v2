.class Lcom/mahdi/galleryport/SecMediaProvider$1;
.super Ljava/lang/Object;
.source "SecMediaProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahdi/galleryport/SecMediaProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahdi/galleryport/SecMediaProvider;


# direct methods
.method constructor <init>(Lcom/mahdi/galleryport/SecMediaProvider;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 570
    iput-object p1, p0, Lcom/mahdi/galleryport/SecMediaProvider$1;->this$0:Lcom/mahdi/galleryport/SecMediaProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 571
    iget-object v0, p0, Lcom/mahdi/galleryport/SecMediaProvider$1;->this$0:Lcom/mahdi/galleryport/SecMediaProvider;

    # invokes: Lcom/mahdi/galleryport/SecMediaProvider;->notifySecMedia()V
    invoke-static {v0}, Lcom/mahdi/galleryport/SecMediaProvider;->access$000(Lcom/mahdi/galleryport/SecMediaProvider;)V

    return-void
.end method
