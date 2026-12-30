.class Laurabuyfix/SingFix$Entry;
.super Ljava/lang/Object;
.source "SingFix.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/SingFix;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Entry"
.end annotation


# instance fields
.field idleSince:J

.field inUse:Z

.field final key:Ljava/lang/String;

.field final m10:Ljava/lang/Object;

.field refSeq:J


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Laurabuyfix/SingFix$Entry;->key:Ljava/lang/String;

    .line 44
    iput-object p2, p0, Laurabuyfix/SingFix$Entry;->m10:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 45
    iput-boolean p1, p0, Laurabuyfix/SingFix$Entry;->inUse:Z

    .line 46
    invoke-static {}, Laurabuyfix/SingFix;->access$004()J

    move-result-wide p1

    iput-wide p1, p0, Laurabuyfix/SingFix$Entry;->refSeq:J

    return-void
.end method
