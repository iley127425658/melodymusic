.class final Laurabuyfix/AudioViz$8;
.super Ljava/lang/Object;
.source "AudioViz.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AudioViz;->ensureSettingsPreflight()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 734
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 736
    invoke-static {}, Laurabuyfix/AudioViz;->access$1300()[Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Laurabuyfix/AudioViz;->access$1400()Ljava/util/List;

    move-result-object v0

    invoke-static {p1, p0, v0}, Laurabuyfix/AudioViz;->access$900(Ljava/lang/Object;[Ljava/lang/String;Ljava/util/List;)I

    move-result p0

    const/4 p1, 0x0

    if-gez p0, :cond_0

    return-object p1

    .line 738
    :cond_0
    invoke-static {p0}, Laurabuyfix/AudioViz;->access$1502(I)I

    const-string v0, "render_mode"

    .line 739
    invoke-static {v0, p0}, Laurabuyfix/AudioViz;->access$1100(Ljava/lang/String;I)V

    .line 740
    :try_start_0
    invoke-static {}, Laurabuyfix/AudioViz;->access$1600()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Laurabuyfix/AudioViz;->access$1600()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 741
    :catchall_0
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "viz render_mode -> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AuraAudioViz"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1
.end method
