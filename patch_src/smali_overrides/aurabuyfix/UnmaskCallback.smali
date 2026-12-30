.class public Laurabuyfix/UnmaskCallback;
.super Ljava/lang/Object;
.source "UnmaskCallback.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private final parent:Landroid/view/ViewParent;


# direct methods
.method public constructor <init>(Landroid/view/ViewParent;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Laurabuyfix/UnmaskCallback;->parent:Landroid/view/ViewParent;

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0

    .line 12
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Laurabuyfix/UnmaskCallback;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 2

    .line 22
    :try_start_0
    iget-object p0, p0, Laurabuyfix/UnmaskCallback;->parent:Landroid/view/ViewParent;

    instance-of p1, p0, Landroid/view/ViewGroup;

    if-eqz p1, :cond_0

    .line 23
    check-cast p0, Landroid/view/ViewGroup;

    const-wide/16 v0, 0x78

    invoke-static {p0, v0, v1}, Laurabuyfix/ShowWebTask;->schedule(Landroid/view/ViewGroup;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
