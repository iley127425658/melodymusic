.class Laurabuyfix/PrivateRadioController$1;
.super Ljava/lang/Object;
.source "PrivateRadioController.java"

# interfaces
.implements Laurabuyfix/PrivateRadioCardView$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/PrivateRadioController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEndRadio()V
    .registers 1

    .line 17
    invoke-static {}, Laurabuyfix/PrivateRadio;->endRadioByUser()V

    return-void
.end method

.method public onStartOrToggle()V
    .registers 1

    .line 16
    invoke-static {}, Laurabuyfix/PrivateRadio;->startOrToggle()V

    return-void
.end method

.method public onSwipeTrack(I)V
    .registers 2

    .line 18
    invoke-static {p1}, Laurabuyfix/PrivateRadio;->swipeTrack(I)V

    return-void
.end method
