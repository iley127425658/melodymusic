.class final Laurabuyfix/HomeLiked$1;
.super Ljava/lang/Object;
.source "HomeLiked.java"

# interfaces
.implements Laurabuyfix/CRef$Cb0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HomeLiked;->buildCard(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$v50:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 85
    iput-object p1, p0, Laurabuyfix/HomeLiked$1;->val$v50:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 87
    iget-object p0, p0, Laurabuyfix/HomeLiked$1;->val$v50:Ljava/lang/Object;

    invoke-static {p0}, Laurabuyfix/HomeLiked;->access$000(Ljava/lang/Object;)V

    .line 88
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
