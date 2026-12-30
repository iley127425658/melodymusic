.class Laurabuyfix/UniFav$4;
.super Ljava/lang/Object;
.source "UniFav.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UniFav;->badgeModifier(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$plat:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 531
    iput-object p1, p0, Laurabuyfix/UniFav$4;->val$plat:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 536
    :try_start_0
    const-string v0, "c"

    invoke-static {p1, v0}, Laurabuyfix/UniFav;->access$300(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 538
    const-string v1, "UniFav"

    const-string v2, "drawContent call failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 540
    :goto_0
    iget-object v0, p0, Laurabuyfix/UniFav$4;->val$plat:Ljava/lang/String;

    invoke-static {p1, v0}, Laurabuyfix/UniFav;->access$400(Ljava/lang/Object;Ljava/lang/String;)V

    .line 542
    :cond_0
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
