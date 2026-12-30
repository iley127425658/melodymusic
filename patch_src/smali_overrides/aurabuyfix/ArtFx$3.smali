.class Laurabuyfix/ArtFx$3;
.super Ljava/lang/Object;
.source "ArtFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ArtFx;->staggerRow(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fEnt:Laurabuyfix/ArtFx$FadeEnt;


# direct methods
.method constructor <init>(Laurabuyfix/ArtFx$FadeEnt;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 332
    iput-object p1, p0, Laurabuyfix/ArtFx$3;->val$fEnt:Laurabuyfix/ArtFx$FadeEnt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 335
    iget-object v0, p0, Laurabuyfix/ArtFx$3;->val$fEnt:Laurabuyfix/ArtFx$FadeEnt;

    # invokes: Laurabuyfix/ArtFx;->startRowAnim(Laurabuyfix/ArtFx$FadeEnt;)V
    invoke-static {v0}, Laurabuyfix/ArtFx;->access$300(Laurabuyfix/ArtFx$FadeEnt;)V

    return-void
.end method
