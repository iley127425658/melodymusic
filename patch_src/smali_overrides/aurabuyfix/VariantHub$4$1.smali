.class Laurabuyfix/VariantHub$4$1;
.super Ljava/lang/Object;
.source "VariantHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/VariantHub$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/VariantHub$4;

.field final synthetic val$ranked:Ljava/util/List;


# direct methods
.method constructor <init>(Laurabuyfix/VariantHub$4;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 273
    iput-object p1, p0, Laurabuyfix/VariantHub$4$1;->this$0:Laurabuyfix/VariantHub$4;

    iput-object p2, p0, Laurabuyfix/VariantHub$4$1;->val$ranked:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "\u5171\u627e\u5230 "

    .line 276
    :try_start_2
    iget-object v1, p0, Laurabuyfix/VariantHub$4$1;->this$0:Laurabuyfix/VariantHub$4;

    iget-object v1, v1, Laurabuyfix/VariantHub$4;->val$fDlg:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    .line 277
    :cond_d
    iget-object v1, p0, Laurabuyfix/VariantHub$4$1;->this$0:Laurabuyfix/VariantHub$4;

    iget-object v1, v1, Laurabuyfix/VariantHub$4;->val$fBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 278
    iget-object v1, p0, Laurabuyfix/VariantHub$4$1;->val$ranked:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_26

    .line 279
    iget-object v0, p0, Laurabuyfix/VariantHub$4$1;->this$0:Laurabuyfix/VariantHub$4;

    iget-object v0, v0, Laurabuyfix/VariantHub$4;->val$fStatus:Landroid/widget/TextView;

    const-string v1, "\u6682\u672a\u627e\u5230\u8be5\u6b4c\u66f2\u7684\u5176\u4ed6\u53ef\u7528\u7248\u672c\uff0c\u53ef\u5c1d\u8bd5\u5207\u6362\u4e3b\u97f3\u6e90\u540e\u518d\u641c\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 282
    :cond_26
    iget-object v1, p0, Laurabuyfix/VariantHub$4$1;->this$0:Laurabuyfix/VariantHub$4;

    iget-object v1, v1, Laurabuyfix/VariantHub$4;->val$fStatus:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Laurabuyfix/VariantHub$4$1;->val$ranked:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u4e2a\u7248\u672c \u00b7 \u5df2\u6309\u7c7b\u578b\u7cbe\u51c6\u5206\u7ec4\uff0c\u70b9\u51fb\u5373\u53ef\u64ad\u653e"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    iget-object v0, p0, Laurabuyfix/VariantHub$4$1;->this$0:Laurabuyfix/VariantHub$4;

    iget-object v0, v0, Laurabuyfix/VariantHub$4;->val$fCtx:Landroid/content/Context;

    iget-object v1, p0, Laurabuyfix/VariantHub$4$1;->this$0:Laurabuyfix/VariantHub$4;

    iget-object v1, v1, Laurabuyfix/VariantHub$4;->val$fBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Laurabuyfix/VariantHub$4$1;->this$0:Laurabuyfix/VariantHub$4;

    iget-object v2, v2, Laurabuyfix/VariantHub$4;->val$fDlg:Landroid/app/Dialog;

    iget-object v3, p0, Laurabuyfix/VariantHub$4$1;->val$ranked:Ljava/util/List;

    iget-object v4, p0, Laurabuyfix/VariantHub$4$1;->this$0:Laurabuyfix/VariantHub$4;

    iget-object v4, v4, Laurabuyfix/VariantHub$4;->val$curArtist:Ljava/lang/String;

    # invokes: Laurabuyfix/VariantHub;->renderGroupedList(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/app/Dialog;Ljava/util/List;Ljava/lang/String;)V
    invoke-static {v0, v1, v2, v3, v4}, Laurabuyfix/VariantHub;->access$400(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/app/Dialog;Ljava/util/List;Ljava/lang/String;)V
    :try_end_59
    .catchall {:try_start_2 .. :try_end_59} :catchall_5a

    goto :goto_62

    :catchall_5a
    move-exception v0

    .line 285
    const-string v1, "VariantHub"

    const-string v2, "render variants err"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_62
    return-void
.end method
