.class Laurabuyfix/LikePl$6$1;
.super Ljava/lang/Object;
.source "LikePl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LikePl$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/LikePl$6;


# direct methods
.method constructor <init>(Laurabuyfix/LikePl$6;)V
    .locals 0

    .line 609
    iput-object p1, p0, Laurabuyfix/LikePl$6$1;->this$0:Laurabuyfix/LikePl$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 610
    invoke-static {}, Laurabuyfix/LikePl;->access$000()Landroid/content/Context;

    move-result-object p0

    const-string v0, "\u6b63\u5728\u8bfb\u53d6\u300c\u6211\u559c\u6b22\u7684\u97f3\u4e50\u300d\u5b8c\u6574\u5217\u8868\u2026"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
