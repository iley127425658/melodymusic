.class Laurabuyfix/AuraViz$8;
.super Ljava/lang/Object;
.source "AuraViz.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraViz;->ensureSettingsPreflight()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 789
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 792
    # getter for: Laurabuyfix/AuraViz;->RENDER_NAMES:[Ljava/lang/String;
    invoke-static {}, Laurabuyfix/AuraViz;->access$1100()[Ljava/lang/String;

    move-result-object v0

    # getter for: Laurabuyfix/AuraViz;->sRenderList:Ljava/util/List;
    invoke-static {}, Laurabuyfix/AuraViz;->access$1200()Ljava/util/List;

    move-result-object v1

    # invokes: Laurabuyfix/AuraViz;->resolveIndex(Ljava/lang/Object;[Ljava/lang/String;Ljava/util/List;)I
    invoke-static {p1, v0, v1}, Laurabuyfix/AuraViz;->access$700(Ljava/lang/Object;[Ljava/lang/String;Ljava/util/List;)I

    move-result p1

    const/4 v0, 0x0

    if-gez p1, :cond_10

    return-object v0

    .line 794
    :cond_10
    # setter for: Laurabuyfix/AuraViz;->sRenderMode:I
    invoke-static {p1}, Laurabuyfix/AuraViz;->access$1302(I)I

    .line 795
    const-string v1, "render_mode"

    # invokes: Laurabuyfix/AuraViz;->savePrefInt(Ljava/lang/String;I)V
    invoke-static {v1, p1}, Laurabuyfix/AuraViz;->access$900(Ljava/lang/String;I)V

    .line 797
    :try_start_18
    # getter for: Laurabuyfix/AuraViz;->sRenderState:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/AuraViz;->access$1400()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_29

    # getter for: Laurabuyfix/AuraViz;->sRenderState:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/AuraViz;->access$1400()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v1, p1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_29
    .catchall {:try_start_18 .. :try_end_29} :catchall_29

    :catchall_29
    :cond_29
    return-object v0
.end method
