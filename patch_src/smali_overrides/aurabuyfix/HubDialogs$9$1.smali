.class Laurabuyfix/HubDialogs$9$1;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Laurabuyfix/ListenBrainzHub$ValidateCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs$9;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/HubDialogs$9;


# direct methods
.method constructor <init>(Laurabuyfix/HubDialogs$9;)V
    .locals 0

    .line 580
    iput-object p1, p0, Laurabuyfix/HubDialogs$9$1;->this$0:Laurabuyfix/HubDialogs$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ZLjava/lang/String;)V
    .locals 1

    .line 582
    new-instance v0, Laurabuyfix/HubDialogs$9$1$1;

    invoke-direct {v0, p0, p2, p1}, Laurabuyfix/HubDialogs$9$1$1;-><init>(Laurabuyfix/HubDialogs$9$1;Ljava/lang/String;Z)V

    invoke-static {v0}, Laurabuyfix/HubEnv;->runOnUi(Ljava/lang/Runnable;)V

    return-void
.end method
