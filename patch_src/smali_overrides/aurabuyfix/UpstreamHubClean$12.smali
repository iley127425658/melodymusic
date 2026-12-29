.class Laurabuyfix/UpstreamHubClean$12;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Laurabuyfix/UpstreamHubClean$Writer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean;->toggleModSwitch(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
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

    .line 238
    iput-object p1, p0, Laurabuyfix/UpstreamHubClean$12;->val$prefKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public write(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 240
    iget-object v0, p0, Laurabuyfix/UpstreamHubClean$12;->val$prefKey:Ljava/lang/String;

    const-string v1, "auto_resume_on_start"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Laurabuyfix/ModSwitches;->setAutoResume(Z)V

    goto :goto_0

    .line 241
    :cond_0
    iget-object v0, p0, Laurabuyfix/UpstreamHubClean$12;->val$prefKey:Ljava/lang/String;

    const-string v1, "hide_home_card"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Laurabuyfix/ModSwitches;->setHideHomeCard(Z)V

    :cond_1
    :goto_0
    return-void
.end method
