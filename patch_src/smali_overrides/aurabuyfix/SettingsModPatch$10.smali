.class Laurabuyfix/SettingsModPatch$10;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SettingsModPatch;->groupCard(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$contentJ21:Ljava/lang/Object;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 590
    iput-object p1, p0, Laurabuyfix/SettingsModPatch$10;->val$title:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/SettingsModPatch$10;->val$contentJ21:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/SettingsModPatch$10;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 593
    :try_start_0
    sget-object v0, Laurabuyfix/SettingsModPatch;->mH21C:Ljava/lang/reflect/Method;

    iget-object v1, p0, Laurabuyfix/SettingsModPatch$10;->val$title:Ljava/lang/String;

    iget-object v2, p0, Laurabuyfix/SettingsModPatch$10;->val$contentJ21:Ljava/lang/Object;

    iget-object v3, p0, Laurabuyfix/SettingsModPatch$10;->val$composer:Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    goto :goto_2a

    :catchall_16
    move-exception v0

    .line 595
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "groupCard inner err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SettingsModPatch"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2a
    return-void
.end method
