.class Laurabuyfix/LikePlView$4;
.super Ljava/lang/Object;
.source "LikePlView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LikePlView;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/LikePlView;


# direct methods
.method constructor <init>(Laurabuyfix/LikePlView;)V
    .locals 0

    .line 171
    iput-object p1, p0, Laurabuyfix/LikePlView$4;->this$0:Laurabuyfix/LikePlView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 172
    invoke-static {}, Laurabuyfix/LikePl;->manualSyncFromCurrent()V

    return-void
.end method
