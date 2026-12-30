.class Laurabuyfix/HubDialogs$2$1$1;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/HubDialogs$2$1;

.field final synthetic val$snap:Ljava/lang/String;


# direct methods
.method constructor <init>(Laurabuyfix/HubDialogs$2$1;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 179
    iput-object p1, p0, Laurabuyfix/HubDialogs$2$1$1;->this$1:Laurabuyfix/HubDialogs$2$1;

    iput-object p2, p0, Laurabuyfix/HubDialogs$2$1$1;->val$snap:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 179
    iget-object v0, p0, Laurabuyfix/HubDialogs$2$1$1;->this$1:Laurabuyfix/HubDialogs$2$1;

    iget-object v0, v0, Laurabuyfix/HubDialogs$2$1;->this$0:Laurabuyfix/HubDialogs$2;

    iget-object v0, v0, Laurabuyfix/HubDialogs$2;->val$logTv:Landroid/widget/TextView;

    iget-object v1, p0, Laurabuyfix/HubDialogs$2$1$1;->val$snap:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
