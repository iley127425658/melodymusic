.class final Laurabuyfix/SilenceGuard$2;
.super Ljava/lang/Object;
.source "SilenceGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SilenceGuard;->tick(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$fsu:Ljava/lang/Object;

.field final synthetic val$fsuCls:Ljava/lang/Class;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Class;)V
    .locals 0

    .line 178
    iput-object p1, p0, Laurabuyfix/SilenceGuard$2;->val$fsu:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/SilenceGuard$2;->val$fsuCls:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v0, "AuraSilenceGuard"

    const-string v1, "stuck helper bridge silence recovered (db="

    const/4 v2, 0x0

    .line 181
    :try_start_0
    iget-object v3, p0, Laurabuyfix/SilenceGuard$2;->val$fsu:Ljava/lang/Object;

    iget-object v4, p0, Laurabuyfix/SilenceGuard$2;->val$fsuCls:Ljava/lang/Class;

    invoke-static {v3, v4}, Laurabuyfix/SilenceGuard;->access$100(Ljava/lang/Object;Ljava/lang/Class;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "y"

    if-nez v3, :cond_0

    :try_start_1
    iget-object v3, p0, Laurabuyfix/SilenceGuard$2;->val$fsu:Ljava/lang/Object;

    iget-object v5, p0, Laurabuyfix/SilenceGuard$2;->val$fsuCls:Ljava/lang/Class;

    invoke-static {v3, v5, v4}, Laurabuyfix/SilenceGuard;->access$200(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)F

    move-result v3

    const/high16 v5, -0x3da40000    # -55.0f

    cmpg-float v3, v3, v5

    if-gez v3, :cond_3

    .line 182
    :cond_0
    iget-object v3, p0, Laurabuyfix/SilenceGuard$2;->val$fsuCls:Ljava/lang/Class;

    const-string v5, "h"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 183
    iget-object v5, p0, Laurabuyfix/SilenceGuard$2;->val$fsuCls:Ljava/lang/Class;

    const-string v6, "g"

    new-array v7, v2, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    const/4 v6, 0x1

    .line 184
    invoke-virtual {v3, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 185
    invoke-virtual {v5, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    if-eqz v3, :cond_1

    .line 186
    iget-object v6, p0, Laurabuyfix/SilenceGuard$2;->val$fsu:Ljava/lang/Object;

    new-array v7, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v6, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    if-eqz v5, :cond_2

    .line 187
    iget-object v3, p0, Laurabuyfix/SilenceGuard$2;->val$fsu:Ljava/lang/Object;

    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v5, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Laurabuyfix/SilenceGuard;->access$302(J)J

    .line 189
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Laurabuyfix/SilenceGuard$2;->val$fsu:Ljava/lang/Object;

    iget-object p0, p0, Laurabuyfix/SilenceGuard$2;->val$fsuCls:Ljava/lang/Class;

    invoke-static {v1, p0, v4}, Laurabuyfix/SilenceGuard;->access$200(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)F

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_2
    const-string v1, "recover err"

    .line 192
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 194
    :cond_3
    :goto_0
    invoke-static {v2}, Laurabuyfix/SilenceGuard;->access$402(Z)Z

    return-void

    :catchall_1
    move-exception p0

    invoke-static {v2}, Laurabuyfix/SilenceGuard;->access$402(Z)Z

    .line 195
    throw p0
.end method
