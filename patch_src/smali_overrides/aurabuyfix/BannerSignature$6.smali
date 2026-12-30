.class final Laurabuyfix/BannerSignature$6;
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
.method constructor <init>(Landroid/widget/EditText;Landroid/app/Activity;Landroid/app/Dialog;)V
    .locals 0

    .line 339
    iput-object p1, p0, Laurabuyfix/BannerSignature$6;->val$et:Landroid/widget/EditText;

    iput-object p2, p0, Laurabuyfix/BannerSignature$6;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Laurabuyfix/BannerSignature$6;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 341
    iget-object v0, p0, Laurabuyfix/BannerSignature$6;->val$et:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 342
    iget-object v1, p0, Laurabuyfix/BannerSignature$6;->val$act:Landroid/app/Activity;

    iget-object v2, p0, Laurabuyfix/BannerSignature$6;->val$et:Landroid/widget/EditText;

    invoke-static {v1, v2}, Laurabuyfix/BannerSignature;->access$200(Landroid/app/Activity;Landroid/view/View;)V

    .line 343
    iget-object v1, p0, Laurabuyfix/BannerSignature$6;->val$act:Landroid/app/Activity;

    invoke-static {v1, v0}, Laurabuyfix/BannerSignature;->access$300(Landroid/app/Activity;Ljava/lang/String;)V

    .line 344
    iget-object p0, p0, Laurabuyfix/BannerSignature$6;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
