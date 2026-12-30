.class public final Laurabuyfix/DiagClick;
.super Ljava/lang/Object;
.source "r8-map-id-0f75c16ffae9f7d4a9c42e2c89c42ab41df020adb6fd62f14396668bb093b1d0"

# interfaces
.implements Llc2;


# instance fields
.field public final synthetic i:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Laurabuyfix/DiagClick;->i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Laurabuyfix/DiagClick;->i:I

    invoke-static {v0}, Laurabuyfix/DiagCenter;->click(I)V

    sget-object v0, Ltb7;->a:Ltb7;

    return-object v0
.end method
