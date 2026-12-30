.class final Laurabuyfix/QqCredits$1;
.super Ljava/lang/Object;
.source "QqCredits.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/QqCredits;->getCatsCached(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/LinkedHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$artist:Ljava/lang/String;

.field final synthetic val$finalMidHint:Ljava/lang/String;

.field final synthetic val$holder:[Ljava/util/LinkedHashMap;

.field final synthetic val$t0:J

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;[Ljava/util/LinkedHashMap;)V
    .locals 0

    .line 368
    iput-object p1, p0, Laurabuyfix/QqCredits$1;->val$finalMidHint:Ljava/lang/String;

    iput-wide p2, p0, Laurabuyfix/QqCredits$1;->val$t0:J

    iput-object p4, p0, Laurabuyfix/QqCredits$1;->val$title:Ljava/lang/String;

    iput-object p5, p0, Laurabuyfix/QqCredits$1;->val$artist:Ljava/lang/String;

    iput-object p6, p0, Laurabuyfix/QqCredits$1;->val$holder:[Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 370
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 371
    iget-object v1, p0, Laurabuyfix/QqCredits$1;->val$finalMidHint:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xe

    if-ne v1, v2, :cond_0

    .line 372
    iget-object v0, p0, Laurabuyfix/QqCredits$1;->val$finalMidHint:Ljava/lang/String;

    invoke-static {v0}, Laurabuyfix/QqCredits;->access$000(Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object v0

    .line 374
    :cond_0
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ge v1, v2, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v4, p0, Laurabuyfix/QqCredits$1;->val$t0:J

    sub-long/2addr v1, v4

    const-wide/16 v4, 0x640

    cmp-long v1, v1, v4

    if-gez v1, :cond_2

    .line 375
    iget-object v1, p0, Laurabuyfix/QqCredits$1;->val$title:Ljava/lang/String;

    iget-object v2, p0, Laurabuyfix/QqCredits$1;->val$artist:Ljava/lang/String;

    invoke-static {v1, v2}, Laurabuyfix/QqCredits;->access$100(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 376
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    iget-object v2, p0, Laurabuyfix/QqCredits$1;->val$finalMidHint:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 377
    invoke-static {v1}, Laurabuyfix/QqCredits;->access$000(Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object v1

    .line 378
    invoke-static {}, Laurabuyfix/QqCredits;->access$200()[Ljava/lang/String;

    move-result-object v2

    array-length v4, v2

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v6, v2, v5

    .line 379
    invoke-virtual {v0, v6}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v1, v6}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v1, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 383
    :cond_2
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    const/4 v2, 0x4

    if-ge v1, v2, :cond_3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v4, p0, Laurabuyfix/QqCredits$1;->val$t0:J

    sub-long/2addr v1, v4

    const-wide/16 v4, 0x898

    cmp-long v1, v1, v4

    if-gez v1, :cond_3

    .line 384
    iget-object v1, p0, Laurabuyfix/QqCredits$1;->val$title:Ljava/lang/String;

    iget-object v2, p0, Laurabuyfix/QqCredits$1;->val$artist:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Laurabuyfix/QqCredits;->access$300(Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashMap;)V

    .line 386
    :cond_3
    iget-object p0, p0, Laurabuyfix/QqCredits$1;->val$holder:[Ljava/util/LinkedHashMap;

    aput-object v0, p0, v3

    return-void
.end method
