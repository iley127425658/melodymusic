.class final Laurabuyfix/LikePl$6;
.super Ljava/lang/Object;
.source "LikePl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LikePl;->manualSyncFromCurrent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 603
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 606
    :try_start_0
    invoke-static {}, Laurabuyfix/LikePl;->access$300()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-static {}, Laurabuyfix/LikePl;->access$300()Ljava/lang/Object;

    move-result-object v2

    goto :goto_0

    :cond_0
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object v2

    .line 607
    :goto_0
    invoke-static {}, Laurabuyfix/KugouSync;->getSource()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/LikePl;->access$800(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 608
    invoke-static {v0, v4}, Laurabuyfix/LikePl;->access$900(ZLjava/lang/String;)V

    .line 609
    invoke-static {}, Laurabuyfix/LikePl;->access$1000()Landroid/os/Handler;

    move-result-object v5

    new-instance v6, Laurabuyfix/LikePl$6$1;

    invoke-direct {v6, p0}, Laurabuyfix/LikePl$6$1;-><init>(Laurabuyfix/LikePl$6;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 616
    :try_start_1
    invoke-static {v2, v3}, Laurabuyfix/LikePl;->access$1100(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_2
    const-string v5, "AuraLikePl"

    const-string v6, "fetchFullLikedPlaylist err"

    .line 618
    invoke-static {v5, v6, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    if-eqz v4, :cond_1

    .line 620
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    .line 622
    invoke-static {v2, v3}, Laurabuyfix/LikePl;->access$1200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_3

    const-string v2, "c"

    .line 623
    invoke-static {p0, v2}, Laurabuyfix/LikePl;->access$1300(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    goto :goto_4

    :cond_1
    move p0, v1

    :goto_2
    const/4 v5, 0x4

    if-gt p0, v5, :cond_3

    .line 626
    invoke-static {v2, v3, p0, v1}, Laurabuyfix/LikePl;->access$400(Ljava/lang/Object;Ljava/lang/String;IZ)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 627
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v5, :cond_2

    goto :goto_3

    :cond_2
    const-wide/16 v5, 0x7d0

    .line 628
    :try_start_3
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catch_0
    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    move p0, v0

    :goto_4
    if-eqz v4, :cond_9

    .line 631
    :try_start_4
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_7

    .line 635
    :cond_4
    invoke-static {}, Laurabuyfix/LikePl;->access$1400()V

    .line 637
    invoke-static {}, Laurabuyfix/LikePl;->access$1500()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 639
    :try_start_5
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v1

    move v5, v0

    :goto_5
    if-ltz v3, :cond_6

    .line 640
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 641
    invoke-static {v6}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 642
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_5

    invoke-static {}, Laurabuyfix/LikePl;->access$1600()Ljava/util/HashMap;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    .line 643
    invoke-static {}, Laurabuyfix/LikePl;->access$1600()Ljava/util/HashMap;

    move-result-object v8

    invoke-virtual {v8, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 644
    invoke-static {}, Laurabuyfix/LikePl;->access$1700()Ljava/util/ArrayList;

    move-result-object v8

    invoke-virtual {v8, v0, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 645
    invoke-static {}, Laurabuyfix/LikePl;->access$1900()Ljava/util/Map;

    move-result-object v8

    invoke-static {}, Laurabuyfix/LikePl;->access$1804()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v8, v7, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 646
    invoke-static {v6}, Laurabuyfix/LikePl;->access$2000(Ljava/lang/Object;)V

    add-int/lit8 v5, v5, 0x1

    :cond_5
    add-int/lit8 v3, v3, -0x1

    goto :goto_5

    .line 650
    :cond_6
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 651
    :try_start_6
    invoke-static {}, Laurabuyfix/LikePl;->access$200()Landroid/content/SharedPreferences;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 652
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "sync_once_done_v1"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 653
    :cond_7
    invoke-static {}, Laurabuyfix/LikePl;->access$2100()V

    if-lez p0, :cond_8

    .line 655
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v3, p0, -0x2

    if-ge v2, v3, :cond_8

    .line 656
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u540c\u6b65 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u9996\uff08\u4e91\u7aef\u663e\u793a\u5171 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u9996\uff0c\u53ef\u518d\u70b9\u4e00\u6b21\u8865\u5168\uff09\uff0c\u672c\u5730\u5171 "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Laurabuyfix/LikePl;->listSongs()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u9996"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_6

    .line 658
    :cond_8
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u540c\u6b65\u5b8c\u6210\uff1a\u65b0\u589e "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u9996\uff0c\u672c\u5730\u300c\u559c\u6b22\u300d\u5171 "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Laurabuyfix/LikePl;->listSongs()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u9996"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 660
    :goto_6
    invoke-static {v1, p0}, Laurabuyfix/LikePl;->access$900(ZLjava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_8

    :catchall_1
    move-exception p0

    .line 650
    :try_start_7
    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw p0

    :cond_9
    :goto_7
    const-string p0, "\u6682\u672a\u8bfb\u53d6\u5230\u300c\u6211\u559c\u6b22\u7684\u97f3\u4e50\u300d\u5b8c\u6574\u5217\u8868\uff0c\u8bf7\u786e\u8ba4\u7f51\u7edc\u6b63\u5e38\u540e\u91cd\u8bd5"

    .line 632
    invoke-static {v1, p0}, Laurabuyfix/LikePl;->access$900(ZLjava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 665
    invoke-static {}, Laurabuyfix/LikePl;->access$2200()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_2
    move-exception p0

    :try_start_9
    const-string v2, "AuraLikePl"

    const-string v3, "manualSync err"

    .line 662
    invoke-static {v2, v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string p0, "\u540c\u6b65\u51fa\u73b0\u5f02\u5e38\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    .line 663
    invoke-static {v1, p0}, Laurabuyfix/LikePl;->access$900(ZLjava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 665
    :goto_8
    invoke-static {}, Laurabuyfix/LikePl;->access$2200()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_3
    move-exception p0

    invoke-static {}, Laurabuyfix/LikePl;->access$2200()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 666
    throw p0
.end method
