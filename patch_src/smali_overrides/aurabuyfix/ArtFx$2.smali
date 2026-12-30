.class Laurabuyfix/ArtFx$2;
.super Ljava/lang/Object;
.source "ArtFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ArtFx;->artworkFade(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$artEnt:Laurabuyfix/ArtFx$ArtEnt;


# direct methods
.method constructor <init>(Laurabuyfix/ArtFx$ArtEnt;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 247
    iput-object p1, p0, Laurabuyfix/ArtFx$2;->val$artEnt:Laurabuyfix/ArtFx$ArtEnt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 251
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ArtFx$2;->val$artEnt:Laurabuyfix/ArtFx$ArtEnt;

    iget-object v0, v0, Laurabuyfix/ArtFx$ArtEnt;->st:Ljava/lang/Object;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 252
    # getter for: Laurabuyfix/ArtFx;->MAIN:Landroid/os/Handler;
    invoke-static {}, Laurabuyfix/ArtFx;->access$100()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Laurabuyfix/ArtFx$2$1;

    invoke-direct {v1, p0}, Laurabuyfix/ArtFx$2$1;-><init>(Laurabuyfix/ArtFx$2;)V

    const-wide/16 v2, 0x118

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    goto :goto_1d

    .line 259
    :catchall_18
    iget-object v0, p0, Laurabuyfix/ArtFx$2;->val$artEnt:Laurabuyfix/ArtFx$ArtEnt;

    const/4 v1, 0x1

    iput-boolean v1, v0, Laurabuyfix/ArtFx$ArtEnt;->finished:Z

    :goto_1d
    return-void
.end method
