.class Laurabuyfix/AuraUiKit$3$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "AuraUiKit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraUiKit$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/AuraUiKit$3;


# direct methods
.method constructor <init>(Laurabuyfix/AuraUiKit$3;)V
    .locals 0

    .line 239
    iput-object p1, p0, Laurabuyfix/AuraUiKit$3$3;->this$0:Laurabuyfix/AuraUiKit$3;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 241
    invoke-static {}, Laurabuyfix/AuraUiKit;->dismissHomeLoading()V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 240
    invoke-static {}, Laurabuyfix/AuraUiKit;->dismissHomeLoading()V

    return-void
.end method
