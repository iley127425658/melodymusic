.class Laurabuyfix/LoginHealth$5;
.super Ljava/lang/Object;
.source "LoginHealth.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LoginHealth;->showExpireDialog(Landroid/content/Context;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$holder:[Landroid/app/Dialog;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>([Landroid/app/Dialog;Landroid/content/Context;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 182
    iput-object p1, p0, Laurabuyfix/LoginHealth$5;->val$holder:[Landroid/app/Dialog;

    iput-object p2, p0, Laurabuyfix/LoginHealth$5;->val$ctx:Landroid/content/Context;

    iput p3, p0, Laurabuyfix/LoginHealth$5;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 184
    :try_start_0
    iget-object p1, p0, Laurabuyfix/LoginHealth$5;->val$holder:[Landroid/app/Dialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    :catchall_0
    :cond_0
    iget-object p1, p0, Laurabuyfix/LoginHealth$5;->val$ctx:Landroid/content/Context;

    iget v0, p0, Laurabuyfix/LoginHealth$5;->val$idx:I

    invoke-static {p1, v0}, Laurabuyfix/LoginHealth;->reloginDirect(Landroid/content/Context;I)V

    return-void
.end method
