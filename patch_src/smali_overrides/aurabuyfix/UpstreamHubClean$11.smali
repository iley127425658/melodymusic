.class Laurabuyfix/UpstreamHubClean$11;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Laurabuyfix/UpstreamHubClean$Writer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$innerRunnable:Ljava/lang/String;

.field final synthetic val$prefKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 227
    iput-object p1, p0, Laurabuyfix/UpstreamHubClean$11;->val$prefKey:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/UpstreamHubClean$11;->val$innerRunnable:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public write(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-string v0, "aurabuyfix."

    .line 229
    iget-object v1, p0, Laurabuyfix/UpstreamHubClean$11;->val$prefKey:Ljava/lang/String;

    invoke-static {v1, p1}, Laurabuyfix/HubEnv;->putBool(Ljava/lang/String;Z)V

    .line 230
    const-string v1, "ambient_master_switch"

    iget-object v2, p0, Laurabuyfix/UpstreamHubClean$11;->val$prefKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p1}, Laurabuyfix/AmbientSynth;->setEnabled(Z)V

    .line 231
    :cond_0
    const-string v1, "listenbrainz_enabled_mirror"

    iget-object v2, p0, Laurabuyfix/UpstreamHubClean$11;->val$prefKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p1}, Laurabuyfix/ListenBrainzHub;->setEnabled(Z)V

    .line 232
    :cond_1
    iget-object p1, p0, Laurabuyfix/UpstreamHubClean$11;->val$innerRunnable:Ljava/lang/String;

    if-eqz p1, :cond_2

    .line 234
    :try_start_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Laurabuyfix/UpstreamHubClean$11;->val$innerRunnable:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    .line 235
    check-cast p1, Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method
