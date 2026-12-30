.class Laurabuyfix/HubDialogs$15$1$1;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs$15$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/HubDialogs$15$1;


# direct methods
.method constructor <init>(Laurabuyfix/HubDialogs$15$1;)V
    .locals 0

    .line 727
    iput-object p1, p0, Laurabuyfix/HubDialogs$15$1$1;->this$1:Laurabuyfix/HubDialogs$15$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 728
    invoke-static {}, Laurabuyfix/SnapshotCache;->saveLocalLibrarySnapshot()Ljava/lang/String;

    move-result-object v0

    .line 729
    const-string v1, "\u5feb\u7167\u7ed3\u679c"

    invoke-static {v1, v0}, Laurabuyfix/HubDialogs;->showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
