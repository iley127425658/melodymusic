.class Laurabuyfix/HubDialogs$15;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs;->showSnapshotDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 707
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 709
    const-string v0, "\u66f2\u5e93\u5feb\u7167"

    :try_start_0
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    .line 710
    invoke-static {}, Laurabuyfix/SnapshotCache;->statsText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/HubDialogs;->showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 711
    :cond_0
    invoke-static {v1}, Laurabuyfix/HubDialogs;->access$300(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 712
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Laurabuyfix/SnapshotCache;->statsText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n\n\u5feb\u7167\u7528\u4e8e\u51b7\u542f\u52a8\u4e0e\u56de\u524d\u53f0\u65f6\u7684\u672c\u5730\u66f2\u5e93\u79d2\u5f00\u6bd4\u5bf9\u548c\u7f13\u5b58\u7ba1\u7406\u3002"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41500000    # 13.0f

    const v5, -0x82876e

    invoke-static {v1, v3, v4, v5}, Laurabuyfix/HubDialogs;->access$400(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x40800000    # 4.0f

    .line 713
    invoke-static {v4}, Laurabuyfix/HubDialogs;->access$000(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 714
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v3, 0x1

    .line 715
    invoke-static {v1, v0, v2, v3}, Laurabuyfix/HubDialogs;->access$500(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object v4

    .line 716
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 717
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 718
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42280000    # 42.0f

    invoke-static {v6}, Laurabuyfix/HubDialogs;->access$000(F)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v3, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    .line 719
    invoke-static {v6}, Laurabuyfix/HubDialogs;->access$000(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v3, v7, v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 720
    new-instance v6, Laurabuyfix/HubDialogs$PillButton;

    invoke-direct {v6, v1}, Laurabuyfix/HubDialogs$PillButton;-><init>(Landroid/content/Context;)V

    const-string v7, "\u7acb\u5373\u4fdd\u5b58\u5feb\u7167"

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 721
    new-instance v7, Laurabuyfix/HubDialogs$PillButton;

    invoke-direct {v7, v1}, Laurabuyfix/HubDialogs$PillButton;-><init>(Landroid/content/Context;)V

    const-string v1, "\u6e05\u7a7a\u7f13\u5b58"

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 722
    invoke-virtual {v5, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 723
    invoke-virtual {v5, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 724
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 725
    new-instance v1, Laurabuyfix/HubDialogs$15$1;

    invoke-direct {v1, p0}, Laurabuyfix/HubDialogs$15$1;-><init>(Laurabuyfix/HubDialogs$15;)V

    invoke-virtual {v6, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 733
    new-instance v1, Laurabuyfix/HubDialogs$15$2;

    invoke-direct {v1, p0}, Laurabuyfix/HubDialogs$15$2;-><init>(Laurabuyfix/HubDialogs$15;)V

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 736
    invoke-virtual {v4}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 737
    :catchall_0
    invoke-static {}, Laurabuyfix/SnapshotCache;->statsText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/HubDialogs;->showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
