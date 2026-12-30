.class Laurabuyfix/ProgressEnhance$2;
.super Ljava/lang/Object;
.source "ProgressEnhance.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ProgressEnhance;->renderWaveChapterRows(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$stC:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 202
    iput-object p1, p0, Laurabuyfix/ProgressEnhance$2;->val$stC:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 205
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_b

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_14

    :cond_b
    invoke-static {}, Laurabuyfix/ProgressEnhance;->chapterEnabled()Z

    move-result p1

    if-nez p1, :cond_13

    const/4 p1, 0x1

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    .line 206
    :goto_14
    invoke-static {p1}, Laurabuyfix/ProgressEnhance;->setChapterEnabled(Z)V

    .line 207
    iget-object v0, p0, Laurabuyfix/ProgressEnhance$2;->val$stC:Ljava/lang/Object;

    if-eqz v0, :cond_22

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {v0, p1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 208
    :cond_22
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
