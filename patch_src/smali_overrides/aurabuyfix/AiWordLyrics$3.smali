.class Laurabuyfix/AiWordLyrics$3;
.super Ljava/lang/Object;
.source "AiWordLyrics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AiWordLyrics;->scheduleBorrow(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fp:Ljava/lang/String;

.field final synthetic val$lines:Ljava/util/List;

.field final synthetic val$runKey:Ljava/lang/String;

.field final synthetic val$songKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 812
    iput-object p1, p0, Laurabuyfix/AiWordLyrics$3;->val$lines:Ljava/util/List;

    iput-object p2, p0, Laurabuyfix/AiWordLyrics$3;->val$songKey:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/AiWordLyrics$3;->val$fp:Ljava/lang/String;

    iput-object p4, p0, Laurabuyfix/AiWordLyrics$3;->val$runKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    .line 815
    :try_start_0
    iget-object v1, p0, Laurabuyfix/AiWordLyrics$3;->val$lines:Ljava/util/List;

    invoke-static {v1}, Laurabuyfix/AiWordLyrics;->access$100(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 817
    iget-object v2, p0, Laurabuyfix/AiWordLyrics$3;->val$lines:Ljava/util/List;

    invoke-static {v2, v1}, Laurabuyfix/AiWordLyrics;->access$200(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 818
    iget-object v2, p0, Laurabuyfix/AiWordLyrics$3;->val$songKey:Ljava/lang/String;

    iget-object v3, p0, Laurabuyfix/AiWordLyrics$3;->val$fp:Ljava/lang/String;

    invoke-static {v2, v3, v1}, Laurabuyfix/AiWordLyrics;->access$300(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 819
    iget-object v2, p0, Laurabuyfix/AiWordLyrics$3;->val$runKey:Ljava/lang/String;

    invoke-static {v2, v1}, Laurabuyfix/AiWordLyrics;->access$000(Ljava/lang/String;Ljava/util/List;)V

    .line 820
    iget-object v2, p0, Laurabuyfix/AiWordLyrics$3;->val$songKey:Ljava/lang/String;

    invoke-static {v2, v1}, Laurabuyfix/AiWordLyrics;->access$000(Ljava/lang/String;Ljava/util/List;)V

    .line 821
    invoke-static {v1}, Laurabuyfix/AiWordLyrics;->access$400(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 825
    :cond_0
    invoke-static {}, Laurabuyfix/AiWordLyrics;->access$500()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_1
    iget-object v2, p0, Laurabuyfix/AiWordLyrics$3;->val$runKey:Ljava/lang/String;

    invoke-static {}, Laurabuyfix/AiWordLyrics;->access$600()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v0}, Laurabuyfix/AiWordLyrics;->access$602(Ljava/lang/String;)Ljava/lang/String;

    :cond_1
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catchall_1
    invoke-static {}, Laurabuyfix/AiWordLyrics;->access$500()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_2
    iget-object v2, p0, Laurabuyfix/AiWordLyrics$3;->val$runKey:Ljava/lang/String;

    invoke-static {}, Laurabuyfix/AiWordLyrics;->access$600()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {v0}, Laurabuyfix/AiWordLyrics;->access$602(Ljava/lang/String;)Ljava/lang/String;

    :cond_2
    monitor-exit v1

    :goto_0
    return-void

    :catchall_2
    move-exception v0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    throw v0
.end method
