.class Laurabuyfix/DesignTokens$3$1;
.super Ljava/lang/Object;
.source "DesignTokens.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/DesignTokens$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/DesignTokens$3;


# direct methods
.method constructor <init>(Laurabuyfix/DesignTokens$3;)V
    .locals 0

    .line 901
    iput-object p1, p0, Laurabuyfix/DesignTokens$3$1;->this$0:Laurabuyfix/DesignTokens$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 905
    :try_start_0
    invoke-static {}, Laurabuyfix/DesignTokens;->access$300()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/DesignTokens$3$1;->this$0:Laurabuyfix/DesignTokens$3;

    iget-object v1, v1, Laurabuyfix/DesignTokens$3;->val$shown:Landroid/view/View;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Laurabuyfix/DesignTokens;->access$302(Landroid/view/View;)Landroid/view/View;

    .line 906
    :cond_0
    iget-object v0, p0, Laurabuyfix/DesignTokens$3$1;->this$0:Laurabuyfix/DesignTokens$3;

    iget-object v0, v0, Laurabuyfix/DesignTokens$3;->val$wmf:Landroid/view/WindowManager;

    iget-object v1, p0, Laurabuyfix/DesignTokens$3$1;->this$0:Laurabuyfix/DesignTokens$3;

    iget-object v1, v1, Laurabuyfix/DesignTokens$3;->val$shown:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
