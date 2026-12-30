.class Laurabuyfix/AuraViz$6;
.super Ljava/lang/Object;
.source "AuraViz.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraViz;->renderSettings(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$obj:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 694
    iput-object p1, p0, Laurabuyfix/AuraViz$6;->val$obj:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 697
    iget-object v0, p0, Laurabuyfix/AuraViz$6;->val$obj:Ljava/lang/Object;

    # invokes: Laurabuyfix/AuraViz;->renderSettingsInner(Ljava/lang/Object;)V
    invoke-static {v0}, Laurabuyfix/AuraViz;->access$400(Ljava/lang/Object;)V

    return-void
.end method
