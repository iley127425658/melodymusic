.class final Laurabuyfix/QqRec$2;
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

.field final synthetic val$from1:I


# direct methods
.method constructor <init>([Lorg/json/JSONObject;I)V
    .locals 0

    .line 209
    iput-object p1, p0, Laurabuyfix/QqRec$2;->val$box:[Lorg/json/JSONObject;

    iput p2, p0, Laurabuyfix/QqRec$2;->val$from1:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v0, "{\"From\":"

    .line 211
    :try_start_0
    iget-object v1, p0, Laurabuyfix/QqRec$2;->val$box:[Lorg/json/JSONObject;

    const-string v2, "music.playlist.PlaylistSquare"

    const-string v3, "GetRecommendFeed"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Laurabuyfix/QqRec$2;->val$from1:I

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ",\"Size\":40}"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, v3, p0}, Laurabuyfix/Bridge;->qqMusicu(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const/4 v0, 0x1

    aput-object p0, v1, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
