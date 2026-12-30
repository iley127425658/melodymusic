.class final Laurabuyfix/UniFavPerf$Entry;
.super Ljava/lang/Object;
.source "UniFavPerf.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/UniFavPerf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field final cls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field final kind:I

.field final member:Ljava/lang/Object;

.field final name:Ljava/lang/String;

.field final params:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(ILjava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput p1, p0, Laurabuyfix/UniFavPerf$Entry;->kind:I

    .line 37
    iput-object p2, p0, Laurabuyfix/UniFavPerf$Entry;->cls:Ljava/lang/Class;

    .line 38
    iput-object p3, p0, Laurabuyfix/UniFavPerf$Entry;->name:Ljava/lang/String;

    .line 39
    iput-object p4, p0, Laurabuyfix/UniFavPerf$Entry;->params:[Ljava/lang/Class;

    .line 40
    iput-object p5, p0, Laurabuyfix/UniFavPerf$Entry;->member:Ljava/lang/Object;

    return-void
.end method
