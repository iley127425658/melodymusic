.class final Laurabuyfix/LikePl$3;
.super Ljava/lang/Object;
.source "LikePl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LikePl;->persistAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$copy:Ljava/util/List;

.field final synthetic val$p:Landroid/content/SharedPreferences;

.field final synthetic val$seqMap:Ljava/util/Map;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/util/Map;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 253
    iput-object p1, p0, Laurabuyfix/LikePl$3;->val$copy:Ljava/util/List;

    iput-object p2, p0, Laurabuyfix/LikePl$3;->val$seqMap:Ljava/util/Map;

    iput-object p3, p0, Laurabuyfix/LikePl$3;->val$p:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 256
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 257
    iget-object v1, p0, Laurabuyfix/LikePl$3;->val$copy:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 258
    invoke-static {v2}, Laurabuyfix/LikePl;->access$100(Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 259
    invoke-static {v2}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 260
    iget-object v4, p0, Laurabuyfix/LikePl$3;->val$seqMap:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    const-string v4, "seq"

    if-eqz v2, :cond_0

    .line 261
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    goto :goto_1

    :cond_0
    const-wide/16 v5, 0x0

    :goto_1
    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 262
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 264
    :cond_1
    iget-object p0, p0, Laurabuyfix/LikePl$3;->val$p:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "items_json_v1"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    const-string v0, "AuraLikePl"

    const-string v1, "persistAsync err"

    .line 266
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    return-void
.end method
