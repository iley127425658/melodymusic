.class Laurabuyfix/SfxSettingsPage$5;
.super Ljava/lang/Object;
.source "SfxSettingsPage.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SfxSettingsPage;->renderRows(Ljava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 166
    iput-object p1, p0, Laurabuyfix/SfxSettingsPage$5;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 168
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$500()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 169
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$600()Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/SfxSettingsPage;->access$502(Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    :cond_0
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$700()Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$500()Ljava/lang/Object;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    invoke-static {}, Laurabuyfix/AmbientSynth;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u5f00\u542f \u00b7 \u4e3b\u97f3\u91cf "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Laurabuyfix/AmbientSynth;->masterVolume()F

    move-result v2

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 174
    :cond_1
    const-string v0, "\u73af\u5883\u58f0\u4e0e\u80cc\u666f\u97f3"

    :goto_0
    move-object v3, v0

    .line 175
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$500()Ljava/lang/Object;

    move-result-object v0

    .line 176
    new-instance v2, Laurabuyfix/SfxSettingsPage$5$1;

    invoke-direct {v2, p0, v0}, Laurabuyfix/SfxSettingsPage$5$1;-><init>(Laurabuyfix/SfxSettingsPage$5;Ljava/lang/Object;)V

    invoke-static {v2}, Laurabuyfix/CRef;->f0(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object v6

    .line 192
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$900()Ljava/lang/reflect/Method;

    move-result-object v0

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v7, p0, Laurabuyfix/SfxSettingsPage$5;->val$composer:Ljava/lang/Object;

    const/16 v2, 0xc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v2, "\u4f34\u542c\u6c1b\u56f4\u58f0"

    const/4 v5, 0x0

    filled-new-array/range {v2 .. v9}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
