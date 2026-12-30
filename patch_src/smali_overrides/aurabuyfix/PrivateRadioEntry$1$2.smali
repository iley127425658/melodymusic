.class Laurabuyfix/PrivateRadioEntry$1$2;
.super Ljava/lang/Object;
.source "PrivateRadioEntry.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadioEntry$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/PrivateRadioEntry$1;


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadioEntry$1;)V
    .locals 0

    .line 30
    iput-object p1, p0, Laurabuyfix/PrivateRadioEntry$1$2;->this$0:Laurabuyfix/PrivateRadioEntry$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 33
    instance-of v0, p1, Laurabuyfix/PrivateRadioCardView;

    if-eqz v0, :cond_0

    .line 34
    check-cast p1, Laurabuyfix/PrivateRadioCardView;

    invoke-static {p1}, Laurabuyfix/PrivateRadioController;->attach(Laurabuyfix/PrivateRadioCardView;)V

    .line 36
    :cond_0
    invoke-static {}, Laurabuyfix/PrivateRadioEntry;->access$000()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
