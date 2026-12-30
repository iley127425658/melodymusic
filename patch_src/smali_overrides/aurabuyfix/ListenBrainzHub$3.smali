.class Laurabuyfix/ListenBrainzHub$3;
.super Ljava/lang/Object;
.source "ListenBrainzHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ListenBrainzHub;->announceIfNeeded(Laurabuyfix/ListenBrainzHub$Session;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$album:Ljava/lang/String;

.field final synthetic val$artist:Ljava/lang/String;

.field final synthetic val$dur:J

.field final synthetic val$root:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;

.field final synthetic val$tok:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 258
    iput-object p1, p0, Laurabuyfix/ListenBrainzHub$3;->val$root:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/ListenBrainzHub$3;->val$tok:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/ListenBrainzHub$3;->val$title:Ljava/lang/String;

    iput-object p4, p0, Laurabuyfix/ListenBrainzHub$3;->val$artist:Ljava/lang/String;

    iput-object p5, p0, Laurabuyfix/ListenBrainzHub$3;->val$album:Ljava/lang/String;

    iput-wide p6, p0, Laurabuyfix/ListenBrainzHub$3;->val$dur:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 260
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ListenBrainzHub$3;->val$root:Ljava/lang/String;

    iget-object v1, p0, Laurabuyfix/ListenBrainzHub$3;->val$tok:Ljava/lang/String;

    const-string v2, "playing_now"

    iget-object v3, p0, Laurabuyfix/ListenBrainzHub$3;->val$title:Ljava/lang/String;

    iget-object v4, p0, Laurabuyfix/ListenBrainzHub$3;->val$artist:Ljava/lang/String;

    iget-object v5, p0, Laurabuyfix/ListenBrainzHub$3;->val$album:Ljava/lang/String;

    iget-wide v6, p0, Laurabuyfix/ListenBrainzHub$3;->val$dur:J

    const/4 v8, 0x0

    invoke-static/range {v0 .. v8}, Laurabuyfix/ListenBrainzHub;->access$400(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
