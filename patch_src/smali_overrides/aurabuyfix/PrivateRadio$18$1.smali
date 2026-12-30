.class Laurabuyfix/PrivateRadio$18$1;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio$18;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/PrivateRadio$18;

.field final synthetic val$next:Ljava/util/List;


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadio$18;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1134
    iput-object p1, p0, Laurabuyfix/PrivateRadio$18$1;->this$0:Laurabuyfix/PrivateRadio$18;

    iput-object p2, p0, Laurabuyfix/PrivateRadio$18$1;->val$next:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1135
    iget-object v0, p0, Laurabuyfix/PrivateRadio$18$1;->this$0:Laurabuyfix/PrivateRadio$18;

    iget v0, v0, Laurabuyfix/PrivateRadio$18;->val$nextBatchNo:I

    iget-object v1, p0, Laurabuyfix/PrivateRadio$18$1;->this$0:Laurabuyfix/PrivateRadio$18;

    iget-wide v1, v1, Laurabuyfix/PrivateRadio$18;->val$sess:J

    iget-object v3, p0, Laurabuyfix/PrivateRadio$18$1;->val$next:Ljava/util/List;

    # invokes: Laurabuyfix/PrivateRadio;->applyAppendedBatch(IJLjava/util/List;)V
    invoke-static {v0, v1, v2, v3}, Laurabuyfix/PrivateRadio;->access$3000(IJLjava/util/List;)V

    return-void
.end method
