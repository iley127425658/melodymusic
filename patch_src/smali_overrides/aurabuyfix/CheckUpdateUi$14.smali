.class Laurabuyfix/CheckUpdateUi$14;
.super Ljava/lang/Object;
.source "CheckUpdateUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CheckUpdateUi;->showError(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$body:Landroid/widget/LinearLayout;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 530
    iput-object p1, p0, Laurabuyfix/CheckUpdateUi$14;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Laurabuyfix/CheckUpdateUi$14;->val$body:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 533
    iget-object p1, p0, Laurabuyfix/CheckUpdateUi$14;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$14;->val$body:Landroid/widget/LinearLayout;

    invoke-static {p1, v0}, Laurabuyfix/CheckUpdateUi;->access$1900(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    return-void
.end method
