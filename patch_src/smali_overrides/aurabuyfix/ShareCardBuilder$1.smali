.class Laurabuyfix/ShareCardBuilder$1;
.super Ljava/lang/Object;
.source "ShareCardBuilder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ShareCardBuilder;->placeMiniButton(Landroid/view/View;Ljava/lang/Object;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctrl:Ljava/lang/Object;

.field final synthetic val$kind:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 78
    iput-object p1, p0, Laurabuyfix/ShareCardBuilder$1;->val$ctrl:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/ShareCardBuilder$1;->val$kind:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 79
    iget-object p1, p0, Laurabuyfix/ShareCardBuilder$1;->val$ctrl:Ljava/lang/Object;

    iget-object v0, p0, Laurabuyfix/ShareCardBuilder$1;->val$kind:Ljava/lang/String;

    invoke-static {p1, v0}, Laurabuyfix/ShareCardBuilder;->exportCard(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
