.class final Laurabuyfix/BuyRoutePage$1;
.super Ljava/lang/Object;
.source "BuyRoutePage.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyRoutePage;->render(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$onBack:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 31
    iput-object p1, p0, Laurabuyfix/BuyRoutePage$1;->val$onBack:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/BuyRoutePage$1;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 33
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$1;->val$onBack:Ljava/lang/Object;

    iget-object p0, p0, Laurabuyfix/BuyRoutePage$1;->val$composer:Ljava/lang/Object;

    invoke-static {v0, p0}, Laurabuyfix/BuyRoutePage;->access$000(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
