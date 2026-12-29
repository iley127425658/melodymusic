.class Laurabuyfix/LoginHealth$3;
.super Ljava/lang/Object;
.source "LoginHealth.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LoginHealth;->handleSignal(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 140
    iput-object p1, p0, Laurabuyfix/LoginHealth$3;->val$ctx:Landroid/content/Context;

    iput p2, p0, Laurabuyfix/LoginHealth$3;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 142
    iget-object v0, p0, Laurabuyfix/LoginHealth$3;->val$ctx:Landroid/content/Context;

    iget v1, p0, Laurabuyfix/LoginHealth$3;->val$idx:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Laurabuyfix/LoginHealth;->showExpireDialog(Landroid/content/Context;IZ)V

    return-void
.end method
