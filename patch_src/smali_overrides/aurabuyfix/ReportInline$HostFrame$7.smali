.class Laurabuyfix/ReportInline$HostFrame$7;
.super Ljava/lang/Object;
.source "ReportInline.java"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportInline$HostFrame;->registerBack()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ReportInline$HostFrame;


# direct methods
.method constructor <init>(Laurabuyfix/ReportInline$HostFrame;)V
    .locals 0

    .line 634
    iput-object p1, p0, Laurabuyfix/ReportInline$HostFrame$7;->this$0:Laurabuyfix/ReportInline$HostFrame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackInvoked()V
    .locals 0

    .line 635
    iget-object p0, p0, Laurabuyfix/ReportInline$HostFrame$7;->this$0:Laurabuyfix/ReportInline$HostFrame;

    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->collapse()V

    return-void
.end method
