.class Laurabuyfix/ArtFx$4;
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
.field final synthetic val$guardEnt:Laurabuyfix/ArtFx$FadeEnt;


# direct methods
.method constructor <init>(Laurabuyfix/ArtFx$FadeEnt;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 340
    iput-object p1, p0, Laurabuyfix/ArtFx$4;->val$guardEnt:Laurabuyfix/ArtFx$FadeEnt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 343
    iget-object v0, p0, Laurabuyfix/ArtFx$4;->val$guardEnt:Laurabuyfix/ArtFx$FadeEnt;

    iget-boolean v0, v0, Laurabuyfix/ArtFx$FadeEnt;->done:Z

    if-eqz v0, :cond_7

    return-void

    .line 347
    :cond_7
    :try_start_7
    iget-object v0, p0, Laurabuyfix/ArtFx$4;->val$guardEnt:Laurabuyfix/ArtFx$FadeEnt;

    iget-object v0, v0, Laurabuyfix/ArtFx$FadeEnt;->st:Ljava/lang/Object;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Laurabuyfix/ArtFx;->writeT(Ljava/lang/Object;F)V
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_10

    .line 350
    :catchall_10
    iget-object v0, p0, Laurabuyfix/ArtFx$4;->val$guardEnt:Laurabuyfix/ArtFx$FadeEnt;

    const/4 v1, 0x1

    iput-boolean v1, v0, Laurabuyfix/ArtFx$FadeEnt;->done:Z

    return-void
.end method
