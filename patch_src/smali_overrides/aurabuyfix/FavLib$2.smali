.class final Laurabuyfix/FavLib$2;
.super Ljava/lang/Object;
.source "FavLib.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/FavLib;->toast(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 374
    iput-object p1, p0, Laurabuyfix/FavLib$2;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 375
    iget-object p0, p0, Laurabuyfix/FavLib$2;->val$msg:Ljava/lang/String;

    invoke-static {p0}, Laurabuyfix/FavLib;->access$000(Ljava/lang/String;)V

    return-void
.end method
