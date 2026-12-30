.class Laurabuyfix/AdvAboutSwap$3$1;
.super Ljava/lang/Object;
.source "AdvAboutSwap.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvAboutSwap$3;->run(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/AdvAboutSwap$3;

.field final synthetic val$comp:Ljava/lang/Object;


# direct methods
.method constructor <init>(Laurabuyfix/AdvAboutSwap$3;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Laurabuyfix/AdvAboutSwap$3$1;->this$0:Laurabuyfix/AdvAboutSwap$3;

    iput-object p2, p0, Laurabuyfix/AdvAboutSwap$3$1;->val$comp:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 63
    iget-object v0, p0, Laurabuyfix/AdvAboutSwap$3$1;->this$0:Laurabuyfix/AdvAboutSwap$3;

    iget-object v0, v0, Laurabuyfix/AdvAboutSwap$3;->val$mH21D:Ljava/lang/reflect/Method;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v1, p0, Laurabuyfix/AdvAboutSwap$3$1;->this$0:Laurabuyfix/AdvAboutSwap$3;

    iget-object v4, v1, Laurabuyfix/AdvAboutSwap$3;->val$iconObj:Ljava/lang/Object;

    iget-object v1, p0, Laurabuyfix/AdvAboutSwap$3$1;->this$0:Laurabuyfix/AdvAboutSwap$3;

    iget-object v5, v1, Laurabuyfix/AdvAboutSwap$3;->val$clickLc2:Ljava/lang/Object;

    iget-object v6, p0, Laurabuyfix/AdvAboutSwap$3$1;->val$comp:Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-string v1, "\u5173\u4e8e"

    const/4 v2, 0x0

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
