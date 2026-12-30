.class final Laurabuyfix/AudioViz$10;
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

    .line 760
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

    .line 763
    instance-of p0, p1, Ljava/lang/Number;

    if-eqz p0, :cond_0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p0

    goto :goto_0

    .line 764
    :cond_0
    instance-of p0, p1, Ljava/lang/String;

    if-eqz p0, :cond_1

    .line 765
    :try_start_0
    check-cast p1, Ljava/lang/String;

    const-string p0, "%"

    const-string v0, ""

    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_1
    const/high16 p0, -0x40800000    # -1.0f

    :goto_0
    const/4 p1, 0x0

    cmpg-float p1, p0, p1

    const/4 v0, 0x0

    if-gez p1, :cond_2

    return-object v0

    .line 768
    :cond_2
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/16 p1, 0x28

    const/16 v1, 0xc8

    invoke-static {p0, p1, v1}, Laurabuyfix/AudioViz;->access$2100(III)I

    move-result p0

    .line 769
    invoke-static {p0}, Laurabuyfix/AudioViz;->access$2202(I)I

    const-string p1, "amplitude_pct"

    .line 770
    invoke-static {p1, p0}, Laurabuyfix/AudioViz;->access$1100(Ljava/lang/String;I)V

    .line 771
    :try_start_1
    invoke-static {}, Laurabuyfix/AudioViz;->access$2300()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-static {}, Laurabuyfix/AudioViz;->access$2300()Ljava/lang/Object;

    move-result-object p1

    int-to-float p0, p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-static {p1, p0}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_3
    return-object v0
.end method
