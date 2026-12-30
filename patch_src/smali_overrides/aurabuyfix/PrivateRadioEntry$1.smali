.class Laurabuyfix/PrivateRadioEntry$1;
.super Ljava/lang/Object;
.source "PrivateRadioEntry.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadioEntry;->render(Ljava/lang/Object;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$dark:Z


# direct methods
.method constructor <init>(ZLjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 15
    iput-boolean p1, p0, Laurabuyfix/PrivateRadioEntry$1;->val$dark:Z

    iput-object p2, p0, Laurabuyfix/PrivateRadioEntry$1;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 19
    const/high16 v0, 0x3f800000    # 1.0f

    :try_start_0
    invoke-static {v0}, Laurabuyfix/CRef;->fillMaxW(F)Ljava/lang/Object;

    move-result-object v0

    .line 20
    new-instance v1, Laurabuyfix/PrivateRadioEntry$1$1;

    invoke-direct {v1, p0}, Laurabuyfix/PrivateRadioEntry$1$1;-><init>(Laurabuyfix/PrivateRadioEntry$1;)V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    .line 30
    new-instance v2, Laurabuyfix/PrivateRadioEntry$1$2;

    invoke-direct {v2, p0}, Laurabuyfix/PrivateRadioEntry$1$2;-><init>(Laurabuyfix/PrivateRadioEntry$1;)V

    invoke-static {v2}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v2

    .line 39
    iget-object v3, p0, Laurabuyfix/PrivateRadioEntry$1;->val$composer:Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v1, v0, v2, v3, v4}, Laurabuyfix/CRef;->androidView(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 40
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 41
    return-void
.end method
