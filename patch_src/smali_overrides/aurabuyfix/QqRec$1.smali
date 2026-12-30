.class final Laurabuyfix/QqRec$1;
.super Ljava/lang/Object;
.source "QqRec.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/QqRec;->fetch()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$box:[Lorg/json/JSONObject;


# direct methods
.method constructor <init>([Lorg/json/JSONObject;)V
    .locals 0

    .line 203
    iput-object p1, p0, Laurabuyfix/QqRec$1;->val$box:[Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 205
    :try_start_0
    iget-object p0, p0, Laurabuyfix/QqRec$1;->val$box:[Lorg/json/JSONObject;

    const-string v0, "music.recommend.RecommendFeed"

    const-string v1, "get_recommend_feed"

    const-string v2, "{\"direction\":0,\"page\":1,\"s_num\":0,\"v_cache\":[],\"recomm_type\":1}"

    invoke-static {v0, v1, v2}, Laurabuyfix/Bridge;->qqMusicu(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
