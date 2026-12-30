.class final Laurabuyfix/DiagCenter$2;
.super Ljava/lang/Object;
.source "DiagCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/DiagCenter;->shareOrCopy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$body:Ljava/lang/String;

.field final synthetic val$chooser:Landroid/content/Intent;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)V
    .locals 0

    .line 135
    iput-object p1, p0, Laurabuyfix/DiagCenter$2;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Laurabuyfix/DiagCenter$2;->val$chooser:Landroid/content/Intent;

    iput-object p3, p0, Laurabuyfix/DiagCenter$2;->val$body:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 138
    :try_start_0
    iget-object v0, p0, Laurabuyfix/DiagCenter$2;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Laurabuyfix/DiagCenter$2;->val$chooser:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 140
    :catchall_0
    iget-object v0, p0, Laurabuyfix/DiagCenter$2;->val$ctx:Landroid/content/Context;

    iget-object p0, p0, Laurabuyfix/DiagCenter$2;->val$body:Ljava/lang/String;

    const-string v1, "\u65e0\u6cd5\u6253\u5f00\u5206\u4eab\u9762\u677f\uff0c\u62a5\u544a\u5df2\u590d\u5236\u5230\u526a\u8d34\u677f"

    invoke-static {v0, p0, v1}, Laurabuyfix/DiagCenter;->access$400(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
