.class Laurabuyfix/UpstreamHubClean$10;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Laurabuyfix/AuraPanelUi$ChoiceCb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean;->choiceRow(Ljava/lang/Object;ILjava/lang/String;ILjava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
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

    .line 218
    iput-object p1, p0, Laurabuyfix/UpstreamHubClean$10;->val$prefKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChoice(I)V
    .locals 1

    .line 220
    :try_start_0
    iget-object v0, p0, Laurabuyfix/UpstreamHubClean$10;->val$prefKey:Ljava/lang/String;

    invoke-static {v0, p1}, Laurabuyfix/HubEnv;->putInt(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
