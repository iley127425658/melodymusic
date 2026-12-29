.class Laurabuyfix/UpstreamHubClean$11;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Laurabuyfix/UpstreamHubClean$ValReader;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$prefKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 223
    iput-object p1, p0, Laurabuyfix/UpstreamHubClean$11;->val$prefKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Z)Z
    .locals 2

    .line 225
    const-string v0, "listenbrainz_enabled_mirror"

    iget-object v1, p0, Laurabuyfix/UpstreamHubClean$11;->val$prefKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Laurabuyfix/ListenBrainzHub;->enabled()Z

    move-result p1

    return p1

    .line 226
    :cond_0
    const-string v0, "ambient_master_switch"

    iget-object v1, p0, Laurabuyfix/UpstreamHubClean$11;->val$prefKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Laurabuyfix/AmbientSynth;->isEnabled()Z

    move-result p1

    return p1

    .line 227
    :cond_1
    iget-object v0, p0, Laurabuyfix/UpstreamHubClean$11;->val$prefKey:Ljava/lang/String;

    invoke-static {v0, p1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method
