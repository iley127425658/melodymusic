.class Laurabuyfix/ReportChartTap$3;
.super Ljava/lang/Object;
.source "ReportChartTap.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportChartTap;->attachToOverlayNear(Landroid/view/View;IZLjava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$content:Landroid/view/ViewGroup;

.field final synthetic val$ctrl:Ljava/lang/Object;

.field final synthetic val$isPie:Z

.field final synthetic val$orig:Landroid/view/View;

.field final synthetic val$root:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(ZLandroid/view/View;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 75
    iput-boolean p1, p0, Laurabuyfix/ReportChartTap$3;->val$isPie:Z

    iput-object p2, p0, Laurabuyfix/ReportChartTap$3;->val$orig:Landroid/view/View;

    iput-object p3, p0, Laurabuyfix/ReportChartTap$3;->val$ctrl:Ljava/lang/Object;

    iput-object p4, p0, Laurabuyfix/ReportChartTap$3;->val$content:Landroid/view/ViewGroup;

    iput-object p5, p0, Laurabuyfix/ReportChartTap$3;->val$root:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .line 77
    iget-boolean p1, p0, Laurabuyfix/ReportChartTap$3;->val$isPie:Z

    if-eqz p1, :cond_11

    iget-object p1, p0, Laurabuyfix/ReportChartTap$3;->val$orig:Landroid/view/View;

    iget-object v0, p0, Laurabuyfix/ReportChartTap$3;->val$ctrl:Ljava/lang/Object;

    iget-object v1, p0, Laurabuyfix/ReportChartTap$3;->val$content:Landroid/view/ViewGroup;

    iget-object v2, p0, Laurabuyfix/ReportChartTap$3;->val$root:Landroid/view/ViewGroup;

    # invokes: Laurabuyfix/ReportChartTap;->handlePieTouch(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)Z
    invoke-static {p1, p2, v0, v1, v2}, Laurabuyfix/ReportChartTap;->access$000(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)Z

    move-result p1

    goto :goto_1d

    .line 78
    :cond_11
    iget-object p1, p0, Laurabuyfix/ReportChartTap$3;->val$orig:Landroid/view/View;

    iget-object v0, p0, Laurabuyfix/ReportChartTap$3;->val$ctrl:Ljava/lang/Object;

    iget-object v1, p0, Laurabuyfix/ReportChartTap$3;->val$content:Landroid/view/ViewGroup;

    iget-object v2, p0, Laurabuyfix/ReportChartTap$3;->val$root:Landroid/view/ViewGroup;

    # invokes: Laurabuyfix/ReportChartTap;->handleBarTouch(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)Z
    invoke-static {p1, p2, v0, v1, v2}, Laurabuyfix/ReportChartTap;->access$100(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)Z

    move-result p1

    :goto_1d
    return p1
.end method
