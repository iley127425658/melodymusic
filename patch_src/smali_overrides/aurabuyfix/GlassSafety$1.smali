.class final Laurabuyfix/GlassSafety$1;
.super Ljava/lang/Object;
.source "GlassSafety.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/GlassSafety;->schedule(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field round:I

.field final synthetic val$h:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .line 37
    iput-object p1, p0, Laurabuyfix/GlassSafety$1;->val$h:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 p1, 0x0

    iput p1, p0, Laurabuyfix/GlassSafety$1;->round:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 43
    :try_start_0
    invoke-static {}, Laurabuyfix/GlassSafety;->access$000()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    goto :goto_0

    .line 44
    :catchall_0
    move-exception v0

    .line 46
    :goto_0
    iget v0, p0, Laurabuyfix/GlassSafety$1;->round:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Laurabuyfix/GlassSafety$1;->round:I

    .line 48
    const/16 v1, 0xc

    if-lt v0, v1, :cond_0

    rem-int/lit8 v2, v0, 0x3

    if-nez v2, :cond_2

    .line 49
    :cond_0
    iget-object v2, p0, Laurabuyfix/GlassSafety$1;->val$h:Landroid/os/Handler;

    if-ge v0, v1, :cond_1

    const-wide/16 v0, 0x5dc

    goto :goto_1

    :cond_1
    const-wide/16 v0, 0xbb8

    :goto_1
    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 51
    :cond_2
    return-void
.end method
