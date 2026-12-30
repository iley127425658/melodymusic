.class Laurabuyfix/ReportUi$Controller$7;
.super Ljava/lang/Object;
.source "ReportUi.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportUi$Controller;->spinRefreshIcon(Laurabuyfix/NativeGlassView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ReportUi$Controller;

.field final synthetic val$btn:Laurabuyfix/NativeGlassView;


# direct methods
.method constructor <init>(Laurabuyfix/ReportUi$Controller;Laurabuyfix/NativeGlassView;)V
    .locals 0

    .line 499
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller$7;->this$0:Laurabuyfix/ReportUi$Controller;

    iput-object p2, p0, Laurabuyfix/ReportUi$Controller$7;->val$btn:Laurabuyfix/NativeGlassView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 501
    :try_start_0
    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$7;->val$btn:Laurabuyfix/NativeGlassView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Laurabuyfix/NativeGlassView;->setIconAngle(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
