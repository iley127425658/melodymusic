.class Laurabuyfix/LoginVault$3;
.super Ljava/lang/Object;
.source "LoginVault.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LoginVault;->captureAsync(Ljava/lang/Object;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$platform:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 290
    iput-object p1, p0, Laurabuyfix/LoginVault$3;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Laurabuyfix/LoginVault$3;->val$platform:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 293
    iget-object v0, p0, Laurabuyfix/LoginVault$3;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Laurabuyfix/LoginVault$3;->val$platform:Ljava/lang/String;

    invoke-static {v0, v1}, Laurabuyfix/LoginVault;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    .line 294
    const-wide/16 v0, 0x5dc

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 295
    :goto_0
    iget-object v0, p0, Laurabuyfix/LoginVault$3;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Laurabuyfix/LoginVault$3;->val$platform:Ljava/lang/String;

    invoke-static {v0, v1}, Laurabuyfix/LoginVault;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    .line 296
    return-void
.end method
