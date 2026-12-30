.class final Laurabuyfix/AudioViz$3;
.super Ljava/lang/Object;
.source "AudioViz.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AudioViz;->renderInner(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 334
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 336
    instance-of p0, p1, Landroid/content/Context;

    if-eqz p0, :cond_0

    check-cast p1, Landroid/content/Context;

    goto :goto_0

    :cond_0
    invoke-static {}, Laurabuyfix/AudioViz;->access$100()Landroid/content/Context;

    move-result-object p1

    .line 337
    :goto_0
    new-instance p0, Laurabuyfix/AudioViz$WaveView;

    invoke-direct {p0, p1}, Laurabuyfix/AudioViz$WaveView;-><init>(Landroid/content/Context;)V

    return-object p0
.end method
