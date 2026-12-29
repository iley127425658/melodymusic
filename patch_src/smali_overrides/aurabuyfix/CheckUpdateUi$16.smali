.class Laurabuyfix/CheckUpdateUi$16;
.super Ljava/lang/Object;
.source "CheckUpdateUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CheckUpdateUi;->showDownloadedActions(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/io/File;Laurabuyfix/GhUpdater$Info;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 600
    iput-object p1, p0, Laurabuyfix/CheckUpdateUi$16;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Laurabuyfix/CheckUpdateUi$16;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 604
    :try_start_0
    iget-object p1, p0, Laurabuyfix/CheckUpdateUi$16;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$16;->val$file:Ljava/io/File;

    invoke-static {p1, v0}, Laurabuyfix/UpdateDownloader;->installApk(Landroid/content/Context;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 606
    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$16;->val$ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Laurabuyfix/CheckUpdateUi;->access$1300(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_0
    return-void
.end method
