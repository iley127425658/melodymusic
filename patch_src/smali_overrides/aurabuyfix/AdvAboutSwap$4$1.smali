.class Laurabuyfix/AdvAboutSwap$4$1;
.super Ljava/lang/Object;
.source "AdvAboutSwap.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvAboutSwap$4;->run(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/AdvAboutSwap$4;

.field final synthetic val$comp:Ljava/lang/Object;


# direct methods
.method constructor <init>(Laurabuyfix/AdvAboutSwap$4;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 81
    iput-object p1, p0, Laurabuyfix/AdvAboutSwap$4$1;->this$0:Laurabuyfix/AdvAboutSwap$4;

    iput-object p2, p0, Laurabuyfix/AdvAboutSwap$4$1;->val$comp:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 83
    iget-object v0, p0, Laurabuyfix/AdvAboutSwap$4$1;->this$0:Laurabuyfix/AdvAboutSwap$4;

    iget-object v0, v0, Laurabuyfix/AdvAboutSwap$4;->val$mSn7I:Ljava/lang/reflect/Method;

    iget-object v1, p0, Laurabuyfix/AdvAboutSwap$4$1;->this$0:Laurabuyfix/AdvAboutSwap$4;

    iget-object v1, v1, Laurabuyfix/AdvAboutSwap$4;->val$rowRef:Ljava/lang/Object;

    iget-object v2, p0, Laurabuyfix/AdvAboutSwap$4$1;->val$comp:Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
