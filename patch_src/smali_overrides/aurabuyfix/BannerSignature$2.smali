.class final Laurabuyfix/BannerSignature$2;
.super Ljava/lang/Object;
.source "BannerSignature.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BannerSignature;->showEditor(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$accent:I

.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$fieldGd:Landroid/graphics/drawable/GradientDrawable;


# direct methods
.method constructor <init>(Landroid/graphics/drawable/GradientDrawable;Landroid/app/Activity;I)V
    .locals 0

    .line 254
    iput-object p1, p0, Laurabuyfix/BannerSignature$2;->val$fieldGd:Landroid/graphics/drawable/GradientDrawable;

    iput-object p2, p0, Laurabuyfix/BannerSignature$2;->val$act:Landroid/app/Activity;

    iput p3, p0, Laurabuyfix/BannerSignature$2;->val$accent:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 2

    .line 256
    iget-object p1, p0, Laurabuyfix/BannerSignature$2;->val$fieldGd:Landroid/graphics/drawable/GradientDrawable;

    iget-object v0, p0, Laurabuyfix/BannerSignature$2;->val$act:Landroid/app/Activity;

    const v1, 0x3fb33333    # 1.4f

    invoke-static {v0, v1}, Laurabuyfix/BannerSignature;->access$100(Landroid/content/Context;F)I

    move-result v0

    if-eqz p2, :cond_0

    iget p0, p0, Laurabuyfix/BannerSignature$2;->val$accent:I

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {p1, v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-void
.end method
