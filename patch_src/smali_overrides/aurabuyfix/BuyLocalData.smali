.class public final Laurabuyfix/BuyLocalData;
.super Ljava/lang/Object;
.source "BuyLocalData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/BuyLocalData$Callback;
    }
.end annotation


# static fields
.field private static final KEY_COOKIE:Ljava/lang/String; = "saved_cookie"

.field private static final KEY_NAMES:[Ljava/lang/String;

.field private static final PREFS:Ljava/lang/String; = "aura_buy_local_prefs"

.field private static final TAG:Ljava/lang/String; = "AuraBuyLocal"


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const-string v0, "qqmusic_key"

    const-string v1, "qm_keyst"

    const-string v2, "musickey"

    const-string v3, "p_skey"

    const-string v4, "skey"

    const-string v5, "p_lskey"

    const-string v6, "lskey"

    .line 38
    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyLocalData;->KEY_NAMES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Ljava/util/Map;
    .locals 0

    .line 34
    invoke-static {p0}, Laurabuyfix/BuyLocalData;->parseCookies(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Ljava/util/Map;[Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 34
    invoke-static {p0, p1}, Laurabuyfix/BuyLocalData;->pickCookie(Ljava/util/Map;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/util/Map;)Ljava/util/List;
    .locals 0

    .line 34
    invoke-static {p0}, Laurabuyfix/BuyLocalData;->resolveKeys(Ljava/util/Map;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Laurabuyfix/BuyLocalData$Callback;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/BuyLocalData;->postDone(Laurabuyfix/BuyLocalData$Callback;ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Ljava/lang/String;)I
    .locals 0

    .line 34
    invoke-static {p0}, Laurabuyfix/BuyLocalData;->hash33(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    invoke-static {p0}, Laurabuyfix/BuyLocalData;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-static {p0, p1}, Laurabuyfix/BuyLocalData;->writeFileCache(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static buildHtml(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 374
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x6d60

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "<!DOCTYPE html><html"

    .line 375
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_0

    const-string p0, " class=\"dark\""

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "><head><meta charset=\"utf-8\"><meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no\"><style>:root{--card:#ffffff;--card-pr:#f2f6ff;--text:#191a20;--sub:#6c6e78;--sub2:#9a9ca6;--accent:#3482ff;--accent-bg:rgba(52,130,255,0.10);--line:rgba(20,24,40,0.05);--ph1:#dfeaff;--ph2:#f3f7ff;--phc:#3482ff;--shadow:0 2px 10px rgba(22,28,48,0.04);--warn:#b8741a;}html.dark{--card:#1b1c22;--card-pr:#252732;--text:#f2f3f7;--sub:#9c9ea8;--sub2:#6e707c;--accent:#62a0ff;--accent-bg:rgba(98,160,255,0.15);--line:rgba(255,255,255,0.05);--ph1:#22324f;--ph2:#1d273b;--phc:#62a0ff;--shadow:0 2px 12px rgba(0,0,0,0.25);--warn:#e5aa52;}*{box-sizing:border-box;-webkit-tap-highlight-color:transparent;}html,body{margin:0;padding:0;background:transparent;color:var(--text);font-family:-apple-system,BlinkMacSystemFont,\"PingFang SC\",\"Noto Sans SC\",\"Helvetica Neue\",sans-serif;-webkit-font-smoothing:antialiased;overscroll-behavior-y:contain;}#wrap{padding:0 16px 136px 16px;}#statusBar{display:flex;align-items:center;justify-content:space-between;padding:10px 4px 10px 4px;min-height:38px;}#statusPill{display:inline-flex;align-items:center;font-size:11.5px;line-height:1;padding:6px 11px;border-radius:999px;background:var(--accent-bg);color:var(--accent);font-weight:500;transition:opacity .18s ease;}#statusPill.warn{color:var(--warn);}#noticeLine{font-size:11.5px;color:var(--sub2);padding:0 2px 8px 2px;display:none;}.list{display:flex;flex-direction:column;gap:10px;}.card{display:flex;align-items:center;gap:12px;padding:11px 12px;background:var(--card);border-radius:18px;box-shadow:var(--shadow);border:1px solid var(--line);transition:transform .16s ease,background-color .16s ease;}.card:active{transform:scale(0.985);background:var(--card-pr);}.coverbox{position:relative;width:56px;height:56px;flex:0 0 56px;border-radius:13px;overflow:hidden;background:linear-gradient(135deg,var(--ph1),var(--ph2));}.coverimg{width:100%;height:100%;object-fit:cover;display:block;}.ph{position:absolute;inset:0;display:flex;align-items:center;justify-content:center;font-size:22px;color:var(--phc);pointer-events:none;}.meta{flex:1;min-width:0;display:flex;flex-direction:column;gap:3px;}.name{font-size:14.5px;font-weight:600;line-height:20px;color:var(--text);white-space:nowrap;overflow:hidden;text-overflow:ellipsis;}.sub{font-size:12px;line-height:16px;color:var(--sub);white-space:nowrap;overflow:hidden;text-overflow:ellipsis;}.sub2{font-size:11px;line-height:15px;color:var(--sub2);white-space:nowrap;overflow:hidden;text-overflow:ellipsis;}.dur{font-size:11.5px;color:var(--sub2);flex-shrink:0;margin-left:4px;font-variant-numeric:tabular-nums;}.state{padding:74px 24px;display:flex;flex-direction:column;align-items:center;justify-content:center;text-align:center;gap:10px;color:var(--sub);}.state .ico{width:64px;height:64px;border-radius:22px;background:var(--accent-bg);color:var(--accent);display:flex;align-items:center;justify-content:center;font-size:28px;margin-bottom:4px;}.state .big{font-size:15px;font-weight:600;color:var(--text);}.state .small{font-size:12.5px;color:var(--sub2);line-height:19px;}</style></head><body><div id=\"wrap\" style=\"padding-top:"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "px\"><div id=\"statusBar\"><div id=\"statusPill\">\u672c\u5730\u7f13\u5b58</div></div><div id=\"noticeLine\"></div><div class=\"list\" id=\"list\"></div></div><script>(function(){var UIN="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 410
    invoke-static {p1}, Laurabuyfix/BuyLocalData;->toJsStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ";var INIT_SONGS="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 411
    invoke-static {p2}, Laurabuyfix/BuyLocalData;->toJsStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ";var INIT_ALBUMS="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 412
    invoke-static {p3}, Laurabuyfix/BuyLocalData;->toJsStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ";var topPadInit="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 413
    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ";var state={tab:\'songs\',songs:null,albums:null,loading:false,loadingKind:\'\',errMsg:\'\'};var list=document.getElementById(\'list\'),pill=document.getElementById(\'statusPill\'),notice=document.getElementById(\'noticeLine\');function ck(k){return \'aura_qqbuy_v1_\'+UIN+\'_\'+k;}function parseData(s){try{if(!s)return null;var o=(typeof s===\'string\')?JSON.parse(s):s;if(o&&Array.isArray(o.items)){if(!o.ts)o.ts=0;return o;}}catch(e){}return null;}function lsRead(k){try{return localStorage.getItem(ck(k));}catch(e){return null;}}function lsWrite(k,o){try{localStorage.setItem(ck(k),JSON.stringify({items:o.items||[],total:o.total||0,ts:o.ts||Date.now()}));}catch(e){}}function pickInit(k,raw){var a=parseData(raw),b=parseData(lsRead(k));if(a&&b)return (b.ts||0)>(a.ts||0)?b:a;return a||b;}function fmtTime(ts){try{var d=new Date(Number(ts)||0);if(!ts)return \'\';function p(n){return n<10?\'0\'+n:\'\'+n;}return (d.getMonth()+1)+\'\\u6708\'+d.getDate()+\'\\u65e5 \'+p(d.getHours())+\':\'+p(d.getMinutes());}catch(e){return \'\';}}function esc(s){return String(s==null?\'\':s).replace(/[&<>\"\']/g,function(c){return c===\'&\'?\'&amp;\':c===\'<\'?\'&lt;\':c===\'>\'?\'&gt;\':c===\'\"\'?\'&quot;\':\'&#39;\';});}function v(o,list){if(!o)return \'\';for(var i=0;i<list.length;i++){var x=o[list[i]];if(x!==undefined&&x!==null&&x!==\'\')return x;}return \'\';}function artistText(e){var arr=e.singer||e.singers||e.artist||e.artists||e.singerList;if(Array.isArray(arr)){var out=[];for(var i=0;i<arr.length;i++){var a=arr[i];var n=typeof a===\'string\'?a:v(a,[\'name\',\'singername\',\'singer_name\',\'singerName\',\'title\']);if(n)out.push(n);}return out.join(\' / \');}return v(e,[\'singername\',\'singerName\',\'singer_name\',\'singer\',\'artistName\']);}function coverBox(mid,alt){var src=mid?(\'https://y.gtimg.cn/music/photo_new/T002R300x300M000\'+encodeURIComponent(mid)+\'.jpg?max_age=2592000\'):\'\';return \'<div class=\"coverbox\"><img class=\"coverimg\" \'+(src?\'src=\"\'+esc(src)+\'\" \':\'style=\"display:none\" \')+\'alt=\"\'+esc(alt||\'\')+\'\" loading=\"lazy\"><div class=\"ph\" \'+(src?\'style=\"display:none\"\':\'style=\"display:flex\"\')+\'>\\u266a</div></div>\';}function fmtDur(sec){sec=Math.max(0,Math.round(Number(sec)||0));if(!sec)return \'\';var m=Math.floor(sec/60),s=sec%60;return m+\':\'+(s<10?\'0\':\'\')+s;}function songCard(raw){if(!raw)return \'\';var e=raw.songInfo||raw.musicData||raw.track_info||raw;var name=v(e,[\'songname\',\'songName\',\'name\',\'title\',\'song_name\']);if(!name)return \'\';var singer=artistText(e);var albumObj=e.album||e.albumInfo;var albumName=v(e,[\'albumname\',\'albumName\',\'album_name\'])||(albumObj?v(albumObj,[\'name\',\'albumname\',\'title\']):\'\');var albummid=v(e,[\'albummid\',\'albumMid\',\'album_mid\'])||(albumObj?v(albumObj,[\'mid\',\'albummid\',\'album_mid\']):\'\')||v(e,[\'strAlbumMid\',\'albumPMid\']);var dur=fmtDur(v(e,[\'interval\',\'duration\',\'songtime\']));var sub=singer||\'\\u672a\\u77e5\\u6b4c\\u624b\';return \'<div class=\"card\">\'+coverBox(albummid,name)+\'<div class=\"meta\"><div class=\"name\">\'+esc(name)+\'</div><div class=\"sub\">\'+esc(sub)+\'</div>\'+(albumName?\'<div class=\"sub2\">\\u4e13\\u8f91\\uff1a\'+esc(albumName)+\'</div>\':\'\')+\'</div>\'+(dur?\'<div class=\"dur\">\'+esc(dur)+\'</div>\':\'\')+\'</div>\';}function albumCard(e){if(!e)return \'\';var obj=e.album||e.albumInfo;var name=v(e,[\'albumname\',\'albumName\',\'name\',\'title\',\'album_name\'])||(obj?v(obj,[\'name\',\'albumname\',\'title\']):\'\');if(!name)return \'\';var singer=artistText(e);var mid=v(e,[\'albummid\',\'albumMid\',\'album_mid\',\'mid\',\'pmid\'])||(obj?v(obj,[\'mid\',\'albummid\',\'album_mid\']):\'\');var count=v(e,[\'song_count\',\'songnum\',\'totalNum\',\'song_num\',\'songCount\']);var date=v(e,[\'release_time\',\'publishDate\',\'public_time\',\'publish_time\',\'date\']);var bits=[];if(count)bits.push(Number(count)+\' \\u9996\');if(date)bits.push(String(date).substring(0,10));return \'<div class=\"card\">\'+coverBox(mid,name)+\'<div class=\"meta\"><div class=\"name\">\'+esc(name)+\'</div><div class=\"sub\">\'+esc(singer||\'\\u672a\\u77e5\\u6b4c\\u624b\')+\'</div><div class=\"sub2\">\'+esc(bits.length?bits.join(\' \\u00b7 \'):\'\\u6570\\u5b57\\u4e13\\u8f91\')+\'</div></div></div>\';}function updatePill(){var d=state[state.tab];pill.className=\'status-pill\';pill.id=\'statusPill\';if(state.loading){pill.classList.remove(\'warn\');pill.textContent=\'\\u6b63\\u5728\\u5237\\u65b0\\u6700\\u65b0\\u5df2\\u8d2d\\u6570\\u636e\\u2026\';notice.style.display=\'none\';return;}if(state.errMsg){pill.classList.add(\'warn\');pill.textContent=d?\'\\u66f4\\u65b0\\u5931\\u8d25\\uff0c\\u5f53\\u524d\\u663e\\u793a\\u4e0a\\u6b21\\u7f13\\u5b58\':\'\\u66f4\\u65b0\\u5931\\u8d25\';notice.style.display=\'block\';notice.textContent=state.errMsg;return;}notice.style.display=\'none\';if(d){var n=Number(d.total)||(d.items?d.items.length:0);pill.textContent=(state.tab===\'songs\'?(\'\\u5171 \'+n+\' \\u9996\'):(\'\\u5171 \'+n+\' \\u5f20\'))+(d.ts?(\' \\u00b7 \'+fmtTime(d.ts)):\'\');}else{pill.textContent=\'\\u70b9\\u51fb\\u53f3\\u4e0a\\u89d2\\u5237\\u65b0\\u83b7\\u53d6\';}}function render(){updatePill();var kind=state.tab,data=state[kind];if(!data){list.innerHTML=\'<div class=\"state\"><div class=\"ico\">\\u266b</div><div class=\"big\">\\u6682\\u65e0\\u672c\\u5730\\u7f13\\u5b58</div><div class=\"small\">\\u70b9\\u51fb\\u53f3\\u4e0a\\u89d2\\u5237\\u65b0\\u6309\\u94ae\\u83b7\\u53d6\\u5df2\\u8d2d\\u5185\\u5bb9<br>\\u67e5\\u770b\\u672c\\u5730\\u7f13\\u5b58\\u4e0d\\u4f1a\\u6d88\\u8017\\u6d41\\u91cf</div></div>\';return;}var items=data.items||[];if(!items.length){list.innerHTML=\'<div class=\"state\"><div class=\"ico\">\\u266b</div><div class=\"big\">\\u6682\\u65e0\'+(kind===\'songs\'?\'\\u5df2\\u8d2d\\u5355\\u66f2\':\'\\u5df2\\u8d2d\\u4e13\\u8f91\')+\'</div><div class=\"small\">\\u5728 QQ \\u97f3\\u4e50\\u8d2d\\u4e70\\u7684\'+(kind===\'songs\'?\'\\u5355\\u66f2\':\'\\u6570\\u5b57\\u4e13\\u8f91\')+\'\\u4f1a\\u663e\\u793a\\u5728\\u8fd9\\u91cc</div></div>\';return;}var html=[];for(var i=0;i<items.length;i++){var c=kind===\'albums\'?albumCard(items[i]):songCard(items[i]);if(c)html.push(c);}list.innerHTML=html.join(\'\');var imgs=list.querySelectorAll(\'img.coverimg\');for(var j=0;j<imgs.length;j++){(function(img){img.addEventListener(\'error\',function(){img.style.display=\'none\';if(img.nextElementSibling)img.nextElementSibling.style.display=\'flex\';});})(imgs[j]);}}window.__auraSwitchTab=function(kind){if(kind!==\'songs\'&&kind!==\'albums\')return;state.tab=kind;state.errMsg=\'\';render();window.scrollTo(0,0);};window.__auraApplyData=function(kind,jsonStr){var d=parseData(jsonStr);if(!d)return;if(kind===\'songs\'||kind===\'albums\'){state[kind]=d;state.errMsg=\'\';lsWrite(kind,d);if(state.tab===kind)render();else updatePill();}};window.__auraSetLoading=function(kind,loading,errMsg){if(!loading&&state.loadingKind&&state.loadingKind!==kind){}state.loading=!!loading;state.loadingKind=loading?kind:\'\';if(!loading)state.errMsg=errMsg||\'\';updatePill();};window.__auraSetTopPad=function(px){var w=document.getElementById(\'wrap\');if(w)w.style.paddingTop=px+\'px\';};state.songs=pickInit(\'songs\',INIT_SONGS);state.albums=pickInit(\'albums\',INIT_ALBUMS);if(state.songs)lsWrite(\'songs\',state.songs);if(state.albums)lsWrite(\'albums\',state.albums);render();})();</script></body></html>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 437
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static cacheFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 154
    invoke-static {}, Laurabuyfix/BuyLocalData;->ctx()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-eqz p1, :cond_1

    .line 156
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    invoke-static {}, Laurabuyfix/BuyLocalData;->resolveUin()Ljava/lang/String;

    move-result-object p1

    .line 157
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_3

    const-string p1, "default"

    .line 158
    :cond_3
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v2, "aura_buy_cache"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 159
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 160
    :cond_4
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".json"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static ctx()Landroid/content/Context;
    .locals 5

    .line 49
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    .line 52
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 53
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_1

    check-cast v1, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    :cond_1
    return-object v0
.end method

.method private static hash33(Ljava/lang/String;)I
    .locals 5

    const-wide/16 v0, 0x1505

    const/4 v2, 0x0

    .line 60
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    const-wide/16 v3, 0x21

    mul-long/2addr v0, v3

    .line 61
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-long v3, v3

    add-long/2addr v0, v3

    const-wide v3, 0xffffffffL

    and-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-wide/32 v2, 0x7fffffff

    and-long/2addr v0, v2

    long-to-int p0, v0

    return p0
.end method

.method private static parseCookies(Ljava/lang/String;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 67
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, ";"

    .line 69
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 70
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    const/16 v5, 0x3d

    .line 71
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_1

    .line 73
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    .line 74
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 75
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_1

    invoke-interface {v0, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v0, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static pickCookie(Ljava/util/Map;[Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 125
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 126
    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 127
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method private static postDone(Laurabuyfix/BuyLocalData$Callback;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 347
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Laurabuyfix/BuyLocalData$3;

    invoke-direct {v1, p0, p1, p2, p3}, Laurabuyfix/BuyLocalData$3;-><init>(Laurabuyfix/BuyLocalData$Callback;ZLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 194
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 197
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 198
    :cond_0
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0
.end method

.method public static readFileCache(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 165
    :try_start_0
    invoke-static {p0, v0}, Laurabuyfix/BuyLocalData;->cacheFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 166
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 167
    :cond_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 168
    invoke-static {v1}, Laurabuyfix/BuyLocalData;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 169
    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    if-eqz p0, :cond_1

    .line 170
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const-string p0, ""

    :goto_0
    const-string v1, "{"

    .line 171
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "\"items\""

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v1, :cond_2

    return-object p0

    :catchall_1
    :cond_2
    :goto_1
    return-object v0
.end method

.method public static readMergedCookie()Ljava/lang/String;
    .locals 9

    .line 82
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v1, 0x0

    .line 84
    :try_start_0
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v2

    const/4 v3, 0x4

    new-array v4, v3, [Ljava/lang/String;

    const-string v5, "https://y.qq.com"

    aput-object v5, v4, v1

    const-string v5, "https://c.y.qq.com"

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const-string v5, "https://qq.com"

    const/4 v6, 0x2

    aput-object v5, v4, v6

    const-string v5, "https://i.qq.com"

    const/4 v6, 0x3

    aput-object v5, v4, v6

    move v5, v1

    :goto_0
    if-ge v5, v3, :cond_2

    .line 86
    aget-object v6, v4, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 88
    :try_start_1
    invoke-virtual {v2, v6}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 89
    invoke-static {v6}, Laurabuyfix/BuyLocalData;->parseCookies(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    .line 90
    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .line 91
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v0, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 98
    :catchall_1
    :cond_2
    invoke-static {}, Laurabuyfix/BuyLocalData;->ctx()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_3

    :try_start_2
    const-string v3, "aura_buy_local_prefs"

    .line 100
    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    :cond_3
    const/4 v1, 0x0

    :goto_2
    const-string v2, "saved_cookie"

    if-eqz v1, :cond_6

    const-string v3, ""

    .line 103
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 104
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_6

    .line 105
    invoke-static {v3}, Laurabuyfix/BuyLocalData;->parseCookies(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    .line 106
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 107
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_5

    .line 108
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_4

    :cond_5
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 112
    :cond_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 113
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 114
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_7

    const-string v5, "; "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    :cond_7
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x3d

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 117
    :cond_8
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_9

    .line 118
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x14

    if-le v3, v4, :cond_9

    .line 119
    :try_start_3
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    :cond_9
    return-object v0
.end method

.method public static refresh(Ljava/lang/String;Laurabuyfix/BuyLocalData$Callback;)V
    .locals 2

    .line 214
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Laurabuyfix/BuyLocalData$2;

    invoke-direct {v1, p1, p0}, Laurabuyfix/BuyLocalData$2;-><init>(Laurabuyfix/BuyLocalData$Callback;Ljava/lang/String;)V

    const-string p0, "AuraBuyRefresh"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 341
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 342
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static resolveKeys(Ljava/util/Map;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 140
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 141
    sget-object v1, Laurabuyfix/BuyLocalData;->KEY_NAMES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 142
    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_2

    .line 143
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 144
    :cond_0
    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :try_start_0
    const-string v5, "UTF-8"

    .line 146
    invoke-static {v4, v5}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 147
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static resolveUin()Ljava/lang/String;
    .locals 6

    .line 133
    invoke-static {}, Laurabuyfix/BuyLocalData;->readMergedCookie()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/BuyLocalData;->parseCookies(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "wxuin"

    const-string v2, "musicid"

    const-string v3, "qqmusic_uin"

    const-string v4, "uin"

    const-string v5, "p_uin"

    .line 134
    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/BuyLocalData;->pickCookie(Ljava/util/Map;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "^o"

    const-string v2, ""

    .line 135
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[^0-9]"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static toJsStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-nez p0, :cond_0

    const-string p0, "null"

    return-object p0

    .line 356
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x10

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v1, 0x22

    .line 357
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    .line 358
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_9

    .line 359
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5c

    if-ne v3, v4, :cond_1

    const-string v3, "\\\\"

    .line 360
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_1
    if-ne v3, v1, :cond_2

    const-string v3, "\\\""

    .line 361
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_2
    const/16 v4, 0xa

    if-ne v3, v4, :cond_3

    const-string v3, "\\n"

    .line 362
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_3
    const/16 v4, 0xd

    if-ne v3, v4, :cond_4

    const-string v3, "\\r"

    .line 363
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_4
    const/16 v4, 0x3c

    if-ne v3, v4, :cond_5

    const-string v3, "\\u003c"

    .line 364
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_5
    const/16 v4, 0x3e

    if-ne v3, v4, :cond_6

    const-string v3, "\\u003e"

    .line 365
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_6
    const/16 v4, 0x20

    if-lt v3, v4, :cond_8

    const/16 v4, 0x7e

    if-le v3, v4, :cond_7

    goto :goto_1

    .line 367
    :cond_7
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 366
    :cond_8
    :goto_1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "\\u%04x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 369
    :cond_9
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 370
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toastMain(Ljava/lang/String;)V
    .locals 3

    .line 203
    :try_start_0
    invoke-static {}, Laurabuyfix/BuyLocalData;->ctx()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 205
    :cond_0
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Laurabuyfix/BuyLocalData$1;

    invoke-direct {v2, v0, p0}, Laurabuyfix/BuyLocalData$1;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static writeFileCache(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    .line 180
    :try_start_0
    invoke-static {p0, v0}, Laurabuyfix/BuyLocalData;->cacheFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 182
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 183
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const-string v2, "UTF-8"

    .line 184
    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 185
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 186
    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 187
    :catchall_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 188
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 189
    :cond_1
    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-void
.end method
