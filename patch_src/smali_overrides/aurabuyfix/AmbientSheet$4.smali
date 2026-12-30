.class Laurabuyfix/AmbientSheet$4;
.super Ljava/lang/Object;
.source "AmbientSheet.java"

# interfaces
.implements Laurabuyfix/AmbientSheet$OnVal;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientSheet;->buildAndShow(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 446
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVal(F)V
    .locals 0

    .line 447
    invoke-static {p1}, Laurabuyfix/AmbientSynth;->setMasterVolume(F)V

    return-void
.end method
