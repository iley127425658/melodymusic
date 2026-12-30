.class final Laurabuyfix/FavLib$Entry;
.super Ljava/lang/Object;
.source "FavLib.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/FavLib;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field addedAt:J

.field dedupe:Ljava/lang/String;

.field key:Ljava/lang/String;

.field seq:J

.field song:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;JJ)V
    .locals 0

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/FavLib$Entry;->key:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/FavLib$Entry;->dedupe:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/FavLib$Entry;->song:Ljava/lang/Object;

    iput-wide p4, p0, Laurabuyfix/FavLib$Entry;->addedAt:J

    iput-wide p6, p0, Laurabuyfix/FavLib$Entry;->seq:J

    return-void
.end method
