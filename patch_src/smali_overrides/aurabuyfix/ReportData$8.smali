.class final Laurabuyfix/ReportData$8;
.super Ljava/lang/Object;
.source "ReportData.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportData;->startLyricFetch(Landroid/content/Context;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$s:Laurabuyfix/ReportData$SongAgg;


# direct methods
.method constructor <init>(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;Ljava/lang/String;)V
    .locals 0

    .line 456
    iput-object p1, p0, Laurabuyfix/ReportData$8;->val$app:Landroid/content/Context;

    iput-object p2, p0, Laurabuyfix/ReportData$8;->val$s:Laurabuyfix/ReportData$SongAgg;

    iput-object p3, p0, Laurabuyfix/ReportData$8;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 460
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportData$8;->val$app:Landroid/content/Context;

    iget-object v1, p0, Laurabuyfix/ReportData$8;->val$s:Laurabuyfix/ReportData$SongAgg;

    invoke-static {v0, v1}, Laurabuyfix/ReportData;->access$800(Landroid/content/Context;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 461
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    :cond_0
    const-string v0, "?"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string v0, "?"

    .line 463
    :cond_1
    :goto_0
    invoke-static {}, Laurabuyfix/ReportData;->access$900()Ljava/util/Map;

    move-result-object v1

    monitor-enter v1

    .line 464
    :try_start_1
    invoke-static {}, Laurabuyfix/ReportData;->access$900()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Laurabuyfix/ReportData$8;->val$key:Ljava/lang/String;

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    invoke-static {}, Laurabuyfix/ReportData;->access$1000()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Laurabuyfix/ReportData$8;->val$key:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 466
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 467
    :try_start_2
    iget-object v1, p0, Laurabuyfix/ReportData$8;->val$app:Landroid/content/Context;

    const-string v2, "aurareport_lyrics"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Laurabuyfix/ReportData$8;->val$key:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 468
    :catchall_1
    invoke-static {}, Laurabuyfix/ReportData;->access$1100()Ljava/util/Set;

    move-result-object v0

    monitor-enter v0

    :try_start_3
    invoke-static {}, Laurabuyfix/ReportData;->access$1100()Ljava/util/Set;

    move-result-object v1

    iget-object p0, p0, Laurabuyfix/ReportData$8;->val$key:Ljava/lang/String;

    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 469
    invoke-static {}, Laurabuyfix/ReportData;->access$400()V

    return-void

    :catchall_2
    move-exception p0

    .line 468
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p0

    :catchall_3
    move-exception p0

    .line 466
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw p0
.end method
