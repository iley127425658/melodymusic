.class Laurabuyfix/ArtFx$2$1;
.super Ljava/lang/Object;
.source "ArtFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ArtFx$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ArtFx$2;


# direct methods
.method constructor <init>(Laurabuyfix/ArtFx$2;)V
    .registers 2

    .line 252
    iput-object p1, p0, Laurabuyfix/ArtFx$2$1;->this$0:Laurabuyfix/ArtFx$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 255
    iget-object v0, p0, Laurabuyfix/ArtFx$2$1;->this$0:Laurabuyfix/ArtFx$2;

    iget-object v0, v0, Laurabuyfix/ArtFx$2;->val$artEnt:Laurabuyfix/ArtFx$ArtEnt;

    const/4 v1, 0x1

    iput-boolean v1, v0, Laurabuyfix/ArtFx$ArtEnt;->finished:Z

    return-void
.end method
