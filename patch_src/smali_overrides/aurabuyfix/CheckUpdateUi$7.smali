.class Laurabuyfix/CheckUpdateUi$7;
.super Landroid/widget/ScrollView;
.source "CheckUpdateUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CheckUpdateUi;->showUpdateAvailable(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/Context;)V
    .locals 0

    .line 334
    iput-object p2, p0, Laurabuyfix/CheckUpdateUi$7;->val$ctx:Landroid/content/Context;

    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 4

    .line 337
    iget-object p2, p0, Laurabuyfix/CheckUpdateUi$7;->val$ctx:Landroid/content/Context;

    const/16 v0, 0xb4

    invoke-static {p2, v0}, Laurabuyfix/CheckUpdateUi;->access$900(Landroid/content/Context;I)I

    move-result p2

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$7;->val$ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v0, v0

    const-wide v2, 0x3fcc28f5c28f5c29L    # 0.22

    mul-double/2addr v0, v2

    double-to-int v0, v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/high16 v0, -0x80000000

    .line 338
    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 339
    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    return-void
.end method
