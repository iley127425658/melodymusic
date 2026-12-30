.class public final Laurabuyfix/CoreLogic$AliasMergeResult;
.super Ljava/lang/Object;
.source "CoreLogic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/CoreLogic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AliasMergeResult"
.end annotation


# instance fields
.field public final aliases:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final aliasesChanged:Z

.field public final json:Ljava/lang/String;

.field public final pending:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    iput-object p1, p0, Laurabuyfix/CoreLogic$AliasMergeResult;->json:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/CoreLogic$AliasMergeResult;->aliases:Ljava/util/Map;

    iput-object p3, p0, Laurabuyfix/CoreLogic$AliasMergeResult;->pending:Ljava/util/Map;

    iput-boolean p4, p0, Laurabuyfix/CoreLogic$AliasMergeResult;->aliasesChanged:Z

    return-void
.end method
