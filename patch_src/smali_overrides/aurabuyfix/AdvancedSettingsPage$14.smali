.class Laurabuyfix/AdvancedSettingsPage$14;
.super Ljava/lang/Object;
.source "AdvancedSettingsPage.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvancedSettingsPage;->showMixDialog(Ljava/lang/Object;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 706
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 708
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    if-nez p2, :cond_d

    const p2, 0x3f47ae14    # 0.78f

    .line 709
    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    goto :goto_18

    :cond_d
    const/4 v0, 0x1

    if-eq p2, v0, :cond_13

    const/4 v0, 0x3

    if-ne p2, v0, :cond_18

    :cond_13
    const/high16 p2, 0x3f800000    # 1.0f

    .line 710
    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    :cond_18
    :goto_18
    const/4 p1, 0x0

    return p1
.end method
