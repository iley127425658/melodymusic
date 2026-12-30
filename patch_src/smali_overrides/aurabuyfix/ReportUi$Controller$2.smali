.class Laurabuyfix/ReportUi$Controller$2;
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


# direct methods
.method constructor <init>(Laurabuyfix/ReportUi$Controller;)V
    .locals 0

    .line 266
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller$2;->this$0:Laurabuyfix/ReportUi$Controller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 268
    iget-object p1, p0, Laurabuyfix/ReportUi$Controller$2;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-object p1, p1, Laurabuyfix/ReportUi$Controller;->inlineBack:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$2;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-object p0, p0, Laurabuyfix/ReportUi$Controller;->inlineBack:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
