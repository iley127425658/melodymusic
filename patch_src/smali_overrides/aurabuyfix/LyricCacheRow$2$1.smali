.class Laurabuyfix/LyricCacheRow$2$1;
.super Ljava/lang/Object;
.source "LyricCacheRow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LyricCacheRow$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/LyricCacheRow$2;


# direct methods
.method constructor <init>(Laurabuyfix/LyricCacheRow$2;)V
    .registers 2

    .line 58
    iput-object p1, p0, Laurabuyfix/LyricCacheRow$2$1;->this$0:Laurabuyfix/LyricCacheRow$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const/4 v0, 0x0

    .line 60
    :try_start_1
    iget-object v1, p0, Laurabuyfix/LyricCacheRow$2$1;->this$0:Laurabuyfix/LyricCacheRow$2;

    iget-object v1, v1, Laurabuyfix/LyricCacheRow$2;->val$ctx:Landroid/content/Context;

    const-string v2, "\u6b4c\u8bcd\u7f13\u5b58\u5df2\u6e05\u9664"

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_e

    .line 61
    :catchall_e
    :try_start_e
    iget-object v1, p0, Laurabuyfix/LyricCacheRow$2$1;->this$0:Laurabuyfix/LyricCacheRow$2;

    iget-object v1, v1, Laurabuyfix/LyricCacheRow$2;->val$holder:[Landroid/app/Dialog;

    aget-object v1, v1, v0

    if-eqz v1, :cond_1f

    iget-object v1, p0, Laurabuyfix/LyricCacheRow$2$1;->this$0:Laurabuyfix/LyricCacheRow$2;

    iget-object v1, v1, Laurabuyfix/LyricCacheRow$2;->val$holder:[Landroid/app/Dialog;

    aget-object v0, v1, v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_1f
    .catchall {:try_start_e .. :try_end_1f} :catchall_1f

    :catchall_1f
    :cond_1f
    return-void
.end method
