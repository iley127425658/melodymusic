.class Laurabuyfix/UpstreamHub$17;
.super Ljava/lang/Object;
.source "UpstreamHub.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHub;->addToggle(Ljava/lang/Object;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$extraAction:Ljava/lang/Runnable;

.field final synthetic val$prefKey:Ljava/lang/String;

.field final synthetic val$state:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 194
    iput-object p1, p0, Laurabuyfix/UpstreamHub$17;->val$state:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/UpstreamHub$17;->val$prefKey:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/UpstreamHub$17;->val$extraAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 196
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_b

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    .line 197
    :goto_c
    iget-object v0, p0, Laurabuyfix/UpstreamHub$17;->val$state:Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 198
    const-string v0, "ambient_master_switch"

    iget-object v1, p0, Laurabuyfix/UpstreamHub$17;->val$prefKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 199
    invoke-static {p1}, Laurabuyfix/AmbientSynth;->setEnabled(Z)V

    .line 200
    iget-object p1, p0, Laurabuyfix/UpstreamHub$17;->val$prefKey:Ljava/lang/String;

    invoke-static {}, Laurabuyfix/AmbientSynth;->isEnabled()Z

    move-result v0

    invoke-static {p1, v0}, Laurabuyfix/HubEnv;->putBool(Ljava/lang/String;Z)V

    goto :goto_56

    .line 201
    :cond_2c
    const-string v0, "ambient_follow_switch"

    iget-object v1, p0, Laurabuyfix/UpstreamHub$17;->val$prefKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 202
    invoke-static {p1}, Laurabuyfix/AmbientSynth;->setFollowPlayback(Z)V

    .line 203
    iget-object p1, p0, Laurabuyfix/UpstreamHub$17;->val$prefKey:Ljava/lang/String;

    invoke-static {}, Laurabuyfix/AmbientSynth;->isFollowPlayback()Z

    move-result v0

    invoke-static {p1, v0}, Laurabuyfix/HubEnv;->putBool(Ljava/lang/String;Z)V

    goto :goto_56

    .line 204
    :cond_43
    const-string v0, "listenbrainz_enabled_mirror"

    iget-object v1, p0, Laurabuyfix/UpstreamHub$17;->val$prefKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 205
    invoke-static {p1}, Laurabuyfix/ListenBrainzHub;->setEnabled(Z)V

    goto :goto_56

    .line 207
    :cond_51
    iget-object v0, p0, Laurabuyfix/UpstreamHub$17;->val$prefKey:Ljava/lang/String;

    invoke-static {v0, p1}, Laurabuyfix/HubEnv;->putBool(Ljava/lang/String;Z)V

    .line 209
    :goto_56
    iget-object p1, p0, Laurabuyfix/UpstreamHub$17;->val$extraAction:Ljava/lang/Runnable;

    if-eqz p1, :cond_73

    .line 211
    iget-object p1, p0, Laurabuyfix/UpstreamHub$17;->val$prefKey:Ljava/lang/String;

    const-string v0, "ambient_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_73

    iget-object p1, p0, Laurabuyfix/UpstreamHub$17;->val$prefKey:Ljava/lang/String;

    const-string v0, "listenbrainz_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_73

    iget-object p1, p0, Laurabuyfix/UpstreamHub$17;->val$extraAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 213
    :cond_73
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
