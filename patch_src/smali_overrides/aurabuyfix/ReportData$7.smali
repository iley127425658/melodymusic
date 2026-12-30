.class final Laurabuyfix/ReportData$7;
.super Ljava/lang/Object;
.source "ReportData.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportData;->startArtistFetch(Landroid/content/Context;Ljava/util/List;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$rep:Laurabuyfix/ReportData$SongAgg;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Laurabuyfix/ReportData$SongAgg;)V
    .locals 0

    .line 407
    iput-object p1, p0, Laurabuyfix/ReportData$7;->val$app:Landroid/content/Context;

    iput-object p2, p0, Laurabuyfix/ReportData$7;->val$name:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/ReportData$7;->val$rep:Laurabuyfix/ReportData$SongAgg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "?"

    .line 410
    :try_start_0
    iget-object v1, p0, Laurabuyfix/ReportData$7;->val$app:Landroid/content/Context;

    iget-object v2, p0, Laurabuyfix/ReportData$7;->val$name:Ljava/lang/String;

    iget-object v3, p0, Laurabuyfix/ReportData$7;->val$rep:Laurabuyfix/ReportData$SongAgg;

    invoke-static {v1, v2, v3}, Laurabuyfix/ReportData;->access$500(Landroid/content/Context;Ljava/lang/String;Laurabuyfix/ReportData$SongAgg;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    if-eqz v0, :cond_0

    .line 411
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const-string v0, "?"

    .line 412
    :cond_1
    invoke-static {}, Laurabuyfix/ReportData;->access$600()Ljava/util/Map;

    move-result-object v1

    monitor-enter v1

    :try_start_1
    invoke-static {}, Laurabuyfix/ReportData;->access$600()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Laurabuyfix/ReportData$7;->val$name:Ljava/lang/String;

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 413
    :try_start_2
    iget-object v1, p0, Laurabuyfix/ReportData$7;->val$app:Landroid/content/Context;

    const-string v2, "aurareport_artist_mid"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Laurabuyfix/ReportData$7;->val$name:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 414
    :catchall_1
    invoke-static {}, Laurabuyfix/ReportData;->access$700()Ljava/util/Set;

    move-result-object v0

    monitor-enter v0

    :try_start_3
    invoke-static {}, Laurabuyfix/ReportData;->access$700()Ljava/util/Set;

    move-result-object v1

    iget-object p0, p0, Laurabuyfix/ReportData$7;->val$name:Ljava/lang/String;

    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 415
    invoke-static {}, Laurabuyfix/ReportData;->access$400()V

    return-void

    :catchall_2
    move-exception p0

    .line 414
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p0

    :catchall_3
    move-exception p0

    .line 412
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw p0
.end method
