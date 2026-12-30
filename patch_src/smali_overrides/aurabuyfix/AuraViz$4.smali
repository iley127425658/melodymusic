.class Laurabuyfix/AuraViz$4;
.super Ljava/lang/Object;
.source "AuraViz.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraViz;->tagQ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$label:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 562
    iput-object p1, p0, Laurabuyfix/AuraViz$4;->val$label:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 565
    iget-object v0, p0, Laurabuyfix/AuraViz$4;->val$label:Ljava/lang/String;

    # invokes: Laurabuyfix/AuraViz;->onAnchorPositionedLabeled(Ljava/lang/String;Ljava/lang/Object;)V
    invoke-static {v0, p1}, Laurabuyfix/AuraViz;->access$200(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p1, 0x0

    return-object p1
.end method
