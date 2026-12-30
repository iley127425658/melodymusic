.class Laurabuyfix/AuraViz$2;
.super Ljava/lang/Object;
.source "AuraViz.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraViz;->renderInner(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 497
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 500
    instance-of v0, p1, Landroid/content/Context;

    if-eqz v0, :cond_7

    check-cast p1, Landroid/content/Context;

    goto :goto_b

    :cond_7
    # invokes: Laurabuyfix/AuraViz;->ctx()Landroid/content/Context;
    invoke-static {}, Laurabuyfix/AuraViz;->access$100()Landroid/content/Context;

    move-result-object p1

    .line 501
    :goto_b
    new-instance v0, Laurabuyfix/AuraViz$VizView;

    invoke-direct {v0, p1}, Laurabuyfix/AuraViz$VizView;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
