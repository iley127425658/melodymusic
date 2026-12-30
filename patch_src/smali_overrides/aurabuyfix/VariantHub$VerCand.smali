.class final Laurabuyfix/VariantHub$VerCand;
.super Ljava/lang/Object;
.source "VariantHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/VariantHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VerCand"
.end annotation


# instance fields
.field album:Ljava/lang/String;

.field albumAudioId:Ljava/lang/String;

.field artist:Ljava/lang/String;

.field durMs:J

.field id:Ljava/lang/String;

.field kind:I

.field score:D

.field source:Ljava/lang/String;

.field title:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/VariantHub$1;)V
    .registers 2

    .line 85
    invoke-direct {p0}, Laurabuyfix/VariantHub$VerCand;-><init>()V

    return-void
.end method


# virtual methods
.method sourceLabel()Ljava/lang/String;
    .registers 3

    .line 95
    const-string v0, "qqmusic"

    iget-object v1, p0, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "QQ\u97f3\u4e50"

    return-object v0

    .line 96
    :cond_d
    const-string v0, "netease"

    iget-object v1, p0, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string v0, "\u7f51\u6613\u4e91"

    return-object v0

    .line 97
    :cond_1a
    const-string v0, "\u9177\u72d7"

    return-object v0
.end method
