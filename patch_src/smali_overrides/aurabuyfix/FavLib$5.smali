.class final Laurabuyfix/FavLib$5;
.super Ljava/lang/Object;
.source "FavLib.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/FavLib;->supplementFromLikes()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 974
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 976
    invoke-static {}, Laurabuyfix/FavLib;->access$300()I

    move-result p0

    if-lez p0, :cond_0

    .line 977
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5df2\u4ece\u300c\u6211\u559c\u6b22\u300d\u8865\u5145 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u9996"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, "\u300c\u6211\u559c\u6b22\u300d\u6682\u65e0\u65b0\u6b4c\u66f2\u53ef\u8865\u5145\uff08\u82e5\u521a\u542f\u52a8\u53ef\u7a0d\u540e\u518d\u8bd5\uff09"

    :goto_0
    invoke-static {p0}, Laurabuyfix/FavLib;->access$000(Ljava/lang/String;)V

    return-void
.end method
