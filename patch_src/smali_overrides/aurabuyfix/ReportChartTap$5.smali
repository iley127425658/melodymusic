.class Laurabuyfix/ReportChartTap$5;
.super Ljava/lang/Object;
.source "ReportChartTap.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportChartTap;->showCard(Landroid/view/View;Landroid/view/ViewGroup;FFLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$token:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 243
    iput-object p1, p0, Laurabuyfix/ReportChartTap$5;->val$token:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 245
    # getter for: Laurabuyfix/ReportChartTap;->sPopupLayer:Landroid/view/View;
    invoke-static {}, Laurabuyfix/ReportChartTap;->access$200()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/ReportChartTap$5;->val$token:Landroid/view/View;

    if-ne v0, v1, :cond_b

    invoke-static {}, Laurabuyfix/ReportChartTap;->dismiss()V

    :cond_b
    return-void
.end method
