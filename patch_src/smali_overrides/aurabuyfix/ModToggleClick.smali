.class public final Laurabuyfix/ModToggleClick;
.super Ljava/lang/Object;

# interfaces
.implements Lnc2;


# instance fields
.field public i:I

.field public j:Lb55;


# direct methods
.method public constructor <init>(ILb55;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Laurabuyfix/ModToggleClick;->i:I

    iput-object p2, p0, Laurabuyfix/ModToggleClick;->j:Lb55;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    move-object v0, p1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iget v2, p0, Laurabuyfix/ModToggleClick;->i:I

    if-nez v2, :cond_0

    invoke-static {v1}, Laurabuyfix/ModSwitches;->setHideHomeCard(Z)V

    goto :goto_0

    :cond_0
    invoke-static {v1}, Laurabuyfix/ModSwitches;->setAutoResume(Z)V

    :goto_0
    iget-object v2, p0, Laurabuyfix/ModToggleClick;->j:Lb55;

    if-eqz v2, :cond_1

    invoke-virtual {v2, v0}, Lb55;->setValue(Ljava/lang/Object;)V

    :cond_1
    sget-object v0, Ltb7;->a:Ltb7;

    return-object v0
.end method
