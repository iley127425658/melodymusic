.class public final Laurabuyfix/CoreLogic$WordLine;
.super Ljava/lang/Object;
.source "CoreLogic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/CoreLogic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WordLine"
.end annotation


# instance fields
.field public ce:[I

.field public end:I

.field public se:[I

.field public ss:[I

.field public start:I

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 274
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/CoreLogic$WordLine;->text:Ljava/lang/String;

    iput p2, p0, Laurabuyfix/CoreLogic$WordLine;->start:I

    iput p3, p0, Laurabuyfix/CoreLogic$WordLine;->end:I

    return-void
.end method


# virtual methods
.method public hasTiming()Z
    .locals 4

    .line 275
    iget-object v0, p0, Laurabuyfix/CoreLogic$WordLine;->ss:[I

    if-eqz v0, :cond_0

    iget-object v1, p0, Laurabuyfix/CoreLogic$WordLine;->se:[I

    if-eqz v1, :cond_0

    iget-object v2, p0, Laurabuyfix/CoreLogic$WordLine;->ce:[I

    if-eqz v2, :cond_0

    array-length v3, v0

    if-lez v3, :cond_0

    array-length v3, v0

    array-length v1, v1

    if-ne v3, v1, :cond_0

    array-length v0, v0

    array-length v1, v2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
