.class Laurabuyfix/HubDialogs$15$2;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/HubDialogs$15;


# direct methods
.method constructor <init>(Laurabuyfix/HubDialogs$15;)V
    .locals 0

    .line 733
    iput-object p1, p0, Laurabuyfix/HubDialogs$15$2;->this$0:Laurabuyfix/HubDialogs$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 734
    const-string p1, "\u5df2\u6e05\u7a7a"

    invoke-static {}, Laurabuyfix/SnapshotCache;->clearSnapshots()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Laurabuyfix/HubDialogs;->showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
