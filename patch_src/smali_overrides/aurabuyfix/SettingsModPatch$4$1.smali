.class Laurabuyfix/SettingsModPatch$4$1;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SettingsModPatch$4;->run(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/SettingsModPatch$4;

.field final synthetic val$fComp:Ljava/lang/Object;


# direct methods
.method constructor <init>(Laurabuyfix/SettingsModPatch$4;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 382
    iput-object p1, p0, Laurabuyfix/SettingsModPatch$4$1;->this$0:Laurabuyfix/SettingsModPatch$4;

    iput-object p2, p0, Laurabuyfix/SettingsModPatch$4$1;->val$fComp:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 385
    :try_start_0
    # getter for: Laurabuyfix/SettingsModPatch;->mSn7I:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/SettingsModPatch;->access$400()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/SettingsModPatch$4$1;->this$0:Laurabuyfix/SettingsModPatch$4;

    iget-object v1, v1, Laurabuyfix/SettingsModPatch$4;->val$rowJ21:Ljava/lang/Object;

    iget-object v2, p0, Laurabuyfix/SettingsModPatch$4$1;->val$fComp:Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    goto :goto_2c

    :catchall_18
    move-exception v0

    .line 387
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sn7.i card err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SettingsModPatch"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2c
    return-void
.end method
