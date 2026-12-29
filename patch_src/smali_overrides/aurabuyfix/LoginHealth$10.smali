.class Laurabuyfix/LoginHealth$10;
.super Ljava/lang/Object;
.source "LoginHealth.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LoginHealth;->showHealthPanel(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$holder:[Landroid/app/Dialog;


# direct methods
.method constructor <init>([Landroid/app/Dialog;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 307
    iput-object p1, p0, Laurabuyfix/LoginHealth$10;->val$holder:[Landroid/app/Dialog;

    iput-object p2, p0, Laurabuyfix/LoginHealth$10;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const/4 p1, 0x0

    .line 309
    :try_start_0
    iget-object v0, p0, Laurabuyfix/LoginHealth$10;->val$holder:[Landroid/app/Dialog;

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 310
    :catchall_0
    :cond_0
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 311
    :cond_1
    iget-object v0, p0, Laurabuyfix/LoginHealth$10;->val$c:Landroid/content/Context;

    :goto_0
    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Laurabuyfix/LoginHealth;->showExpireDialog(Landroid/content/Context;IZ)V

    return-void
.end method
