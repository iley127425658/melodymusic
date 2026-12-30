.class Laurabuyfix/ReportUi$Controller$4;
.super Ljava/lang/Object;
.source "ReportUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportUi$Controller;-><init>(Landroid/app/Activity;ZLandroid/view/View;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ReportUi$Controller;

.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$onClose:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Laurabuyfix/ReportUi$Controller;Ljava/lang/Runnable;Landroid/app/Activity;)V
    .locals 0

    .line 296
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller$4;->this$0:Laurabuyfix/ReportUi$Controller;

    iput-object p2, p0, Laurabuyfix/ReportUi$Controller$4;->val$onClose:Ljava/lang/Runnable;

    iput-object p3, p0, Laurabuyfix/ReportUi$Controller$4;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 297
    iget-object p1, p0, Laurabuyfix/ReportUi$Controller$4;->val$onClose:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$4;->val$a:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :goto_0
    return-void
.end method
