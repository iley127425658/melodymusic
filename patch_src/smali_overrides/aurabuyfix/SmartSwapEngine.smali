.class public final Laurabuyfix/SmartSwapEngine;
.super Ljava/lang/Object;
.source "SmartSwapEngine.java"


# static fields
.field private static final P_COVER:Ljava/util/regex/Pattern;

.field private static final P_DJ:Ljava/util/regex/Pattern;

.field private static final P_INST:Ljava/util/regex/Pattern;

.field private static final P_LIVE_EN:Ljava/util/regex/Pattern;

.field private static final P_TAG_BRACKET:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String; = "SMART"

.field private static final THRESHOLD:I = 0x6e

.field private static fAa4Album:Ljava/lang/reflect/Field;

.field private static fAa4Artist:Ljava/lang/reflect/Field;

.field private static fAa4Dur:Ljava/lang/reflect/Field;

.field private static fAa4Title:Ljava/lang/reflect/Field;

.field private static fNkAlbum:Ljava/lang/reflect/Field;

.field private static fNkArtist:Ljava/lang/reflect/Field;

.field private static fNkArtists:Ljava/lang/reflect/Field;

.field private static fNkDur:Ljava/lang/reflect/Field;

.field private static fNkTitle:Ljava/lang/reflect/Field;

.field private static fNkUrl:Ljava/lang/reflect/Field;

.field private static volatile sFieldsInit:Z

.field public static sOrigAa4:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    const/4 v0, 0x0

    sput-boolean v0, Laurabuyfix/SmartSwapEngine;->sFieldsInit:Z

    .line 28
    const-string v0, "(?i)(?<![a-z0-9])live(?![a-z0-9])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/SmartSwapEngine;->P_LIVE_EN:Ljava/util/regex/Pattern;

    .line 29
    const-string v0, "(?i)(\u4f34\u594f|\u7eaf\u97f3\u4e50|\u65e0\u4eba\u58f0|instrumental|karaoke|off[\\s-]?vocal|backing[\\s-]?track)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/SmartSwapEngine;->P_INST:Ljava/util/regex/Pattern;

    .line 30
    const-string v0, "(?i)((?<![a-z0-9])dj(?![a-z0-9])|dj\u7248|\u7535\u97f3)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/SmartSwapEngine;->P_DJ:Ljava/util/regex/Pattern;

    .line 31
    const-string v0, "(?i)(\u7ffb\u5531|cover)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/SmartSwapEngine;->P_COVER:Ljava/util/regex/Pattern;

    .line 34
    const-string v0, "(?i)(live|\u73b0\u573a|\u6f14\u5531\u4f1a|\u5de1\u6f14|\u7248|version|remix|remaster|dj|\u4f34\u594f|\u7eaf\u97f3\u4e50|\u7ffb\u5531|cover|\u6d88\u97f3|\u526a\u8f91|\u5b8c\u6574|\u539f\u5531|\u539f\u58f0|\u5f39\u5531|\u5409\u4ed6|\u94a2\u7434|\u6e05\u5531|\u7535\u53f0|\u4fee\u590d|\u5f55\u97f3\u5ba4|\u4e13\u8f91|\u97f3\u8d28|\u65e0\u635f|hq|sq|ktv|\u7537\u58f0|\u5973\u58f0|\u72ec\u5531|\u5408\u5531|\u56fd\u8bed|\u7ca4\u8bed|\u82f1\u6587|\u65e5\u8bed|\u97e9\u6587|demo|\u8bd5\u542c|\u7247\u6bb5|\u526a\u8f91)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/SmartSwapEngine;->P_TAG_BRACKET:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static artistMatches(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;J)Z
    .locals 7

    .line 146
    invoke-static {p0}, Laurabuyfix/SmartSwapEngine;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 147
    invoke-static {p1}, Laurabuyfix/SmartSwapEngine;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 148
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 149
    :cond_0
    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 150
    :cond_1
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_2

    invoke-virtual {p3, p4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 151
    :cond_2
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v0, v2, :cond_3

    invoke-virtual {p4, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_3

    return v1

    .line 153
    :cond_3
    const-string p3, "[/\\\\\u3001,\uff0c&;\uff1b\\s]+"

    invoke-virtual {p0, p3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 154
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 155
    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 156
    invoke-virtual {p1, p3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 157
    array-length p3, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p3, :cond_4

    aget-object v4, p1, v3

    invoke-interface {p4, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 159
    :cond_4
    if-eqz p2, :cond_6

    .line 160
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 161
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p4, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    :cond_5
    goto :goto_1

    .line 164
    :cond_6
    array-length p1, p0

    const/4 p2, 0x0

    :goto_2
    if-ge p2, p1, :cond_c

    aget-object p3, p0, p2

    .line 165
    invoke-static {p3}, Laurabuyfix/SmartSwapEngine;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 166
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v3, v2, :cond_7

    goto :goto_4

    .line 167
    :cond_7
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 168
    invoke-static {v4}, Laurabuyfix/SmartSwapEngine;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 169
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lt v5, v2, :cond_a

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x3

    if-lt v5, v6, :cond_8

    invoke-virtual {v4, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_9

    :cond_8
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lt v5, v6, :cond_a

    invoke-virtual {p3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 170
    :cond_9
    return v1

    .line 172
    :cond_a
    goto :goto_3

    .line 164
    :cond_b
    :goto_4
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 174
    :cond_c
    return v0

    .line 148
    :cond_d
    :goto_5
    return v1
.end method

.method private static declared-synchronized initFields(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4

    const-class v0, Laurabuyfix/SmartSwapEngine;

    monitor-enter v0

    .line 40
    :try_start_0
    sget-boolean v1, Laurabuyfix/SmartSwapEngine;->sFieldsInit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 42
    :cond_0
    const/4 v1, 0x1

    if-eqz p0, :cond_1

    .line 43
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 44
    const-string v3, "a"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/SmartSwapEngine;->fAa4Title:Ljava/lang/reflect/Field;

    sget-object v3, Laurabuyfix/SmartSwapEngine;->fAa4Title:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 45
    const-string v3, "b"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/SmartSwapEngine;->fAa4Artist:Ljava/lang/reflect/Field;

    sget-object v3, Laurabuyfix/SmartSwapEngine;->fAa4Artist:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 46
    const-string v3, "c"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/SmartSwapEngine;->fAa4Album:Ljava/lang/reflect/Field;

    sget-object v3, Laurabuyfix/SmartSwapEngine;->fAa4Album:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 47
    const-string v3, "h"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/SmartSwapEngine;->fAa4Dur:Ljava/lang/reflect/Field;

    sget-object v2, Laurabuyfix/SmartSwapEngine;->fAa4Dur:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    goto :goto_0

    .line 65
    :catchall_0
    move-exception p0

    goto :goto_2

    .line 49
    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    .line 50
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 51
    const-string v3, "b"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/SmartSwapEngine;->fNkTitle:Ljava/lang/reflect/Field;

    sget-object v3, Laurabuyfix/SmartSwapEngine;->fNkTitle:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 52
    const-string v3, "c"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/SmartSwapEngine;->fNkArtist:Ljava/lang/reflect/Field;

    sget-object v3, Laurabuyfix/SmartSwapEngine;->fNkArtist:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 53
    const-string v3, "d"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/SmartSwapEngine;->fNkAlbum:Ljava/lang/reflect/Field;

    sget-object v3, Laurabuyfix/SmartSwapEngine;->fNkAlbum:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 54
    const-string v3, "g"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/SmartSwapEngine;->fNkDur:Ljava/lang/reflect/Field;

    sget-object v3, Laurabuyfix/SmartSwapEngine;->fNkDur:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 55
    const-string v3, "h"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/SmartSwapEngine;->fNkUrl:Ljava/lang/reflect/Field;

    sget-object v3, Laurabuyfix/SmartSwapEngine;->fNkUrl:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 57
    :try_start_2
    const-string v3, "s"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/SmartSwapEngine;->fNkArtists:Ljava/lang/reflect/Field;

    sget-object v2, Laurabuyfix/SmartSwapEngine;->fNkArtists:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 60
    goto :goto_1

    .line 58
    :catchall_1
    move-exception v2

    .line 59
    const/4 v2, 0x0

    :try_start_3
    sput-object v2, Laurabuyfix/SmartSwapEngine;->fNkArtists:Ljava/lang/reflect/Field;

    .line 62
    :cond_2
    :goto_1
    sget-object v2, Laurabuyfix/SmartSwapEngine;->fAa4Title:Ljava/lang/reflect/Field;

    if-nez v2, :cond_3

    if-nez p0, :cond_5

    .line 63
    :cond_3
    sget-object p0, Laurabuyfix/SmartSwapEngine;->fNkTitle:Ljava/lang/reflect/Field;

    if-nez p0, :cond_4

    if-nez p1, :cond_5

    :cond_4
    sput-boolean v1, Laurabuyfix/SmartSwapEngine;->sFieldsInit:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 67
    :cond_5
    goto :goto_3

    .line 66
    :goto_2
    :try_start_4
    const-string p1, "SMART"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SmartSwapEngine field init warn: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 68
    :goto_3
    monitor-exit v0

    return-void

    .line 39
    :catchall_2
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static isCover(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    if-nez p0, :cond_0

    move-object p0, v1

    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez p1, :cond_1

    move-object p1, v1

    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 142
    sget-object p1, Laurabuyfix/SmartSwapEngine;->P_COVER:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    return p0
.end method

.method private static isDj(Ljava/lang/String;)Z
    .locals 1

    .line 137
    if-eqz p0, :cond_0

    sget-object v0, Laurabuyfix/SmartSwapEngine;->P_DJ:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isInst(Ljava/lang/String;)Z
    .locals 1

    .line 133
    if-eqz p0, :cond_0

    sget-object v0, Laurabuyfix/SmartSwapEngine;->P_INST:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isLive(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 120
    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    .line 121
    :cond_0
    if-nez p1, :cond_1

    move-object p1, v0

    .line 122
    :cond_1
    sget-object v0, Laurabuyfix/SmartSwapEngine;->P_LIVE_EN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    return v1

    .line 123
    :cond_2
    const-string v0, "\u73b0\u573a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "\u6f14\u5531\u4f1a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "\u5de1\u6f14"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "\u97f3\u4e50\u8282\u73b0\u573a"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_1

    .line 125
    :cond_3
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_7

    const-string p0, "\u73b0\u573a\u4e13\u8f91"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_0

    .line 126
    :cond_4
    sget-object p0, Laurabuyfix/SmartSwapEngine;->P_LIVE_EN:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_6

    const-string p0, "concert"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_5

    const-string p0, "live"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v0, " at "

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string p1, " in "

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 127
    :cond_5
    return v1

    .line 129
    :cond_6
    const/4 p0, 0x0

    return p0

    .line 125
    :cond_7
    :goto_0
    return v1

    .line 123
    :cond_8
    :goto_1
    return v1
.end method

.method private static longOf(Ljava/lang/Object;)J
    .locals 2

    .line 75
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0

    .line 76
    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static norm(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 80
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 81
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 82
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 83
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 84
    const v3, 0xff01

    if-lt v2, v3, :cond_1

    const v3, 0xff5e

    if-gt v2, v3, :cond_1

    const v3, 0xfee0

    sub-int/2addr v2, v3

    int-to-char v2, v2

    .line 85
    :cond_1
    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 86
    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 82
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 89
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 80
    :cond_4
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static readHa5Host(Ljava/lang/Object;[Ljava/lang/reflect/Field;)Ljava/lang/String;
    .locals 2

    .line 337
    const/4 v0, 0x1

    :try_start_0
    aget-object v1, p1, v0

    if-eqz v1, :cond_0

    aget-object p1, p1, v0

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/SmartSwapEngine;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 339
    :cond_0
    goto :goto_0

    .line 338
    :catchall_0
    move-exception p0

    .line 340
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method private static readHa5Score(Ljava/lang/Object;[Ljava/lang/reflect/Field;)I
    .locals 2

    .line 319
    const/4 v0, 0x0

    :try_start_0
    aget-object v1, p1, v0

    if-eqz v1, :cond_0

    aget-object p1, p1, v0

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 321
    :cond_0
    goto :goto_0

    .line 320
    :catchall_0
    move-exception p0

    .line 322
    :goto_0
    return v0
.end method

.method private static readHa5Url(Ljava/lang/Object;[Ljava/lang/reflect/Field;)Ljava/lang/String;
    .locals 3

    .line 327
    const/4 v0, 0x2

    :try_start_0
    aget-object v1, p1, v0

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    aget-object p1, p1, v0

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v2

    .line 328
    :goto_0
    invoke-static {v2, p0}, Laurabuyfix/SmartSwapEngine;->initFields(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 329
    if-eqz p0, :cond_1

    sget-object p1, Laurabuyfix/SmartSwapEngine;->fNkUrl:Ljava/lang/reflect/Field;

    if-eqz p1, :cond_1

    sget-object p1, Laurabuyfix/SmartSwapEngine;->fNkUrl:Ljava/lang/reflect/Field;

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/SmartSwapEngine;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 331
    :cond_1
    goto :goto_1

    .line 330
    :catchall_0
    move-exception p0

    .line 332
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method public static scoreOne(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)I
    .locals 24

    .line 178
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const-string v2, "SMART"

    const/4 v3, -0x1

    if-eqz v0, :cond_30

    if-nez v1, :cond_0

    goto/16 :goto_13

    .line 180
    :cond_0
    :try_start_0
    invoke-static {v0, v1}, Laurabuyfix/SmartSwapEngine;->initFields(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 181
    sget-object v4, Laurabuyfix/SmartSwapEngine;->fNkTitle:Ljava/lang/reflect/Field;

    if-nez v4, :cond_1

    return v3

    .line 183
    :cond_1
    sget-object v4, Laurabuyfix/SmartSwapEngine;->fAa4Title:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-string v5, ""

    if-eqz v4, :cond_2

    :try_start_1
    sget-object v4, Laurabuyfix/SmartSwapEngine;->fAa4Title:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Laurabuyfix/SmartSwapEngine;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_2
    move-object v4, v5

    .line 184
    :goto_0
    sget-object v6, Laurabuyfix/SmartSwapEngine;->fAa4Artist:Ljava/lang/reflect/Field;

    if-eqz v6, :cond_3

    sget-object v6, Laurabuyfix/SmartSwapEngine;->fAa4Artist:Ljava/lang/reflect/Field;

    invoke-virtual {v6, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Laurabuyfix/SmartSwapEngine;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_3
    move-object v6, v5

    .line 185
    :goto_1
    sget-object v7, Laurabuyfix/SmartSwapEngine;->fAa4Album:Ljava/lang/reflect/Field;

    if-eqz v7, :cond_4

    sget-object v7, Laurabuyfix/SmartSwapEngine;->fAa4Album:Ljava/lang/reflect/Field;

    invoke-virtual {v7, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Laurabuyfix/SmartSwapEngine;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    :cond_4
    move-object v7, v5

    .line 186
    :goto_2
    sget-object v8, Laurabuyfix/SmartSwapEngine;->fAa4Dur:Ljava/lang/reflect/Field;

    if-eqz v8, :cond_5

    sget-object v8, Laurabuyfix/SmartSwapEngine;->fAa4Dur:Ljava/lang/reflect/Field;

    invoke-virtual {v8, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/SmartSwapEngine;->longOf(Ljava/lang/Object;)J

    move-result-wide v11

    goto :goto_3

    :cond_5
    const-wide/16 v11, 0x0

    .line 188
    :goto_3
    sget-object v0, Laurabuyfix/SmartSwapEngine;->fNkTitle:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/SmartSwapEngine;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 189
    sget-object v8, Laurabuyfix/SmartSwapEngine;->fNkArtist:Ljava/lang/reflect/Field;

    if-eqz v8, :cond_6

    sget-object v8, Laurabuyfix/SmartSwapEngine;->fNkArtist:Ljava/lang/reflect/Field;

    invoke-virtual {v8, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Laurabuyfix/SmartSwapEngine;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    :cond_6
    move-object v8, v5

    .line 190
    :goto_4
    sget-object v13, Laurabuyfix/SmartSwapEngine;->fNkAlbum:Ljava/lang/reflect/Field;

    if-eqz v13, :cond_7

    sget-object v13, Laurabuyfix/SmartSwapEngine;->fNkAlbum:Ljava/lang/reflect/Field;

    invoke-virtual {v13, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-static {v13}, Laurabuyfix/SmartSwapEngine;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    goto :goto_5

    :cond_7
    move-object v13, v5

    .line 191
    :goto_5
    sget-object v14, Laurabuyfix/SmartSwapEngine;->fNkDur:Ljava/lang/reflect/Field;

    if-eqz v14, :cond_8

    sget-object v14, Laurabuyfix/SmartSwapEngine;->fNkDur:Ljava/lang/reflect/Field;

    invoke-virtual {v14, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v14

    goto :goto_6

    :cond_8
    const-wide/16 v14, 0x0

    .line 192
    :goto_6
    sget-object v16, Laurabuyfix/SmartSwapEngine;->fNkUrl:Ljava/lang/reflect/Field;

    if-eqz v16, :cond_9

    sget-object v3, Laurabuyfix/SmartSwapEngine;->fNkUrl:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/SmartSwapEngine;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_7

    :cond_9
    move-object v3, v5

    .line 194
    :goto_7
    nop

    .line 195
    sget-object v17, Laurabuyfix/SmartSwapEngine;->fNkArtists:Ljava/lang/reflect/Field;

    const/16 v18, 0x0

    if-eqz v17, :cond_a

    .line 196
    sget-object v9, Laurabuyfix/SmartSwapEngine;->fNkArtists:Ljava/lang/reflect/Field;

    invoke-virtual {v9, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 197
    instance-of v9, v1, Ljava/util/List;

    if-eqz v9, :cond_a

    check-cast v1, Ljava/util/List;

    goto :goto_8

    .line 200
    :cond_a
    move-object/from16 v1, v18

    :goto_8
    invoke-static {v4, v7}, Laurabuyfix/SmartSwapEngine;->isLive(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    .line 201
    invoke-static {v0, v13}, Laurabuyfix/SmartSwapEngine;->isLive(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    .line 203
    nop

    .line 206
    if-eq v9, v10, :cond_c

    .line 207
    if-eqz v9, :cond_b

    const-string v1, "origLive_to_nonLive"

    goto :goto_9

    :cond_b
    const-string v1, "origNonLive_to_Live"

    .line 208
    :goto_9
    move-object/from16 v23, v0

    move-object/from16 v19, v2

    move-object/from16 v20, v4

    move-object/from16 v17, v5

    move/from16 p0, v10

    const/4 v3, -0x1

    goto/16 :goto_10

    .line 210
    :cond_c
    move-object/from16 v17, v5

    invoke-static {v4}, Laurabuyfix/SmartSwapEngine;->isInst(Ljava/lang/String;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 211
    move-object/from16 v19, v2

    :try_start_2
    invoke-static {v0}, Laurabuyfix/SmartSwapEngine;->isInst(Ljava/lang/String;)Z

    move-result v2

    .line 212
    if-eq v5, v2, :cond_d

    .line 213
    const-string v1, "inst_mismatch"

    .line 214
    move-object/from16 v23, v0

    move-object/from16 v20, v4

    move/from16 p0, v10

    const/4 v3, -0x1

    goto/16 :goto_10

    .line 216
    :cond_d
    invoke-static {v4}, Laurabuyfix/SmartSwapEngine;->isDj(Ljava/lang/String;)Z

    move-result v2

    .line 217
    invoke-static {v0}, Laurabuyfix/SmartSwapEngine;->isDj(Ljava/lang/String;)Z

    move-result v5

    .line 218
    if-eq v2, v5, :cond_e

    .line 219
    const-string v1, "dj_mismatch"

    .line 220
    move-object/from16 v23, v0

    move-object/from16 v20, v4

    move/from16 p0, v10

    const/4 v3, -0x1

    goto/16 :goto_10

    .line 222
    :cond_e
    invoke-static {v4, v7}, Laurabuyfix/SmartSwapEngine;->isCover(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 223
    invoke-static {v0, v13}, Laurabuyfix/SmartSwapEngine;->isCover(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    .line 224
    if-nez v2, :cond_f

    if-eqz v5, :cond_f

    .line 225
    const-string v1, "candidate_is_cover"

    .line 226
    move-object/from16 v23, v0

    move-object/from16 v20, v4

    move/from16 p0, v10

    const/4 v3, -0x1

    goto/16 :goto_10

    .line 229
    :cond_f
    invoke-static {v4}, Laurabuyfix/SmartSwapEngine;->stripTags(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/SmartSwapEngine;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 230
    invoke-static {v0}, Laurabuyfix/SmartSwapEngine;->stripTags(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/SmartSwapEngine;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 231
    move/from16 p0, v10

    invoke-static {v4}, Laurabuyfix/SmartSwapEngine;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 232
    move-object/from16 v20, v4

    invoke-static {v0}, Laurabuyfix/SmartSwapEngine;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 233
    nop

    .line 235
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v21

    const/16 v22, 0x37

    move-object/from16 v23, v0

    if-lez v21, :cond_10

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_10

    .line 236
    const/16 v2, 0x6e

    move-object/from16 v21, v3

    goto/16 :goto_b

    .line 237
    :cond_10
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v21

    if-lez v21, :cond_11

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_11

    .line 238
    const/16 v2, 0x78

    move-object/from16 v21, v3

    goto/16 :goto_b

    .line 239
    :cond_11
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    move-object/from16 v21, v3

    const/4 v3, 0x2

    if-lt v0, v3, :cond_15

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v0, v3, :cond_15

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 240
    :cond_12
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 241
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 242
    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 243
    const v2, 0x3f19999a    # 0.6f

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_13

    const/16 v2, 0x55

    goto :goto_a

    .line 244
    :cond_13
    const v2, 0x3ee66666    # 0.45f

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_14

    const/16 v2, 0x37

    goto :goto_a

    :cond_14
    const/4 v2, -0x1

    .line 245
    :goto_a
    goto :goto_b

    :cond_15
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v0, v3, :cond_17

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v0, v3, :cond_17

    invoke-virtual {v4, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_16

    invoke-virtual {v10, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 246
    :cond_16
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 247
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 248
    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    const/high16 v2, 0x3f400000    # 0.75f

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_17

    const/16 v2, 0x50

    goto :goto_b

    .line 251
    :cond_17
    const/4 v2, -0x1

    :goto_b
    if-gez v2, :cond_18

    .line 252
    const-string v1, "title_mismatch"

    .line 253
    const/4 v3, -0x1

    goto/16 :goto_10

    .line 255
    :cond_18
    nop

    .line 256
    if-eqz v9, :cond_19

    add-int/lit8 v2, v2, 0x1e

    .line 258
    :cond_19
    const-wide/16 v3, 0x0

    invoke-static {v6, v8, v1, v3, v4}, Laurabuyfix/SmartSwapEngine;->artistMatches(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;J)Z

    move-result v0

    .line 259
    if-eqz v0, :cond_1c

    .line 260
    invoke-static {v6}, Laurabuyfix/SmartSwapEngine;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v8}, Laurabuyfix/SmartSwapEngine;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 261
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_1a

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a

    add-int/lit8 v2, v2, 0x37

    goto :goto_c

    .line 262
    :cond_1a
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1b

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1b

    add-int/lit8 v2, v2, 0x28

    goto :goto_c

    .line 263
    :cond_1b
    add-int/lit8 v2, v2, 0xf

    .line 264
    :goto_c
    goto :goto_d

    .line 265
    :cond_1c
    add-int/lit8 v2, v2, -0x28

    .line 268
    :goto_d
    const-wide/16 v3, 0x0

    cmp-long v1, v11, v3

    if-lez v1, :cond_26

    cmp-long v1, v14, v3

    if-lez v1, :cond_26

    .line 269
    sub-long/2addr v11, v14

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    .line 270
    if-eqz v9, :cond_21

    .line 271
    const-wide/16 v5, 0x1f40

    cmp-long v1, v3, v5

    if-gtz v1, :cond_1d

    add-int/lit8 v3, v2, 0x19

    goto :goto_e

    .line 272
    :cond_1d
    const-wide/16 v5, 0x61a8

    cmp-long v1, v3, v5

    if-gtz v1, :cond_1e

    add-int/lit8 v3, v2, 0xa

    goto :goto_e

    .line 273
    :cond_1e
    const-wide/32 v5, 0xc350

    cmp-long v1, v3, v5

    if-gtz v1, :cond_1f

    add-int/lit8 v3, v2, -0x5

    goto :goto_e

    .line 274
    :cond_1f
    const-wide/32 v5, 0x15f90

    cmp-long v1, v3, v5

    if-gtz v1, :cond_20

    add-int/lit8 v3, v2, -0x19

    goto :goto_e

    .line 275
    :cond_20
    const-string v18, "live_dur_diff_gt_90s"

    const/4 v3, -0x1

    goto :goto_e

    .line 277
    :cond_21
    const-wide/16 v5, 0xbb8

    cmp-long v1, v3, v5

    if-gtz v1, :cond_22

    add-int/lit8 v3, v2, 0x1e

    goto :goto_e

    .line 278
    :cond_22
    const-wide/16 v5, 0x2710

    cmp-long v1, v3, v5

    if-gtz v1, :cond_23

    add-int/lit8 v3, v2, 0xf

    goto :goto_e

    .line 279
    :cond_23
    const-wide/16 v5, 0x4e20

    cmp-long v1, v3, v5

    if-gtz v1, :cond_24

    add-int/lit8 v3, v2, 0x0

    goto :goto_e

    .line 280
    :cond_24
    const-wide/32 v5, 0x9c40

    cmp-long v1, v3, v5

    if-gtz v1, :cond_25

    add-int/lit8 v3, v2, -0x23

    goto :goto_e

    .line 281
    :cond_25
    const-string v18, "dur_diff_gt_40s"

    const/4 v3, -0x1

    goto :goto_e

    .line 285
    :cond_26
    move v3, v2

    :goto_e
    invoke-static {v7}, Laurabuyfix/SmartSwapEngine;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v13}, Laurabuyfix/SmartSwapEngine;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 286
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_29

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_29

    .line 287
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_27

    add-int/lit8 v3, v3, 0xf

    goto :goto_f

    .line 288
    :cond_27
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x3

    if-lt v4, v5, :cond_29

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v5, :cond_29

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_28

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_29

    :cond_28
    add-int/lit8 v3, v3, 0x8

    .line 291
    :cond_29
    :goto_f
    if-eqz v21, :cond_2a

    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2a

    add-int/lit8 v3, v3, 0x5

    .line 294
    :cond_2a
    if-nez v0, :cond_2b

    const/16 v0, 0x55

    if-le v3, v0, :cond_2b

    move-object/from16 v1, v18

    const/16 v3, 0x55

    goto :goto_10

    .line 302
    :cond_2b
    move-object/from16 v1, v18

    :goto_10
    if-nez v9, :cond_2c

    if-nez p0, :cond_2c

    if-eqz v1, :cond_2f

    .line 303
    :cond_2c
    if-nez v9, :cond_2d

    if-eqz p0, :cond_2f

    .line 304
    :cond_2d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LiveScore orig="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " | cand="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v2, v23

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " origLive="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " candLive="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v2, p0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " host="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v2, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " score="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 306
    if-eqz v1, :cond_2e

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " why="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_11

    :cond_2e
    move-object/from16 v5, v17

    :goto_11
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 304
    move-object/from16 v1, v19

    :try_start_3
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 309
    :cond_2f
    return v3

    .line 310
    :catchall_0
    move-exception v0

    goto :goto_12

    :catchall_1
    move-exception v0

    move-object/from16 v1, v19

    goto :goto_12

    :catchall_2
    move-exception v0

    move-object v1, v2

    .line 311
    :goto_12
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "scoreOne err: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    const/16 v0, 0x73

    return v0

    .line 178
    :cond_30
    :goto_13
    const/4 v0, -0x1

    return v0
.end method

.method public static shortlistOrig(Ljava/util/List;)Ljava/util/List;
    .locals 19

    .line 344
    move-object/from16 v1, p0

    const-string v2, "SMART"

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 345
    if-eqz v1, :cond_12

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_10

    .line 347
    :cond_0
    nop

    .line 348
    const/4 v5, 0x0

    :try_start_0
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 349
    const/4 v6, 0x1

    if-eqz v0, :cond_1

    .line 350
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "a"

    invoke-virtual {v7, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 351
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v9, "b"

    invoke-virtual {v8, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 352
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v9, "c"

    invoke-virtual {v0, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    goto :goto_0

    .line 349
    :cond_1
    const/4 v7, 0x0

    move-object v0, v7

    move-object v8, v0

    .line 354
    :goto_0
    const/4 v9, 0x3

    new-array v9, v9, [Ljava/lang/reflect/Field;

    aput-object v7, v9, v5

    aput-object v8, v9, v6

    const/4 v8, 0x2

    aput-object v0, v9, v8

    .line 357
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 358
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 359
    new-instance v11, Ljava/util/HashSet;

    invoke-direct {v11}, Ljava/util/HashSet;-><init>()V

    .line 360
    const/4 v12, 0x0

    :goto_1
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v13

    if-ge v12, v13, :cond_5

    .line 361
    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 362
    if-nez v13, :cond_2

    goto :goto_3

    .line 363
    :cond_2
    invoke-static {v13, v9}, Laurabuyfix/SmartSwapEngine;->readHa5Url(Ljava/lang/Object;[Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object v14

    .line 364
    invoke-static {v13, v9}, Laurabuyfix/SmartSwapEngine;->readHa5Host(Ljava/lang/Object;[Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object v15

    .line 365
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v16

    if-lez v16, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v15, "|"

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    goto :goto_2

    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v14, "|idx"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    :goto_2
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 366
    invoke-virtual {v11, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_4

    goto :goto_3

    .line 367
    :cond_4
    invoke-virtual {v11, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 368
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 369
    invoke-static {v13, v9}, Laurabuyfix/SmartSwapEngine;->readHa5Score(Ljava/lang/Object;[Ljava/lang/reflect/Field;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 360
    :goto_3
    add-int/lit8 v12, v12, 0x1

    const/4 v5, 0x0

    goto :goto_1

    .line 373
    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    .line 374
    const/4 v11, 0x1

    :goto_4
    if-ge v11, v5, :cond_7

    .line 375
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    .line 376
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    .line 377
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v14

    .line 378
    add-int/lit8 v15, v11, -0x1

    .line 379
    :goto_5
    if-ltz v15, :cond_6

    invoke-virtual {v10, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Integer;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ge v6, v14, :cond_6

    .line 380
    add-int/lit8 v6, v15, 0x1

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v6, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 381
    invoke-virtual {v10, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v10, v6, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 382
    add-int/lit8 v15, v15, -0x1

    const/4 v6, 0x1

    goto :goto_5

    .line 384
    :cond_6
    add-int/lit8 v15, v15, 0x1

    invoke-virtual {v0, v15, v12}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 385
    invoke-virtual {v10, v15, v13}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 374
    add-int/lit8 v11, v11, 0x1

    const/4 v6, 0x1

    goto :goto_4

    .line 389
    :cond_7
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 390
    new-array v6, v5, [Z

    .line 391
    nop

    .line 392
    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_6
    if-ge v10, v8, :cond_c

    const/4 v12, 0x6

    if-ge v11, v12, :cond_c

    .line 393
    const/4 v13, 0x0

    :goto_7
    if-ge v13, v5, :cond_b

    if-ge v11, v12, :cond_b

    .line 394
    aget-boolean v12, v6, v13

    if-eqz v12, :cond_8

    goto :goto_9

    .line 395
    :cond_8
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    .line 396
    invoke-static {v12, v9}, Laurabuyfix/SmartSwapEngine;->readHa5Host(Ljava/lang/Object;[Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object v14

    .line 397
    invoke-virtual {v4, v14}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_9

    invoke-virtual {v4, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    goto :goto_8

    :cond_9
    const/4 v15, 0x0

    .line 398
    :goto_8
    if-nez v10, :cond_a

    if-lt v15, v8, :cond_a

    .line 393
    :goto_9
    const/16 v18, 0x1

    goto :goto_a

    .line 399
    :cond_a
    const/16 v18, 0x1

    aput-boolean v18, v6, v13

    .line 400
    add-int/lit8 v15, v15, 0x1

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v4, v14, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 401
    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 402
    add-int/lit8 v11, v11, 0x1

    .line 393
    :goto_a
    add-int/lit8 v13, v13, 0x1

    const/4 v12, 0x6

    goto :goto_7

    :cond_b
    const/16 v18, 0x1

    .line 392
    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    .line 406
    :cond_c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 407
    const/4 v5, 0x0

    :goto_b
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v5, v0, :cond_f

    .line 408
    if-lez v5, :cond_d

    const-string v0, ","

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 409
    :cond_d
    nop

    .line 410
    if-eqz v7, :cond_e

    :try_start_1
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_c

    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    goto :goto_c

    :cond_e
    const/4 v0, 0x0

    .line 411
    :goto_c
    :try_start_2
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v9}, Laurabuyfix/SmartSwapEngine;->readHa5Host(Ljava/lang/Object;[Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 407
    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    .line 413
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SmartSwap shortlist size="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " ["

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "]"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 418
    goto :goto_f

    .line 414
    :catchall_1
    move-exception v0

    .line 415
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "shortlist err: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x6

    if-ge v0, v2, :cond_10

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v4

    goto :goto_d

    :cond_10
    const/4 v4, 0x6

    .line 417
    :goto_d
    const/4 v5, 0x0

    :goto_e
    if-ge v5, v4, :cond_11

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_e

    .line 419
    :cond_11
    :goto_f
    return-object v3

    .line 345
    :cond_12
    :goto_10
    return-object v3
.end method

.method private static strOf(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 71
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static stripTags(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 93
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 94
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 96
    nop

    .line 97
    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 98
    :goto_0
    if-eqz v3, :cond_5

    add-int/lit8 v3, v4, 0x1

    const/4 v5, 0x6

    if-ge v4, v5, :cond_5

    .line 99
    nop

    .line 100
    const-string v4, "[\\s\\-\u2014_]+$"

    invoke-virtual {p0, v4, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 101
    const-string v6, "(?:\\(|\uff08|\\[|\u3010|\\{)([^\\)\\]\u3011\uff09\\}]*)[\\)\\]\u3011\uff09\\}]\\s*$"

    invoke-static {v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 102
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 103
    invoke-virtual {v6, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_1

    move-object v7, v0

    goto :goto_1

    :cond_1
    invoke-virtual {v6, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    .line 104
    :goto_1
    sget-object v8, Laurabuyfix/SmartSwapEngine;->P_TAG_BRACKET:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-nez v8, :cond_2

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-gt v7, v5, :cond_3

    .line 105
    :cond_2
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->start()I

    move-result p0

    invoke-virtual {v4, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 106
    const/4 v4, 0x1

    goto :goto_2

    .line 110
    :cond_3
    const/4 v4, 0x0

    :goto_2
    const-string v5, "(?i)[\\s\\-\u2014_:\uff1a]*((live|\u73b0\u573a|\u6f14\u5531\u4f1a|\u7eaf\u97f3\u4e50|\u4f34\u594f|dj|remix|cover)(\u7248)?)\\s*$"

    invoke-virtual {p0, v5, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 111
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lt v6, v2, :cond_4

    .line 112
    nop

    .line 113
    move-object p0, v5

    const/4 v4, 0x1

    .line 115
    :cond_4
    move v9, v4

    move v4, v3

    move v3, v9

    goto :goto_0

    .line 116
    :cond_5
    return-object p0
.end method

.method public static shortlist(Ljava/util/List;)Ljava/util/List;
    .locals 1
    invoke-static {p0}, Laurabuyfix/StreamTrialOpt;->shortlist(Ljava/util/List;)Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/util/List;
    return-object v0
.end method

