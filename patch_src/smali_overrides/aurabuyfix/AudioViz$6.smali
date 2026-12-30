.class final Laurabuyfix/AudioViz$6;
.super Ljava/lang/Object;
.source "AudioViz.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AudioViz;->renderSettings(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 595
    iput-object p1, p0, Laurabuyfix/AudioViz$6;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 597
    iget-object p0, p0, Laurabuyfix/AudioViz$6;->val$composer:Ljava/lang/Object;

    invoke-static {p0}, Laurabuyfix/AudioViz;->access$600(Ljava/lang/Object;)V

    return-void
.end method
