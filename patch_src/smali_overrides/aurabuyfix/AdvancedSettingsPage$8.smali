.class Laurabuyfix/AdvancedSettingsPage$8;
.super Ljava/lang/Object;
.source "AdvancedSettingsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvancedSettingsPage;->copyOobeDiagRunnable(Landroid/content/Context;)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 303
    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$8;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 305
    :try_start_0
    iget-object v0, p0, Laurabuyfix/AdvancedSettingsPage$8;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Laurabuyfix/OobeCrashShield;->copyToClipboard(Landroid/content/Context;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_e

    :catchall_6
    move-exception v0

    const-string v1, "AdvSettings"

    const-string v2, "copyOobeDiag err"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_e
    return-void
.end method
