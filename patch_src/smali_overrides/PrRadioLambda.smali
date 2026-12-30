.class public final LPrRadioLambda;
.super Ljava/lang/Object;
.source "PrRadioLambda.java"

# interfaces
.implements Lcd2;


# instance fields
.field private final dark:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    iput-boolean p1, p0, LPrRadioLambda;->dark:Z

    .line 6
    return-void
.end method


# virtual methods
.method public d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 11
    :try_start_0
    iget-boolean p1, p0, LPrRadioLambda;->dark:Z

    invoke-static {p2, p1}, Laurabuyfix/PrivateRadioEntry;->renderForItem(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 12
    :catchall_0
    move-exception p1

    .line 13
    const/4 p1, 0x0

    return-object p1
.end method
