.class Laurabuyfix/ReportInline$1$2;
.super Ljava/lang/Object;
.source "ReportInline.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportInline$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ReportInline$1;


# direct methods
.method constructor <init>(Laurabuyfix/ReportInline$1;)V
    .locals 0

    .line 73
    iput-object p1, p0, Laurabuyfix/ReportInline$1$2;->this$0:Laurabuyfix/ReportInline$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 75
    instance-of p0, p1, Laurabuyfix/ReportInline$CardInlineBox;

    if-eqz p0, :cond_0

    new-instance p0, Ljava/lang/ref/WeakReference;

    check-cast p1, Laurabuyfix/ReportInline$CardInlineBox;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {p0}, Laurabuyfix/ReportInline;->access$002(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 76
    :cond_0
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
