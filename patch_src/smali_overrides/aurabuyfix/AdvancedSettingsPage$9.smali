.class Laurabuyfix/AdvancedSettingsPage$9;
.super Ljava/lang/Object;
.source "AdvancedSettingsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvancedSettingsPage;->navRunnable(Ljava/lang/String;)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$route:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 353
    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$9;->val$route:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 356
    :try_start_0
    # getter for: Laurabuyfix/AdvancedSettingsPage;->sNav:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/AdvancedSettingsPage;->access$600()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_b

    # getter for: Laurabuyfix/AdvancedSettingsPage;->sNav:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/AdvancedSettingsPage;->access$600()Ljava/lang/Object;

    move-result-object v0

    goto :goto_f

    :cond_b
    invoke-static {}, Laurabuyfix/SettingsModPatch;->getSavedNav()Ljava/lang/Object;

    move-result-object v0

    .line 357
    :goto_f
    iget-object v1, p0, Laurabuyfix/AdvancedSettingsPage$9;->val$route:Ljava/lang/String;

    invoke-static {v0, v1}, Laurabuyfix/SettingsModPatch;->navigate(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    goto :goto_33

    :catchall_15
    move-exception v0

    .line 359
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "nav "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Laurabuyfix/AdvancedSettingsPage$9;->val$route:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " err: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AdvSettings"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_33
    return-void
.end method
