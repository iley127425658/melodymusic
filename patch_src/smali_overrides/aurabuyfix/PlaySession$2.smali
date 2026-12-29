.class Laurabuyfix/PlaySession$2;
.super Ljava/lang/Object;
.source "PlaySession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PlaySession;->onColdStart(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private attempt:I

.field final synthetic val$p:Landroid/content/SharedPreferences;

.field final synthetic val$savedIdx:I

.field final synthetic val$savedPos:J

.field final synthetic val$shouldPlay:Z


# direct methods
.method constructor <init>(IJZLandroid/content/SharedPreferences;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 136
    iput p1, p0, Laurabuyfix/PlaySession$2;->val$savedIdx:I

    iput-wide p2, p0, Laurabuyfix/PlaySession$2;->val$savedPos:J

    iput-boolean p4, p0, Laurabuyfix/PlaySession$2;->val$shouldPlay:Z

    iput-object p5, p0, Laurabuyfix/PlaySession$2;->val$p:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 137
    iput p1, p0, Laurabuyfix/PlaySession$2;->attempt:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 139
    iget v0, p0, Laurabuyfix/PlaySession$2;->attempt:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Laurabuyfix/PlaySession$2;->attempt:I

    .line 141
    :try_start_0
    invoke-static {}, Laurabuyfix/PlaySession;->access$200()I

    move-result v0

    if-lez v0, :cond_7

    .line 143
    invoke-static {}, Laurabuyfix/PlaySession;->access$300()Ljava/lang/Object;

    move-result-object v2

    .line 144
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "n0"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 145
    instance-of v4, v3, Ljava/lang/Integer;

    const/4 v6, 0x0

    if-eqz v4, :cond_0

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_0

    :cond_0
    move v3, v6

    .line 146
    :goto_0
    iget v4, p0, Laurabuyfix/PlaySession$2;->val$savedIdx:I

    if-ltz v4, :cond_1

    if-ge v4, v0, :cond_1

    move v3, v4

    .line 147
    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "getDuration"

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 148
    instance-of v4, v0, Ljava/lang/Long;

    const-wide/16 v7, 0x0

    if-eqz v4, :cond_2

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    goto :goto_1

    :cond_2
    move-wide v4, v7

    .line 149
    :goto_1
    iget-wide v9, p0, Laurabuyfix/PlaySession$2;->val$savedPos:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-wide/16 v11, 0x3e8

    cmp-long v0, v9, v11

    if-lez v0, :cond_4

    cmp-long v0, v4, v7

    if-lez v0, :cond_3

    const-wide/16 v7, 0x5dc

    sub-long/2addr v4, v7

    cmp-long v0, v9, v4

    if-gez v0, :cond_4

    .line 151
    :cond_3
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "q"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v7}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 152
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-wide v4, p0, Laurabuyfix/PlaySession$2;->val$savedPos:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 155
    :catchall_0
    :cond_4
    :try_start_2
    iget-boolean v0, p0, Laurabuyfix/PlaySession$2;->val$shouldPlay:Z

    if-eqz v0, :cond_6

    .line 156
    invoke-static {v1}, Laurabuyfix/PlaySession;->access$402(Z)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 158
    :try_start_3
    invoke-static {v2}, Laurabuyfix/PlaySession;->access$500(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 159
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "V"

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 160
    :cond_5
    :try_start_4
    invoke-static {v6}, Laurabuyfix/PlaySession;->access$402(Z)Z

    .line 161
    iget-object v0, p0, Laurabuyfix/PlaySession$2;->val$p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "ps_paused_by_user"

    invoke-interface {v0, v1, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_2

    :catchall_1
    move-exception v0

    .line 160
    invoke-static {v6}, Laurabuyfix/PlaySession;->access$402(Z)Z

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_6
    :goto_2
    return-void

    .line 166
    :catchall_2
    :cond_7
    iget v0, p0, Laurabuyfix/PlaySession$2;->attempt:I

    const/16 v1, 0xa

    if-ge v0, v1, :cond_8

    invoke-static {}, Laurabuyfix/PlaySession;->access$100()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-static {}, Laurabuyfix/PlaySession;->access$100()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_8
    return-void
.end method
