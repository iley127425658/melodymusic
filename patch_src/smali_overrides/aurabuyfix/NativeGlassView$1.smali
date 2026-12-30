.class Laurabuyfix/NativeGlassView$1;
.super Ljava/lang/Object;
.source "NativeGlassView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NativeGlassView;->initPreDrawTracking()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/NativeGlassView;


# direct methods
.method constructor <init>(Laurabuyfix/NativeGlassView;)V
    .locals 0

    .line 99
    iput-object p1, p0, Laurabuyfix/NativeGlassView$1;->this$0:Laurabuyfix/NativeGlassView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 2

    .line 101
    iget-object v0, p0, Laurabuyfix/NativeGlassView$1;->this$0:Laurabuyfix/NativeGlassView;

    invoke-static {v0}, Laurabuyfix/NativeGlassView;->access$000(Laurabuyfix/NativeGlassView;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 102
    iget-object v1, p0, Laurabuyfix/NativeGlassView$1;->this$0:Laurabuyfix/NativeGlassView;

    invoke-virtual {v1}, Laurabuyfix/NativeGlassView;->isShown()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 103
    invoke-virtual {v0}, Landroid/view/View;->getScrollY()I

    move-result v0

    int-to-float v0, v0

    .line 104
    iget-object v1, p0, Laurabuyfix/NativeGlassView$1;->this$0:Laurabuyfix/NativeGlassView;

    invoke-static {v1}, Laurabuyfix/NativeGlassView;->access$100(Laurabuyfix/NativeGlassView;)F

    move-result v1

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_0

    .line 105
    iget-object v1, p0, Laurabuyfix/NativeGlassView$1;->this$0:Laurabuyfix/NativeGlassView;

    invoke-static {v1, v0}, Laurabuyfix/NativeGlassView;->access$102(Laurabuyfix/NativeGlassView;F)F

    .line 106
    iget-object p0, p0, Laurabuyfix/NativeGlassView$1;->this$0:Laurabuyfix/NativeGlassView;

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->invalidate()V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
