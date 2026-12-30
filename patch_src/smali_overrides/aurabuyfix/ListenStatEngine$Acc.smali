.class final Laurabuyfix/ListenStatEngine$Acc;
.super Ljava/lang/Object;
.source "ListenStatEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ListenStatEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Acc"
.end annotation


# instance fields
.field artist:Ljava/lang/String;

.field artwork:Ljava/lang/String;

.field key:Ljava/lang/String;

.field plays:I

.field seconds:J

.field title:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 629
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 630
    const-string v0, ""

    iput-object v0, p0, Laurabuyfix/ListenStatEngine$Acc;->key:Ljava/lang/String;

    .line 631
    iput-object v0, p0, Laurabuyfix/ListenStatEngine$Acc;->title:Ljava/lang/String;

    .line 632
    iput-object v0, p0, Laurabuyfix/ListenStatEngine$Acc;->artist:Ljava/lang/String;

    .line 633
    iput-object v0, p0, Laurabuyfix/ListenStatEngine$Acc;->artwork:Ljava/lang/String;

    const/4 v0, 0x0

    .line 634
    iput v0, p0, Laurabuyfix/ListenStatEngine$Acc;->plays:I

    const-wide/16 v0, 0x0

    .line 635
    iput-wide v0, p0, Laurabuyfix/ListenStatEngine$Acc;->seconds:J

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/ListenStatEngine$1;)V
    .registers 2

    .line 629
    invoke-direct {p0}, Laurabuyfix/ListenStatEngine$Acc;-><init>()V

    return-void
.end method
