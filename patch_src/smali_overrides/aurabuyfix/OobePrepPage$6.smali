.class Laurabuyfix/OobePrepPage$6;
.super Ljava/lang/Object;
.source "OobePrepPage.java"

# interfaces
.implements Laurabuyfix/OobeFlowView$OnPick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobePrepPage;->showLanguageSheet()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobePrepPage;


# direct methods
.method constructor <init>(Laurabuyfix/OobePrepPage;)V
    .registers 2

    .line 238
    iput-object p1, p0, Laurabuyfix/OobePrepPage$6;->this$0:Laurabuyfix/OobePrepPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .registers 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    .line 240
    const-string p1, "en"

    goto :goto_e

    :cond_6
    const/4 v0, 0x2

    if-ne p1, v0, :cond_c

    const-string p1, "ja"

    goto :goto_e

    :cond_c
    const-string p1, "zh"

    .line 241
    :goto_e
    invoke-static {p1}, Laurabuyfix/OobeKit;->setLanguage(Ljava/lang/String;)V

    .line 242
    iget-object p1, p0, Laurabuyfix/OobePrepPage$6;->this$0:Laurabuyfix/OobePrepPage;

    # getter for: Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;
    invoke-static {p1}, Laurabuyfix/OobePrepPage;->access$500(Laurabuyfix/OobePrepPage;)Laurabuyfix/OobeFlowView;

    move-result-object p1

    new-instance v0, Laurabuyfix/OobePrepPage$6$1;

    invoke-direct {v0, p0}, Laurabuyfix/OobePrepPage$6$1;-><init>(Laurabuyfix/OobePrepPage$6;)V

    invoke-virtual {p1, v0}, Laurabuyfix/OobeFlowView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
