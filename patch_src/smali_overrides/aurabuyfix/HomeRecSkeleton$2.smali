.class final Laurabuyfix/HomeRecSkeleton$2;
.super Ljava/lang/Object;
.source "HomeRecSkeleton.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HomeRecSkeleton;->renderInner(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$tint:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .line 42
    iput p1, p0, Laurabuyfix/HomeRecSkeleton$2;->val$tint:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 44
    instance-of v0, p1, Landroid/content/Context;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/content/Context;

    goto :goto_0

    :cond_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object p1

    .line 45
    :goto_0
    new-instance v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;

    iget p0, p0, Laurabuyfix/HomeRecSkeleton$2;->val$tint:I

    invoke-direct {v0, p1, p0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method
