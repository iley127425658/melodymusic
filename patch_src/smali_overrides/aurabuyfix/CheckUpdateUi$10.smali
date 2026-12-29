.class Laurabuyfix/CheckUpdateUi$10;
.super Ljava/lang/Object;
.source "CheckUpdateUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CheckUpdateUi;->beginDownload(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$bar:Landroid/widget/ProgressBar;

.field final synthetic val$body:Landroid/widget/LinearLayout;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$dlId:J

.field final synthetic val$head:Landroid/widget/TextView;

.field final synthetic val$info:Laurabuyfix/GhUpdater$Info;

.field final synthetic val$pct:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/content/Context;JLandroid/widget/ProgressBar;Laurabuyfix/GhUpdater$Info;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 411
    iput-object p1, p0, Laurabuyfix/CheckUpdateUi$10;->val$body:Landroid/widget/LinearLayout;

    iput-object p2, p0, Laurabuyfix/CheckUpdateUi$10;->val$ctx:Landroid/content/Context;

    iput-wide p3, p0, Laurabuyfix/CheckUpdateUi$10;->val$dlId:J

    iput-object p5, p0, Laurabuyfix/CheckUpdateUi$10;->val$bar:Landroid/widget/ProgressBar;

    iput-object p6, p0, Laurabuyfix/CheckUpdateUi$10;->val$info:Laurabuyfix/GhUpdater$Info;

    iput-object p7, p0, Laurabuyfix/CheckUpdateUi$10;->val$head:Landroid/widget/TextView;

    iput-object p8, p0, Laurabuyfix/CheckUpdateUi$10;->val$pct:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 414
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$100()Landroid/app/Dialog;

    move-result-object v0

    .line 415
    invoke-static {v0}, Laurabuyfix/CheckUpdateUi;->access$300(Landroid/app/Dialog;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$10;->val$body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 416
    :cond_0
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$10;->val$ctx:Landroid/content/Context;

    iget-wide v1, p0, Laurabuyfix/CheckUpdateUi$10;->val$dlId:J

    invoke-static {v0, v1, v2}, Laurabuyfix/GhUpdater;->queryDownload(Landroid/content/Context;J)Laurabuyfix/GhUpdater$Progress;

    move-result-object v0

    .line 417
    iget v1, v0, Laurabuyfix/GhUpdater$Progress;->status:I

    const/4 v2, 0x2

    const/4 v3, 0x4

    const/4 v4, 0x1

    if-eq v1, v2, :cond_6

    iget v1, v0, Laurabuyfix/GhUpdater$Progress;->status:I

    if-eq v1, v4, :cond_6

    iget v1, v0, Laurabuyfix/GhUpdater$Progress;->status:I

    if-ne v1, v3, :cond_1

    goto/16 :goto_1

    .line 426
    :cond_1
    iget v1, v0, Laurabuyfix/GhUpdater$Progress;->status:I

    const/16 v2, 0x64

    const/16 v3, 0x8

    if-eq v1, v3, :cond_4

    iget-boolean v1, v0, Laurabuyfix/GhUpdater$Progress;->found:Z

    if-eqz v1, :cond_2

    iget v1, v0, Laurabuyfix/GhUpdater$Progress;->percent:I

    if-ne v1, v2, :cond_2

    iget v1, v0, Laurabuyfix/GhUpdater$Progress;->status:I

    if-ne v1, v3, :cond_2

    goto :goto_0

    .line 435
    :cond_2
    iget v0, v0, Laurabuyfix/GhUpdater$Progress;->status:I

    const/16 v1, 0x10

    if-ne v0, v1, :cond_3

    .line 436
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$10;->val$body:Landroid/widget/LinearLayout;

    invoke-static {v0}, Laurabuyfix/CheckUpdateUi;->access$1400(Landroid/widget/LinearLayout;)V

    .line 437
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$10;->val$ctx:Landroid/content/Context;

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0xb4b9a2

    const-string v4, "\u4e0b\u8f7d\u5931\u8d25\n\n\u7f51\u7edc\u4e2d\u65ad\u6216\u670d\u52a1\u5668\u54cd\u5e94\u5f02\u5e38\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5\u3002"

    invoke-static {v0, v4, v2, v3}, Laurabuyfix/CheckUpdateUi;->access$1500(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 438
    iget-object v2, p0, Laurabuyfix/CheckUpdateUi$10;->val$body:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 439
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$10;->val$body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Laurabuyfix/CheckUpdateUi$10;->val$ctx:Landroid/content/Context;

    invoke-static {v2, v1}, Laurabuyfix/CheckUpdateUi;->access$1600(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 440
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$10;->val$body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Laurabuyfix/CheckUpdateUi$10;->val$ctx:Landroid/content/Context;

    new-instance v2, Laurabuyfix/CheckUpdateUi$10$1;

    invoke-direct {v2, p0}, Laurabuyfix/CheckUpdateUi$10$1;-><init>(Laurabuyfix/CheckUpdateUi$10;)V

    const-string v3, "\u91cd\u8bd5\u4e0b\u8f7d"

    invoke-static {v1, v3, v2}, Laurabuyfix/CheckUpdateUi;->access$1700(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Laurabuyfix/CheckUpdateUi$10;->val$ctx:Landroid/content/Context;

    const/4 v3, 0x0

    .line 445
    invoke-static {v2, v3}, Laurabuyfix/CheckUpdateUi;->access$1800(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 440
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_4

    .line 448
    :cond_3
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$200()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x320

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_4

    .line 427
    :cond_4
    :goto_0
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$10;->val$bar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 428
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$10;->val$pct:Landroid/widget/TextView;

    const-string v1, "100%   \u00b7   \u4e0b\u8f7d\u5b8c\u6210"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 429
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$1100()Z

    move-result v0

    if-nez v0, :cond_5

    .line 430
    invoke-static {v4}, Laurabuyfix/CheckUpdateUi;->access$1102(Z)Z

    .line 431
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$10;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Laurabuyfix/CheckUpdateUi$10;->val$body:Landroid/widget/LinearLayout;

    iget-wide v2, p0, Laurabuyfix/CheckUpdateUi$10;->val$dlId:J

    invoke-static {v0, v1, v2, v3}, Laurabuyfix/CheckUpdateUi;->access$1200(Landroid/content/Context;Landroid/widget/LinearLayout;J)V

    goto/16 :goto_4

    .line 433
    :cond_5
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$10;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Laurabuyfix/CheckUpdateUi$10;->val$body:Landroid/widget/LinearLayout;

    iget-wide v2, p0, Laurabuyfix/CheckUpdateUi$10;->val$dlId:J

    iget-object v4, p0, Laurabuyfix/CheckUpdateUi$10;->val$info:Laurabuyfix/GhUpdater$Info;

    invoke-static {v0, v1, v2, v3, v4}, Laurabuyfix/CheckUpdateUi;->access$1300(Landroid/content/Context;Landroid/widget/LinearLayout;JLaurabuyfix/GhUpdater$Info;)V

    goto/16 :goto_4

    .line 418
    :cond_6
    :goto_1
    iget-object v1, p0, Laurabuyfix/CheckUpdateUi$10;->val$bar:Landroid/widget/ProgressBar;

    iget v2, v0, Laurabuyfix/GhUpdater$Progress;->percent:I

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 419
    iget-wide v1, v0, Laurabuyfix/GhUpdater$Progress;->downloaded:J

    invoke-static {v1, v2}, Laurabuyfix/CheckUpdateUi;->access$1000(J)Ljava/lang/String;

    move-result-object v1

    .line 420
    iget-wide v5, v0, Laurabuyfix/GhUpdater$Progress;->total:J

    const-wide/16 v7, 0x0

    cmp-long v2, v5, v7

    if-lez v2, :cond_7

    iget-wide v5, v0, Laurabuyfix/GhUpdater$Progress;->total:J

    goto :goto_2

    :cond_7
    iget-object v2, p0, Laurabuyfix/CheckUpdateUi$10;->val$info:Laurabuyfix/GhUpdater$Info;

    iget-wide v5, v2, Laurabuyfix/GhUpdater$Info;->apkSize:J

    :goto_2
    invoke-static {v5, v6}, Laurabuyfix/CheckUpdateUi;->access$1000(J)Ljava/lang/String;

    move-result-object v2

    .line 421
    iget v5, v0, Laurabuyfix/GhUpdater$Progress;->status:I

    if-ne v5, v3, :cond_8

    const-string v3, "\u4e0b\u8f7d\u5df2\u6682\u505c\uff08\u7b49\u5f85\u7f51\u7edc\uff09"

    goto :goto_3

    .line 422
    :cond_8
    iget v3, v0, Laurabuyfix/GhUpdater$Progress;->status:I

    if-ne v3, v4, :cond_9

    const-string v3, "\u6392\u961f\u7b49\u5f85\u4e0b\u8f7d\u2026"

    goto :goto_3

    :cond_9
    const-string v3, "\u4e0b\u8f7d\u4e2d"

    .line 423
    :goto_3
    iget-object v4, p0, Laurabuyfix/CheckUpdateUi$10;->val$head:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Laurabuyfix/CheckUpdateUi$10;->val$info:Laurabuyfix/GhUpdater$Info;

    iget-object v3, v3, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 424
    iget-object v3, p0, Laurabuyfix/CheckUpdateUi$10;->val$pct:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, v0, Laurabuyfix/GhUpdater$Progress;->percent:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%   \u00b7   "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " / "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " MB"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 425
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$200()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x258

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_a
    :goto_4
    return-void
.end method
