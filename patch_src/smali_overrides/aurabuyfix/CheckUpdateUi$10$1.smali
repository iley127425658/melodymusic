.class Laurabuyfix/CheckUpdateUi$10$1;
.super Ljava/lang/Object;
.source "CheckUpdateUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CheckUpdateUi$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/CheckUpdateUi$10;


# direct methods
.method constructor <init>(Laurabuyfix/CheckUpdateUi$10;)V
    .locals 0

    .line 440
    iput-object p1, p0, Laurabuyfix/CheckUpdateUi$10$1;->this$0:Laurabuyfix/CheckUpdateUi$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 443
    iget-object p1, p0, Laurabuyfix/CheckUpdateUi$10$1;->this$0:Laurabuyfix/CheckUpdateUi$10;

    iget-object p1, p1, Laurabuyfix/CheckUpdateUi$10;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$10$1;->this$0:Laurabuyfix/CheckUpdateUi$10;

    iget-object v0, v0, Laurabuyfix/CheckUpdateUi$10;->val$body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Laurabuyfix/CheckUpdateUi$10$1;->this$0:Laurabuyfix/CheckUpdateUi$10;

    iget-object v1, v1, Laurabuyfix/CheckUpdateUi$10;->val$info:Laurabuyfix/GhUpdater$Info;

    invoke-static {p1, v0, v1}, Laurabuyfix/CheckUpdateUi;->access$900(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V

    return-void
.end method
