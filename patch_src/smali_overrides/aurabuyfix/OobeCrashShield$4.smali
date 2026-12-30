.class Laurabuyfix/OobeCrashShield$4;
.super Ljava/lang/Object;
.source "OobeCrashShield.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeCrashShield;->copyToClipboard(Landroid/content/Context;)V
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

    .line 394
    iput-object p1, p0, Laurabuyfix/OobeCrashShield$4;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 396
    iget-object v0, p0, Laurabuyfix/OobeCrashShield$4;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Laurabuyfix/OobeCrashShield;->buildDiagnosticReport(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 397
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Laurabuyfix/OobeCrashShield$4$1;

    invoke-direct {v2, p0, v0}, Laurabuyfix/OobeCrashShield$4$1;-><init>(Laurabuyfix/OobeCrashShield$4;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
