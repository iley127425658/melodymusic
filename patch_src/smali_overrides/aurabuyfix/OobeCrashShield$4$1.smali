.class Laurabuyfix/OobeCrashShield$4$1;
.super Ljava/lang/Object;
.source "OobeCrashShield.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeCrashShield$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobeCrashShield$4;

.field final synthetic val$report:Ljava/lang/String;


# direct methods
.method constructor <init>(Laurabuyfix/OobeCrashShield$4;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 397
    iput-object p1, p0, Laurabuyfix/OobeCrashShield$4$1;->this$0:Laurabuyfix/OobeCrashShield$4;

    iput-object p2, p0, Laurabuyfix/OobeCrashShield$4$1;->val$report:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 400
    const-string v0, "clipboard"

    .line 0
    const-string v1, "\u5df2\u590d\u5236 OOBE \u8bca\u65ad\u65e5\u5fd7\uff08"

    const/4 v2, 0x1

    .line 400
    :try_start_5
    iget-object v3, p0, Laurabuyfix/OobeCrashShield$4$1;->this$0:Laurabuyfix/OobeCrashShield$4;

    iget-object v3, v3, Laurabuyfix/OobeCrashShield$4;->val$ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_18

    iget-object v3, p0, Laurabuyfix/OobeCrashShield$4$1;->this$0:Laurabuyfix/OobeCrashShield$4;

    iget-object v3, v3, Laurabuyfix/OobeCrashShield$4;->val$ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    goto :goto_1c

    :cond_18
    iget-object v3, p0, Laurabuyfix/OobeCrashShield$4$1;->this$0:Laurabuyfix/OobeCrashShield$4;

    iget-object v3, v3, Laurabuyfix/OobeCrashShield$4;->val$ctx:Landroid/content/Context;

    .line 401
    :goto_1c
    invoke-virtual {v3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ClipboardManager;

    if-nez v3, :cond_2f

    .line 402
    iget-object v3, p0, Laurabuyfix/OobeCrashShield$4$1;->this$0:Laurabuyfix/OobeCrashShield$4;

    iget-object v3, v3, Laurabuyfix/OobeCrashShield$4;->val$ctx:Landroid/content/Context;

    invoke-virtual {v3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/content/ClipboardManager;

    .line 403
    :cond_2f
    const-string v0, "oobe_diag"

    iget-object v4, p0, Laurabuyfix/OobeCrashShield$4$1;->val$report:Ljava/lang/String;

    invoke-static {v0, v4}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 404
    iget-object v0, p0, Laurabuyfix/OobeCrashShield$4$1;->this$0:Laurabuyfix/OobeCrashShield$4;

    iget-object v0, v0, Laurabuyfix/OobeCrashShield$4;->val$ctx:Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Laurabuyfix/OobeCrashShield$4$1;->val$report:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u5b57\uff09\uff0c\u8bf7\u76f4\u63a5\u7c98\u8d34\u53d1\u7ed9\u8c46\u5305"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_5c
    .catchall {:try_start_5 .. :try_end_5c} :catchall_5d

    goto :goto_7b

    :catchall_5d
    move-exception v0

    .line 406
    iget-object v1, p0, Laurabuyfix/OobeCrashShield$4$1;->this$0:Laurabuyfix/OobeCrashShield$4;

    iget-object v1, v1, Laurabuyfix/OobeCrashShield$4;->val$ctx:Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u590d\u5236\u5931\u8d25: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_7b
    return-void
.end method
