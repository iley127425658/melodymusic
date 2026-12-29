.class Laurabuyfix/CheckUpdateUi$1;
.super Ljava/lang/Object;
.source "CheckUpdateUi.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CheckUpdateUi;->render(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 63
    iput-object p1, p0, Laurabuyfix/CheckUpdateUi$1;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 66
    invoke-static {}, Laurabuyfix/CRef;->hf4()Ljava/lang/Object;

    move-result-object v0

    .line 67
    new-instance v1, Laurabuyfix/CheckUpdateUi$1$1;

    invoke-direct {v1, p0}, Laurabuyfix/CheckUpdateUi$1$1;-><init>(Laurabuyfix/CheckUpdateUi$1;)V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    new-instance v2, Laurabuyfix/CheckUpdateUi$1$2;

    invoke-direct {v2, p0}, Laurabuyfix/CheckUpdateUi$1$2;-><init>(Laurabuyfix/CheckUpdateUi$1;)V

    .line 74
    invoke-static {v2}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Laurabuyfix/CheckUpdateUi$1;->val$composer:Ljava/lang/Object;

    const/4 v4, 0x0

    .line 67
    invoke-static {v1, v0, v2, v3, v4}, Laurabuyfix/CRef;->androidView(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void
.end method
