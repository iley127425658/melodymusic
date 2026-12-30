.class final Laurabuyfix/BannerSignature$4;
.super Ljava/lang/Object;
.source "BannerSignature.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BannerSignature;->showEditor(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$et:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/EditText;Landroid/app/Dialog;)V
    .locals 0

    .line 296
    iput-object p1, p0, Laurabuyfix/BannerSignature$4;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Laurabuyfix/BannerSignature$4;->val$et:Landroid/widget/EditText;

    iput-object p3, p0, Laurabuyfix/BannerSignature$4;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 298
    iget-object v0, p0, Laurabuyfix/BannerSignature$4;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Laurabuyfix/BannerSignature$4;->val$et:Landroid/widget/EditText;

    invoke-static {v0, v1}, Laurabuyfix/BannerSignature;->access$200(Landroid/app/Activity;Landroid/view/View;)V

    .line 299
    iget-object v0, p0, Laurabuyfix/BannerSignature$4;->val$act:Landroid/app/Activity;

    const-string v1, ""

    invoke-static {v0, v1}, Laurabuyfix/BannerSignature;->access$300(Landroid/app/Activity;Ljava/lang/String;)V

    .line 300
    iget-object p0, p0, Laurabuyfix/BannerSignature$4;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
