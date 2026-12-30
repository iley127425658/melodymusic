.class Laurabuyfix/ReportRowNav$1;
.super Ljava/lang/Object;
.source "ReportRowNav.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportRowNav;->scan(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;ILjava/util/List;Ljava/util/List;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const v0, 0x51f30001

    .line 104
    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    .line 105
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_10

    check-cast v0, Ljava/lang/String;

    # invokes: Laurabuyfix/ReportRowNav;->handleClick(Landroid/view/View;Ljava/lang/String;)V
    invoke-static {p1, v0}, Laurabuyfix/ReportRowNav;->access$000(Landroid/view/View;Ljava/lang/String;)V

    :cond_10
    return-void
.end method
