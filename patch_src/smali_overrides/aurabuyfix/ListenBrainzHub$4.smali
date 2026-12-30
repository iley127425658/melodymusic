.class Laurabuyfix/ListenBrainzHub$4;
.super Ljava/lang/Object;
.source "ListenBrainzHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ListenBrainzHub;->doSubmitListen(Laurabuyfix/ListenBrainzHub$Session;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$album:Ljava/lang/String;

.field final synthetic val$artist:Ljava/lang/String;

.field final synthetic val$dur:J

.field final synthetic val$listenedAt:Ljava/lang/Long;

.field final synthetic val$root:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;

.field final synthetic val$tok:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 291
    iput-object p1, p0, Laurabuyfix/ListenBrainzHub$4;->val$root:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/ListenBrainzHub$4;->val$tok:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/ListenBrainzHub$4;->val$title:Ljava/lang/String;

    iput-object p4, p0, Laurabuyfix/ListenBrainzHub$4;->val$artist:Ljava/lang/String;

    iput-object p5, p0, Laurabuyfix/ListenBrainzHub$4;->val$album:Ljava/lang/String;

    iput-wide p6, p0, Laurabuyfix/ListenBrainzHub$4;->val$dur:J

    iput-object p8, p0, Laurabuyfix/ListenBrainzHub$4;->val$listenedAt:Ljava/lang/Long;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 293
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ListenBrainzHub$4;->val$root:Ljava/lang/String;

    iget-object v1, p0, Laurabuyfix/ListenBrainzHub$4;->val$tok:Ljava/lang/String;

    const-string v2, "single"

    iget-object v3, p0, Laurabuyfix/ListenBrainzHub$4;->val$title:Ljava/lang/String;

    iget-object v4, p0, Laurabuyfix/ListenBrainzHub$4;->val$artist:Ljava/lang/String;

    iget-object v5, p0, Laurabuyfix/ListenBrainzHub$4;->val$album:Ljava/lang/String;

    iget-wide v6, p0, Laurabuyfix/ListenBrainzHub$4;->val$dur:J

    iget-object v8, p0, Laurabuyfix/ListenBrainzHub$4;->val$listenedAt:Ljava/lang/Long;

    invoke-static/range {v0 .. v8}, Laurabuyfix/ListenBrainzHub;->access$400(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
