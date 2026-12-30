.class Laurabuyfix/AuraViz$5;
.super Ljava/lang/Object;
.source "AuraViz.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraViz;->wrapAnchorMod(ILjava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$t:I


# direct methods
.method constructor <init>(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 602
    iput p1, p0, Laurabuyfix/AuraViz$5;->val$t:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 605
    iget v0, p0, Laurabuyfix/AuraViz$5;->val$t:I

    # invokes: Laurabuyfix/AuraViz;->onAnchorPositioned(ILjava/lang/Object;)V
    invoke-static {v0, p1}, Laurabuyfix/AuraViz;->access$300(ILjava/lang/Object;)V

    const/4 p1, 0x0

    return-object p1
.end method
