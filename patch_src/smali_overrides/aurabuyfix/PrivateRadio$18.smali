.class Laurabuyfix/PrivateRadio$18;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio;->appendNextBatch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$initS:Laurabuyfix/PrivateRadio$SongRef;

.field final synthetic val$nextBatchNo:I

.field final synthetic val$recentS:Laurabuyfix/PrivateRadio$SongRef;

.field final synthetic val$sess:J


# direct methods
.method constructor <init>(ILaurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;J)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1131
    iput p1, p0, Laurabuyfix/PrivateRadio$18;->val$nextBatchNo:I

    iput-object p2, p0, Laurabuyfix/PrivateRadio$18;->val$initS:Laurabuyfix/PrivateRadio$SongRef;

    iput-object p3, p0, Laurabuyfix/PrivateRadio$18;->val$recentS:Laurabuyfix/PrivateRadio$SongRef;

    iput-wide p4, p0, Laurabuyfix/PrivateRadio$18;->val$sess:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1133
    iget v0, p0, Laurabuyfix/PrivateRadio$18;->val$nextBatchNo:I

    iget-object v1, p0, Laurabuyfix/PrivateRadio$18;->val$initS:Laurabuyfix/PrivateRadio$SongRef;

    iget-object v2, p0, Laurabuyfix/PrivateRadio$18;->val$recentS:Laurabuyfix/PrivateRadio$SongRef;

    # invokes: Laurabuyfix/PrivateRadio;->buildBatch(ILaurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
    invoke-static {v0, v1, v2}, Laurabuyfix/PrivateRadio;->access$900(ILaurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object v0

    .line 1134
    new-instance v1, Laurabuyfix/PrivateRadio$18$1;

    invoke-direct {v1, p0, v0}, Laurabuyfix/PrivateRadio$18$1;-><init>(Laurabuyfix/PrivateRadio$18;Ljava/util/List;)V

    # invokes: Laurabuyfix/PrivateRadio;->ui(Ljava/lang/Runnable;)V
    invoke-static {v1}, Laurabuyfix/PrivateRadio;->access$1200(Ljava/lang/Runnable;)V

    return-void
.end method
