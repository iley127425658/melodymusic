.class Laurabuyfix/KugouSessionKeeper$3;
.super Ljava/lang/Object;
.source "KugouSessionKeeper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/KugouSessionKeeper;->onCookieChanged(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appObj:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 164
    iput-object p1, p0, Laurabuyfix/KugouSessionKeeper$3;->val$appObj:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 166
    const-wide/16 v0, 0x15e

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 167
    :goto_0
    iget-object v0, p0, Laurabuyfix/KugouSessionKeeper$3;->val$appObj:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/KugouSessionKeeper;->access$100(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v0

    .line 168
    if-eqz v0, :cond_2

    invoke-static {v0}, Laurabuyfix/KugouSessionKeeper;->access$200(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 169
    :cond_0
    invoke-static {v0}, Laurabuyfix/KugouSessionKeeper;->access$300(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "kugouCookie"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 170
    invoke-static {v1}, Laurabuyfix/KugouSessionKeeper;->hasRealKugouCookie(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 171
    invoke-static {v0}, Laurabuyfix/KugouSessionKeeper;->access$300(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-static {v0, v2, v1}, Laurabuyfix/KugouSessionKeeper;->access$400(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 172
    const/4 v0, 0x1

    invoke-static {v0}, Laurabuyfix/KugouSessionKeeper;->access$500(Z)V

    .line 174
    :cond_1
    return-void

    .line 168
    :cond_2
    :goto_1
    return-void
.end method
