.class Laurabuyfix/UniFav$2;
.super Ljava/lang/Object;
.source "UniFav.java"

# interfaces
.implements Laurabuyfix/CRef$Cb0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UniFav;->makeCard(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$nav:Ljava/lang/Object;

.field final synthetic val$v50:Ljava/lang/Object;

.field final synthetic val$w:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 330
    iput-object p1, p0, Laurabuyfix/UniFav$2;->val$v50:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/UniFav$2;->val$w:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/UniFav$2;->val$nav:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 332
    iget-object v0, p0, Laurabuyfix/UniFav$2;->val$v50:Ljava/lang/Object;

    iget-object v1, p0, Laurabuyfix/UniFav$2;->val$w:Ljava/lang/Object;

    iget-object v2, p0, Laurabuyfix/UniFav$2;->val$nav:Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Laurabuyfix/UniFav;->access$100(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 333
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
