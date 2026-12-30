.class Laurabuyfix/ReportUi$Controller$6;
.super Ljava/lang/Object;
.source "ReportUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportUi$Controller;-><init>(Landroid/app/Activity;ZLandroid/view/View;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ReportUi$Controller;

.field final synthetic val$band:Laurabuyfix/NativeGlassView;

.field final synthetic val$header:Landroid/widget/LinearLayout;

.field final synthetic val$headerWrap:Landroid/widget/FrameLayout;

.field final synthetic val$sv:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Laurabuyfix/ReportUi$Controller;Laurabuyfix/NativeGlassView;Landroid/widget/LinearLayout;Landroid/widget/ScrollView;Landroid/widget/FrameLayout;)V
    .locals 0

    .line 404
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller$6;->this$0:Laurabuyfix/ReportUi$Controller;

    iput-object p2, p0, Laurabuyfix/ReportUi$Controller$6;->val$band:Laurabuyfix/NativeGlassView;

    iput-object p3, p0, Laurabuyfix/ReportUi$Controller$6;->val$header:Landroid/widget/LinearLayout;

    iput-object p4, p0, Laurabuyfix/ReportUi$Controller$6;->val$sv:Landroid/widget/ScrollView;

    iput-object p5, p0, Laurabuyfix/ReportUi$Controller$6;->val$headerWrap:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 407
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$6;->val$band:Laurabuyfix/NativeGlassView;

    invoke-virtual {v0}, Laurabuyfix/NativeGlassView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 408
    iget-object v1, p0, Laurabuyfix/ReportUi$Controller$6;->val$header:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 409
    iget-object v1, p0, Laurabuyfix/ReportUi$Controller$6;->val$band:Laurabuyfix/NativeGlassView;

    invoke-virtual {v1, v0}, Laurabuyfix/NativeGlassView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 410
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$6;->val$sv:Landroid/widget/ScrollView;

    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$6;->val$headerWrap:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0, v1, v1}, Landroid/widget/ScrollView;->setPadding(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
