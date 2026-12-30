.class Laurabuyfix/SettingsModPatch$2;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SettingsModPatch;->renderMergedAudioSwitch(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Object;Ljava/lang/Object;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$curAuto:Z

.field final synthetic val$curPreset:Ljava/lang/String;

.field final synthetic val$fDx1:Ljava/lang/Object;

.field final synthetic val$fOnChange:Ljava/lang/Object;

.field final synthetic val$fStObj:Ljava/lang/Object;


# direct methods
.method constructor <init>(ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 212
    iput-boolean p1, p0, Laurabuyfix/SettingsModPatch$2;->val$curAuto:Z

    iput-object p2, p0, Laurabuyfix/SettingsModPatch$2;->val$fOnChange:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/SettingsModPatch$2;->val$fDx1:Ljava/lang/Object;

    iput-object p4, p0, Laurabuyfix/SettingsModPatch$2;->val$curPreset:Ljava/lang/String;

    iput-object p5, p0, Laurabuyfix/SettingsModPatch$2;->val$fStObj:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 216
    :try_start_0
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_b

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_12

    :cond_b
    iget-boolean p1, p0, Laurabuyfix/SettingsModPatch$2;->val$curAuto:Z

    if-nez p1, :cond_11

    const/4 p1, 0x1

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    .line 217
    :goto_12
    iget-object v0, p0, Laurabuyfix/SettingsModPatch$2;->val$fOnChange:Ljava/lang/Object;

    if-eqz v0, :cond_2b

    iget-boolean v0, p0, Laurabuyfix/SettingsModPatch$2;->val$curAuto:Z

    if-eq v0, p1, :cond_2b

    .line 218
    # getter for: Laurabuyfix/SettingsModPatch;->mNc2B:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/SettingsModPatch;->access$100()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/SettingsModPatch$2;->val$fOnChange:Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    :cond_2b
    iget-object v0, p0, Laurabuyfix/SettingsModPatch$2;->val$fDx1:Ljava/lang/Object;

    if-eqz v0, :cond_60

    .line 221
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "g"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_3f
    .catchall {:try_start_0 .. :try_end_3f} :catchall_73

    .line 222
    const-string v1, "smart"

    if-eqz p1, :cond_4d

    .line 223
    :try_start_43
    iget-object v2, p0, Laurabuyfix/SettingsModPatch$2;->val$fDx1:Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_60

    .line 224
    :cond_4d
    iget-object v2, p0, Laurabuyfix/SettingsModPatch$2;->val$curPreset:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_60

    .line 225
    iget-object v1, p0, Laurabuyfix/SettingsModPatch$2;->val$fDx1:Ljava/lang/Object;

    const-string v2, "reference"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    :cond_60
    :goto_60
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    # setter for: Laurabuyfix/SettingsModPatch;->sLastAudioToggleMs:J
    invoke-static {v0, v1}, Laurabuyfix/SettingsModPatch;->access$202(J)J

    .line 229
    iget-object v0, p0, Laurabuyfix/SettingsModPatch$2;->val$fStObj:Ljava/lang/Object;

    if-eqz v0, :cond_87

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {v0, p1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_72
    .catchall {:try_start_43 .. :try_end_72} :catchall_73

    goto :goto_87

    :catchall_73
    move-exception p1

    .line 231
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "merged switch cb: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SettingsModPatch"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    :cond_87
    :goto_87
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
