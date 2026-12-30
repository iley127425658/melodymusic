.class public final Laurabuyfix/ListenStatEngine$SlotMeta;
.super Ljava/lang/Object;
.source "ListenStatEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ListenStatEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SlotMeta"
.end annotation


# static fields
.field public static final NAMES:[Ljava/lang/String;

.field public static final RANGES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 48
    const-string v4, "\u508d\u665a"

    const-string v5, "\u591c\u665a"

    const-string v0, "\u51cc\u6668"

    const-string v1, "\u6e05\u6668"

    const-string v2, "\u4e0a\u5348"

    const-string v3, "\u5348\u540e"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/ListenStatEngine$SlotMeta;->NAMES:[Ljava/lang/String;

    .line 49
    const-string v5, "16:00\u201320:00"

    const-string v6, "20:00\u201324:00"

    const-string v1, "0:00\u20134:00"

    const-string v2, "4:00\u20138:00"

    const-string v3, "8:00\u201312:00"

    const-string v4, "12:00\u201316:00"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/ListenStatEngine$SlotMeta;->RANGES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
