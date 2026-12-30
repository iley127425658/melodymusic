.class Laurabuyfix/AmbientDialogUi$10;
.super Ljava/lang/Object;
.source "AmbientDialogUi.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientDialogUi;->showInternal(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 255
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    if-nez p2, :cond_d

    const p2, 0x3f333333    # 0.7f

    .line 256
    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    goto :goto_18

    :cond_d
    const/4 v0, 0x1

    if-eq p2, v0, :cond_13

    const/4 v0, 0x3

    if-ne p2, v0, :cond_18

    :cond_13
    const/high16 p2, 0x3f800000    # 1.0f

    .line 257
    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    :cond_18
    :goto_18
    const/4 p1, 0x0

    return p1
.end method
