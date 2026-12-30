.class Laurabuyfix/SettingsModPatch$8;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SettingsModPatch;->toggleCustom(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;ZLaurabuyfix/CRef$Cb1;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Laurabuyfix/CRef$Cb1;

.field final synthetic val$checked:Z

.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$summary:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Laurabuyfix/CRef$Cb1;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 544
    iput-object p1, p0, Laurabuyfix/SettingsModPatch$8;->val$cb:Laurabuyfix/CRef$Cb1;

    iput-object p2, p0, Laurabuyfix/SettingsModPatch$8;->val$title:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/SettingsModPatch$8;->val$summary:Ljava/lang/String;

    iput-boolean p4, p0, Laurabuyfix/SettingsModPatch$8;->val$checked:Z

    iput-object p5, p0, Laurabuyfix/SettingsModPatch$8;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 547
    :try_start_0
    new-instance v0, Laurabuyfix/SettingsModPatch$8$1;

    invoke-direct {v0, p0}, Laurabuyfix/SettingsModPatch$8$1;-><init>(Laurabuyfix/SettingsModPatch$8;)V

    invoke-static {v0}, Laurabuyfix/SettingsModPatch;->makeSafeNc2(Laurabuyfix/SettingsModPatch$Nc2Body;)Ljava/lang/Object;

    move-result-object v5

    .line 552
    sget-object v0, Laurabuyfix/SettingsModPatch;->mH21F:Ljava/lang/reflect/Method;

    iget-object v1, p0, Laurabuyfix/SettingsModPatch$8;->val$title:Ljava/lang/String;

    iget-object v2, p0, Laurabuyfix/SettingsModPatch$8;->val$summary:Ljava/lang/String;

    iget-boolean v3, p0, Laurabuyfix/SettingsModPatch$8;->val$checked:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v6, p0, Laurabuyfix/SettingsModPatch$8;->val$composer:Ljava/lang/Object;

    const/4 v7, 0x0

    .line 553
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object v7, v8

    move-object v8, v9

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    .line 552
    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2c
    .catchall {:try_start_0 .. :try_end_2c} :catchall_2d

    goto :goto_41

    :catchall_2d
    move-exception v0

    .line 555
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "toggleCustom err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SettingsModPatch"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_41
    return-void
.end method
