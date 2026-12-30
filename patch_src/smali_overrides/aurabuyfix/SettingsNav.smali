.class public final Laurabuyfix/SettingsNav;
.super Ljava/lang/Object;
.source "SettingsNav.java"


# static fields
.field private static volatile sNav:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get()Ljava/lang/Object;
    .locals 1

    .line 14
    sget-object v0, Laurabuyfix/SettingsNav;->sNav:Ljava/lang/Object;

    return-object v0
.end method

.method public static set(Ljava/lang/Object;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 10
    sput-object p0, Laurabuyfix/SettingsNav;->sNav:Ljava/lang/Object;

    :cond_0
    return-void
.end method
