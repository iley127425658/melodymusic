.class public Laurabuyfix/OobeFlowView$ButtonViewHolder;
.super Ljava/lang/Object;
.source "OobeFlowView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/OobeFlowView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ButtonViewHolder"
.end annotation


# instance fields
.field public final root:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;)V
    .registers 2

    .line 303
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/OobeFlowView$ButtonViewHolder;->root:Landroid/widget/TextView;

    return-void
.end method
