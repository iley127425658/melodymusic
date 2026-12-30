.class final Laurabuyfix/UnifiedCardHelper$1;
.super Ljava/lang/Object;
.source "UnifiedCardHelper.java"

# interfaces
.implements Laurabuyfix/CRef$Cb0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UnifiedCardHelper;->render(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$item:Ljava/lang/Object;

.field final synthetic val$mode:I

.field final synthetic val$v50:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 59
    iput-object p1, p0, Laurabuyfix/UnifiedCardHelper$1;->val$v50:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/UnifiedCardHelper$1;->val$item:Ljava/lang/Object;

    iput p3, p0, Laurabuyfix/UnifiedCardHelper$1;->val$mode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Laurabuyfix/UnifiedCardHelper$1;->val$v50:Ljava/lang/Object;

    iget-object v1, p0, Laurabuyfix/UnifiedCardHelper$1;->val$item:Ljava/lang/Object;

    iget p0, p0, Laurabuyfix/UnifiedCardHelper$1;->val$mode:I

    invoke-static {v0, v1, p0}, Laurabuyfix/UnifiedCardHelper;->access$000(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 62
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
