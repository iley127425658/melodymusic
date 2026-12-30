.class Laurabuyfix/PageReqCache$Entry;
.super Ljava/lang/Object;
.source "PageReqCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/PageReqCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Entry"
.end annotation


# instance fields
.field final json:Lorg/json/JSONObject;

.field final neg:Z

.field final time:J


# direct methods
.method constructor <init>(Lorg/json/JSONObject;JZ)V
    .registers 5

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/PageReqCache$Entry;->json:Lorg/json/JSONObject;

    iput-wide p2, p0, Laurabuyfix/PageReqCache$Entry;->time:J

    iput-boolean p4, p0, Laurabuyfix/PageReqCache$Entry;->neg:Z

    return-void
.end method
