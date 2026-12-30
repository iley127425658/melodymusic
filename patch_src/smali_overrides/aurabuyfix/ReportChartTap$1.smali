.class Laurabuyfix/ReportChartTap$1;
.super Ljava/lang/Object;
.source "ReportChartTap.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportChartTap;->attach(Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$content:Landroid/view/ViewGroup;

.field final synthetic val$ctrl:Ljava/lang/Object;

.field final synthetic val$root:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 40
    iput-object p1, p0, Laurabuyfix/ReportChartTap$1;->val$ctrl:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/ReportChartTap$1;->val$content:Landroid/view/ViewGroup;

    iput-object p3, p0, Laurabuyfix/ReportChartTap$1;->val$root:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .line 42
    iget-object v0, p0, Laurabuyfix/ReportChartTap$1;->val$ctrl:Ljava/lang/Object;

    iget-object v1, p0, Laurabuyfix/ReportChartTap$1;->val$content:Landroid/view/ViewGroup;

    iget-object v2, p0, Laurabuyfix/ReportChartTap$1;->val$root:Landroid/view/ViewGroup;

    # invokes: Laurabuyfix/ReportChartTap;->handlePieTouch(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)Z
    invoke-static {p1, p2, v0, v1, v2}, Laurabuyfix/ReportChartTap;->access$000(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)Z

    move-result p1

    return p1
.end method
