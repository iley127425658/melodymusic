.class Laurabuyfix/HubDialogs$5$1$2;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs$5$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/HubDialogs$5$1;

.field final synthetic val$fc:I

.field final synthetic val$processed:I

.field final synthetic val$snap:Ljava/lang/String;

.field final synthetic val$total:I


# direct methods
.method constructor <init>(Laurabuyfix/HubDialogs$5$1;IIILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 303
    iput-object p1, p0, Laurabuyfix/HubDialogs$5$1$2;->this$1:Laurabuyfix/HubDialogs$5$1;

    iput p2, p0, Laurabuyfix/HubDialogs$5$1$2;->val$processed:I

    iput p3, p0, Laurabuyfix/HubDialogs$5$1$2;->val$total:I

    iput p4, p0, Laurabuyfix/HubDialogs$5$1$2;->val$fc:I

    iput-object p5, p0, Laurabuyfix/HubDialogs$5$1$2;->val$snap:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 305
    iget-object v0, p0, Laurabuyfix/HubDialogs$5$1$2;->this$1:Laurabuyfix/HubDialogs$5$1;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5$1;->this$0:Laurabuyfix/HubDialogs$5;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5;->val$status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u5904\u7406 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Laurabuyfix/HubDialogs$5$1$2;->val$processed:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Laurabuyfix/HubDialogs$5$1$2;->val$total:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\uff0c\u8865\u5168\u6210\u529f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Laurabuyfix/HubDialogs$5$1$2;->val$fc:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u9996\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 306
    iget-object v0, p0, Laurabuyfix/HubDialogs$5$1$2;->val$snap:Ljava/lang/String;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 307
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 308
    array-length v2, v0

    add-int/lit8 v2, v2, -0x1c

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_0

    aget-object v3, v0, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 309
    :cond_0
    iget-object v0, p0, Laurabuyfix/HubDialogs$5$1$2;->this$1:Laurabuyfix/HubDialogs$5$1;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5$1;->this$0:Laurabuyfix/HubDialogs$5;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5;->val$listTv:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
