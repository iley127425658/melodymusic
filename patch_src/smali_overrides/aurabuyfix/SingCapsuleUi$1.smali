.class final Laurabuyfix/SingCapsuleUi$1;
.super Ljava/lang/Object;
.source "SingCapsuleUi.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SingCapsuleUi;->render(Ljava/lang/Object;JFFFFLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$finalExpandHDp:F

.field final synthetic val$finalMod:Ljava/lang/Object;

.field final synthetic val$themeColorJ:J


# direct methods
.method constructor <init>(FJLjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 91
    iput p1, p0, Laurabuyfix/SingCapsuleUi$1;->val$finalExpandHDp:F

    iput-wide p2, p0, Laurabuyfix/SingCapsuleUi$1;->val$themeColorJ:J

    iput-object p4, p0, Laurabuyfix/SingCapsuleUi$1;->val$finalMod:Ljava/lang/Object;

    iput-object p5, p0, Laurabuyfix/SingCapsuleUi$1;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 93
    new-instance v0, Laurabuyfix/SingCapsuleUi$1$1;

    invoke-direct {v0, p0}, Laurabuyfix/SingCapsuleUi$1$1;-><init>(Laurabuyfix/SingCapsuleUi$1;)V

    invoke-static {v0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v0

    .line 102
    new-instance v1, Laurabuyfix/SingCapsuleUi$1$2;

    invoke-direct {v1, p0}, Laurabuyfix/SingCapsuleUi$1$2;-><init>(Laurabuyfix/SingCapsuleUi$1;)V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    .line 110
    iget-object v2, p0, Laurabuyfix/SingCapsuleUi$1;->val$finalMod:Ljava/lang/Object;

    iget-object p0, p0, Laurabuyfix/SingCapsuleUi$1;->val$composer:Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v0, v2, v1, p0, v3}, Laurabuyfix/CRef;->androidView(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void
.end method
