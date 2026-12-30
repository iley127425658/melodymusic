.class public final Laurabuyfix/UnifiedHomeCard;
.super Ljava/lang/Object;
.source "UnifiedHomeCard.java"

# interfaces
.implements Ldd2;


# instance fields
.field public final i:I

.field public j:Ljava/util/List;

.field public k:Lv50;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Laurabuyfix/UnifiedHomeCard;->i:I

    return-void
.end method


# virtual methods
.method public final i(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/UnifiedCardHelper;->render(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
