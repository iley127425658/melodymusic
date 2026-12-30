.class final Laurabuyfix/ReportRoutePage$2;
.super Ljava/lang/Object;
.source "ReportRoutePage.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportRoutePage;->renderInner(Ljava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$onBack:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 31
    iput-object p1, p0, Laurabuyfix/ReportRoutePage$2;->val$onBack:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 33
    check-cast p1, Landroid/content/Context;

    .line 34
    invoke-static {p1}, Laurabuyfix/ReportRoutePage;->access$100(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    if-nez p1, :cond_0

    .line 35
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/ReportRoutePage;->access$100(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    .line 36
    :cond_0
    new-instance v0, Laurabuyfix/ReportRoutePage$ReportBox;

    iget-object p0, p0, Laurabuyfix/ReportRoutePage$2;->val$onBack:Ljava/lang/Object;

    invoke-direct {v0, p1, p0}, Laurabuyfix/ReportRoutePage$ReportBox;-><init>(Landroid/app/Activity;Ljava/lang/Object;)V

    return-object v0
.end method
