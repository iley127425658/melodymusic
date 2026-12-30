.class Laurabuyfix/SettingsModPatch$9;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SettingsModPatch;->clickRow(Ljava/lang/String;Ljava/lang/String;Laurabuyfix/CRef$Cb0;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Laurabuyfix/CRef$Cb0;

.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$summary:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Laurabuyfix/CRef$Cb0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 569
    iput-object p1, p0, Laurabuyfix/SettingsModPatch$9;->val$cb:Laurabuyfix/CRef$Cb0;

    iput-object p2, p0, Laurabuyfix/SettingsModPatch$9;->val$title:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/SettingsModPatch$9;->val$summary:Ljava/lang/String;

    iput-object p4, p0, Laurabuyfix/SettingsModPatch$9;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 572
    :try_start_0
    iget-object v0, p0, Laurabuyfix/SettingsModPatch$9;->val$cb:Laurabuyfix/CRef$Cb0;

    invoke-static {v0}, Laurabuyfix/SettingsModPatch;->makeSafeLc2(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object v5

    .line 573
    sget-object v0, Laurabuyfix/SettingsModPatch;->mH21D:Ljava/lang/reflect/Method;

    iget-object v1, p0, Laurabuyfix/SettingsModPatch$9;->val$title:Ljava/lang/String;

    iget-object v2, p0, Laurabuyfix/SettingsModPatch$9;->val$summary:Ljava/lang/String;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v6, p0, Laurabuyfix/SettingsModPatch$9;->val$composer:Ljava/lang/Object;

    const/4 v4, 0x0

    .line 574
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v4, 0xc

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v4, 0x0

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    .line 573
    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_24
    .catchall {:try_start_0 .. :try_end_24} :catchall_25

    goto :goto_39

    :catchall_25
    move-exception v0

    .line 576
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "clickRow inner err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SettingsModPatch"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_39
    return-void
.end method
