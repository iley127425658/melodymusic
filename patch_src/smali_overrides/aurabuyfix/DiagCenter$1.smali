.class final Laurabuyfix/DiagCenter$1;
.super Ljava/lang/Object;
.source "DiagCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/DiagCenter;->click(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$which:I


# direct methods
.method constructor <init>(ILandroid/content/Context;)V
    .locals 0

    .line 93
    iput p1, p0, Laurabuyfix/DiagCenter$1;->val$which:I

    iput-object p2, p0, Laurabuyfix/DiagCenter$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 96
    :try_start_0
    invoke-static {}, Laurabuyfix/DiagCenter;->noteProcessStart()V

    .line 97
    iget v0, p0, Laurabuyfix/DiagCenter$1;->val$which:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-string v2, "AliveSmusic \u8bca\u65ad\u5305"

    goto :goto_0

    :cond_0
    const-string v2, "AliveSmusic \u6d41\u91cf\u6d88\u8017\u62a5\u544a"

    :goto_0
    if-ne v0, v1, :cond_1

    const-string v3, "AliveSmusic_Diagnostics_"

    goto :goto_1

    :cond_1
    const-string v3, "AliveSmusic_Traffic_"

    :goto_1
    if-ne v0, v1, :cond_2

    .line 99
    iget-object v0, p0, Laurabuyfix/DiagCenter$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Laurabuyfix/DiagCenter;->access$000(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_2
    iget-object v0, p0, Laurabuyfix/DiagCenter$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Laurabuyfix/DiagCenter;->access$100(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 100
    :goto_2
    iget-object v1, p0, Laurabuyfix/DiagCenter$1;->val$ctx:Landroid/content/Context;

    invoke-static {v1, v2, v3, v0}, Laurabuyfix/DiagCenter;->access$200(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    .line 102
    iget-object p0, p0, Laurabuyfix/DiagCenter$1;->val$ctx:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Laurabuyfix/DiagCenter;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    :goto_3
    return-void
.end method
