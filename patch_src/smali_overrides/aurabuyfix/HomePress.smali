.class public final Laurabuyfix/HomePress;
.super Ljava/lang/Object;
.source "HomePress.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cardMod(Lkf4;Llc2;Lyd2;)Lkf4;
    .locals 8

    move-object v0, p0

    const-wide v1, 0xff2e7cf6L

    const/16 v7, 0x20

    shl-long/2addr v1, v7

    const v3, 0x3f828f5c    # 1.02f

    const v4, 0x3dcccccd    # 0.1f

    move-object v5, p1

    move-object v6, p2

    const/4 v7, 0x0

    invoke-static/range {v0 .. v7}, Lil2;->S(Lkf4;JFFLlc2;Lyd2;I)Lkf4;

    move-result-object v0

    return-object v0
.end method
