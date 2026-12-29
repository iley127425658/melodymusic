.class Laurabuyfix/UpstreamHubClean$13;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Laurabuyfix/UpstreamHubClean$ValReader;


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

    .line 243
    iput-object p1, p0, Laurabuyfix/UpstreamHubClean$13;->val$prefKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Z)Z
    .locals 2

    .line 245
    :try_start_0
    iget-object v0, p0, Laurabuyfix/UpstreamHubClean$13;->val$prefKey:Ljava/lang/String;

    const-string v1, "auto_resume_on_start"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Laurabuyfix/ModSwitches;->isAutoResume()Z

    move-result p1

    goto :goto_0

    :cond_0
    invoke-static {}, Laurabuyfix/ModSwitches;->isHideHomeCard()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return p1
.end method
