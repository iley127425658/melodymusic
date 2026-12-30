.class final Laurabuyfix/ReportPoster$2;
.super Ljava/lang/Object;
.source "ReportPoster.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportPoster;->setBtnState(Landroid/view/View;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$btn:Landroid/view/View;

.field final synthetic val$enabled:Z

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/view/View;ZLjava/lang/String;)V
    .locals 0

    .line 150
    iput-object p1, p0, Laurabuyfix/ReportPoster$2;->val$btn:Landroid/view/View;

    iput-boolean p2, p0, Laurabuyfix/ReportPoster$2;->val$enabled:Z

    iput-object p3, p0, Laurabuyfix/ReportPoster$2;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 153
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportPoster$2;->val$btn:Landroid/view/View;

    iget-boolean v1, p0, Laurabuyfix/ReportPoster$2;->val$enabled:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 154
    iget-object v0, p0, Laurabuyfix/ReportPoster$2;->val$btn:Landroid/view/View;

    iget-boolean v1, p0, Laurabuyfix/ReportPoster$2;->val$enabled:Z

    if-eqz v1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const v1, 0x3f0ccccd    # 0.55f

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 155
    iget-object v0, p0, Laurabuyfix/ReportPoster$2;->val$btn:Landroid/view/View;

    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Laurabuyfix/ReportPoster$2;->val$text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 156
    :catchall_0
    move-exception v0

    :cond_1
    :goto_1
    nop

    .line 157
    return-void
.end method
