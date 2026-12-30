.class public final Laurabuyfix/BuyGlassHeader;
.super Ljava/lang/Object;
.source "BuyGlassHeader.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static patch(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ".ib:active{background:var(--ib-active)}"

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    :try_start_0
    const-string v1, "#qapp{min-height:100vh;padding-bottom:30px;background:var(--bg)}"

    const-string v2, "#qapp{min-height:100vh;padding:140px 0 30px;background:var(--bg)}.glassbar{display:none!important}"

    .line 21
    invoke-static {p0, v1, v2}, Laurabuyfix/BuyGlassHeader;->rep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, ".bar{display:flex;align-items:center;justify-content:space-between;padding:34px 12px 0;background:var(--bg)}"

    const-string v2, ".bar{position:relative;display:flex;align-items:center;justify-content:space-between;padding:46px 26px 8px;background:transparent}.bar-ttl{position:absolute;left:80px;right:80px;top:46px;height:44px;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:800;letter-spacing:-.2px;color:var(--text);pointer-events:none}"

    .line 26
    invoke-static {p0, v1, v2}, Laurabuyfix/BuyGlassHeader;->rep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, ".ib{width:48px;height:48px;border:0;border-radius:50%;background:transparent;color:var(--text);padding:0;display:flex;align-items:center;justify-content:center}"

    const-string v2, ".ib{width:44px;height:44px;border:1px solid rgba(255,255,255,.78);border-radius:50%;background:rgba(255,255,255,.64);backdrop-filter:blur(20px);-webkit-backdrop-filter:blur(20px);box-shadow:0 4px 16px rgba(0,0,0,.07);color:var(--text);padding:0;display:flex;align-items:center;justify-content:center;transition:background .15s}html.dark .ib{background:rgba(42,42,46,.62);border-color:rgba(255,255,255,.12);box-shadow:0 4px 16px rgba(0,0,0,.30)}"

    .line 33
    invoke-static {p0, v1, v2}, Laurabuyfix/BuyGlassHeader;->rep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 39
    invoke-static {p0, v0, v0}, Laurabuyfix/BuyGlassHeader;->rep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".ib svg{width:27px;height:27px;display:block}"

    const-string v1, ".ib svg{width:24px;height:24px;display:block}"

    .line 42
    invoke-static {p0, v0, v1}, Laurabuyfix/BuyGlassHeader;->rep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".tabs{display:flex;gap:4px;margin:2px 20px 14px;padding:4px;border-radius:999px;background:var(--tab-bg);box-shadow:inset 0 0 0 1px var(--tab-border),0 2px 8px var(--tab-box)}"

    const-string v1, ".tabs{display:flex;gap:4px;margin:2px 18px 8px;padding:4px;border-radius:999px;background:rgba(243,243,244,.78);backdrop-filter:blur(20px);-webkit-backdrop-filter:blur(20px);box-shadow:inset 0 0 0 1px rgba(255,255,255,.88),0 4px 18px rgba(0,0,0,.06)}html.dark .tabs{background:rgba(34,34,38,.74);box-shadow:inset 0 0 0 1px rgba(255,255,255,.10),0 4px 18px rgba(0,0,0,.28)}"

    .line 47
    invoke-static {p0, v0, v1}, Laurabuyfix/BuyGlassHeader;->rep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\'<div class=\"bar\">"

    const-string v1, "\'<div class=\"glassbar\"><div class=\"bar\">"

    .line 55
    invoke-static {p0, v0, v1}, Laurabuyfix/BuyGlassHeader;->rep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "</svg></button><button id=\"rf\""

    const-string v1, "</svg></button><div class=\"bar-ttl\">\u5df2\u8d2d</div><button id=\"rf\""

    .line 58
    invoke-static {p0, v0, v1}, Laurabuyfix/BuyGlassHeader;->rep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "<button class=\"tab\" data-k=\"albums\" type=\"button\">\u5df2\u8d2d\u4e13\u8f91</button></div>\' +"

    const-string v1, "<button class=\"tab\" data-k=\"albums\" type=\"button\">\u5df2\u8d2d\u4e13\u8f91</button></div></div>\' +"

    .line 61
    invoke-static {p0, v0, v1}, Laurabuyfix/BuyGlassHeader;->rep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\'<div class=\"ttl\">\u5df2\u8d2d</div>\' +"

    const-string v1, "\'\' +"

    .line 64
    invoke-static {p0, v0, v1}, Laurabuyfix/BuyGlassHeader;->rep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method

.method private static rep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_1

    .line 12
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 13
    :cond_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_1
    :goto_0
    return-object p0
.end method
