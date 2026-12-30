.class final Laurabuyfix/SingCapsuleUi$2;
.super Ljava/lang/Object;
.source "SingCapsuleUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SingCapsuleUi;->showSquareNow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 126
    :try_start_0
    invoke-static {}, Laurabuyfix/SingCapsuleView;->peekActive()Laurabuyfix/SingCapsuleView;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 127
    invoke-virtual {p0}, Laurabuyfix/SingCapsuleView;->showSquareExternal()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
