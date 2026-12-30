.class Laurabuyfix/SettingsModPatch$3$2;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SettingsModPatch$3;->run(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/SettingsModPatch$3;

.field final synthetic val$fComp:Ljava/lang/Object;

.field final synthetic val$iconJ21:Ljava/lang/Object;

.field final synthetic val$lc2:Ljava/lang/Object;


# direct methods
.method constructor <init>(Laurabuyfix/SettingsModPatch$3;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 362
    iput-object p1, p0, Laurabuyfix/SettingsModPatch$3$2;->this$0:Laurabuyfix/SettingsModPatch$3;

    iput-object p2, p0, Laurabuyfix/SettingsModPatch$3$2;->val$iconJ21:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/SettingsModPatch$3$2;->val$lc2:Ljava/lang/Object;

    iput-object p4, p0, Laurabuyfix/SettingsModPatch$3$2;->val$fComp:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 365
    :try_start_0
    sget-object v0, Laurabuyfix/SettingsModPatch;->mH21D:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_38

    .line 366
    sget-object v0, Laurabuyfix/SettingsModPatch;->mH21D:Ljava/lang/reflect/Method;

    const-string v1, "\u9ad8\u7ea7"

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v4, p0, Laurabuyfix/SettingsModPatch$3$2;->val$iconJ21:Ljava/lang/Object;

    iget-object v5, p0, Laurabuyfix/SettingsModPatch$3$2;->val$lc2:Ljava/lang/Object;

    iget-object v6, p0, Laurabuyfix/SettingsModPatch$3$2;->val$fComp:Ljava/lang/Object;

    const/4 v2, 0x0

    .line 367
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v2, 0x0

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    .line 366
    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_23
    .catchall {:try_start_0 .. :try_end_23} :catchall_24

    goto :goto_38

    :catchall_24
    move-exception v0

    .line 370
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "adv home row err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SettingsModPatch"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_38
    :goto_38
    return-void
.end method
