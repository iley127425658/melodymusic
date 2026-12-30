.class final Laurabuyfix/FavLib$SourceLikes;
.super Ljava/lang/Object;
.source "FavLib.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/FavLib;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SourceLikes"
.end annotation


# instance fields
.field loaded:Z

.field longIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field nativeCount:I

.field strKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field tag:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 1207
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1209
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Laurabuyfix/FavLib$SourceLikes;->strKeys:Ljava/util/Set;

    .line 1210
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Laurabuyfix/FavLib$SourceLikes;->longIds:Ljava/util/Set;

    const/4 v0, 0x0

    .line 1211
    iput-boolean v0, p0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z

    .line 1212
    iput v0, p0, Laurabuyfix/FavLib$SourceLikes;->nativeCount:I

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/FavLib$1;)V
    .locals 0

    .line 1207
    invoke-direct {p0}, Laurabuyfix/FavLib$SourceLikes;-><init>()V

    return-void
.end method


# virtual methods
.method matches(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    :try_start_0
    const-string v1, "kugou"

    .line 1217
    iget-object v2, p0, Laurabuyfix/FavLib$SourceLikes;->tag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Laurabuyfix/FavLib$SourceLikes;->strKeys:Ljava/util/Set;

    invoke-static {p1}, Laurabuyfix/FavLib;->access$400(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const-string v1, "netease"

    .line 1218
    iget-object v2, p0, Laurabuyfix/FavLib$SourceLikes;->tag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p0, p0, Laurabuyfix/FavLib$SourceLikes;->longIds:Ljava/util/Set;

    const-string v1, "a"

    invoke-static {p1, v1}, Laurabuyfix/FavLib;->access$500(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 1219
    :cond_2
    iget-object p0, p0, Laurabuyfix/FavLib$SourceLikes;->strKeys:Ljava/util/Set;

    invoke-static {p1}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v0
.end method
