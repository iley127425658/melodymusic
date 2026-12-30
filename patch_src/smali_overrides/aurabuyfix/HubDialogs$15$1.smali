.class Laurabuyfix/HubDialogs$15$1;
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

    .line 725
    iput-object p1, p0, Laurabuyfix/HubDialogs$15$1;->this$0:Laurabuyfix/HubDialogs$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 727
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Laurabuyfix/HubDialogs$15$1$1;

    invoke-direct {v0, p0}, Laurabuyfix/HubDialogs$15$1$1;-><init>(Laurabuyfix/HubDialogs$15$1;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 730
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method
