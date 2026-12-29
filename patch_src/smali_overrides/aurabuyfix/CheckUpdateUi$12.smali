.class Laurabuyfix/CheckUpdateUi$12;
.super Ljava/lang/Object;
.source "CheckUpdateUi.java"

# interfaces
.implements Laurabuyfix/UpdateDownloader$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CheckUpdateUi;->attachDownloadUi(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$bar:Landroid/widget/ProgressBar;

.field final synthetic val$body:Landroid/widget/LinearLayout;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$head:Landroid/widget/TextView;

.field final synthetic val$info:Laurabuyfix/GhUpdater$Info;

.field final synthetic val$pct:Landroid/widget/TextView;

.field final synthetic val$speedTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Laurabuyfix/GhUpdater$Info;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 455
    iput-object p1, p0, Laurabuyfix/CheckUpdateUi$12;->val$body:Landroid/widget/LinearLayout;

    iput-object p2, p0, Laurabuyfix/CheckUpdateUi$12;->val$bar:Landroid/widget/ProgressBar;

    iput-object p3, p0, Laurabuyfix/CheckUpdateUi$12;->val$info:Laurabuyfix/GhUpdater$Info;

    iput-object p4, p0, Laurabuyfix/CheckUpdateUi$12;->val$pct:Landroid/widget/TextView;

    iput-object p5, p0, Laurabuyfix/CheckUpdateUi$12;->val$head:Landroid/widget/TextView;

    iput-object p6, p0, Laurabuyfix/CheckUpdateUi$12;->val$speedTv:Landroid/widget/TextView;

    iput-object p7, p0, Laurabuyfix/CheckUpdateUi$12;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(Ljava/io/File;)V
    .locals 3

    .line 476
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$100()Landroid/app/Dialog;

    move-result-object v0

    .line 477
    invoke-static {v0}, Laurabuyfix/CheckUpdateUi;->access$400(Landroid/app/Dialog;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$12;->val$body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 478
    :cond_0
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$12;->val$bar:Landroid/widget/ProgressBar;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 479
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$12;->val$pct:Landroid/widget/TextView;

    const-string v1, "100%   \u00b7   \u6821\u9a8c\u901a\u8fc7\uff0c\u4e0b\u8f7d\u5b8c\u6210"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 480
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$12;->val$speedTv:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 481
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$1200()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 482
    invoke-static {v0}, Laurabuyfix/CheckUpdateUi;->access$1202(Z)Z

    .line 484
    :try_start_0
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$12;->val$ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Laurabuyfix/UpdateDownloader;->installApk(Landroid/content/Context;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 486
    iget-object v1, p0, Laurabuyfix/CheckUpdateUi$12;->val$ctx:Landroid/content/Context;

    invoke-static {v1, v0}, Laurabuyfix/CheckUpdateUi;->access$1300(Landroid/content/Context;Ljava/lang/Exception;)V

    .line 489
    :cond_1
    :goto_0
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$12;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Laurabuyfix/CheckUpdateUi$12;->val$body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Laurabuyfix/CheckUpdateUi$12;->val$info:Laurabuyfix/GhUpdater$Info;

    invoke-static {v0, v1, p1, v2}, Laurabuyfix/CheckUpdateUi;->access$1400(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/io/File;Laurabuyfix/GhUpdater$Info;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public onFailed(Ljava/lang/String;)V
    .locals 3

    .line 493
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$100()Landroid/app/Dialog;

    move-result-object v0

    .line 494
    invoke-static {v0}, Laurabuyfix/CheckUpdateUi;->access$400(Landroid/app/Dialog;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$12;->val$body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 495
    :cond_0
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$12;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Laurabuyfix/CheckUpdateUi$12;->val$body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Laurabuyfix/CheckUpdateUi$12;->val$info:Laurabuyfix/GhUpdater$Info;

    invoke-static {v0, v1, v2, p1}, Laurabuyfix/CheckUpdateUi;->access$1500(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onProgress(JJIJLjava/lang/String;)V
    .locals 6

    .line 457
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$100()Landroid/app/Dialog;

    move-result-object v0

    .line 458
    invoke-static {v0}, Laurabuyfix/CheckUpdateUi;->access$400(Landroid/app/Dialog;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$12;->val$body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 459
    :cond_0
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$12;->val$bar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p5}, Landroid/widget/ProgressBar;->setProgress(I)V

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-lez v2, :cond_1

    .line 460
    invoke-static {p3, p4}, Laurabuyfix/CheckUpdateUi;->access$1100(J)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    iget-object v3, p0, Laurabuyfix/CheckUpdateUi$12;->val$info:Laurabuyfix/GhUpdater$Info;

    iget-wide v3, v3, Laurabuyfix/GhUpdater$Info;->apkSize:J

    invoke-static {v3, v4}, Laurabuyfix/CheckUpdateUi;->access$1100(J)Ljava/lang/String;

    move-result-object v3

    .line 461
    :goto_0
    iget-object v4, p0, Laurabuyfix/CheckUpdateUi$12;->val$pct:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p5, "%   \u00b7   "

    invoke-virtual {v5, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1, p2}, Laurabuyfix/CheckUpdateUi;->access$1100(J)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {v5, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p5, " / "

    invoke-virtual {v5, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p5, " MB"

    invoke-virtual {v5, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {v4, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p8, :cond_2

    .line 462
    invoke-virtual {p8}, Ljava/lang/String;->length()I

    move-result p5

    if-lez p5, :cond_2

    iget-object p5, p0, Laurabuyfix/CheckUpdateUi$12;->val$head:Landroid/widget/TextView;

    invoke-virtual {p5, p8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    cmp-long p5, p6, v0

    .line 463
    const-string p8, ""

    if-lez p5, :cond_5

    if-lez v2, :cond_4

    cmp-long p5, p1, p3

    if-gez p5, :cond_4

    sub-long/2addr p3, p1

    const-wide/16 p1, 0x1

    .line 466
    invoke-static {p1, p2, p6, p7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    div-long/2addr p3, p1

    const-wide/16 p1, 0x3c

    cmp-long p5, p3, p1

    .line 467
    const-string p8, "  \u00b7  \u7ea6\u5269 "

    if-gez p5, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " \u79d2"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5, p8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    div-long/2addr p3, p1

    invoke-virtual {p5, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " \u5206\u949f"

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    move-object p8, p1

    .line 469
    :cond_4
    iget-object p1, p0, Laurabuyfix/CheckUpdateUi$12;->val$speedTv:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u901f\u5ea6 "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p6, p7}, Laurabuyfix/CheckUpdateUi;->access$1100(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " MB/s"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 471
    :cond_5
    iget-object p1, p0, Laurabuyfix/CheckUpdateUi$12;->val$speedTv:Landroid/widget/TextView;

    invoke-virtual {p1, p8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    :goto_2
    return-void
.end method
