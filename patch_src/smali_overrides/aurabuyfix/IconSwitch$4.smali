.class Laurabuyfix/IconSwitch$4;
.super Ljava/lang/Object;
.source "IconSwitch.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/IconSwitch;->buildConfirmBody(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$want:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 293
    iput-object p1, p0, Laurabuyfix/IconSwitch$4;->val$want:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 296
    :try_start_0
    iget-object p1, p0, Laurabuyfix/IconSwitch$4;->val$want:Ljava/lang/String;

    invoke-static {p1}, Laurabuyfix/IconSwitch;->access$1100(Ljava/lang/String;)V

    .line 297
    invoke-static {}, Laurabuyfix/IconSwitch;->access$1200()Landroid/app/Dialog;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-static {}, Laurabuyfix/IconSwitch;->access$1200()Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 298
    :cond_0
    const-string p1, "\u5df2\u5207\u6362\u684c\u9762\u56fe\u6807\uff0c\u684c\u9762\u53ef\u80fd\u7a0d\u540e\u5237\u65b0"

    invoke-static {p1}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 300
    :catchall_0
    invoke-static {}, Laurabuyfix/IconSwitch;->access$1200()Landroid/app/Dialog;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {}, Laurabuyfix/IconSwitch;->access$1200()Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 301
    :cond_1
    const-string p1, "\u5207\u6362\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    invoke-static {p1}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
