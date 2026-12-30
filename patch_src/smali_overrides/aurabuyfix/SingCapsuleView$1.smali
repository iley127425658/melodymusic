.class final Laurabuyfix/SingCapsuleView$1;
.super Ljava/lang/Object;
.source "SingCapsuleView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SingCapsuleView;->applySheetVisibility(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$allowed:Z

.field final synthetic val$v:Laurabuyfix/SingCapsuleView;


# direct methods
.method constructor <init>(Laurabuyfix/SingCapsuleView;Z)V
    .locals 0

    .line 117
    iput-object p1, p0, Laurabuyfix/SingCapsuleView$1;->val$v:Laurabuyfix/SingCapsuleView;

    iput-boolean p2, p0, Laurabuyfix/SingCapsuleView$1;->val$allowed:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 118
    iget-object v0, p0, Laurabuyfix/SingCapsuleView$1;->val$v:Laurabuyfix/SingCapsuleView;

    iget-boolean p0, p0, Laurabuyfix/SingCapsuleView$1;->val$allowed:Z

    invoke-virtual {v0, p0}, Laurabuyfix/SingCapsuleView;->setSheetAllowed(Z)V

    return-void
.end method
