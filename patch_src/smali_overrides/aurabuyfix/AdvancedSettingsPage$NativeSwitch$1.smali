.class Laurabuyfix/AdvancedSettingsPage$NativeSwitch$1;
.super Ljava/lang/Object;
.source "AdvancedSettingsPage.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->animateTo(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/AdvancedSettingsPage$NativeSwitch;


# direct methods
.method constructor <init>(Laurabuyfix/AdvancedSettingsPage$NativeSwitch;)V
    .registers 2

    .line 554
    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch$1;->this$0:Laurabuyfix/AdvancedSettingsPage$NativeSwitch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 556
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    .line 557
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_13

    iget-object v0, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch$1;->this$0:Laurabuyfix/AdvancedSettingsPage$NativeSwitch;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    # setter for: Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->t:F
    invoke-static {v0, p1}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->access$702(Laurabuyfix/AdvancedSettingsPage$NativeSwitch;F)F

    .line 558
    :cond_13
    iget-object p1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch$1;->this$0:Laurabuyfix/AdvancedSettingsPage$NativeSwitch;

    invoke-virtual {p1}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->invalidate()V

    return-void
.end method
