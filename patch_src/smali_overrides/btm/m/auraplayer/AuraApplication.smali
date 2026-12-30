.class public final Lbtm/m/auraplayer/AuraApplication;
.super Landroid/app/Application;
.source "r8-map-id-0f75c16ffae9f7d4a9c42e2c89c42ab41df020adb6fd62f14396668bb093b1d0"

# interfaces
.implements Llg6;


# static fields
.field public static final synthetic W:I


# instance fields
.field public A:Lzu2;

.field public B:Ljn4;

.field public C:Ld7;

.field public D:Lui3;

.field public E:Ljw3;

.field public F:Lho3;

.field public G:Lho3;

.field public H:Lpo3;

.field public I:Lhq4;

.field public J:Lsq5;

.field public K:Lvb3;

.field public volatile L:Ljava/lang/String;

.field public volatile M:Ljava/lang/String;

.field public volatile N:Ljava/lang/String;

.field public volatile O:Ljava/lang/String;

.field public volatile P:Ljava/lang/String;

.field public volatile Q:Lbi4;

.field public volatile R:Lbi4;

.field public volatile S:Ljava/lang/String;

.field public volatile T:Ljava/lang/String;

.field public volatile U:Lm20;

.field public final V:Ll81;

.field public final i:Lov6;

.field public j:Lli0;

.field public k:Lku5;

.field public l:Lvc0;

.field public m:Lhu5;

.field public n:Ldx1;

.field public o:Luz;

.field public p:Lrv;

.field public q:Laz;

.field public r:Lxd1;

.field public s:Lrv;

.field public t:Lrd1;

.field public u:Lli0;

.field public v:Le24;

.field public w:Lev1;

.field public x:Lt62;

.field public y:Lxd1;

.field public z:Lo14;


# direct methods
.method public constructor <init>()V
    .locals 8

    .line 1
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lpt;

    .line 5
    .line 6
    const/4 v1, 0x2

    .line 7
    invoke-direct {v0, v1}, Lpt;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object p0, v0, Lpt;->j:Lbtm/m/auraplayer/AuraApplication;

    .line 11
    .line 12
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 13
    .line 14
    .line 15
    new-instance v1, Lov6;

    .line 16
    .line 17
    invoke-direct {v1, v0}, Lov6;-><init>(Llc2;)V

    .line 18
    .line 19
    .line 20
    iput-object v1, p0, Lbtm/m/auraplayer/AuraApplication;->i:Lov6;

    .line 21
    .line 22
    const-string v0, ""

    .line 23
    .line 24
    iput-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->L:Ljava/lang/String;

    .line 25
    .line 26
    iput-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->M:Ljava/lang/String;

    .line 27
    .line 28
    iput-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->N:Ljava/lang/String;

    .line 29
    .line 30
    iput-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->O:Ljava/lang/String;

    .line 31
    .line 32
    iput-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->P:Ljava/lang/String;

    .line 33
    .line 34
    new-instance v1, Lbi4;

    .line 35
    .line 36
    const/4 v5, 0x0

    .line 37
    const/4 v2, 0x7

    .line 38
    const-wide/16 v3, 0x0

    .line 39
    .line 40
    const/4 v6, 0x0

    .line 41
    invoke-direct/range {v1 .. v6}, Lbi4;-><init>(IJLjava/lang/String;Ljava/util/ArrayList;)V

    .line 42
    .line 43
    .line 44
    iput-object v1, p0, Lbtm/m/auraplayer/AuraApplication;->Q:Lbi4;

    .line 45
    .line 46
    new-instance v2, Lbi4;

    .line 47
    .line 48
    const/4 v3, 0x7

    .line 49
    const-wide/16 v4, 0x0

    .line 50
    .line 51
    const/4 v7, 0x0

    .line 52
    invoke-direct/range {v2 .. v7}, Lbi4;-><init>(IJLjava/lang/String;Ljava/util/ArrayList;)V

    .line 53
    .line 54
    .line 55
    iput-object v2, p0, Lbtm/m/auraplayer/AuraApplication;->R:Lbi4;

    .line 56
    .line 57
    iput-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->S:Ljava/lang/String;

    .line 58
    .line 59
    iput-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->T:Ljava/lang/String;

    .line 60
    .line 61
    invoke-static {}, Lul2;->i()Lut6;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    sget-object v1, Lzo1;->a:Lvj1;

    .line 66
    .line 67
    sget-object v1, Lw24;->a:Lnl2;

    .line 68
    .line 69
    iget-object v1, v1, Lnl2;->n:Lnl2;

    .line 70
    .line 71
    invoke-static {v0, v1}, Lbr;->Z(Lm91;Lo91;)Lo91;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-static {v0}, Le61;->e(Lo91;)Ll81;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    iput-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->V:Ll81;

    .line 80
    .line 81
    return-void
.end method


# virtual methods
.method public final A(Lbi4;)V
    .locals 6

    .line 1
    iput-object p1, p0, Lbtm/m/auraplayer/AuraApplication;->R:Lbi4;

    .line 2
    .line 3
    invoke-virtual {p1}, Lbi4;->b()Lhr6;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-object v0, v0, Lhr6;->d:Ljava/lang/String;

    .line 10
    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    :cond_0
    iget-object v0, p1, Lbi4;->c:Ljava/lang/String;

    .line 14
    .line 15
    :cond_1
    iput-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->S:Ljava/lang/String;

    .line 16
    .line 17
    invoke-static {p1}, Lmm2;->B(Lbi4;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    const-string v1, "cookie"

    .line 26
    .line 27
    invoke-virtual {p0}, Lbtm/m/auraplayer/AuraApplication;->w()Lpo3;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    if-nez v0, :cond_2

    .line 32
    .line 33
    iget-object p0, p0, Lpo3;->a:Landroid/content/SharedPreferences;

    .line 34
    .line 35
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-interface {p0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 44
    .line 45
    .line 46
    move-object/from16 v2, p0

    const-string v3, "netease"

    invoke-static/range {v2 .. v3}, Laurabuyfix/LoginVault;->captureNow(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    .line 47
    :cond_2
    invoke-virtual {p0, v1, p1}, Lpo3;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    move-object/from16 v2, p0

    const-string v3, "netease"

    invoke-static/range {v2 .. v3}, Laurabuyfix/LoginVault;->captureNow(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final B(Lbi4;)V
    .locals 6

    .line 1
    iput-object p1, p0, Lbtm/m/auraplayer/AuraApplication;->Q:Lbi4;

    .line 2
    .line 3
    invoke-virtual {p1}, Lbi4;->b()Lhr6;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-object v0, v0, Lhr6;->d:Ljava/lang/String;

    .line 10
    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    :cond_0
    iget-object v0, p1, Lbi4;->c:Ljava/lang/String;

    .line 14
    .line 15
    :cond_1
    iput-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->P:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {p1}, Lbi4;->b()Lhr6;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    if-eqz v0, :cond_2

    .line 22
    .line 23
    iget-wide v0, v0, Lhr6;->a:J

    .line 24
    .line 25
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    if-nez v0, :cond_3

    .line 30
    .line 31
    :cond_2
    new-instance v0, Ltq5;

    .line 32
    .line 33
    iget-object v1, p0, Lbtm/m/auraplayer/AuraApplication;->P:Ljava/lang/String;

    .line 34
    .line 35
    invoke-direct {v0, v1}, Ltq5;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Ltq5;->c()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    :cond_3
    iput-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->O:Ljava/lang/String;

    .line 43
    .line 44
    invoke-virtual {p0}, Lbtm/m/auraplayer/AuraApplication;->w()Lpo3;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    invoke-static {p1}, Lmm2;->B(Lbi4;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 53
    .line 54
    .line 55
    const-string v1, "qqCookie"

    .line 56
    .line 57
    invoke-virtual {v0, v1, p1}, Lpo3;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    const-string p1, "aura.cloud"

    .line 61
    .line 62
    const/4 v0, 0x0

    .line 63
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    const-string v0, "qqUin"

    .line 72
    .line 73
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->O:Ljava/lang/String;

    .line 74
    .line 75
    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 80
    .line 81
    .line 82
    move-object/from16 v2, p0

    const-string v3, "qq"

    invoke-static/range {v2 .. v3}, Laurabuyfix/LoginVault;->captureNow(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final C()Ljava/lang/String;
    .locals 7

    .line 1
    iget-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->Q:Lbi4;

    .line 2
    .line 3
    invoke-virtual {v0}, Lbi4;->b()Lhr6;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "q"

    .line 8
    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    iget-wide v2, v0, Lhr6;->a:J

    .line 12
    .line 13
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const-wide/16 v4, 0x0

    .line 18
    .line 19
    cmp-long v2, v2, v4

    .line 20
    .line 21
    if-lez v2, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 v0, 0x0

    .line 25
    :goto_0
    if-eqz v0, :cond_1

    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    .line 28
    .line 29
    .line 30
    move-result-wide v2

    .line 31
    invoke-static {v1, v2, v3}, Lj81;->k(Ljava/lang/String;J)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    :cond_1
    iget-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->O:Ljava/lang/String;

    .line 37
    .line 38
    invoke-static {v0}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 47
    .line 48
    .line 49
    move-result v2

    .line 50
    if-lez v2, :cond_2

    .line 51
    .line 52
    const-string v2, "0"

    .line 53
    .line 54
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v2

    .line 58
    if-nez v2, :cond_2

    .line 59
    .line 60
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    return-object p0

    .line 65
    :cond_2
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->P:Ljava/lang/String;

    .line 66
    .line 67
    invoke-static {p0}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    if-lez v0, :cond_5

    .line 80
    .line 81
    const-string v0, "SHA-256"

    .line 82
    .line 83
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    sget-object v1, Loo0;->a:Ljava/nio/charset/Charset;

    .line 88
    .line 89
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 101
    .line 102
    .line 103
    const-string v0, ""

    .line 104
    .line 105
    invoke-static {v0}, Ltj4;->u(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    move-result-object v1

    .line 109
    array-length v2, p0

    .line 110
    const/4 v3, 0x0

    .line 111
    move v4, v3

    .line 112
    :goto_1
    if-ge v3, v2, :cond_4

    .line 113
    .line 114
    aget-byte v5, p0, v3

    .line 115
    .line 116
    const/4 v6, 0x1

    .line 117
    add-int/2addr v4, v6

    .line 118
    if-le v4, v6, :cond_3

    .line 119
    .line 120
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 121
    .line 122
    .line 123
    :cond_3
    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 124
    .line 125
    .line 126
    move-result-object v5

    .line 127
    filled-new-array {v5}, [Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object v5

    .line 131
    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object v5

    .line 135
    const-string v6, "%02x"

    .line 136
    .line 137
    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v5

    .line 141
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 142
    .line 143
    .line 144
    add-int/lit8 v3, v3, 0x1

    .line 145
    .line 146
    goto :goto_1

    .line 147
    :cond_4
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object p0

    .line 154
    const/16 v0, 0xc

    .line 155
    .line 156
    invoke-static {v0, p0}, Lyr6;->j1(ILjava/lang/String;)Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    const-string v0, "c"

    .line 161
    .line 162
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object p0

    .line 166
    return-object p0

    .line 167
    :cond_5
    const-string p0, "guest"

    .line 168
    .line 169
    return-object p0
.end method

.method public final D(Lmq0;Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->R:Lbi4;

    .line 8
    .line 9
    invoke-static {v0, p1, p2}, Lmm2;->d0(Lbi4;Lmq0;Ljava/lang/String;)Lbi4;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {p0, p1}, Lbtm/m/auraplayer/AuraApplication;->A(Lbi4;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final E(Ljava/lang/String;)V
    .locals 5

    .line 1
    invoke-static {p1, p1}, Lt32;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iput-object p1, p0, Lbtm/m/auraplayer/AuraApplication;->L:Ljava/lang/String;

    .line 6
    .line 7
    const-string p1, "aura.cloud"

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    const-string v0, "kugouCookie"

    .line 19
    .line 20
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->L:Ljava/lang/String;

    .line 21
    .line 22
    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 27
    .line 28
    .line 29
    move-object/from16 v1, p0

    const-string v2, "kugou"

    invoke-static/range {v1 .. v2}, Laurabuyfix/LoginVault;->captureNow(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final F(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1
    invoke-static {p1}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/4 v1, 0x0

    .line 14
    if-lez v0, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    move-object p1, v1

    .line 18
    :goto_0
    if-eqz p1, :cond_1

    .line 19
    .line 20
    invoke-static {p1}, Lxl2;->b0(Ljava/lang/String;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    :cond_1
    if-nez v1, :cond_2

    .line 25
    .line 26
    const-string v1, ""

    .line 27
    .line 28
    :cond_2
    iput-object v1, p0, Lbtm/m/auraplayer/AuraApplication;->N:Ljava/lang/String;

    .line 29
    .line 30
    iget-object p1, p0, Lbtm/m/auraplayer/AuraApplication;->Q:Lbi4;

    .line 31
    .line 32
    invoke-static {p3}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 33
    .line 34
    .line 35
    move-result-object p3

    .line 36
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p3

    .line 40
    const-wide/16 v0, 0x0

    .line 41
    .line 42
    invoke-static {p1, v0, v1, p3}, Lbi4;->a(Lbi4;JLjava/lang/String;)Lbi4;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    invoke-virtual {p0, p1}, Lbtm/m/auraplayer/AuraApplication;->B(Lbi4;)V

    .line 47
    .line 48
    .line 49
    sget-object p1, Ltq5;->b:Ljava/util/Set;

    .line 50
    .line 51
    invoke-static {p2}, Llj2;->H(Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 56
    .line 57
    .line 58
    move-result p2

    .line 59
    if-nez p2, :cond_3

    .line 60
    .line 61
    new-instance p1, Ltq5;

    .line 62
    .line 63
    iget-object p2, p0, Lbtm/m/auraplayer/AuraApplication;->P:Ljava/lang/String;

    .line 64
    .line 65
    invoke-direct {p1, p2}, Ltq5;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {p1}, Ltq5;->c()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    :cond_3
    iput-object p1, p0, Lbtm/m/auraplayer/AuraApplication;->O:Ljava/lang/String;

    .line 73
    .line 74
    const-string p1, "aura.cloud"

    .line 75
    .line 76
    const/4 p2, 0x0

    .line 77
    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    const-string p2, "qqEndpoint"

    .line 86
    .line 87
    iget-object p3, p0, Lbtm/m/auraplayer/AuraApplication;->N:Ljava/lang/String;

    .line 88
    .line 89
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    const-string p2, "qqUin"

    .line 94
    .line 95
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->O:Ljava/lang/String;

    .line 96
    .line 97
    invoke-interface {p1, p2, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 102
    .line 103
    .line 104
    return-void
.end method

.method public final G()V
    .locals 2

    .line 1
    iget-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->N:Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0}, Lbtm/m/auraplayer/AuraApplication;->c()V

    .line 10
    .line 11
    .line 12
    :cond_0
    const-string v0, ""

    .line 13
    .line 14
    iput-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->N:Ljava/lang/String;

    .line 15
    .line 16
    const-string v0, "aura.cloud"

    .line 17
    .line 18
    const/4 v1, 0x0

    .line 19
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    const-string v0, "qqEndpoint"

    .line 28
    .line 29
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public final a(Landroid/content/Context;)Lms5;
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    invoke-virtual {v2}, Ljava/lang/Runtime;->maxMemory()J

    .line 13
    .line 14
    .line 15
    move-result-wide v2

    .line 16
    const-wide/16 v4, 0x4

    .line 17
    .line 18
    div-long v6, v2, v4

    .line 19
    .line 20
    const-wide/32 v8, 0x2000000

    .line 21
    .line 22
    .line 23
    const-wide/32 v10, 0x6000000

    .line 24
    .line 25
    .line 26
    invoke-static/range {v6 .. v11}, Lul2;->K(JJJ)J

    .line 27
    .line 28
    .line 29
    move-result-wide v2

    .line 30
    new-instance v4, Lrv;

    .line 31
    .line 32
    invoke-direct {v4, v1}, Lrv;-><init>(Landroid/content/Context;)V

    .line 33
    .line 34
    .line 35
    new-instance v5, Ljava/util/ArrayList;

    .line 36
    .line 37
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 38
    .line 39
    .line 40
    new-instance v6, Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 43
    .line 44
    .line 45
    new-instance v7, Ljava/util/ArrayList;

    .line 46
    .line 47
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 48
    .line 49
    .line 50
    new-instance v8, Ljava/util/ArrayList;

    .line 51
    .line 52
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 53
    .line 54
    .line 55
    new-instance v9, Ljava/util/ArrayList;

    .line 56
    .line 57
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 58
    .line 59
    .line 60
    new-instance v10, Lsw0;

    .line 61
    .line 62
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    new-instance v10, Lf4;

    .line 69
    .line 70
    const/16 v11, 0x12

    .line 71
    .line 72
    invoke-direct {v10, v11}, Lf4;-><init>(I)V

    .line 73
    .line 74
    .line 75
    new-instance v11, Lys4;

    .line 76
    .line 77
    new-instance v12, Lit1;

    .line 78
    .line 79
    const/16 v13, 0x1c

    .line 80
    .line 81
    invoke-direct {v12, v13}, Lit1;-><init>(I)V

    .line 82
    .line 83
    .line 84
    iput-object v10, v12, Lit1;->j:Ljava/lang/Object;

    .line 85
    .line 86
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 87
    .line 88
    .line 89
    invoke-direct {v11, v12}, Lys4;-><init>(Llc2;)V

    .line 90
    .line 91
    .line 92
    const-class v10, Lnc7;

    .line 93
    .line 94
    invoke-static {v10}, Ltv5;->a(Ljava/lang/Class;)Lkp0;

    .line 95
    .line 96
    .line 97
    move-result-object v12

    .line 98
    new-instance v13, Lxv0;

    .line 99
    .line 100
    const/4 v14, 0x3

    .line 101
    invoke-direct {v13, v14}, Lxv0;-><init>(I)V

    .line 102
    .line 103
    .line 104
    iput-object v11, v13, Lxv0;->j:Ljava/lang/Object;

    .line 105
    .line 106
    iput-object v12, v13, Lxv0;->k:Ljava/lang/Object;

    .line 107
    .line 108
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    new-instance v11, Lts3;

    .line 115
    .line 116
    const/4 v12, 0x1

    .line 117
    invoke-direct {v11, v12}, Lts3;-><init>(I)V

    .line 118
    .line 119
    .line 120
    iput-object v1, v11, Lts3;->b:Ljava/lang/Object;

    .line 121
    .line 122
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 123
    .line 124
    .line 125
    invoke-static {v10}, Ltv5;->a(Ljava/lang/Class;)Lkp0;

    .line 126
    .line 127
    .line 128
    move-result-object v1

    .line 129
    new-instance v10, Lxv0;

    .line 130
    .line 131
    invoke-direct {v10, v14}, Lxv0;-><init>(I)V

    .line 132
    .line 133
    .line 134
    iput-object v11, v10, Lxv0;->j:Ljava/lang/Object;

    .line 135
    .line 136
    iput-object v1, v10, Lxv0;->k:Ljava/lang/Object;

    .line 137
    .line 138
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 142
    .line 143
    .line 144
    new-instance v1, Lts3;

    .line 145
    .line 146
    new-instance v10, Lpt;

    .line 147
    .line 148
    invoke-direct {v10, v14}, Lpt;-><init>(I)V

    .line 149
    .line 150
    .line 151
    iput-object v0, v10, Lpt;->j:Lbtm/m/auraplayer/AuraApplication;

    .line 152
    .line 153
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 154
    .line 155
    .line 156
    const/4 v11, 0x0

    .line 157
    invoke-direct {v1, v11}, Lts3;-><init>(I)V

    .line 158
    .line 159
    .line 160
    iput-object v10, v1, Lts3;->b:Ljava/lang/Object;

    .line 161
    .line 162
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 163
    .line 164
    .line 165
    const-class v10, Lus3;

    .line 166
    .line 167
    invoke-static {v10}, Ltv5;->a(Ljava/lang/Class;)Lkp0;

    .line 168
    .line 169
    .line 170
    move-result-object v10

    .line 171
    new-instance v12, Lxv0;

    .line 172
    .line 173
    invoke-direct {v12, v14}, Lxv0;-><init>(I)V

    .line 174
    .line 175
    .line 176
    iput-object v1, v12, Lxv0;->j:Ljava/lang/Object;

    .line 177
    .line 178
    iput-object v10, v12, Lxv0;->k:Ljava/lang/Object;

    .line 179
    .line 180
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 181
    .line 182
    .line 183
    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 184
    .line 185
    .line 186
    new-instance v15, Lc21;

    .line 187
    .line 188
    invoke-static {v5}, Lbb4;->G(Ljava/util/List;)Ljava/util/List;

    .line 189
    .line 190
    .line 191
    move-result-object v16

    .line 192
    invoke-static {v6}, Lbb4;->G(Ljava/util/List;)Ljava/util/List;

    .line 193
    .line 194
    .line 195
    move-result-object v17

    .line 196
    invoke-static {v7}, Lbb4;->G(Ljava/util/List;)Ljava/util/List;

    .line 197
    .line 198
    .line 199
    move-result-object v18

    .line 200
    invoke-static {v8}, Lbb4;->G(Ljava/util/List;)Ljava/util/List;

    .line 201
    .line 202
    .line 203
    move-result-object v19

    .line 204
    invoke-static {v9}, Lbb4;->G(Ljava/util/List;)Ljava/util/List;

    .line 205
    .line 206
    .line 207
    move-result-object v20

    .line 208
    invoke-direct/range {v15 .. v20}, Lc21;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 209
    .line 210
    .line 211
    iput-object v15, v4, Lrv;->f:Ljava/lang/Object;

    .line 212
    .line 213
    new-instance v1, Lqt;

    .line 214
    .line 215
    invoke-direct {v1, v11}, Lqt;-><init>(I)V

    .line 216
    .line 217
    .line 218
    iput-wide v2, v1, Lqt;->j:J

    .line 219
    .line 220
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 221
    .line 222
    .line 223
    new-instance v2, Lov6;

    .line 224
    .line 225
    invoke-direct {v2, v1}, Lov6;-><init>(Llc2;)V

    .line 226
    .line 227
    .line 228
    iput-object v2, v4, Lrv;->d:Ljava/lang/Object;

    .line 229
    .line 230
    new-instance v1, Lpt;

    .line 231
    .line 232
    const/4 v2, 0x4

    .line 233
    invoke-direct {v1, v2}, Lpt;-><init>(I)V

    .line 234
    .line 235
    .line 236
    iput-object v0, v1, Lpt;->j:Lbtm/m/auraplayer/AuraApplication;

    .line 237
    .line 238
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 239
    .line 240
    .line 241
    new-instance v0, Lov6;

    .line 242
    .line 243
    invoke-direct {v0, v1}, Lov6;-><init>(Llc2;)V

    .line 244
    .line 245
    .line 246
    iput-object v0, v4, Lrv;->e:Ljava/lang/Object;

    .line 247
    .line 248
    sget-object v0, Lzo1;->a:Lvj1;

    .line 249
    .line 250
    sget-object v0, Lvi1;->k:Lvi1;

    .line 251
    .line 252
    const/4 v1, 0x2

    .line 253
    invoke-virtual {v0, v1}, Lvi1;->Z(I)Lq91;

    .line 254
    .line 255
    .line 256
    move-result-object v1

    .line 257
    iget-object v2, v4, Lrv;->c:Ljava/lang/Object;

    .line 258
    .line 259
    check-cast v2, Lny2;

    .line 260
    .line 261
    const/16 v3, 0x3ff7

    .line 262
    .line 263
    const/4 v5, 0x0

    .line 264
    invoke-static {v2, v5, v1, v5, v3}, Lny2;->a(Lny2;Lq91;Lq91;Lu22;I)Lny2;

    .line 265
    .line 266
    .line 267
    move-result-object v1

    .line 268
    iput-object v1, v4, Lrv;->c:Ljava/lang/Object;

    .line 269
    .line 270
    invoke-virtual {v0, v14}, Lvi1;->Z(I)Lq91;

    .line 271
    .line 272
    .line 273
    move-result-object v0

    .line 274
    iget-object v1, v4, Lrv;->c:Ljava/lang/Object;

    .line 275
    .line 276
    check-cast v1, Lny2;

    .line 277
    .line 278
    const/16 v2, 0x3ffb

    .line 279
    .line 280
    invoke-static {v1, v0, v5, v5, v2}, Lny2;->a(Lny2;Lq91;Lq91;Lu22;I)Lny2;

    .line 281
    .line 282
    .line 283
    move-result-object v0

    .line 284
    iput-object v0, v4, Lrv;->c:Ljava/lang/Object;

    .line 285
    .line 286
    invoke-virtual {v4}, Lrv;->e()Lms5;

    .line 287
    .line 288
    .line 289
    move-result-object v0

    .line 290
    return-object v0
.end method

.method public final b()V
    .locals 10

    const-string v8, "netease"

    invoke-static/range {v8 .. v8}, Laurabuyfix/LoginVault;->allowClear(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    return-void

    .line 1
    :cond_0
    iget-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->R:Lbi4;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v1, v0, Lbi4;->b:Ljava/util/List;

    .line 7
    .line 8
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-eqz v1, :cond_1

    .line 13
    .line 14
    new-instance v2, Lbi4;

    .line 15
    .line 16
    const/4 v6, 0x0

    .line 17
    const/4 v3, 0x7

    .line 18
    const-wide/16 v4, 0x0

    .line 19
    .line 20
    const/4 v7, 0x0

    .line 21
    invoke-direct/range {v2 .. v7}, Lbi4;-><init>(IJLjava/lang/String;Ljava/util/ArrayList;)V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    const-wide/16 v1, 0x0

    .line 26
    .line 27
    const-string v3, ""

    .line 28
    .line 29
    invoke-static {v0, v1, v2, v3}, Lbi4;->a(Lbi4;JLjava/lang/String;)Lbi4;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    :goto_0
    invoke-virtual {p0, v2}, Lbtm/m/auraplayer/AuraApplication;->A(Lbi4;)V

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public final c()V
    .locals 10

    const-string v8, "qq"

    invoke-static/range {v8 .. v8}, Laurabuyfix/LoginVault;->allowClear(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    return-void

    .line 1
    :cond_0
    iget-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->Q:Lbi4;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v1, v0, Lbi4;->b:Ljava/util/List;

    .line 7
    .line 8
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-eqz v1, :cond_1

    .line 13
    .line 14
    new-instance v2, Lbi4;

    .line 15
    .line 16
    const/4 v6, 0x0

    .line 17
    const/4 v3, 0x7

    .line 18
    const-wide/16 v4, 0x0

    .line 19
    .line 20
    const/4 v7, 0x0

    .line 21
    invoke-direct/range {v2 .. v7}, Lbi4;-><init>(IJLjava/lang/String;Ljava/util/ArrayList;)V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    const-wide/16 v1, 0x0

    .line 26
    .line 27
    const-string v3, ""

    .line 28
    .line 29
    invoke-static {v0, v1, v2, v3}, Lbi4;->a(Lbi4;JLjava/lang/String;)Lbi4;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    :goto_0
    invoke-virtual {p0, v2}, Lbtm/m/auraplayer/AuraApplication;->B(Lbi4;)V

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public final d()Lhq4;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->I:Lhq4;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "api"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final e()Lrv;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->p:Lrv;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "auraMix"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final f()Luz;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->o:Luz;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "auraSing"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final g()Lrd1;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->t:Lrd1;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "cutoutRingController"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final h()Lrv;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->s:Lrv;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "desktopWidget"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final i()Ldx1;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->n:Ldx1;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "effects"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final j()Lev1;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->w:Lev1;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "floatingLyrics"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final k()Lt62;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->x:Lt62;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "floatingLyricsController"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final l()Lui3;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->D:Lui3;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "history"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final m()Lzu2;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->A:Lzu2;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "hyperIslandLyricsController"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final n()Lvb3;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->K:Lvb3;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "kugou"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final o()Lho3;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->G:Lho3;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "listeningProfileStore"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-super {p0, p1}, Landroid/app/Application;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Lbtm/m/auraplayer/AuraApplication;->g()Lrd1;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    iget-object v0, p1, Lrd1;->c:Landroid/os/Handler;

    .line 12
    .line 13
    new-instance v1, Lkd1;

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    invoke-direct {v1, v2}, Lkd1;-><init>(I)V

    .line 17
    .line 18
    .line 19
    iput-object p1, v1, Lkd1;->j:Lrd1;

    .line 20
    .line 21
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0}, Lbtm/m/auraplayer/AuraApplication;->k()Lt62;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    iget-object v0, p1, Lt62;->c:Landroid/os/Handler;

    .line 32
    .line 33
    new-instance v1, Lp62;

    .line 34
    .line 35
    const/4 v2, 0x4

    .line 36
    invoke-direct {v1, v2}, Lp62;-><init>(I)V

    .line 37
    .line 38
    .line 39
    iput-object p1, v1, Lp62;->j:Lt62;

    .line 40
    .line 41
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 45
    .line 46
    .line 47
    sget-object p1, Lfj7;->a:Lfj7;

    .line 48
    .line 49
    invoke-static {p0}, Lfj7;->c(Landroid/content/Context;)I

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    if-lez p1, :cond_0

    .line 54
    .line 55
    invoke-static {p0}, Lfj7;->p(Landroid/content/Context;)V

    .line 56
    .line 57
    .line 58
    :cond_0
    return-void
.end method

.method public final onCreate()V
    .locals 186

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    invoke-super {v1}, Landroid/app/Application;->onCreate()V
    invoke-static/range {p0 .. p0}, Laurabuyfix/B7Init;->onAppCreate(Landroid/app/Application;)V

    invoke-static {v1}, Laurabuyfix/UpstreamHub;->init(Landroid/content/Context;)V

    invoke-static {v1}, Laurabuyfix/IconSwitch;->onAppCreate(Landroid/app/Application;)V

    invoke-static {v1}, Lqqlyric;->init(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    sget-boolean v0, Lxx0;->U:Z

    .line 7
    .line 8
    const/4 v7, 0x1

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    sput-boolean v7, Lxx0;->U:Z

    .line 13
    .line 14
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    new-instance v2, Lpb1;

    .line 19
    .line 20
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, v2, Lpb1;->a:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 24
    .line 25
    iput-object v1, v2, Lpb1;->b:Lbtm/m/auraplayer/AuraApplication;

    .line 26
    .line 27
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 28
    .line 29
    .line 30
    invoke-static {v2}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 31
    .line 32
    .line 33
    :goto_0
    new-instance v0, Lsv5;

    .line 34
    .line 35
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 36
    .line 37
    .line 38
    sget-object v2, Lh63;->a:Ljava/lang/Object;

    .line 39
    .line 40
    monitor-enter v2

    .line 41
    :try_start_0
    sget-boolean v3, Lh63;->g:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 42
    .line 43
    const/4 v4, 0x0

    .line 44
    if-eqz v3, :cond_1

    .line 45
    .line 46
    monitor-exit v2

    .line 47
    goto :goto_1

    .line 48
    :cond_1
    :try_start_1
    sput-boolean v7, Lh63;->g:Z

    .line 49
    .line 50
    const-string v3, "aura.jank_stats"

    .line 51
    .line 52
    invoke-virtual {v1, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    iput-object v3, v0, Lsv5;->i:Ljava/lang/Object;

    .line 60
    .line 61
    sput-object v3, Lh63;->f:Landroid/content/SharedPreferences;

    .line 62
    .line 63
    const-string v5, "jank_monitor_enabled"

    .line 64
    .line 65
    invoke-interface {v3, v5, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 66
    .line 67
    .line 68
    move-result v3

    .line 69
    sput-boolean v3, Lh63;->m:Z

    .line 70
    .line 71
    sput-boolean v4, Lh63;->h:Z

    .line 72
    .line 73
    sput-boolean v4, Lh63;->i:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 74
    .line 75
    monitor-exit v2

    .line 76
    sget-object v2, Lh63;->c:Ljava/util/concurrent/ExecutorService;

    .line 77
    .line 78
    new-instance v3, Ld0;

    .line 79
    .line 80
    const/16 v5, 0x16

    .line 81
    .line 82
    invoke-direct {v3, v5}, Ld0;-><init>(I)V

    .line 83
    .line 84
    .line 85
    iput-object v0, v3, Ld0;->j:Ljava/lang/Object;

    .line 86
    .line 87
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 88
    .line 89
    .line 90
    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 91
    .line 92
    .line 93
    new-instance v0, Lg63;

    .line 94
    .line 95
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 96
    .line 97
    .line 98
    invoke-virtual {v1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 99
    .line 100
    .line 101
    :goto_1
    new-instance v2, Laz;

    .line 102
    .line 103
    const-string v3, "bottomNavigationOrder"

    .line 104
    .line 105
    const-string v5, "sources"

    .line 106
    .line 107
    const-string v0, "cloudDisabled"

    .line 108
    .line 109
    const-string v6, "cloudSource"

    .line 110
    .line 111
    const-string v8, "local"

    .line 112
    .line 113
    const-string v9, "system"

    .line 114
    .line 115
    const-string v10, "liquid_glass"

    .line 116
    .line 117
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 121
    .line 122
    .line 123
    move-result-object v11

    .line 124
    iput-object v11, v2, Laz;->i:Ljava/lang/Object;

    .line 125
    .line 126
    const/4 v11, 0x0

    .line 127
    invoke-static {v11}, Lxl2;->Z(Ljava/lang/Object;)Lb55;

    .line 128
    .line 129
    .line 130
    move-result-object v12

    .line 131
    iput-object v12, v2, Laz;->j:Ljava/lang/Object;

    .line 132
    .line 133
    invoke-static {v11}, Lxl2;->Z(Ljava/lang/Object;)Lb55;

    .line 134
    .line 135
    .line 136
    move-result-object v12

    .line 137
    iput-object v12, v2, Laz;->k:Ljava/lang/Object;

    .line 138
    .line 139
    const-string v12, "aura.settings"

    .line 140
    .line 141
    invoke-virtual {v1, v12, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 142
    .line 143
    .line 144
    move-result-object v12

    .line 145
    invoke-static {v12}, Laurabuyfix/SourceDefaults;->migrate(Landroid/content/SharedPreferences;)V

    iput-object v12, v2, Laz;->m:Ljava/lang/Object;

    .line 146
    .line 147
    const-string v13, "hyper_os"

    .line 148
    .line 149
    sget-object v14, Lgy1;->i:Lgy1;

    .line 150
    .line 151
    const-string v15, "bottomNavigationTabs"

    .line 152
    .line 153
    const-string v11, "all"

    .line 154
    .line 155
    const-string v7, "netease"

    .line 156
    .line 157
    const-string v4, "qq"

    .line 158
    .line 159
    move-object/from16 v17, v8

    .line 160
    .line 161
    const-string v8, "kugou"

    .line 162
    .line 163
    const-string v1, ""

    .line 164
    .line 165
    move-object/from16 v18, v2

    .line 166
    .line 167
    const-string v2, "localBannerGlassRefraction"

    .line 168
    .line 169
    move-object/from16 v19, v3

    .line 170
    .line 171
    const/16 v3, 0x64

    .line 172
    .line 173
    move-object/from16 v20, v5

    .line 174
    .line 175
    invoke-interface {v12, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 176
    .line 177
    .line 178
    move-result v5

    .line 179
    const/16 v3, 0xc8

    .line 180
    .line 181
    move-object/from16 v22, v11

    .line 182
    .line 183
    const/4 v11, 0x0

    .line 184
    invoke-static {v5, v11, v3}, Lul2;->I(III)I

    .line 185
    .line 186
    .line 187
    move-result v25

    .line 188
    const-string v5, "localBannerGlassBlur"

    .line 189
    .line 190
    move-object/from16 v21, v0

    .line 191
    .line 192
    const/16 v3, 0x64

    .line 193
    .line 194
    invoke-interface {v12, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 195
    .line 196
    .line 197
    move-result v0

    .line 198
    const/16 v3, 0x12c

    .line 199
    .line 200
    invoke-static {v0, v11, v3}, Lul2;->I(III)I

    .line 201
    .line 202
    .line 203
    move-result v26

    .line 204
    const-string v0, "localBannerGlassOpacity"

    .line 205
    .line 206
    move-object/from16 v33, v6

    .line 207
    .line 208
    const/16 v3, 0x64

    .line 209
    .line 210
    invoke-interface {v12, v0, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 211
    .line 212
    .line 213
    move-result v6

    .line 214
    const/16 v3, 0xfa

    .line 215
    .line 216
    invoke-static {v6, v11, v3}, Lul2;->I(III)I

    .line 217
    .line 218
    .line 219
    move-result v77

    .line 220
    const-string v3, "localBannerGlassHighlight"

    .line 221
    .line 222
    const/16 v6, 0x64

    .line 223
    .line 224
    invoke-interface {v12, v3, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 225
    .line 226
    .line 227
    move-result v6

    .line 228
    move-object/from16 v34, v1

    .line 229
    .line 230
    const/16 v1, 0xc8

    .line 231
    .line 232
    invoke-static {v6, v11, v1}, Lul2;->I(III)I

    .line 233
    .line 234
    .line 235
    move-result v78

    .line 236
    const-string v1, "localBannerGlassCorner"

    .line 237
    .line 238
    invoke-interface {v12, v1, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 239
    .line 240
    .line 241
    move-result v6

    .line 242
    const/16 v11, -0x40

    .line 243
    .line 244
    move-object/from16 v35, v14

    .line 245
    .line 246
    const/16 v14, 0x60

    .line 247
    .line 248
    invoke-static {v6, v11, v14}, Lul2;->I(III)I

    .line 249
    .line 250
    .line 251
    move-result v29

    .line 252
    const-string v6, "localBannerGlassDispersion"

    .line 253
    .line 254
    const/4 v11, 0x1

    .line 255
    invoke-interface {v12, v6, v11}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 256
    .line 257
    .line 258
    move-result v30

    .line 259
    invoke-interface {v12, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 260
    .line 261
    .line 262
    move-result v2

    .line 263
    if-nez v2, :cond_3

    .line 264
    .line 265
    invoke-interface {v12, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 266
    .line 267
    .line 268
    move-result v2

    .line 269
    if-nez v2, :cond_3

    .line 270
    .line 271
    invoke-interface {v12, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 272
    .line 273
    .line 274
    move-result v0

    .line 275
    if-nez v0, :cond_3

    .line 276
    .line 277
    invoke-interface {v12, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 278
    .line 279
    .line 280
    move-result v0

    .line 281
    if-nez v0, :cond_3

    .line 282
    .line 283
    invoke-interface {v12, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 284
    .line 285
    .line 286
    move-result v0

    .line 287
    if-nez v0, :cond_3

    .line 288
    .line 289
    invoke-interface {v12, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 290
    .line 291
    .line 292
    move-result v0

    .line 293
    if-eqz v0, :cond_2

    .line 294
    .line 295
    goto :goto_2

    .line 296
    :cond_2
    const/4 v0, 0x0

    .line 297
    goto :goto_3

    .line 298
    :cond_3
    :goto_2
    const/4 v0, 0x1

    .line 299
    :goto_3
    new-instance v23, Lft3;

    .line 300
    .line 301
    const/16 v24, 0x0

    .line 302
    .line 303
    const/16 v31, 0x181

    .line 304
    .line 305
    move/from16 v27, v77

    .line 306
    .line 307
    move/from16 v28, v78

    .line 308
    .line 309
    invoke-direct/range {v23 .. v31}, Lft3;-><init>(IIIIIIZI)V

    .line 310
    .line 311
    .line 312
    const-string v1, "localBannerStyleConfigs"

    .line 313
    .line 314
    const/4 v2, 0x0

    .line 315
    invoke-interface {v12, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 316
    .line 317
    .line 318
    move-result-object v1

    .line 319
    if-eqz v0, :cond_4

    .line 320
    .line 321
    move-object/from16 v0, v23

    .line 322
    .line 323
    goto :goto_4

    .line 324
    :cond_4
    move-object v0, v2

    .line 325
    :goto_4
    invoke-static {v1, v0}, Le53;->m(Ljava/lang/String;Lft3;)Ljava/util/LinkedHashMap;

    .line 326
    .line 327
    .line 328
    move-result-object v81

    .line 329
    invoke-interface {v12, v15, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    .line 330
    .line 331
    .line 332
    move-result-object v0

    .line 333
    if-nez v0, :cond_5

    .line 334
    .line 335
    move-object/from16 v1, v35

    .line 336
    .line 337
    goto :goto_5

    .line 338
    :cond_5
    move-object v1, v0

    .line 339
    :goto_5
    const-string v0, "navigation"

    .line 340
    .line 341
    invoke-interface {v12, v0, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 342
    .line 343
    .line 344
    move-result-object v0

    .line 345
    if-eqz v0, :cond_7

    .line 346
    .line 347
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 348
    .line 349
    .line 350
    move-result v2

    .line 351
    const v3, -0x2a4a4947

    .line 352
    .line 353
    .line 354
    if-eq v2, v3, :cond_6

    .line 355
    .line 356
    goto :goto_6

    .line 357
    :cond_6
    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 358
    .line 359
    .line 360
    move-result v0

    .line 361
    if-eqz v0, :cond_7

    .line 362
    .line 363
    move-object/from16 v24, v10

    .line 364
    .line 365
    goto :goto_7

    .line 366
    :cond_7
    :goto_6
    move-object/from16 v24, v13

    .line 367
    .line 368
    :goto_7
    sget-object v0, Lxm3;->j:Lak1;

    .line 369
    .line 370
    const-string v2, "liquidGlassVersion"

    .line 371
    .line 372
    const/16 v3, 0x1a

    .line 373
    .line 374
    invoke-interface {v12, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 375
    .line 376
    .line 377
    move-result v2

    .line 378
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 379
    .line 380
    .line 381
    sget-object v0, Lxm3;->n:Lnz1;

    .line 382
    .line 383
    invoke-virtual {v0}, Lc1;->iterator()Ljava/util/Iterator;

    .line 384
    .line 385
    .line 386
    move-result-object v0

    .line 387
    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 388
    .line 389
    .line 390
    move-result v3

    .line 391
    if-eqz v3, :cond_9

    .line 392
    .line 393
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 394
    .line 395
    .line 396
    move-result-object v3

    .line 397
    move-object v5, v3

    .line 398
    check-cast v5, Lxm3;

    .line 399
    .line 400
    iget v5, v5, Lxm3;->i:I

    .line 401
    .line 402
    if-ne v5, v2, :cond_8

    .line 403
    .line 404
    goto :goto_8

    .line 405
    :cond_9
    const/4 v3, 0x0

    .line 406
    :goto_8
    check-cast v3, Lxm3;

    .line 407
    .line 408
    if-nez v3, :cond_a

    .line 409
    .line 410
    sget-object v3, Lxm3;->k:Lxm3;

    .line 411
    .line 412
    :cond_a
    sget-object v0, Lsb6;->j:Lhy5;

    .line 413
    .line 414
    const-string v2, "settingsIconStyle"

    .line 415
    .line 416
    const/4 v5, 0x0

    .line 417
    invoke-interface {v12, v2, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 418
    .line 419
    .line 420
    move-result-object v2

    .line 421
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 422
    .line 423
    .line 424
    sget-object v0, Lsb6;->n:Lnz1;

    .line 425
    .line 426
    invoke-virtual {v0}, Lc1;->iterator()Ljava/util/Iterator;

    .line 427
    .line 428
    .line 429
    move-result-object v0

    .line 430
    :cond_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 431
    .line 432
    .line 433
    move-result v5

    .line 434
    if-eqz v5, :cond_c

    .line 435
    .line 436
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 437
    .line 438
    .line 439
    move-result-object v5

    .line 440
    move-object v6, v5

    .line 441
    check-cast v6, Lsb6;

    .line 442
    .line 443
    iget-object v6, v6, Lsb6;->i:Ljava/lang/String;

    .line 444
    .line 445
    invoke-virtual {v6, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 446
    .line 447
    .line 448
    move-result v6

    .line 449
    if-eqz v6, :cond_b

    .line 450
    .line 451
    goto :goto_9

    .line 452
    :cond_c
    const/4 v5, 0x0

    .line 453
    :goto_9
    check-cast v5, Lsb6;

    .line 454
    .line 455
    if-nez v5, :cond_d

    .line 456
    .line 457
    sget-object v5, Lsb6;->l:Lsb6;

    .line 458
    .line 459
    :cond_d
    const-string v0, "navigationOffsetDp"

    .line 460
    .line 461
    const/4 v11, 0x0

    .line 462
    invoke-interface {v12, v0, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 463
    .line 464
    .line 465
    move-result v0

    const/4 v0, 0x0

    .line 466
    sget-object v2, Lbz;->b:La43;

    .line 467
    .line 468
    invoke-static {v0, v2}, Lul2;->J(ILiq0;)I

    .line 469
    .line 470
    .line 471
    move-result v27

    .line 472
    sget-object v0, Lmb7;->j:Lea7;

    .line 473
    .line 474
    const-string v2, "uiScalePreset"

    .line 475
    .line 476
    const/4 v6, 0x0

    .line 477
    invoke-interface {v12, v2, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 478
    .line 479
    .line 480
    move-result-object v2

    .line 481
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 482
    .line 483
    .line 484
    sget-object v0, Lmb7;->n:Lnz1;

    .line 485
    .line 486
    invoke-virtual {v0}, Lc1;->iterator()Ljava/util/Iterator;

    .line 487
    .line 488
    .line 489
    move-result-object v0

    .line 490
    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 491
    .line 492
    .line 493
    move-result v6

    .line 494
    if-eqz v6, :cond_f

    .line 495
    .line 496
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 497
    .line 498
    .line 499
    move-result-object v6

    .line 500
    move-object v10, v6

    .line 501
    check-cast v10, Lmb7;

    .line 502
    .line 503
    invoke-virtual {v10}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 504
    .line 505
    .line 506
    move-result-object v10

    .line 507
    invoke-static {v10, v2}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 508
    .line 509
    .line 510
    move-result v10

    .line 511
    if-eqz v10, :cond_e

    .line 512
    .line 513
    goto :goto_a

    .line 514
    :cond_f
    const/4 v6, 0x0

    .line 515
    :goto_a
    check-cast v6, Lmb7;

    .line 516
    .line 517
    if-nez v6, :cond_10

    .line 518
    .line 519
    sget-object v6, Lmb7;->k:Lmb7;

    .line 520
    .line 521
    :cond_10
    move-object/from16 v28, v6

    .line 522
    .line 523
    const-string v0, "customUiScalePercentHundredths"

    .line 524
    .line 525
    const/16 v2, 0x2710

    .line 526
    .line 527
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 528
    .line 529
    .line 530
    move-result v0

    .line 531
    sget-object v2, Lbz;->c:La43;

    .line 532
    .line 533
    invoke-static {v0, v2}, Lul2;->J(ILiq0;)I

    .line 534
    .line 535
    .line 536
    move-result v2

    .line 537
    const-string v0, "labels"

    .line 538
    .line 539
    const-string v6, "icon_and_text"

    .line 540
    .line 541
    invoke-interface {v12, v0, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 542
    .line 543
    .line 544
    move-result-object v6

    .line 545
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 546
    .line 547
    .line 548
    const-string v0, "predictive"

    .line 549
    .line 550
    const/4 v11, 0x1

    .line 551
    invoke-interface {v12, v0, v11}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 552
    .line 553
    .line 554
    move-result v31

    .line 555
    const-string v0, "backMaximum"

    .line 556
    .line 557
    const v10, 0x3f666666    # 0.9f

    .line 558
    .line 559
    .line 560
    invoke-interface {v12, v0, v10}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    .line 561
    .line 562
    .line 563
    move-result v0

    const v0, 0x3f666666    # 0.9f

    .line 564
    const v10, 0x3dcccccd    # 0.1f

    .line 565
    .line 566
    .line 567
    const/high16 v13, 0x3f800000    # 1.0f

    .line 568
    .line 569
    invoke-static {v0, v10, v13}, Lul2;->H(FFF)F

    .line 570
    .line 571
    .line 572
    move-result v10

    .line 573
    const-string v0, "seamlessAnimationEnabled"

    .line 574
    .line 575
    invoke-interface {v12, v0, v11}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 576
    .line 577
    .line 578
    move-result v14

    .line 579
    const-string v0, "seamlessSpeed"

    .line 580
    .line 581
    invoke-interface {v12, v0, v13}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    .line 582
    .line 583
    .line 584
    move-result v0

    const v0, 0x3f800000    # 1.0f

    .line 585
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 586
    .line 587
    .line 588
    move-result-object v0

    .line 589
    sget-object v11, Lbz;->d:Lhq0;

    .line 590
    .line 591
    invoke-static {v0, v11}, Lul2;->L(Ljava/lang/Comparable;Lhq0;)Ljava/lang/Comparable;

    .line 592
    .line 593
    .line 594
    move-result-object v0

    .line 595
    check-cast v0, Ljava/lang/Number;

    .line 596
    .line 597
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 598
    .line 599
    .line 600
    move-result v11

    .line 601
    const-string v0, "seamlessDim"

    .line 602
    .line 603
    const v13, 0x3ea3d70a    # 0.32f

    .line 604
    .line 605
    .line 606
    invoke-interface {v12, v0, v13}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    .line 607
    .line 608
    .line 609
    move-result v0

    const v0, 0x3ea3d70a    # 0.32f

    .line 610
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 611
    .line 612
    .line 613
    move-result-object v0

    .line 614
    sget-object v13, Lbz;->e:Lhq0;

    .line 615
    .line 616
    invoke-static {v0, v13}, Lul2;->L(Ljava/lang/Comparable;Lhq0;)Ljava/lang/Comparable;

    .line 617
    .line 618
    .line 619
    move-result-object v0

    .line 620
    check-cast v0, Ljava/lang/Number;

    .line 621
    .line 622
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 623
    .line 624
    .line 625
    move-result v13

    .line 626
    const-string v0, "seamlessTilt"

    .line 627
    .line 628
    move/from16 v23, v2

    .line 629
    .line 630
    const/4 v2, 0x1

    .line 631
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 632
    .line 633
    .line 634
    move-result v36

    .line 635
    const-string v0, "seamlessBackdropBlur"

    .line 636
    .line 637
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 638
    .line 639
    .line 640
    move-result v37

    .line 641
    const-string v0, "limitIdleRefresh60"

    .line 642
    .line 643
    const/4 v2, 0x0

    .line 644
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 645
    .line 646
    .line 647
    move-result v38

    .line 648
    const-string v0, "theme"

    .line 649
    .line 650
    invoke-interface {v12, v0, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 651
    .line 652
    .line 653
    move-result-object v39

    .line 654
    invoke-virtual/range {v39 .. v39}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 655
    .line 656
    .line 657
    const-string v0, "uiStyle"

    .line 658
    .line 659
    const-string v2, "hyper"

    .line 660
    .line 661
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 662
    .line 663
    .line 664
    move-result-object v0

    .line 665
    const-string v2, "one"

    .line 666
    .line 667
    move-object/from16 v40, v3

    .line 668
    .line 669
    const-string v3, "material"

    .line 670
    .line 671
    invoke-static {v0, v3}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 672
    .line 673
    .line 674
    move-result v41

    .line 675
    if-eqz v41, :cond_11

    .line 676
    .line 677
    move-object v2, v3

    .line 678
    goto :goto_b

    .line 679
    :cond_11
    invoke-static {v0, v2}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 680
    .line 681
    .line 682
    move-result v0

    .line 683
    if-eqz v0, :cond_12

    .line 684
    .line 685
    goto :goto_b

    .line 686
    :cond_12
    const-string v2, "hyper"

    .line 687
    .line 688
    :goto_b
    sget-object v0, Ley0;->j:Ly50;

    .line 689
    .line 690
    const-string v3, "colorExtractionMode"

    .line 691
    .line 692
    move-object/from16 v41, v2

    .line 693
    .line 694
    const/4 v2, 0x0

    .line 695
    invoke-interface {v12, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 696
    .line 697
    .line 698
    move-result-object v3

    .line 699
    const-string v2, "monet"

    .line 700
    .line 701
    move-object/from16 v42, v5

    .line 702
    .line 703
    const/4 v5, 0x0

    .line 704
    invoke-interface {v12, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 705
    .line 706
    .line 707
    move-result v2

    .line 708
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 709
    .line 710
    .line 711
    invoke-static {v3, v2}, Ly50;->o(Ljava/lang/String;Z)Ley0;

    .line 712
    .line 713
    .line 714
    move-result-object v2

    .line 715
    const-string v0, "color"

    .line 716
    .line 717
    invoke-interface {v12, v0, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 718
    .line 719
    .line 720
    move-result-object v3

    .line 721
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 722
    .line 723
    .line 724
    const-string v0, "customColor"

    .line 725
    .line 726
    const v9, -0x869d27

    .line 727
    .line 728
    .line 729
    invoke-interface {v12, v0, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 730
    .line 731
    .line 732
    move-result v43

    .line 733
    const-string v0, "palette"

    .line 734
    .line 735
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 736
    .line 737
    .line 738
    move-result v44

    .line 739
    const-string v0, "colorSpec"

    .line 740
    .line 741
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 742
    .line 743
    .line 744
    move-result v45

    .line 745
    sget-object v0, Lk35;->j:Lq14;

    .line 746
    .line 747
    const-string v5, "pageBackgroundMode"

    .line 748
    .line 749
    const/4 v9, 0x0

    .line 750
    invoke-interface {v12, v5, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 751
    .line 752
    .line 753
    move-result-object v5

    .line 754
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 755
    .line 756
    .line 757
    sget-object v0, Lk35;->q:Lnz1;

    .line 758
    .line 759
    invoke-virtual {v0}, Lc1;->iterator()Ljava/util/Iterator;

    .line 760
    .line 761
    .line 762
    move-result-object v0

    .line 763
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 764
    .line 765
    .line 766
    move-result v9

    .line 767
    if-eqz v9, :cond_14

    .line 768
    .line 769
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 770
    .line 771
    .line 772
    move-result-object v9

    .line 773
    move-object/from16 v46, v0

    .line 774
    .line 775
    move-object v0, v9

    .line 776
    check-cast v0, Lk35;

    .line 777
    .line 778
    iget-object v0, v0, Lk35;->i:Ljava/lang/String;

    .line 779
    .line 780
    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 781
    .line 782
    .line 783
    move-result v0

    .line 784
    if-eqz v0, :cond_13

    .line 785
    .line 786
    goto :goto_d

    .line 787
    :cond_13
    move-object/from16 v0, v46

    .line 788
    .line 789
    goto :goto_c

    .line 790
    :cond_14
    const/4 v9, 0x0

    .line 791
    :goto_d
    check-cast v9, Lk35;

    .line 792
    .line 793
    if-nez v9, :cond_15

    .line 794
    .line 795
    sget-object v9, Lk35;->k:Lk35;

    .line 796
    .line 797
    :cond_15
    move-object/from16 v46, v9

    .line 798
    .line 799
    const-string v0, "pageBackgroundColor"

    .line 800
    .line 801
    const v5, -0xd0d09

    .line 802
    .line 803
    .line 804
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 805
    .line 806
    .line 807
    move-result v47

    .line 808
    sget-object v0, Lmn4;->j:Lq14;

    .line 809
    .line 810
    const-string v5, "navigationTitleMode"

    .line 811
    .line 812
    const/4 v9, 0x0

    .line 813
    invoke-interface {v12, v5, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 814
    .line 815
    .line 816
    move-result-object v5

    .line 817
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 818
    .line 819
    .line 820
    sget-object v0, Lmn4;->o:Lnz1;

    .line 821
    .line 822
    invoke-virtual {v0}, Lc1;->iterator()Ljava/util/Iterator;

    .line 823
    .line 824
    .line 825
    move-result-object v0

    .line 826
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 827
    .line 828
    .line 829
    move-result v9

    .line 830
    if-eqz v9, :cond_17

    .line 831
    .line 832
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 833
    .line 834
    .line 835
    move-result-object v9

    .line 836
    move-object/from16 v48, v0

    .line 837
    .line 838
    move-object v0, v9

    .line 839
    check-cast v0, Lmn4;

    .line 840
    .line 841
    iget-object v0, v0, Lmn4;->i:Ljava/lang/String;

    .line 842
    .line 843
    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 844
    .line 845
    .line 846
    move-result v0

    .line 847
    if-eqz v0, :cond_16

    .line 848
    .line 849
    goto :goto_f

    .line 850
    :cond_16
    move-object/from16 v0, v48

    .line 851
    .line 852
    goto :goto_e

    .line 853
    :cond_17
    const/4 v9, 0x0

    .line 854
    :goto_f
    check-cast v9, Lmn4;

    .line 855
    .line 856
    if-nez v9, :cond_18

    .line 857
    .line 858
    sget-object v9, Lmn4;->l:Lmn4;

    .line 859
    .line 860
    :cond_18
    move-object/from16 v48, v9

    .line 861
    .line 862
    const-string v0, "language"

    .line 863
    .line 864
    const-string v5, "zh"

    .line 865
    .line 866
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 867
    .line 868
    .line 869
    move-result-object v49

    .line 870
    invoke-virtual/range {v49 .. v49}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 871
    .line 872
    .line 873
    const-string v0, "homeContent"

    .line 874
    .line 875
    const/4 v9, 0x0

    .line 876
    invoke-interface {v12, v0, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 877
    .line 878
    .line 879
    move-result-object v0

    .line 880
    if-eqz v0, :cond_20

    .line 881
    .line 882
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 883
    .line 884
    .line 885
    move-result v5

    .line 886
    const/16 v9, 0xe20

    .line 887
    .line 888
    if-eq v5, v9, :cond_1e

    .line 889
    .line 890
    const v9, 0x5a5de35

    .line 891
    .line 892
    .line 893
    if-eq v5, v9, :cond_1c

    .line 894
    .line 895
    const v9, 0x61a92e3

    .line 896
    .line 897
    .line 898
    if-eq v5, v9, :cond_1a

    .line 899
    .line 900
    const v9, 0x6dd8f70b

    .line 901
    .line 902
    .line 903
    if-eq v5, v9, :cond_19

    .line 904
    .line 905
    goto :goto_10

    .line 906
    :cond_19
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 907
    .line 908
    .line 909
    move-result v0

    .line 910
    if-nez v0, :cond_1d

    .line 911
    .line 912
    goto :goto_10

    .line 913
    :cond_1a
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 914
    .line 915
    .line 916
    move-result v0

    .line 917
    if-nez v0, :cond_1b

    .line 918
    .line 919
    goto :goto_10

    .line 920
    :cond_1b
    move-object/from16 v50, v8

    .line 921
    .line 922
    goto :goto_11

    .line 923
    :cond_1c
    const-string v5, "cloud"

    .line 924
    .line 925
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 926
    .line 927
    .line 928
    move-result v0

    .line 929
    if-nez v0, :cond_1d

    .line 930
    .line 931
    goto :goto_10

    .line 932
    :cond_1d
    move-object/from16 v50, v7

    .line 933
    .line 934
    goto :goto_11

    .line 935
    :cond_1e
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 936
    .line 937
    .line 938
    move-result v0

    .line 939
    if-nez v0, :cond_1f

    .line 940
    .line 941
    goto :goto_10

    .line 942
    :cond_1f
    move-object/from16 v50, v4

    .line 943
    .line 944
    goto :goto_11

    .line 945
    :cond_20
    :goto_10
    move-object/from16 v50, v4

    .line 946
    .line 947
    :goto_11
    const-string v50, "qq"

    const-string v0, "whitelist"

    .line 948
    .line 949
    const/4 v5, 0x0

    .line 950
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 951
    .line 952
    .line 953
    move-result v51

    .line 954
    const-string v0, "durationFilter"

    .line 955
    .line 956
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 957
    .line 958
    .line 959
    move-result v52

    .line 960
    const-string v0, "minimumSeconds"

    .line 961
    .line 962
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 963
    .line 964
    .line 965
    move-result v0

    .line 966
    sget-object v5, Lgf4;->a:La43;

    .line 967
    .line 968
    invoke-static {v0, v5}, Lul2;->J(ILiq0;)I

    .line 969
    .line 970
    .line 971
    move-result v53

    .line 972
    const-string v0, "blacklist"

    .line 973
    .line 974
    move-object/from16 v5, v35

    .line 975
    .line 976
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    .line 977
    .line 978
    .line 979
    move-result-object v0

    .line 980
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 981
    .line 982
    .line 983
    check-cast v0, Ljava/lang/Iterable;

    .line 984
    .line 985
    invoke-static {v0}, Lwx0;->C1(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 986
    .line 987
    .line 988
    move-result-object v54

    .line 989
    new-instance v5, Ld42;

    .line 990
    .line 991
    const-string v0, "filenameBlockEnabled"

    .line 992
    .line 993
    const/4 v9, 0x1

    .line 994
    invoke-interface {v12, v0, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 995
    .line 996
    .line 997
    move-result v0

    .line 998
    const-string v9, "filenameBlockKeywords"

    .line 999
    .line 1000
    move-object/from16 v35, v2

    .line 1001
    .line 1002
    move-object/from16 v2, v34

    .line 1003
    .line 1004
    invoke-interface {v12, v9, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1005
    .line 1006
    .line 1007
    move-result-object v9

    .line 1008
    if-nez v9, :cond_21

    .line 1009
    .line 1010
    move-object v9, v2

    .line 1011
    :cond_21
    move-object/from16 v34, v3

    .line 1012
    .line 1013
    const-string v3, "filenameBlockPatterns"

    .line 1014
    .line 1015
    invoke-interface {v12, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1016
    .line 1017
    .line 1018
    move-result-object v3

    .line 1019
    if-nez v3, :cond_22

    .line 1020
    .line 1021
    move-object v3, v2

    .line 1022
    :cond_22
    invoke-direct {v5, v9, v3, v0}, Ld42;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1023
    .line 1024
    .line 1025
    const-string v0, "disableAdvancedMaterial"

    .line 1026
    .line 1027
    const/4 v3, 0x0

    .line 1028
    invoke-interface {v12, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1029
    .line 1030
    .line 1031
    move-result v56

    .line 1032
    const-string v0, "adaptIrregularCovers"

    .line 1033
    .line 1034
    invoke-interface {v12, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1035
    .line 1036
    .line 1037
    move-result v57

    .line 1038
    move-object/from16 v0, v33

    .line 1039
    .line 1040
    invoke-interface {v12, v0, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1041
    .line 1042
    .line 1043
    move-result-object v3

    .line 1044
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1045
    .line 1046
    .line 1047
    move-object/from16 v9, v22

    .line 1048
    .line 1049
    filled-new-array {v7, v4, v8, v9}, [Ljava/lang/String;

    .line 1050
    .line 1051
    .line 1052
    move-result-object v22

    .line 1053
    move-object/from16 v55, v5

    .line 1054
    .line 1055
    invoke-static/range {v22 .. v22}, Lml;->R0([Ljava/lang/Object;)Ljava/util/Set;

    .line 1056
    .line 1057
    .line 1058
    move-result-object v5

    .line 1059
    invoke-interface {v5, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 1060
    .line 1061
    .line 1062
    move-result v5

    .line 1063
    if-eqz v5, :cond_23

    .line 1064
    .line 1065
    goto :goto_12

    .line 1066
    :cond_23
    const/4 v3, 0x0

    .line 1067
    :goto_12
    if-nez v3, :cond_24

    .line 1068
    .line 1069
    move-object/from16 v58, v8

    .line 1070
    .line 1071
    goto :goto_13

    .line 1072
    :cond_24
    move-object/from16 v58, v3

    .line 1073
    .line 1074
    :goto_13
    const-string v3, "cloudSearchSource"

    .line 1075
    .line 1076
    const/4 v5, 0x0

    .line 1077
    invoke-interface {v12, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1078
    .line 1079
    .line 1080
    move-result-object v3

    .line 1081
    invoke-interface {v12, v0, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1082
    .line 1083
    .line 1084
    move-result-object v0

    .line 1085
    invoke-static {v3, v0}, Le53;->B(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1086
    .line 1087
    .line 1088
    move-result-object v59

    .line 1089
    move-object/from16 v0, v21

    .line 1090
    .line 1091
    const/4 v5, 0x0

    .line 1092
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1093
    .line 1094
    .line 1095
    move-result v60

    .line 1096
    const-string v3, "heartbeatEnabled"

    .line 1097
    .line 1098
    const/4 v5, 0x1

    .line 1099
    invoke-interface {v12, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1100
    .line 1101
    .line 1102
    move-result v61

    .line 1103
    const-string v3, "neteaseScrobbleEnabled"

    .line 1104
    .line 1105
    invoke-interface {v12, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1106
    .line 1107
    .line 1108
    move-result v62

    .line 1109
    const-string v3, "neteaseShowVipBadge"

    .line 1110
    .line 1111
    const/4 v5, 0x0

    .line 1112
    invoke-interface {v12, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1113
    .line 1114
    .line 1115
    move-result v63

    .line 1116
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1117
    .line 1118
    .line 1119
    move-result v0

    .line 1120
    if-nez v0, :cond_25

    .line 1121
    .line 1122
    const-string v0, "neteaseShowCloudUpload"

    .line 1123
    .line 1124
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1125
    .line 1126
    .line 1127
    move-result v0

    .line 1128
    if-eqz v0, :cond_25

    .line 1129
    .line 1130
    const/16 v64, 0x1

    .line 1131
    .line 1132
    goto :goto_14

    .line 1133
    :cond_25
    move/from16 v64, v5

    .line 1134
    .line 1135
    :goto_14
    const-string v0, "qqShowVipBadge"

    .line 1136
    .line 1137
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1138
    .line 1139
    .line 1140
    move-result v65

    .line 1141
    const-string v0, "kugouOnly"

    .line 1142
    .line 1143
    const/4 v3, 0x1

    .line 1144
    invoke-interface {v12, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1145
    .line 1146
    .line 1147
    move-result v66

    .line 1148
    const-string v0, "kugouShowVipBadge"

    .line 1149
    .line 1150
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1151
    .line 1152
    .line 1153
    move-result v67

    .line 1154
    const-string v0, "cloudShowVipLevel"

    .line 1155
    .line 1156
    invoke-interface {v12, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1157
    .line 1158
    .line 1159
    move-result v68

    .line 1160
    const-string v0, "localAvatarPath"

    .line 1161
    .line 1162
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1163
    .line 1164
    .line 1165
    move-result-object v0

    .line 1166
    if-nez v0, :cond_26

    .line 1167
    .line 1168
    move-object/from16 v69, v2

    .line 1169
    .line 1170
    goto :goto_15

    .line 1171
    :cond_26
    move-object/from16 v69, v0

    .line 1172
    .line 1173
    :goto_15
    const-string v0, "localUserName"

    .line 1174
    .line 1175
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1176
    .line 1177
    .line 1178
    move-result-object v0

    .line 1179
    if-nez v0, :cond_27

    .line 1180
    .line 1181
    move-object/from16 v70, v2

    .line 1182
    .line 1183
    goto :goto_16

    .line 1184
    :cond_27
    move-object/from16 v70, v0

    .line 1185
    .line 1186
    :goto_16
    const-string v0, "localHomeSignature"

    .line 1187
    .line 1188
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1189
    .line 1190
    .line 1191
    move-result-object v0

    .line 1192
    if-nez v0, :cond_28

    .line 1193
    .line 1194
    move-object/from16 v71, v2

    .line 1195
    .line 1196
    goto :goto_17

    .line 1197
    :cond_28
    move-object/from16 v71, v0

    .line 1198
    .line 1199
    :goto_17
    sget-object v0, Let3;->o:Lnz1;

    .line 1200
    .line 1201
    invoke-virtual {v0}, Lc1;->iterator()Ljava/util/Iterator;

    .line 1202
    .line 1203
    .line 1204
    move-result-object v0

    .line 1205
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 1206
    .line 1207
    .line 1208
    move-result v3

    .line 1209
    if-eqz v3, :cond_2a

    .line 1210
    .line 1211
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1212
    .line 1213
    .line 1214
    move-result-object v3

    .line 1215
    move-object v5, v3

    .line 1216
    check-cast v5, Let3;

    .line 1217
    .line 1218
    invoke-virtual {v5}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 1219
    .line 1220
    .line 1221
    move-result-object v5

    .line 1222
    move-object/from16 v21, v0

    .line 1223
    .line 1224
    const-string v0, "localBannerStyle"

    .line 1225
    .line 1226
    move-object/from16 v22, v3

    .line 1227
    .line 1228
    const/4 v3, 0x0

    .line 1229
    invoke-interface {v12, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1230
    .line 1231
    .line 1232
    move-result-object v0

    .line 1233
    invoke-static {v5, v0}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1234
    .line 1235
    .line 1236
    move-result v0

    .line 1237
    if-eqz v0, :cond_29

    .line 1238
    .line 1239
    goto :goto_19

    .line 1240
    :cond_29
    move-object/from16 v0, v21

    .line 1241
    .line 1242
    goto :goto_18

    .line 1243
    :cond_2a
    const/16 v22, 0x0

    .line 1244
    .line 1245
    :goto_19
    check-cast v22, Let3;

    .line 1246
    .line 1247
    if-nez v22, :cond_2b

    .line 1248
    .line 1249
    sget-object v22, Let3;->i:Let3;

    .line 1250
    .line 1251
    :cond_2b
    move-object/from16 v72, v22

    .line 1252
    .line 1253
    const-string v0, "localBannerPath"

    .line 1254
    .line 1255
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1256
    .line 1257
    .line 1258
    move-result-object v0

    .line 1259
    if-nez v0, :cond_2c

    .line 1260
    .line 1261
    move-object/from16 v73, v2

    .line 1262
    .line 1263
    goto :goto_1a

    .line 1264
    :cond_2c
    move-object/from16 v73, v0

    .line 1265
    .line 1266
    :goto_1a
    sget-object v0, Lw70;->n:Lnz1;

    .line 1267
    .line 1268
    invoke-virtual {v0}, Lc1;->iterator()Ljava/util/Iterator;

    .line 1269
    .line 1270
    .line 1271
    move-result-object v0

    .line 1272
    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 1273
    .line 1274
    .line 1275
    move-result v3

    .line 1276
    if-eqz v3, :cond_2e

    .line 1277
    .line 1278
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1279
    .line 1280
    .line 1281
    move-result-object v3

    .line 1282
    move-object v5, v3

    .line 1283
    check-cast v5, Lw70;

    .line 1284
    .line 1285
    invoke-virtual {v5}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 1286
    .line 1287
    .line 1288
    move-result-object v5

    .line 1289
    move-object/from16 v21, v0

    .line 1290
    .line 1291
    const-string v0, "localBannerMotionPlayMode"

    .line 1292
    .line 1293
    move-object/from16 v22, v2

    .line 1294
    .line 1295
    const/4 v2, 0x0

    .line 1296
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1297
    .line 1298
    .line 1299
    move-result-object v0

    .line 1300
    invoke-static {v5, v0}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1301
    .line 1302
    .line 1303
    move-result v0

    .line 1304
    if-eqz v0, :cond_2d

    .line 1305
    .line 1306
    goto :goto_1c

    .line 1307
    :cond_2d
    move-object/from16 v0, v21

    .line 1308
    .line 1309
    move-object/from16 v2, v22

    .line 1310
    .line 1311
    goto :goto_1b

    .line 1312
    :cond_2e
    move-object/from16 v22, v2

    .line 1313
    .line 1314
    const/4 v3, 0x0

    .line 1315
    :goto_1c
    check-cast v3, Lw70;

    .line 1316
    .line 1317
    if-nez v3, :cond_2f

    .line 1318
    .line 1319
    sget-object v3, Lw70;->l:Lw70;

    .line 1320
    .line 1321
    :cond_2f
    move-object/from16 v74, v3

    .line 1322
    .line 1323
    const-string v0, "neteaseBannerConfig"

    .line 1324
    .line 1325
    const/4 v2, 0x0

    .line 1326
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1327
    .line 1328
    .line 1329
    move-result-object v0

    .line 1330
    invoke-static {v0}, Le53;->n(Ljava/lang/String;)Lkn2;

    .line 1331
    .line 1332
    .line 1333
    move-result-object v82

    .line 1334
    const-string v0, "qqBannerConfig"

    .line 1335
    .line 1336
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1337
    .line 1338
    .line 1339
    move-result-object v0

    .line 1340
    invoke-static {v0}, Le53;->n(Ljava/lang/String;)Lkn2;

    .line 1341
    .line 1342
    .line 1343
    move-result-object v83

    .line 1344
    const-string v0, "kugouBannerConfig"

    .line 1345
    .line 1346
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1347
    .line 1348
    .line 1349
    move-result-object v0

    .line 1350
    invoke-static {v0}, Le53;->n(Ljava/lang/String;)Lkn2;

    .line 1351
    .line 1352
    .line 1353
    move-result-object v84

    .line 1354
    const-string v0, "neteaseHomeLayout"

    .line 1355
    .line 1356
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1357
    .line 1358
    .line 1359
    move-result-object v0

    .line 1360
    sget-object v3, Loq2;->i:Loq2;

    .line 1361
    .line 1362
    invoke-static {v3, v0}, Le53;->o(Loq2;Ljava/lang/String;)Lnq2;

    .line 1363
    .line 1364
    .line 1365
    move-result-object v85

    .line 1366
    const-string v0, "qqHomeLayout"

    .line 1367
    .line 1368
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1369
    .line 1370
    .line 1371
    move-result-object v0

    .line 1372
    sget-object v3, Loq2;->j:Loq2;

    .line 1373
    .line 1374
    invoke-static {v3, v0}, Le53;->o(Loq2;Ljava/lang/String;)Lnq2;

    .line 1375
    .line 1376
    .line 1377
    move-result-object v86

    .line 1378
    const-string v0, "kugouHomeLayout"

    .line 1379
    .line 1380
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1381
    .line 1382
    .line 1383
    move-result-object v0

    .line 1384
    sget-object v3, Loq2;->k:Loq2;

    .line 1385
    .line 1386
    invoke-static {v3, v0}, Le53;->o(Loq2;Ljava/lang/String;)Lnq2;

    .line 1387
    .line 1388
    .line 1389
    move-result-object v87

    .line 1390
    const-string v0, "homeSidebarConfig"

    .line 1391
    .line 1392
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1393
    .line 1394
    .line 1395
    move-result-object v0

    .line 1396
    const-string v2, "swipeGesture"

    .line 1397
    .line 1398
    if-eqz v0, :cond_32

    .line 1399
    .line 1400
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 1401
    .line 1402
    .line 1403
    move-result v21

    .line 1404
    if-nez v21, :cond_30

    .line 1405
    .line 1406
    goto :goto_1d

    .line 1407
    :cond_30
    const/4 v0, 0x0

    .line 1408
    :goto_1d
    if-eqz v0, :cond_32

    .line 1409
    .line 1410
    :try_start_2
    new-instance v5, Lorg/json/JSONObject;

    .line 1411
    .line 1412
    invoke-direct {v5, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1413
    .line 1414
    .line 1415
    move-object v0, v5

    .line 1416
    goto :goto_1e

    .line 1417
    :catchall_0
    move-exception v0

    .line 1418
    invoke-static {v0}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 1419
    .line 1420
    .line 1421
    move-result-object v0

    .line 1422
    :goto_1e
    instance-of v5, v0, Luy5;

    .line 1423
    .line 1424
    if-eqz v5, :cond_31

    .line 1425
    .line 1426
    const/4 v0, 0x0

    .line 1427
    :cond_31
    check-cast v0, Lorg/json/JSONObject;

    .line 1428
    .line 1429
    if-nez v0, :cond_33

    .line 1430
    .line 1431
    :cond_32
    move-object/from16 v33, v6

    .line 1432
    .line 1433
    move/from16 v75, v10

    .line 1434
    .line 1435
    move/from16 v76, v11

    .line 1436
    .line 1437
    move-object/from16 v5, v20

    .line 1438
    .line 1439
    goto/16 :goto_26

    .line 1440
    .line 1441
    :cond_33
    move-object/from16 v5, v20

    .line 1442
    .line 1443
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 1444
    .line 1445
    .line 1446
    move-result-object v3

    .line 1447
    if-eqz v3, :cond_37

    .line 1448
    .line 1449
    move-object/from16 v33, v6

    .line 1450
    .line 1451
    new-instance v6, Ldb6;

    .line 1452
    .line 1453
    invoke-direct {v6}, Ldb6;-><init>()V

    .line 1454
    .line 1455
    .line 1456
    move/from16 v75, v10

    .line 1457
    .line 1458
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    .line 1459
    .line 1460
    .line 1461
    move-result v10

    .line 1462
    move/from16 v76, v11

    .line 1463
    .line 1464
    const/4 v11, 0x0

    .line 1465
    :goto_1f
    if-ge v11, v10, :cond_35

    .line 1466
    .line 1467
    sget-object v79, Ljo3;->j:Lak1;

    .line 1468
    .line 1469
    invoke-virtual {v3, v11}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    .line 1470
    .line 1471
    .line 1472
    move-result-object v80

    .line 1473
    invoke-virtual/range {v79 .. v79}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1474
    .line 1475
    .line 1476
    move-object/from16 v79, v3

    .line 1477
    .line 1478
    invoke-static/range {v80 .. v80}, Lak1;->E(Ljava/lang/String;)Ljo3;

    .line 1479
    .line 1480
    .line 1481
    move-result-object v3

    .line 1482
    if-eqz v3, :cond_34

    .line 1483
    .line 1484
    invoke-virtual {v6, v3}, Ldb6;->add(Ljava/lang/Object;)Z

    .line 1485
    .line 1486
    .line 1487
    :cond_34
    add-int/lit8 v11, v11, 0x1

    .line 1488
    .line 1489
    move-object/from16 v3, v79

    .line 1490
    .line 1491
    goto :goto_1f

    .line 1492
    :cond_35
    invoke-static {v6}, Lil2;->H(Ldb6;)Ldb6;

    .line 1493
    .line 1494
    .line 1495
    move-result-object v3

    .line 1496
    iget-object v6, v3, Ldb6;->i:Lg34;

    .line 1497
    .line 1498
    invoke-virtual {v6}, Lg34;->isEmpty()Z

    .line 1499
    .line 1500
    .line 1501
    move-result v6

    .line 1502
    if-eqz v6, :cond_36

    .line 1503
    .line 1504
    sget-object v3, Ljo3;->j:Lak1;

    .line 1505
    .line 1506
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1507
    .line 1508
    .line 1509
    sget-object v3, Ljo3;->k:Ljava/util/LinkedHashSet;

    .line 1510
    .line 1511
    :cond_36
    :goto_20
    move-object/from16 v90, v3

    .line 1512
    .line 1513
    goto :goto_21

    .line 1514
    :cond_37
    move-object/from16 v33, v6

    .line 1515
    .line 1516
    move/from16 v75, v10

    .line 1517
    .line 1518
    move/from16 v76, v11

    .line 1519
    .line 1520
    sget-object v3, Ljo3;->j:Lak1;

    .line 1521
    .line 1522
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1523
    .line 1524
    .line 1525
    sget-object v3, Ljo3;->k:Ljava/util/LinkedHashSet;

    .line 1526
    .line 1527
    goto :goto_20

    .line 1528
    :goto_21
    new-instance v88, Lpq2;

    .line 1529
    .line 1530
    const-string v3, "enabled"

    .line 1531
    .line 1532
    const/4 v11, 0x1

    .line 1533
    invoke-virtual {v0, v3, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 1534
    .line 1535
    .line 1536
    move-result v89

    .line 1537
    sget-object v3, Lrk;->j:Lhs6;

    .line 1538
    .line 1539
    const-string v6, "defaultPeriod"

    .line 1540
    .line 1541
    const/4 v10, 0x0

    .line 1542
    invoke-virtual {v0, v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1543
    .line 1544
    .line 1545
    move-result-object v6

    .line 1546
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1547
    .line 1548
    .line 1549
    invoke-static {v6}, Lhs6;->p(Ljava/lang/String;)Lrk;

    .line 1550
    .line 1551
    .line 1552
    move-result-object v91

    .line 1553
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 1554
    .line 1555
    .line 1556
    move-result v3

    .line 1557
    if-eqz v3, :cond_3b

    .line 1558
    .line 1559
    sget-object v3, Llf6;->j:Lhy5;

    .line 1560
    .line 1561
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 1562
    .line 1563
    .line 1564
    move-result-object v2

    .line 1565
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1566
    .line 1567
    .line 1568
    sget-object v3, Llf6;->n:Lnz1;

    .line 1569
    .line 1570
    invoke-virtual {v3}, Lc1;->iterator()Ljava/util/Iterator;

    .line 1571
    .line 1572
    .line 1573
    move-result-object v3

    .line 1574
    :cond_38
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 1575
    .line 1576
    .line 1577
    move-result v6

    .line 1578
    if-eqz v6, :cond_39

    .line 1579
    .line 1580
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1581
    .line 1582
    .line 1583
    move-result-object v6

    .line 1584
    move-object v10, v6

    .line 1585
    check-cast v10, Llf6;

    .line 1586
    .line 1587
    iget-object v10, v10, Llf6;->i:Ljava/lang/String;

    .line 1588
    .line 1589
    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1590
    .line 1591
    .line 1592
    move-result v10

    .line 1593
    if-eqz v10, :cond_38

    .line 1594
    .line 1595
    goto :goto_22

    .line 1596
    :cond_39
    const/4 v6, 0x0

    .line 1597
    :goto_22
    check-cast v6, Llf6;

    .line 1598
    .line 1599
    if-nez v6, :cond_3a

    .line 1600
    .line 1601
    sget-object v6, Llf6;->k:Llf6;

    .line 1602
    .line 1603
    :cond_3a
    :goto_23
    move-object/from16 v92, v6

    .line 1604
    .line 1605
    goto :goto_24

    .line 1606
    :cond_3b
    const-string v2, "swipeLeftToOpen"

    .line 1607
    .line 1608
    const/4 v11, 0x0

    .line 1609
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 1610
    .line 1611
    .line 1612
    move-result v2

    .line 1613
    if-eqz v2, :cond_3c

    .line 1614
    .line 1615
    sget-object v6, Llf6;->l:Llf6;

    .line 1616
    .line 1617
    goto :goto_23

    .line 1618
    :cond_3c
    sget-object v6, Llf6;->k:Llf6;

    .line 1619
    .line 1620
    goto :goto_23

    .line 1621
    :goto_24
    const-string v2, "showHeaderButton"

    .line 1622
    .line 1623
    const/4 v11, 0x1

    .line 1624
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 1625
    .line 1626
    .line 1627
    move-result v93

    .line 1628
    const-string v2, "showDurationCard"

    .line 1629
    .line 1630
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 1631
    .line 1632
    .line 1633
    move-result v94

    .line 1634
    const-string v2, "showHeatmap"

    .line 1635
    .line 1636
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 1637
    .line 1638
    .line 1639
    move-result v95

    .line 1640
    const-string v2, "showTopSongs"

    .line 1641
    .line 1642
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 1643
    .line 1644
    .line 1645
    move-result v96

    .line 1646
    const-string v2, "topSongsLimit"

    .line 1647
    .line 1648
    const/4 v3, 0x6

    .line 1649
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 1650
    .line 1651
    .line 1652
    move-result v97

    .line 1653
    const-string v2, "showTopAlbums"

    .line 1654
    .line 1655
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 1656
    .line 1657
    .line 1658
    move-result v98

    .line 1659
    const-string v2, "topAlbumsLimit"

    .line 1660
    .line 1661
    const/4 v3, 0x4

    .line 1662
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 1663
    .line 1664
    .line 1665
    move-result v99

    .line 1666
    const-string v2, "widthPercent"

    .line 1667
    .line 1668
    const/16 v3, 0x56

    .line 1669
    .line 1670
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 1671
    .line 1672
    .line 1673
    move-result v100

    .line 1674
    const-string v2, "followScreenCorner"

    .line 1675
    .line 1676
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 1677
    .line 1678
    .line 1679
    move-result v101

    .line 1680
    const-string v2, "cornerRadiusDp"

    .line 1681
    .line 1682
    const/16 v3, 0x1c

    .line 1683
    .line 1684
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 1685
    .line 1686
    .line 1687
    move-result v102

    .line 1688
    const-string v2, "showBorder"

    .line 1689
    .line 1690
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 1691
    .line 1692
    .line 1693
    move-result v103

    .line 1694
    const-string v2, "sidebarBlurOffset"

    .line 1695
    .line 1696
    const/4 v3, 0x0

    .line 1697
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 1698
    .line 1699
    .line 1700
    move-result v104

    .line 1701
    const-string v2, "backdropBlur"

    .line 1702
    .line 1703
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 1704
    .line 1705
    .line 1706
    move-result v105

    .line 1707
    const-string v2, "fullScreenBlurOffset"

    .line 1708
    .line 1709
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 1710
    .line 1711
    .line 1712
    move-result v106

    .line 1713
    invoke-direct/range {v88 .. v106}, Lpq2;-><init>(ZLjava/util/Set;Lrk;Llf6;ZZZZIZIIZIZIZI)V

    .line 1714
    .line 1715
    .line 1716
    invoke-virtual/range {v88 .. v88}, Lpq2;->d()Lpq2;

    .line 1717
    .line 1718
    .line 1719
    move-result-object v0

    .line 1720
    :goto_25
    move-object/from16 v88, v0

    .line 1721
    .line 1722
    goto :goto_27

    .line 1723
    :goto_26
    new-instance v0, Lpq2;

    .line 1724
    .line 1725
    invoke-direct {v0}, Lpq2;-><init>()V

    .line 1726
    .line 1727
    .line 1728
    goto :goto_25

    .line 1729
    :goto_27
    const-string v0, "searchSettingsConfig"

    .line 1730
    .line 1731
    const/4 v2, 0x0

    .line 1732
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1733
    .line 1734
    .line 1735
    move-result-object v0

    .line 1736
    if-eqz v0, :cond_51

    .line 1737
    .line 1738
    invoke-static {v0}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 1739
    .line 1740
    .line 1741
    move-result v3

    .line 1742
    if-nez v3, :cond_3d

    .line 1743
    .line 1744
    goto :goto_28

    .line 1745
    :cond_3d
    const/4 v0, 0x0

    .line 1746
    :goto_28
    if-eqz v0, :cond_51

    .line 1747
    .line 1748
    :try_start_3
    new-instance v3, Lorg/json/JSONObject;

    .line 1749
    .line 1750
    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1751
    .line 1752
    .line 1753
    move-object v0, v3

    .line 1754
    goto :goto_29

    .line 1755
    :catchall_1
    move-exception v0

    .line 1756
    invoke-static {v0}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 1757
    .line 1758
    .line 1759
    move-result-object v0

    .line 1760
    :goto_29
    instance-of v3, v0, Luy5;

    .line 1761
    .line 1762
    if-eqz v3, :cond_3e

    .line 1763
    .line 1764
    const/4 v0, 0x0

    .line 1765
    :cond_3e
    check-cast v0, Lorg/json/JSONObject;

    .line 1766
    .line 1767
    if-nez v0, :cond_3f

    .line 1768
    .line 1769
    goto/16 :goto_35

    .line 1770
    .line 1771
    :cond_3f
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 1772
    .line 1773
    .line 1774
    move-result-object v3

    .line 1775
    if-eqz v3, :cond_43

    .line 1776
    .line 1777
    new-instance v5, Ldb6;

    .line 1778
    .line 1779
    invoke-direct {v5}, Ldb6;-><init>()V

    .line 1780
    .line 1781
    .line 1782
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    .line 1783
    .line 1784
    .line 1785
    move-result v6

    .line 1786
    const/4 v10, 0x0

    .line 1787
    :goto_2a
    if-ge v10, v6, :cond_41

    .line 1788
    .line 1789
    sget-object v11, Ld66;->j:Lhy5;

    .line 1790
    .line 1791
    invoke-virtual {v3, v10}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    .line 1792
    .line 1793
    .line 1794
    move-result-object v79

    .line 1795
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1796
    .line 1797
    .line 1798
    invoke-static/range {v79 .. v79}, Lhy5;->i(Ljava/lang/String;)Ld66;

    .line 1799
    .line 1800
    .line 1801
    move-result-object v11

    .line 1802
    if-eqz v11, :cond_40

    .line 1803
    .line 1804
    invoke-virtual {v5, v11}, Ldb6;->add(Ljava/lang/Object;)Z

    .line 1805
    .line 1806
    .line 1807
    :cond_40
    add-int/lit8 v10, v10, 0x1

    .line 1808
    .line 1809
    goto :goto_2a

    .line 1810
    :cond_41
    invoke-static {v5}, Lil2;->H(Ldb6;)Ldb6;

    .line 1811
    .line 1812
    .line 1813
    move-result-object v3

    .line 1814
    invoke-virtual {v3}, Ldb6;->isEmpty()Z

    .line 1815
    .line 1816
    .line 1817
    move-result v5

    .line 1818
    if-eqz v5, :cond_42

    .line 1819
    .line 1820
    sget-object v3, Ld66;->j:Lhy5;

    .line 1821
    .line 1822
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1823
    .line 1824
    .line 1825
    sget-object v3, Ld66;->k:Ljava/util/Set;

    .line 1826
    .line 1827
    :cond_42
    check-cast v3, Ljava/util/Set;

    .line 1828
    .line 1829
    :goto_2b
    move-object/from16 v90, v3

    .line 1830
    .line 1831
    goto :goto_2c

    .line 1832
    :cond_43
    sget-object v3, Ld66;->j:Lhy5;

    .line 1833
    .line 1834
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1835
    .line 1836
    .line 1837
    sget-object v3, Ld66;->k:Ljava/util/Set;

    .line 1838
    .line 1839
    goto :goto_2b

    .line 1840
    :goto_2c
    const-string v3, "localFields"

    .line 1841
    .line 1842
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 1843
    .line 1844
    .line 1845
    move-result-object v3

    .line 1846
    if-eqz v3, :cond_49

    .line 1847
    .line 1848
    new-instance v5, Ldb6;

    .line 1849
    .line 1850
    invoke-direct {v5}, Ldb6;-><init>()V

    .line 1851
    .line 1852
    .line 1853
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    .line 1854
    .line 1855
    .line 1856
    move-result v6

    .line 1857
    const/4 v10, 0x0

    .line 1858
    :goto_2d
    if-ge v10, v6, :cond_47

    .line 1859
    .line 1860
    sget-object v11, Lut3;->j:Lak1;

    .line 1861
    .line 1862
    invoke-virtual {v3, v10}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    .line 1863
    .line 1864
    .line 1865
    move-result-object v2

    .line 1866
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1867
    .line 1868
    .line 1869
    sget-object v11, Lut3;->q:Lnz1;

    .line 1870
    .line 1871
    invoke-virtual {v11}, Lc1;->iterator()Ljava/util/Iterator;

    .line 1872
    .line 1873
    .line 1874
    move-result-object v11

    .line 1875
    :goto_2e
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    .line 1876
    .line 1877
    .line 1878
    move-result v79

    .line 1879
    if-eqz v79, :cond_45

    .line 1880
    .line 1881
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1882
    .line 1883
    .line 1884
    move-result-object v79

    .line 1885
    move-object/from16 v80, v3

    .line 1886
    .line 1887
    move-object/from16 v3, v79

    .line 1888
    .line 1889
    check-cast v3, Lut3;

    .line 1890
    .line 1891
    iget-object v3, v3, Lut3;->i:Ljava/lang/String;

    .line 1892
    .line 1893
    invoke-static {v3, v2}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1894
    .line 1895
    .line 1896
    move-result v3

    .line 1897
    if-eqz v3, :cond_44

    .line 1898
    .line 1899
    goto :goto_2f

    .line 1900
    :cond_44
    move-object/from16 v3, v80

    .line 1901
    .line 1902
    goto :goto_2e

    .line 1903
    :cond_45
    move-object/from16 v80, v3

    .line 1904
    .line 1905
    const/16 v79, 0x0

    .line 1906
    .line 1907
    :goto_2f
    move-object/from16 v2, v79

    .line 1908
    .line 1909
    check-cast v2, Lut3;

    .line 1910
    .line 1911
    if-eqz v2, :cond_46

    .line 1912
    .line 1913
    invoke-virtual {v5, v2}, Ldb6;->add(Ljava/lang/Object;)Z

    .line 1914
    .line 1915
    .line 1916
    :cond_46
    add-int/lit8 v10, v10, 0x1

    .line 1917
    .line 1918
    move-object/from16 v3, v80

    .line 1919
    .line 1920
    goto :goto_2d

    .line 1921
    :cond_47
    invoke-static {v5}, Lil2;->H(Ldb6;)Ldb6;

    .line 1922
    .line 1923
    .line 1924
    move-result-object v2

    .line 1925
    invoke-virtual {v2}, Ldb6;->isEmpty()Z

    .line 1926
    .line 1927
    .line 1928
    move-result v3

    .line 1929
    if-eqz v3, :cond_48

    .line 1930
    .line 1931
    sget-object v2, Lut3;->j:Lak1;

    .line 1932
    .line 1933
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1934
    .line 1935
    .line 1936
    sget-object v2, Lut3;->k:Ljava/util/Set;

    .line 1937
    .line 1938
    :cond_48
    check-cast v2, Ljava/util/Set;

    .line 1939
    .line 1940
    :goto_30
    move-object/from16 v94, v2

    .line 1941
    .line 1942
    goto :goto_31

    .line 1943
    :cond_49
    sget-object v2, Lut3;->j:Lak1;

    .line 1944
    .line 1945
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1946
    .line 1947
    .line 1948
    sget-object v2, Lut3;->k:Ljava/util/Set;

    .line 1949
    .line 1950
    goto :goto_30

    .line 1951
    :goto_31
    sget-object v2, Ld66;->j:Lhy5;

    .line 1952
    .line 1953
    const-string v3, "defaultScope"

    .line 1954
    .line 1955
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 1956
    .line 1957
    .line 1958
    move-result-object v3

    .line 1959
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1960
    .line 1961
    .line 1962
    invoke-static {v3}, Lhy5;->i(Ljava/lang/String;)Ld66;

    .line 1963
    .line 1964
    .line 1965
    move-result-object v2

    .line 1966
    if-nez v2, :cond_4a

    .line 1967
    .line 1968
    sget-object v2, Ld66;->l:Ld66;

    .line 1969
    .line 1970
    :cond_4a
    move-object/from16 v91, v2

    .line 1971
    .line 1972
    sget-object v2, Lc66;->q:Lnz1;

    .line 1973
    .line 1974
    invoke-virtual {v2}, Lc1;->iterator()Ljava/util/Iterator;

    .line 1975
    .line 1976
    .line 1977
    move-result-object v2

    .line 1978
    :cond_4b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 1979
    .line 1980
    .line 1981
    move-result v3

    .line 1982
    if-eqz v3, :cond_4c

    .line 1983
    .line 1984
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1985
    .line 1986
    .line 1987
    move-result-object v3

    .line 1988
    move-object v5, v3

    .line 1989
    check-cast v5, Lc66;

    .line 1990
    .line 1991
    invoke-virtual {v5}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 1992
    .line 1993
    .line 1994
    move-result-object v5

    .line 1995
    const-string v6, "defaultCategory"

    .line 1996
    .line 1997
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 1998
    .line 1999
    .line 2000
    move-result-object v6

    .line 2001
    invoke-static {v5, v6}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 2002
    .line 2003
    .line 2004
    move-result v5

    .line 2005
    if-eqz v5, :cond_4b

    .line 2006
    .line 2007
    goto :goto_32

    .line 2008
    :cond_4c
    const/4 v3, 0x0

    .line 2009
    :goto_32
    check-cast v3, Lc66;

    .line 2010
    .line 2011
    if-nez v3, :cond_4d

    .line 2012
    .line 2013
    sget-object v3, Lc66;->j:Lc66;

    .line 2014
    .line 2015
    :cond_4d
    move-object/from16 v93, v3

    .line 2016
    .line 2017
    new-instance v89, Lg66;

    .line 2018
    .line 2019
    const-string v2, "showCategoryTabs"

    .line 2020
    .line 2021
    const/4 v11, 0x1

    .line 2022
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 2023
    .line 2024
    .line 2025
    move-result v92

    .line 2026
    const-string v2, "multiKeyword"

    .line 2027
    .line 2028
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 2029
    .line 2030
    .line 2031
    move-result v95

    .line 2032
    const-string v2, "ignoreCase"

    .line 2033
    .line 2034
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 2035
    .line 2036
    .line 2037
    move-result v96

    .line 2038
    const-string v2, "prioritizeTitleMatch"

    .line 2039
    .line 2040
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 2041
    .line 2042
    .line 2043
    move-result v97

    .line 2044
    const-string v2, "autoFocusKeyboard"

    .line 2045
    .line 2046
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 2047
    .line 2048
    .line 2049
    move-result v98

    .line 2050
    const-string v2, "restoreSearchOnBack"

    .line 2051
    .line 2052
    const/4 v5, 0x0

    .line 2053
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 2054
    .line 2055
    .line 2056
    move-result v99

    .line 2057
    const-string v2, "rememberQuery"

    .line 2058
    .line 2059
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 2060
    .line 2061
    .line 2062
    move-result v100

    .line 2063
    const-string v2, "rememberFilters"

    .line 2064
    .line 2065
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 2066
    .line 2067
    .line 2068
    move-result v101

    .line 2069
    const-string v2, "historyEnabled"

    .line 2070
    .line 2071
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 2072
    .line 2073
    .line 2074
    move-result v102

    .line 2075
    const-string v2, "historyLimit"

    .line 2076
    .line 2077
    const/16 v3, 0xa

    .line 2078
    .line 2079
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 2080
    .line 2081
    .line 2082
    move-result v103

    .line 2083
    const-string v2, "debounceMs"

    .line 2084
    .line 2085
    const/16 v3, 0x12c

    .line 2086
    .line 2087
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 2088
    .line 2089
    .line 2090
    move-result v104

    .line 2091
    const-string v2, "closeOnPlay"

    .line 2092
    .line 2093
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 2094
    .line 2095
    .line 2096
    move-result v105

    .line 2097
    const-string v2, "showResultMore"

    .line 2098
    .line 2099
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 2100
    .line 2101
    .line 2102
    move-result v106

    .line 2103
    sget-object v2, Le66;->k:Lhy5;

    .line 2104
    .line 2105
    const-string v3, "material"

    .line 2106
    .line 2107
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 2108
    .line 2109
    .line 2110
    move-result-object v3

    .line 2111
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2112
    .line 2113
    .line 2114
    sget-object v2, Le66;->p:Lnz1;

    .line 2115
    .line 2116
    invoke-virtual {v2}, Lc1;->iterator()Ljava/util/Iterator;

    .line 2117
    .line 2118
    .line 2119
    move-result-object v2

    .line 2120
    :cond_4e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 2121
    .line 2122
    .line 2123
    move-result v5

    .line 2124
    if-eqz v5, :cond_4f

    .line 2125
    .line 2126
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 2127
    .line 2128
    .line 2129
    move-result-object v5

    .line 2130
    move-object v6, v5

    .line 2131
    check-cast v6, Le66;

    .line 2132
    .line 2133
    iget-object v6, v6, Le66;->i:Ljava/lang/String;

    .line 2134
    .line 2135
    invoke-static {v6, v3}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 2136
    .line 2137
    .line 2138
    move-result v6

    .line 2139
    if-eqz v6, :cond_4e

    .line 2140
    .line 2141
    goto :goto_33

    .line 2142
    :cond_4f
    const/4 v5, 0x0

    .line 2143
    :goto_33
    check-cast v5, Le66;

    .line 2144
    .line 2145
    if-nez v5, :cond_50

    .line 2146
    .line 2147
    sget-object v5, Le66;->l:Le66;

    .line 2148
    .line 2149
    :cond_50
    move-object/from16 v107, v5

    .line 2150
    .line 2151
    const-string v2, "fullScreenBlurPercent"

    .line 2152
    .line 2153
    const/4 v5, 0x0

    .line 2154
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 2155
    .line 2156
    .line 2157
    move-result v108

    const/16 v108, 0x0

    .line 2158
    const-string v2, "fullScreenOpacityPercent"

    .line 2159
    .line 2160
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 2161
    .line 2162
    .line 2163
    move-result v109

    const/16 v109, 0x0

    .line 2164
    const-string v2, "fullScreenDarkenPercent"

    .line 2165
    .line 2166
    const/16 v3, 0x1e

    .line 2167
    .line 2168
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 2169
    .line 2170
    .line 2171
    move-result v110

    const/16 v110, 0x1e

    .line 2172
    const-string v2, "searchLyrics"

    .line 2173
    .line 2174
    const/4 v11, 0x1

    .line 2175
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 2176
    .line 2177
    .line 2178
    move-result v111

    .line 2179
    invoke-direct/range {v89 .. v111}, Lg66;-><init>(Ljava/util/Set;Ld66;ZLc66;Ljava/util/Set;ZZZZZZZZIIZZLe66;IIIZ)V

    .line 2180
    .line 2181
    .line 2182
    invoke-virtual/range {v89 .. v89}, Lg66;->f()Lg66;

    .line 2183
    .line 2184
    .line 2185
    move-result-object v0

    .line 2186
    :goto_34
    move-object/from16 v89, v0

    .line 2187
    .line 2188
    move-object/from16 v2, v19

    .line 2189
    .line 2190
    const/4 v5, 0x0

    .line 2191
    goto :goto_36

    .line 2192
    :cond_51
    :goto_35
    new-instance v0, Lg66;

    .line 2193
    .line 2194
    invoke-direct {v0}, Lg66;-><init>()V

    .line 2195
    .line 2196
    .line 2197
    goto :goto_34

    .line 2198
    :goto_36
    invoke-interface {v12, v2, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 2199
    .line 2200
    .line 2201
    move-result-object v0

    .line 2202
    if-nez v0, :cond_52

    .line 2203
    .line 2204
    move-object/from16 v0, v22

    .line 2205
    .line 2206
    :cond_52
    const/4 v11, 0x1

    .line 2207
    new-array v3, v11, [C

    .line 2208
    .line 2209
    const/16 v5, 0x2c

    .line 2210
    .line 2211
    const/16 v16, 0x0

    .line 2212
    .line 2213
    aput-char v5, v3, v16

    .line 2214
    .line 2215
    invoke-static {v0, v3}, Lyr6;->X0(Ljava/lang/CharSequence;[C)Ljava/util/List;

    .line 2216
    .line 2217
    .line 2218
    move-result-object v0

    .line 2219
    new-instance v3, Ljava/util/ArrayList;

    .line 2220
    .line 2221
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 2222
    .line 2223
    .line 2224
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 2225
    .line 2226
    .line 2227
    move-result-object v0

    .line 2228
    :cond_53
    :goto_37
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 2229
    .line 2230
    .line 2231
    move-result v5

    .line 2232
    if-eqz v5, :cond_56

    .line 2233
    .line 2234
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 2235
    .line 2236
    .line 2237
    move-result-object v5

    .line 2238
    check-cast v5, Ljava/lang/String;

    .line 2239
    .line 2240
    sget-object v6, Lzc0;->q:Lnz1;

    .line 2241
    .line 2242
    invoke-virtual {v6}, Lc1;->iterator()Ljava/util/Iterator;

    .line 2243
    .line 2244
    .line 2245
    move-result-object v6

    .line 2246
    :cond_54
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 2247
    .line 2248
    .line 2249
    move-result v10

    .line 2250
    if-eqz v10, :cond_55

    .line 2251
    .line 2252
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 2253
    .line 2254
    .line 2255
    move-result-object v10

    .line 2256
    move-object v11, v10

    .line 2257
    check-cast v11, Lzc0;

    .line 2258
    .line 2259
    iget-object v11, v11, Lzc0;->i:Ljava/lang/String;

    .line 2260
    .line 2261
    invoke-static {v11, v5}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 2262
    .line 2263
    .line 2264
    move-result v11

    .line 2265
    if-eqz v11, :cond_54

    .line 2266
    .line 2267
    goto :goto_38

    .line 2268
    :cond_55
    const/4 v10, 0x0

    .line 2269
    :goto_38
    check-cast v10, Lzc0;

    .line 2270
    .line 2271
    if-eqz v10, :cond_53

    .line 2272
    .line 2273
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2274
    .line 2275
    .line 2276
    goto :goto_37

    .line 2277
    :cond_56
    const-string v0, "bottomNavigationLegacyMigrated"

    .line 2278
    .line 2279
    sget-object v5, Lzc0;->q:Lnz1;

    .line 2280
    .line 2281
    new-instance v6, Ljava/util/ArrayList;

    .line 2282
    .line 2283
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 2284
    .line 2285
    .line 2286
    invoke-virtual {v5}, Lc1;->iterator()Ljava/util/Iterator;

    .line 2287
    .line 2288
    .line 2289
    move-result-object v5

    .line 2290
    :cond_57
    :goto_39
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 2291
    .line 2292
    .line 2293
    move-result v10

    .line 2294
    if-eqz v10, :cond_58

    .line 2295
    .line 2296
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 2297
    .line 2298
    .line 2299
    move-result-object v10

    .line 2300
    move-object v11, v10

    .line 2301
    check-cast v11, Lzc0;

    .line 2302
    .line 2303
    iget-object v11, v11, Lzc0;->i:Ljava/lang/String;

    .line 2304
    .line 2305
    invoke-interface {v1, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 2306
    .line 2307
    .line 2308
    move-result v11

    .line 2309
    if-eqz v11, :cond_57

    .line 2310
    .line 2311
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2312
    .line 2313
    .line 2314
    goto :goto_39

    .line 2315
    :cond_58
    invoke-static {v6}, Lwx0;->C1(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 2316
    .line 2317
    .line 2318
    move-result-object v1

    .line 2319
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    .line 2320
    .line 2321
    .line 2322
    move-result v5

    .line 2323
    if-eqz v5, :cond_5a

    .line 2324
    .line 2325
    sget-object v0, Lzc0;->j:Ly50;

    .line 2326
    .line 2327
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2328
    .line 2329
    .line 2330
    sget-object v1, Lzc0;->k:Ljava/util/Set;

    .line 2331
    .line 2332
    :cond_59
    :goto_3a
    move-object/from16 v90, v1

    .line 2333
    .line 2334
    goto/16 :goto_3f

    .line 2335
    .line 2336
    :cond_5a
    move-object v5, v1

    .line 2337
    check-cast v5, Ljava/lang/Iterable;

    .line 2338
    .line 2339
    new-instance v6, Ljava/util/LinkedHashSet;

    .line 2340
    .line 2341
    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    .line 2342
    .line 2343
    .line 2344
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 2345
    .line 2346
    .line 2347
    move-result-object v5

    .line 2348
    :goto_3b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 2349
    .line 2350
    .line 2351
    move-result v10

    .line 2352
    if-eqz v10, :cond_5b

    .line 2353
    .line 2354
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 2355
    .line 2356
    .line 2357
    move-result-object v10

    .line 2358
    check-cast v10, Lzc0;

    .line 2359
    .line 2360
    iget-object v10, v10, Lzc0;->i:Ljava/lang/String;

    .line 2361
    .line 2362
    invoke-interface {v6, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2363
    .line 2364
    .line 2365
    goto :goto_3b

    .line 2366
    :cond_5b
    const/4 v11, 0x0

    .line 2367
    invoke-interface {v12, v0, v11}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 2368
    .line 2369
    .line 2370
    move-result v5

    .line 2371
    const/4 v10, 0x0

    .line 2372
    invoke-interface {v12, v2, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 2373
    .line 2374
    .line 2375
    move-result-object v2

    .line 2376
    if-eqz v2, :cond_5d

    .line 2377
    .line 2378
    invoke-static {v2}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 2379
    .line 2380
    .line 2381
    move-result v2

    .line 2382
    if-eqz v2, :cond_5c

    .line 2383
    .line 2384
    goto :goto_3c

    .line 2385
    :cond_5c
    const/4 v2, 0x0

    .line 2386
    goto :goto_3d

    .line 2387
    :cond_5d
    :goto_3c
    const/4 v2, 0x1

    .line 2388
    :goto_3d
    if-nez v5, :cond_59

    .line 2389
    .line 2390
    if-eqz v2, :cond_59

    .line 2391
    .line 2392
    sget-object v2, Lzc0;->j:Ly50;

    .line 2393
    .line 2394
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2395
    .line 2396
    .line 2397
    sget-object v2, Lzc0;->l:Ljava/util/Set;

    .line 2398
    .line 2399
    invoke-virtual {v6, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 2400
    .line 2401
    .line 2402
    move-result v2

    .line 2403
    if-eqz v2, :cond_59

    .line 2404
    .line 2405
    sget-object v1, Lzc0;->k:Ljava/util/Set;

    .line 2406
    .line 2407
    invoke-interface {v12}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 2408
    .line 2409
    .line 2410
    move-result-object v2

    .line 2411
    move-object v5, v1

    .line 2412
    check-cast v5, Ljava/lang/Iterable;

    .line 2413
    .line 2414
    new-instance v6, Ljava/util/LinkedHashSet;

    .line 2415
    .line 2416
    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    .line 2417
    .line 2418
    .line 2419
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 2420
    .line 2421
    .line 2422
    move-result-object v5

    .line 2423
    :goto_3e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 2424
    .line 2425
    .line 2426
    move-result v10

    .line 2427
    if-eqz v10, :cond_5e

    .line 2428
    .line 2429
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 2430
    .line 2431
    .line 2432
    move-result-object v10

    .line 2433
    check-cast v10, Lzc0;

    .line 2434
    .line 2435
    iget-object v10, v10, Lzc0;->i:Ljava/lang/String;

    .line 2436
    .line 2437
    invoke-interface {v6, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2438
    .line 2439
    .line 2440
    goto :goto_3e

    .line 2441
    :cond_5e
    invoke-interface {v2, v15, v6}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 2442
    .line 2443
    .line 2444
    move-result-object v2

    .line 2445
    const/4 v11, 0x1

    .line 2446
    invoke-interface {v2, v0, v11}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 2447
    .line 2448
    .line 2449
    move-result-object v0

    .line 2450
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2451
    .line 2452
    .line 2453
    goto :goto_3a

    .line 2454
    :goto_3f
    sget-object v0, Lwu4;->j:Lq14;

    .line 2455
    .line 2456
    const-string v1, "notificationLeftButton"

    .line 2457
    .line 2458
    const/4 v2, 0x0

    .line 2459
    invoke-interface {v12, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 2460
    .line 2461
    .line 2462
    move-result-object v1

    .line 2463
    sget-object v5, Lwu4;->l:Lwu4;

    .line 2464
    .line 2465
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2466
    .line 2467
    .line 2468
    invoke-static {v1, v5}, Lq14;->C(Ljava/lang/String;Lwu4;)Lwu4;

    .line 2469
    .line 2470
    .line 2471
    move-result-object v92

    .line 2472
    const-string v0, "notificationRightButton"

    .line 2473
    .line 2474
    invoke-interface {v12, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 2475
    .line 2476
    .line 2477
    move-result-object v0

    .line 2478
    sget-object v1, Lwu4;->k:Lwu4;

    .line 2479
    .line 2480
    invoke-static {v0, v1}, Lq14;->C(Ljava/lang/String;Lwu4;)Lwu4;

    .line 2481
    .line 2482
    .line 2483
    move-result-object v93

    .line 2484
    new-instance v112, Loh;

    .line 2485
    .line 2486
    move/from16 v32, v76

    .line 2487
    .line 2488
    move/from16 v76, v26

    .line 2489
    .line 2490
    move-object/from16 v26, v42

    .line 2491
    .line 2492
    move-object/from16 v42, v34

    .line 2493
    .line 2494
    move/from16 v34, v32

    .line 2495
    .line 2496
    move-object/from16 v91, v3

    .line 2497
    .line 2498
    move/from16 v79, v29

    .line 2499
    .line 2500
    move/from16 v80, v30

    .line 2501
    .line 2502
    move-object/from16 v30, v33

    .line 2503
    .line 2504
    move/from16 v32, v75

    .line 2505
    .line 2506
    move/from16 v33, v14

    .line 2507
    .line 2508
    move/from16 v29, v23

    .line 2509
    .line 2510
    move/from16 v75, v25

    .line 2511
    .line 2512
    move-object/from16 v25, v40

    .line 2513
    .line 2514
    move-object/from16 v40, v41

    .line 2515
    .line 2516
    move-object/from16 v23, v112

    .line 2517
    .line 2518
    move-object/from16 v41, v35

    .line 2519
    .line 2520
    move/from16 v35, v13

    .line 2521
    .line 2522
    invoke-direct/range {v23 .. v93}, Loh;-><init>(Ljava/lang/String;Lxm3;Lsb6;ILmb7;ILjava/lang/String;ZFZFFZZZLjava/lang/String;Ljava/lang/String;Ley0;Ljava/lang/String;IIILk35;ILmn4;Ljava/lang/String;Ljava/lang/String;ZZILjava/util/Set;Ld42;ZZLjava/lang/String;Ljava/lang/String;ZZZZZZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Let3;Ljava/lang/String;Lw70;IIIIIZLjava/util/Map;Lkn2;Lkn2;Lkn2;Lnq2;Lnq2;Lnq2;Lpq2;Lg66;Ljava/util/Set;Ljava/util/List;Lwu4;Lwu4;)V

    .line 2523
    .line 2524
    .line 2525
    move-object/from16 v0, v23

    .line 2526
    .line 2527
    iget-object v2, v0, Loh;->I:Ljava/lang/String;

    .line 2528
    .line 2529
    filled-new-array {v7, v4, v8, v9}, [Ljava/lang/String;

    .line 2530
    .line 2531
    .line 2532
    move-result-object v1

    .line 2533
    invoke-static {v1}, Lml;->R0([Ljava/lang/Object;)Ljava/util/Set;

    .line 2534
    .line 2535
    .line 2536
    move-result-object v1

    .line 2537
    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 2538
    .line 2539
    .line 2540
    move-result v1

    .line 2541
    if-eqz v1, :cond_5f

    .line 2542
    .line 2543
    goto :goto_40

    .line 2544
    :cond_5f
    const/4 v2, 0x0

    .line 2545
    :goto_40
    if-nez v2, :cond_60

    .line 2546
    .line 2547
    move-object v2, v8

    .line 2548
    :cond_60
    invoke-virtual {v2, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 2549
    .line 2550
    .line 2551
    move-result v155

    .line 2552
    iget-boolean v1, v0, Loh;->K:Z

    .line 2553
    .line 2554
    if-eqz v1, :cond_61

    .line 2555
    .line 2556
    move-object/from16 v139, v17

    .line 2557
    .line 2558
    goto :goto_43

    .line 2559
    :cond_61
    iget-object v1, v0, Loh;->A:Ljava/lang/String;

    .line 2560
    .line 2561
    sget-object v3, Lbz;->a:Ljava/util/List;

    .line 2562
    .line 2563
    invoke-interface {v3, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 2564
    .line 2565
    .line 2566
    move-result v3

    .line 2567
    if-eqz v3, :cond_62

    .line 2568
    .line 2569
    goto :goto_41

    .line 2570
    :cond_62
    const/4 v1, 0x0

    .line 2571
    :goto_41
    if-nez v1, :cond_64

    .line 2572
    .line 2573
    invoke-virtual {v2, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 2574
    .line 2575
    .line 2576
    move-result v1

    .line 2577
    if-nez v1, :cond_63

    .line 2578
    .line 2579
    move-object v1, v2

    .line 2580
    goto :goto_42

    .line 2581
    :cond_63
    const/4 v1, 0x0

    .line 2582
    :goto_42
    if-nez v1, :cond_64

    .line 2583
    .line 2584
    move-object/from16 v139, v8

    .line 2585
    .line 2586
    goto :goto_43

    .line 2587
    :cond_64
    move-object/from16 v139, v1

    .line 2588
    .line 2589
    :goto_43
    iget-object v1, v0, Loh;->J:Ljava/lang/String;

    .line 2590
    .line 2591
    invoke-static {v1, v2}, Le53;->B(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 2592
    .line 2593
    .line 2594
    move-result-object v148

    .line 2595
    const/16 v183, -0x40d

    .line 2596
    .line 2597
    const/16 v184, 0x3f

    .line 2598
    .line 2599
    const/16 v113, 0x0

    .line 2600
    .line 2601
    const/16 v114, 0x0

    .line 2602
    .line 2603
    const/16 v115, 0x0

    .line 2604
    .line 2605
    const/16 v116, 0x0

    .line 2606
    .line 2607
    const/16 v117, 0x0

    .line 2608
    .line 2609
    const/16 v118, 0x0

    .line 2610
    .line 2611
    const/16 v119, 0x0

    .line 2612
    .line 2613
    const/16 v120, 0x0

    .line 2614
    .line 2615
    const/16 v121, 0x0

    .line 2616
    .line 2617
    const/16 v122, 0x0

    .line 2618
    .line 2619
    const/16 v123, 0x0

    .line 2620
    .line 2621
    const/16 v124, 0x0

    .line 2622
    .line 2623
    const/16 v125, 0x0

    .line 2624
    .line 2625
    const/16 v126, 0x0

    .line 2626
    .line 2627
    const/16 v127, 0x0

    .line 2628
    .line 2629
    const/16 v128, 0x0

    .line 2630
    .line 2631
    const/16 v129, 0x0

    .line 2632
    .line 2633
    const/16 v130, 0x0

    .line 2634
    .line 2635
    const/16 v131, 0x0

    .line 2636
    .line 2637
    const/16 v132, 0x0

    .line 2638
    .line 2639
    const/16 v133, 0x0

    .line 2640
    .line 2641
    const/16 v134, 0x0

    .line 2642
    .line 2643
    const/16 v135, 0x0

    .line 2644
    .line 2645
    const/16 v136, 0x0

    .line 2646
    .line 2647
    const/16 v137, 0x0

    .line 2648
    .line 2649
    const/16 v138, 0x0

    .line 2650
    .line 2651
    const/16 v140, 0x0

    .line 2652
    .line 2653
    const/16 v141, 0x0

    .line 2654
    .line 2655
    const/16 v142, 0x0

    .line 2656
    .line 2657
    const/16 v143, 0x0

    .line 2658
    .line 2659
    const/16 v144, 0x0

    .line 2660
    .line 2661
    const/16 v145, 0x0

    .line 2662
    .line 2663
    const/16 v146, 0x0

    .line 2664
    .line 2665
    const/16 v149, 0x0

    .line 2666
    .line 2667
    const/16 v150, 0x0

    .line 2668
    .line 2669
    const/16 v151, 0x0

    .line 2670
    .line 2671
    const/16 v152, 0x0

    .line 2672
    .line 2673
    const/16 v153, 0x0

    .line 2674
    .line 2675
    const/16 v154, 0x0

    .line 2676
    .line 2677
    const/16 v156, 0x0

    .line 2678
    .line 2679
    const/16 v157, 0x0

    .line 2680
    .line 2681
    const/16 v158, 0x0

    .line 2682
    .line 2683
    const/16 v159, 0x0

    .line 2684
    .line 2685
    const/16 v160, 0x0

    .line 2686
    .line 2687
    const/16 v161, 0x0

    .line 2688
    .line 2689
    const/16 v162, 0x0

    .line 2690
    .line 2691
    const/16 v163, 0x0

    .line 2692
    .line 2693
    const/16 v164, 0x0

    .line 2694
    .line 2695
    const/16 v165, 0x0

    .line 2696
    .line 2697
    const/16 v166, 0x0

    .line 2698
    .line 2699
    const/16 v167, 0x0

    .line 2700
    .line 2701
    const/16 v168, 0x0

    .line 2702
    .line 2703
    const/16 v169, 0x0

    .line 2704
    .line 2705
    const/16 v170, 0x0

    .line 2706
    .line 2707
    const/16 v171, 0x0

    .line 2708
    .line 2709
    const/16 v172, 0x0

    .line 2710
    .line 2711
    const/16 v173, 0x0

    .line 2712
    .line 2713
    const/16 v174, 0x0

    .line 2714
    .line 2715
    const/16 v175, 0x0

    .line 2716
    .line 2717
    const/16 v176, 0x0

    .line 2718
    .line 2719
    const/16 v177, 0x0

    .line 2720
    .line 2721
    const/16 v178, 0x0

    .line 2722
    .line 2723
    const/16 v179, 0x0

    .line 2724
    .line 2725
    const/16 v180, 0x0

    .line 2726
    .line 2727
    const/16 v181, 0x0

    .line 2728
    .line 2729
    const v182, -0x4000001

    .line 2730
    .line 2731
    .line 2732
    move-object/from16 v112, v0

    .line 2733
    .line 2734
    move-object/from16 v147, v2

    .line 2735
    .line 2736
    invoke-static/range {v112 .. v184}, Loh;->b(Loh;Ljava/lang/String;Lxm3;Lsb6;ILmb7;ILjava/lang/String;ZFZFFZZZLjava/lang/String;Ljava/lang/String;Ley0;Ljava/lang/String;IIILk35;ILmn4;Ljava/lang/String;Ljava/lang/String;ZZILjava/util/Set;Ld42;ZZLjava/lang/String;Ljava/lang/String;ZZZZZZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Let3;Ljava/lang/String;Lw70;IIIIILjava/util/LinkedHashMap;Lkn2;Lkn2;Lkn2;Lnq2;Lnq2;Lnq2;Lpq2;Lg66;Ljava/util/Set;Ljava/util/List;Lwu4;Lwu4;III)Loh;

    .line 2737
    .line 2738
    .line 2739
    move-result-object v0

    .line 2740
    invoke-static {v0}, Lxl2;->Z(Ljava/lang/Object;)Lb55;

    .line 2741
    .line 2742
    .line 2743
    move-result-object v0

    .line 2744
    move-object/from16 v1, v18

    .line 2745
    .line 2746
    iput-object v0, v1, Laz;->l:Ljava/lang/Object;

    .line 2747
    .line 2748
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 2749
    .line 2750
    .line 2751
    move-object/from16 v2, p0

    .line 2752
    .line 2753
    iput-object v1, v2, Lbtm/m/auraplayer/AuraApplication;->q:Laz;

    .line 2754
    .line 2755
    new-instance v0, Ljn4;

    .line 2756
    .line 2757
    invoke-direct {v0, v2}, Ljn4;-><init>(Lbtm/m/auraplayer/AuraApplication;)V

    .line 2758
    .line 2759
    .line 2760
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->B:Ljn4;

    .line 2761
    .line 2762
    new-instance v0, Ld7;

    .line 2763
    .line 2764
    invoke-direct {v0, v2}, Ld7;-><init>(Lbtm/m/auraplayer/AuraApplication;)V

    .line 2765
    .line 2766
    .line 2767
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->C:Ld7;

    .line 2768
    .line 2769
    new-instance v0, Lli0;

    .line 2770
    .line 2771
    const/4 v3, 0x6

    .line 2772
    invoke-direct {v0, v2, v3}, Lli0;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 2773
    .line 2774
    .line 2775
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->j:Lli0;

    .line 2776
    .line 2777
    new-instance v0, Lku5;

    .line 2778
    .line 2779
    invoke-direct {v0, v2}, Lku5;-><init>(Lbtm/m/auraplayer/AuraApplication;)V

    .line 2780
    .line 2781
    .line 2782
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->k:Lku5;

    .line 2783
    .line 2784
    new-instance v0, Lvc0;

    .line 2785
    .line 2786
    invoke-direct {v0, v2}, Lvc0;-><init>(Lbtm/m/auraplayer/AuraApplication;)V

    .line 2787
    .line 2788
    .line 2789
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->l:Lvc0;

    .line 2790
    .line 2791
    new-instance v0, Lhu5;

    .line 2792
    .line 2793
    invoke-direct {v0, v2}, Lhu5;-><init>(Lbtm/m/auraplayer/AuraApplication;)V

    .line 2794
    .line 2795
    .line 2796
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->m:Lhu5;

    .line 2797
    .line 2798
    new-instance v0, Ldx1;

    .line 2799
    .line 2800
    invoke-direct {v0, v2}, Ldx1;-><init>(Lbtm/m/auraplayer/AuraApplication;)V

    .line 2801
    .line 2802
    .line 2803
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->n:Ldx1;

    .line 2804
    .line 2805
    invoke-virtual {v2}, Lbtm/m/auraplayer/AuraApplication;->i()Ldx1;

    .line 2806
    .line 2807
    .line 2808
    move-result-object v0

    .line 2809
    iget-boolean v1, v0, Ldx1;->s:Z

    .line 2810
    .line 2811
    if-eqz v1, :cond_65

    .line 2812
    .line 2813
    goto :goto_44

    .line 2814
    :cond_65
    const/4 v11, 0x1

    .line 2815
    iput-boolean v11, v0, Ldx1;->s:Z

    .line 2816
    .line 2817
    new-instance v1, Lbq;

    .line 2818
    .line 2819
    invoke-direct {v1, v0, v11}, Lbq;-><init>(Ldx1;I)V

    .line 2820
    .line 2821
    .line 2822
    :try_start_4
    iget-object v0, v0, Ldx1;->a:Landroid/content/Context;

    .line 2823
    .line 2824
    new-instance v3, Landroid/content/IntentFilter;

    .line 2825
    .line 2826
    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 2827
    .line 2828
    .line 2829
    const-string v4, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    .line 2830
    .line 2831
    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2832
    .line 2833
    .line 2834
    const-string v4, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    .line 2835
    .line 2836
    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2837
    .line 2838
    .line 2839
    const/4 v4, 0x2

    .line 2840
    invoke-virtual {v0, v1, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 2841
    .line 2842
    .line 2843
    goto :goto_44

    .line 2844
    :catchall_2
    move-exception v0

    .line 2845
    invoke-static {v0}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 2846
    .line 2847
    .line 2848
    :goto_44
    new-instance v0, Luz;

    .line 2849
    .line 2850
    invoke-direct {v0, v2}, Luz;-><init>(Lbtm/m/auraplayer/AuraApplication;)V

    .line 2851
    .line 2852
    .line 2853
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->o:Luz;

    .line 2854
    .line 2855
    new-instance v0, Lrv;

    .line 2856
    .line 2857
    const/4 v5, 0x0

    .line 2858
    invoke-direct {v0, v2, v5}, Lrv;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 2859
    .line 2860
    .line 2861
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->p:Lrv;

    .line 2862
    .line 2863
    new-instance v0, Lui3;

    .line 2864
    .line 2865
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 2866
    .line 2867
    .line 2868
    const-string v1, "aura.library"

    .line 2869
    .line 2870
    invoke-virtual {v2, v1, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 2871
    .line 2872
    .line 2873
    move-result-object v1

    .line 2874
    iput-object v1, v0, Lui3;->a:Landroid/content/SharedPreferences;

    .line 2875
    .line 2876
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2877
    .line 2878
    .line 2879
    move-result-object v1

    .line 2880
    invoke-static {v1}, Lxl2;->Z(Ljava/lang/Object;)Lb55;

    .line 2881
    .line 2882
    .line 2883
    move-result-object v1

    .line 2884
    iput-object v1, v0, Lui3;->b:Lb55;

    .line 2885
    .line 2886
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 2887
    .line 2888
    .line 2889
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->D:Lui3;

    .line 2890
    .line 2891
    new-instance v0, Ljw3;

    .line 2892
    .line 2893
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 2894
    .line 2895
    .line 2896
    new-instance v1, Ljava/io/File;

    .line 2897
    .line 2898
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 2899
    .line 2900
    .line 2901
    move-result-object v3

    .line 2902
    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 2903
    .line 2904
    .line 2905
    move-result-object v3

    .line 2906
    const-string v4, "lyric_bookmarks.json"

    .line 2907
    .line 2908
    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2909
    .line 2910
    .line 2911
    iput-object v1, v0, Ljw3;->j:Ljava/lang/Object;

    .line 2912
    .line 2913
    new-instance v1, Ljava/util/ArrayList;

    .line 2914
    .line 2915
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2916
    .line 2917
    .line 2918
    iput-object v1, v0, Ljw3;->k:Ljava/lang/Object;

    .line 2919
    .line 2920
    new-instance v1, Ljava/util/ArrayList;

    .line 2921
    .line 2922
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2923
    .line 2924
    .line 2925
    iput-object v1, v0, Ljw3;->l:Ljava/lang/Object;

    .line 2926
    .line 2927
    new-instance v1, Ly45;

    .line 2928
    .line 2929
    const/4 v5, 0x0

    .line 2930
    invoke-direct {v1, v5}, Ly45;-><init>(I)V

    .line 2931
    .line 2932
    .line 2933
    iput-object v1, v0, Ljw3;->m:Ljava/lang/Object;

    .line 2934
    .line 2935
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->E:Ljw3;

    .line 2936
    .line 2937
    new-instance v0, Lho3;

    .line 2938
    .line 2939
    const/4 v11, 0x1

    .line 2940
    invoke-direct {v0, v2, v11}, Lho3;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 2941
    .line 2942
    .line 2943
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->F:Lho3;

    .line 2944
    .line 2945
    new-instance v0, Lho3;

    .line 2946
    .line 2947
    invoke-direct {v0, v2, v5}, Lho3;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 2948
    .line 2949
    .line 2950
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->G:Lho3;

    .line 2951
    .line 2952
    new-instance v0, Lpo3;

    .line 2953
    .line 2954
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 2955
    .line 2956
    .line 2957
    const-string v1, "aura.session"

    .line 2958
    .line 2959
    invoke-virtual {v2, v1, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 2960
    .line 2961
    .line 2962
    move-result-object v1

    .line 2963
    iput-object v1, v0, Lpo3;->a:Landroid/content/SharedPreferences;

    .line 2964
    .line 2965
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 2966
    .line 2967
    .line 2968
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->H:Lpo3;

    invoke-static/range {v2 .. v2}, Laurabuyfix/LoginVault;->onAppCreate(Ljava/lang/Object;)V

    .line 2969
    .line 2970
    invoke-virtual {v2}, Lbtm/m/auraplayer/AuraApplication;->w()Lpo3;

    .line 2971
    .line 2972
    .line 2973
    move-result-object v0

    .line 2974
    const-string v1, "cookie"

    .line 2975
    .line 2976
    invoke-virtual {v0, v1}, Lpo3;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 2977
    .line 2978
    .line 2979
    move-result-object v0

    .line 2980
    invoke-static {v0}, Lmm2;->y(Ljava/lang/String;)Lbi4;

    .line 2981
    .line 2982
    .line 2983
    move-result-object v0

    .line 2984
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->R:Lbi4;

    .line 2985
    .line 2986
    iget-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->R:Lbi4;

    .line 2987
    .line 2988
    invoke-virtual {v0}, Lbi4;->b()Lhr6;

    .line 2989
    .line 2990
    .line 2991
    move-result-object v1

    .line 2992
    if-eqz v1, :cond_66

    .line 2993
    .line 2994
    iget-object v1, v1, Lhr6;->d:Ljava/lang/String;

    .line 2995
    .line 2996
    if-nez v1, :cond_67

    .line 2997
    .line 2998
    :cond_66
    iget-object v1, v0, Lbi4;->c:Ljava/lang/String;

    .line 2999
    .line 3000
    :cond_67
    iput-object v1, v2, Lbtm/m/auraplayer/AuraApplication;->S:Ljava/lang/String;

    .line 3001
    .line 3002
    const-string v0, "aura.cloud"

    .line 3003
    .line 3004
    const/4 v5, 0x0

    .line 3005
    invoke-virtual {v2, v0, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 3006
    .line 3007
    .line 3008
    move-result-object v0

    .line 3009
    const-string v1, "endpoint"

    .line 3010
    .line 3011
    const-string v3, ""

    .line 3012
    .line 3013
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 3014
    .line 3015
    .line 3016
    move-result-object v0

    .line 3017
    if-nez v0, :cond_68

    .line 3018
    .line 3019
    const-string v0, ""

    .line 3020
    .line 3021
    :cond_68
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->T:Ljava/lang/String;

    .line 3022
    .line 3023
    new-instance v7, Lpz;

    .line 3024
    .line 3025
    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    .line 3026
    .line 3027
    .line 3028
    move-result-object v0

    .line 3029
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3030
    .line 3031
    .line 3032
    const-string v1, "cloud-metadata"

    .line 3033
    .line 3034
    invoke-static {v0, v1}, Li42;->K0(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    .line 3035
    .line 3036
    .line 3037
    move-result-object v0

    .line 3038
    sget-object v1, Luw0;->p:Luw0;

    .line 3039
    .line 3040
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 3041
    .line 3042
    .line 3043
    iput-object v0, v7, Lpz;->b:Ljava/lang/Object;

    .line 3044
    .line 3045
    iput-object v1, v7, Lpz;->c:Ljava/lang/Object;

    .line 3046
    .line 3047
    const-wide/32 v0, 0x2000000

    .line 3048
    .line 3049
    .line 3050
    iput-wide v0, v7, Lpz;->a:J

    .line 3051
    .line 3052
    new-instance v0, Lhq4;

    .line 3053
    .line 3054
    new-instance v1, Lpt;

    .line 3055
    .line 3056
    const/4 v3, 0x5

    .line 3057
    invoke-direct {v1, v2, v3}, Lpt;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3058
    .line 3059
    .line 3060
    new-instance v3, Lpt;

    .line 3061
    .line 3062
    const/4 v4, 0x7

    .line 3063
    invoke-direct {v3, v2, v4}, Lpt;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3064
    .line 3065
    .line 3066
    const/4 v4, 0x4

    .line 3067
    invoke-direct {v0, v1, v3, v7, v4}, Lhq4;-><init>(Llc2;Llc2;Lpz;I)V

    .line 3068
    .line 3069
    .line 3070
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->I:Lhq4;

    .line 3071
    .line 3072
    const-string v0, "aura.cloud"

    .line 3073
    .line 3074
    const/4 v5, 0x0

    .line 3075
    invoke-virtual {v2, v0, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 3076
    .line 3077
    .line 3078
    move-result-object v0

    .line 3079
    const-string v1, "qqEndpoint"

    .line 3080
    .line 3081
    const-string v3, ""

    .line 3082
    .line 3083
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 3084
    .line 3085
    .line 3086
    move-result-object v1

    .line 3087
    if-nez v1, :cond_69

    .line 3088
    .line 3089
    const-string v1, ""

    .line 3090
    .line 3091
    :cond_69
    iput-object v1, v2, Lbtm/m/auraplayer/AuraApplication;->N:Ljava/lang/String;

    .line 3092
    .line 3093
    const-string v1, "qqUin"

    .line 3094
    .line 3095
    const-string v3, ""

    .line 3096
    .line 3097
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 3098
    .line 3099
    .line 3100
    move-result-object v0

    .line 3101
    if-nez v0, :cond_6a

    .line 3102
    .line 3103
    const-string v0, ""

    .line 3104
    .line 3105
    :cond_6a
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->O:Ljava/lang/String;

    .line 3106
    .line 3107
    const-string v0, "aura.cloud"

    .line 3108
    .line 3109
    const/4 v5, 0x0

    .line 3110
    invoke-virtual {v2, v0, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 3111
    .line 3112
    .line 3113
    move-result-object v0

    .line 3114
    const-string v1, "qqUserId"

    .line 3115
    .line 3116
    const-wide/16 v3, 0x0

    .line 3117
    .line 3118
    invoke-interface {v0, v1, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 3119
    .line 3120
    .line 3121
    move-result-wide v5

    .line 3122
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 3123
    .line 3124
    .line 3125
    move-result-object v1

    .line 3126
    cmp-long v5, v5, v3

    .line 3127
    .line 3128
    if-lez v5, :cond_6b

    .line 3129
    .line 3130
    goto :goto_45

    .line 3131
    :cond_6b
    const/4 v1, 0x0

    .line 3132
    :goto_45
    if-eqz v1, :cond_6f

    .line 3133
    .line 3134
    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    .line 3135
    .line 3136
    .line 3137
    move-result-wide v5

    .line 3138
    const-string v1, "qqNickname"

    .line 3139
    .line 3140
    const-string v8, ""

    .line 3141
    .line 3142
    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 3143
    .line 3144
    .line 3145
    move-result-object v1

    .line 3146
    if-nez v1, :cond_6c

    .line 3147
    .line 3148
    const-string v1, ""

    .line 3149
    .line 3150
    :cond_6c
    invoke-static {v1}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 3151
    .line 3152
    .line 3153
    move-result v8

    .line 3154
    if-eqz v8, :cond_6d

    .line 3155
    .line 3156
    const-string v1, "QQ "

    .line 3157
    .line 3158
    invoke-static {v1, v5, v6}, Lj81;->k(Ljava/lang/String;J)Ljava/lang/String;

    .line 3159
    .line 3160
    .line 3161
    move-result-object v1

    .line 3162
    :cond_6d
    const-string v8, "qqAvatar"

    .line 3163
    .line 3164
    const-string v9, ""

    .line 3165
    .line 3166
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 3167
    .line 3168
    .line 3169
    move-result-object v8

    .line 3170
    if-nez v8, :cond_6e

    .line 3171
    .line 3172
    const-string v8, ""

    .line 3173
    .line 3174
    :cond_6e
    new-instance v9, Lmq0;

    .line 3175
    .line 3176
    invoke-direct {v9, v5, v6, v1, v8}, Lmq0;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    .line 3177
    .line 3178
    .line 3179
    goto :goto_46

    .line 3180
    :cond_6f
    const/4 v9, 0x0

    .line 3181
    :goto_46
    invoke-virtual {v2}, Lbtm/m/auraplayer/AuraApplication;->w()Lpo3;

    .line 3182
    .line 3183
    .line 3184
    move-result-object v1

    .line 3185
    const-string v5, "qqCookie"

    .line 3186
    .line 3187
    invoke-virtual {v1, v5}, Lpo3;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 3188
    .line 3189
    .line 3190
    move-result-object v1

    .line 3191
    invoke-static {v1}, Lmm2;->y(Ljava/lang/String;)Lbi4;

    .line 3192
    .line 3193
    .line 3194
    move-result-object v1

    .line 3195
    iget-object v5, v1, Lbi4;->c:Ljava/lang/String;

    .line 3196
    .line 3197
    invoke-static {v5}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 3198
    .line 3199
    .line 3200
    move-result v6

    .line 3201
    if-nez v6, :cond_70

    .line 3202
    .line 3203
    if-eqz v9, :cond_70

    .line 3204
    .line 3205
    iget-wide v10, v9, Lmq0;->a:J

    .line 3206
    .line 3207
    cmp-long v3, v10, v3

    .line 3208
    .line 3209
    if-lez v3, :cond_70

    .line 3210
    .line 3211
    invoke-static {v1, v9, v5}, Lmm2;->d0(Lbi4;Lmq0;Ljava/lang/String;)Lbi4;

    .line 3212
    .line 3213
    .line 3214
    move-result-object v1

    .line 3215
    :cond_70
    iput-object v1, v2, Lbtm/m/auraplayer/AuraApplication;->Q:Lbi4;

    .line 3216
    .line 3217
    iget-object v1, v2, Lbtm/m/auraplayer/AuraApplication;->Q:Lbi4;

    .line 3218
    .line 3219
    invoke-virtual {v1}, Lbi4;->b()Lhr6;

    .line 3220
    .line 3221
    .line 3222
    move-result-object v3

    .line 3223
    if-eqz v3, :cond_71

    .line 3224
    .line 3225
    iget-object v3, v3, Lhr6;->d:Ljava/lang/String;

    .line 3226
    .line 3227
    if-nez v3, :cond_72

    .line 3228
    .line 3229
    :cond_71
    iget-object v3, v1, Lbi4;->c:Ljava/lang/String;

    .line 3230
    .line 3231
    :cond_72
    iput-object v3, v2, Lbtm/m/auraplayer/AuraApplication;->P:Ljava/lang/String;

    .line 3232
    .line 3233
    iget-object v1, v2, Lbtm/m/auraplayer/AuraApplication;->Q:Lbi4;

    .line 3234
    .line 3235
    invoke-virtual {v1}, Lbi4;->b()Lhr6;

    .line 3236
    .line 3237
    .line 3238
    move-result-object v1

    .line 3239
    if-eqz v1, :cond_73

    .line 3240
    .line 3241
    iget-wide v3, v1, Lhr6;->a:J

    .line 3242
    .line 3243
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 3244
    .line 3245
    .line 3246
    move-result-object v1

    .line 3247
    iput-object v1, v2, Lbtm/m/auraplayer/AuraApplication;->O:Ljava/lang/String;

    .line 3248
    .line 3249
    :cond_73
    invoke-virtual {v2}, Lbtm/m/auraplayer/AuraApplication;->w()Lpo3;

    .line 3250
    .line 3251
    .line 3252
    move-result-object v1

    .line 3253
    iget-object v3, v2, Lbtm/m/auraplayer/AuraApplication;->Q:Lbi4;

    .line 3254
    .line 3255
    invoke-static {v3}, Lmm2;->B(Lbi4;)Ljava/lang/String;

    .line 3256
    .line 3257
    .line 3258
    move-result-object v3

    .line 3259
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3260
    .line 3261
    .line 3262
    const-string v4, "qqCookie"

    .line 3263
    .line 3264
    invoke-virtual {v1, v4, v3}, Lpo3;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 3265
    .line 3266
    .line 3267
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 3268
    .line 3269
    .line 3270
    move-result-object v0

    .line 3271
    const-string v1, "qqUserId"

    .line 3272
    .line 3273
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 3274
    .line 3275
    .line 3276
    move-result-object v0

    .line 3277
    const-string v1, "qqNickname"

    .line 3278
    .line 3279
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 3280
    .line 3281
    .line 3282
    move-result-object v0

    .line 3283
    const-string v1, "qqAvatar"

    .line 3284
    .line 3285
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 3286
    .line 3287
    .line 3288
    move-result-object v0

    .line 3289
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3290
    .line 3291
    .line 3292
    new-instance v3, Lsq5;

    .line 3293
    .line 3294
    new-instance v4, Lpt;

    .line 3295
    .line 3296
    const/16 v0, 0x8

    .line 3297
    .line 3298
    invoke-direct {v4, v2, v0}, Lpt;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3299
    .line 3300
    .line 3301
    new-instance v5, Lpt;

    .line 3302
    .line 3303
    const/16 v0, 0x9

    .line 3304
    .line 3305
    invoke-direct {v5, v2, v0}, Lpt;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3306
    .line 3307
    .line 3308
    new-instance v6, Lpt;

    .line 3309
    .line 3310
    const/16 v1, 0xa

    .line 3311
    .line 3312
    invoke-direct {v6, v2, v1}, Lpt;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3313
    .line 3314
    .line 3315
    const/16 v8, 0x8

    .line 3316
    .line 3317
    invoke-direct/range {v3 .. v8}, Lsq5;-><init>(Llc2;Llc2;Llc2;Lpz;I)V

    .line 3318
    .line 3319
    .line 3320
    iput-object v3, v2, Lbtm/m/auraplayer/AuraApplication;->J:Lsq5;

    .line 3321
    .line 3322
    const-string v0, "aura.cloud"

    .line 3323
    .line 3324
    const/4 v5, 0x0

    .line 3325
    invoke-virtual {v2, v0, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 3326
    .line 3327
    .line 3328
    move-result-object v0

    .line 3329
    const-string v1, "kugouCookie"

    .line 3330
    .line 3331
    const-string v3, ""

    .line 3332
    .line 3333
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 3334
    .line 3335
    .line 3336
    move-result-object v1

    .line 3337
    if-nez v1, :cond_74

    .line 3338
    .line 3339
    const-string v1, ""

    .line 3340
    .line 3341
    :cond_74
    iput-object v1, v2, Lbtm/m/auraplayer/AuraApplication;->L:Ljava/lang/String;

    .line 3342
    .line 3343
    const-string v1, "kugouNickname"

    .line 3344
    .line 3345
    const-string v3, ""

    .line 3346
    .line 3347
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 3348
    .line 3349
    .line 3350
    move-result-object v1

    .line 3351
    if-nez v1, :cond_75

    .line 3352
    .line 3353
    const-string v1, ""

    .line 3354
    .line 3355
    :cond_75
    iput-object v1, v2, Lbtm/m/auraplayer/AuraApplication;->M:Ljava/lang/String;

    .line 3356
    .line 3357
    const-string v1, "kugouAvatar"

    .line 3358
    .line 3359
    const-string v3, ""

    .line 3360
    .line 3361
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 3362
    .line 3363
    .line 3364
    new-instance v0, Lvb3;

    .line 3365
    .line 3366
    new-instance v1, Lpt;

    .line 3367
    .line 3368
    const/16 v3, 0xb

    .line 3369
    .line 3370
    invoke-direct {v1, v2, v3}, Lpt;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3371
    .line 3372
    .line 3373
    invoke-direct {v0, v2, v1}, Lvb3;-><init>(Lbtm/m/auraplayer/AuraApplication;Lpt;)V

    .line 3374
    .line 3375
    .line 3376
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->K:Lvb3;

    .line 3377
    .line 3378
    sget-object v0, Lew2;->a:Lb55;

    .line 3379
    .line 3380
    invoke-virtual {v2}, Lbtm/m/auraplayer/AuraApplication;->x()Laz;

    .line 3381
    .line 3382
    .line 3383
    move-result-object v0

    .line 3384
    invoke-virtual {v0}, Laz;->t()Loh;

    .line 3385
    .line 3386
    .line 3387
    move-result-object v0

    .line 3388
    iget-object v0, v0, Loh;->z:Ljava/lang/String;

    .line 3389
    .line 3390
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3391
    .line 3392
    .line 3393
    sget-object v1, Lew2;->a:Lb55;

    .line 3394
    .line 3395
    invoke-virtual {v1, v0}, Lb55;->setValue(Ljava/lang/Object;)V

    .line 3396
    .line 3397
    .line 3398
    sget-boolean v0, Lew2;->d:Z

    .line 3399
    .line 3400
    if-eqz v0, :cond_76

    .line 3401
    .line 3402
    const/4 v5, 0x0

    .line 3403
    goto :goto_47

    .line 3404
    :cond_76
    const/4 v11, 0x1

    .line 3405
    sput-boolean v11, Lew2;->d:Z

    .line 3406
    .line 3407
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 3408
    .line 3409
    .line 3410
    move-result-object v0

    .line 3411
    new-instance v1, Ljava/lang/Thread;

    .line 3412
    .line 3413
    new-instance v3, Ldw2;

    .line 3414
    .line 3415
    const/4 v5, 0x0

    .line 3416
    invoke-direct {v3, v5}, Ldw2;-><init>(I)V

    .line 3417
    .line 3418
    .line 3419
    iput-object v0, v3, Ldw2;->j:Landroid/content/Context;

    .line 3420
    .line 3421
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 3422
    .line 3423
    .line 3424
    const-string v0, "I18n-asset-loader"

    .line 3425
    .line 3426
    invoke-direct {v1, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 3427
    .line 3428
    .line 3429
    invoke-virtual {v1, v11}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 3430
    .line 3431
    .line 3432
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 3433
    .line 3434
    .line 3435
    :goto_47
    new-instance v0, Lxd1;

    .line 3436
    .line 3437
    invoke-direct {v0, v2, v5}, Lxd1;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3438
    .line 3439
    .line 3440
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->r:Lxd1;

    .line 3441
    .line 3442
    new-instance v0, Lrv;

    .line 3443
    .line 3444
    const/4 v7, 0x3

    .line 3445
    invoke-direct {v0, v2, v7}, Lrv;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3446
    .line 3447
    .line 3448
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->s:Lrv;

    .line 3449
    .line 3450
    new-instance v0, Lrd1;

    .line 3451
    .line 3452
    iget-object v1, v2, Lbtm/m/auraplayer/AuraApplication;->r:Lxd1;

    .line 3453
    .line 3454
    if-eqz v1, :cond_78

    .line 3455
    .line 3456
    invoke-direct {v0, v2, v1}, Lrd1;-><init>(Lbtm/m/auraplayer/AuraApplication;Lxd1;)V

    .line 3457
    .line 3458
    .line 3459
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->t:Lrd1;

    .line 3460
    .line 3461
    new-instance v0, Lli0;

    .line 3462
    .line 3463
    const/4 v3, 0x4

    .line 3464
    invoke-direct {v0, v2, v3}, Lli0;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3465
    .line 3466
    .line 3467
    iput-object v0, v2, Lbtm/m/auraplayer/AuraApplication;->u:Lli0;

    .line 3468
    .line 3469
    new-instance v0, Le24;

    .line 3470
    .line 3471
    new-instance v1, Lpt;

    .line 3472
    .line 3473
    const/16 v3, 0xc

    .line 3474
    .line 3475
    invoke-direct {v1, v2, v3}, Lpt;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3476
    .line 3477
    .line 3478
    new-instance v3, Lpt;

    .line 3479
    .line 3480
    const/16 v4, 0xd

    .line 3481
    .line 3482
    invoke-direct {v3, v2, v4}, Lpt;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3483
    .line 3484
    .line 3485
    new-instance v4, Lpt;

    .line 3486
    .line 3487
    const/4 v5, 0x0

    .line 3488
    invoke-direct {v4, v2, v5}, Lpt;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3489
    .line 3490
    .line 3491
    new-instance v5, Lpt;

    .line 3492
    .line 3493
    const/4 v11, 0x1

    .line 3494
    invoke-direct {v5, v2, v11}, Lpt;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3495
    .line 3496
    .line 3497
    new-instance v6, Lpt;

    .line 3498
    .line 3499
    const/4 v8, 0x6

    .line 3500
    invoke-direct {v6, v2, v8}, Lpt;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3501
    .line 3502
    .line 3503
    move-object/from16 v185, v2

    .line 3504
    .line 3505
    move-object v2, v1

    .line 3506
    move-object/from16 v1, v185

    .line 3507
    .line 3508
    invoke-direct/range {v0 .. v6}, Le24;-><init>(Lbtm/m/auraplayer/AuraApplication;Lpt;Lpt;Lpt;Lpt;Lpt;)V

    .line 3509
    .line 3510
    .line 3511
    iput-object v0, v1, Lbtm/m/auraplayer/AuraApplication;->v:Le24;

    .line 3512
    .line 3513
    new-instance v0, Lev1;

    .line 3514
    .line 3515
    invoke-direct {v0, v1}, Lev1;-><init>(Lbtm/m/auraplayer/AuraApplication;)V

    .line 3516
    .line 3517
    .line 3518
    iput-object v0, v1, Lbtm/m/auraplayer/AuraApplication;->w:Lev1;

    .line 3519
    .line 3520
    new-instance v0, Lt62;

    .line 3521
    .line 3522
    invoke-virtual {v1}, Lbtm/m/auraplayer/AuraApplication;->j()Lev1;

    .line 3523
    .line 3524
    .line 3525
    move-result-object v2

    .line 3526
    invoke-direct {v0, v1, v2}, Lt62;-><init>(Lbtm/m/auraplayer/AuraApplication;Lev1;)V

    .line 3527
    .line 3528
    .line 3529
    iput-object v0, v1, Lbtm/m/auraplayer/AuraApplication;->x:Lt62;

    .line 3530
    .line 3531
    new-instance v0, Lxd1;

    .line 3532
    .line 3533
    const/4 v11, 0x1

    .line 3534
    invoke-direct {v0, v1, v11}, Lxd1;-><init>(Lbtm/m/auraplayer/AuraApplication;I)V

    .line 3535
    .line 3536
    .line 3537
    iput-object v0, v1, Lbtm/m/auraplayer/AuraApplication;->y:Lxd1;

    .line 3538
    .line 3539
    new-instance v0, Lo14;

    .line 3540
    .line 3541
    invoke-direct {v0, v1}, Lo14;-><init>(Lbtm/m/auraplayer/AuraApplication;)V

    .line 3542
    .line 3543
    .line 3544
    iput-object v0, v1, Lbtm/m/auraplayer/AuraApplication;->z:Lo14;

    .line 3545
    .line 3546
    new-instance v0, Lzu2;

    .line 3547
    .line 3548
    iget-object v2, v1, Lbtm/m/auraplayer/AuraApplication;->y:Lxd1;

    .line 3549
    .line 3550
    if-eqz v2, :cond_77

    .line 3551
    .line 3552
    invoke-direct {v0, v1, v2}, Lzu2;-><init>(Lbtm/m/auraplayer/AuraApplication;Lxd1;)V

    .line 3553
    .line 3554
    .line 3555
    iput-object v0, v1, Lbtm/m/auraplayer/AuraApplication;->A:Lzu2;

    .line 3556
    .line 3557
    iget-object v0, v1, Lbtm/m/auraplayer/AuraApplication;->V:Ll81;

    .line 3558
    .line 3559
    new-instance v2, Lrt;

    .line 3560
    .line 3561
    const/4 v5, 0x0

    .line 3562
    const/4 v11, 0x1

    .line 3563
    invoke-direct {v2, v1, v5, v11}, Lrt;-><init>(Lbtm/m/auraplayer/AuraApplication;Lm81;I)V

    .line 3564
    .line 3565
    .line 3566
    invoke-static {v0, v5, v5, v2, v7}, Lle0;->g0(Lx91;Lo91;Laa1;Lbd2;I)Lzp6;

    .line 3567
    .line 3568
    .line 3569
    invoke-static/range {p0 .. p0}, Laurabuyfix/StartupGuard;->install(Ljava/lang/Object;)V

    return-void

    .line 3570
    :cond_77
    const/4 v5, 0x0

    .line 3571
    const-string v0, "hyperIslandLyrics"

    .line 3572
    .line 3573
    invoke-static {v0}, Lf53;->c0(Ljava/lang/String;)V

    .line 3574
    .line 3575
    .line 3576
    throw v5

    .line 3577
    :cond_78
    const/4 v5, 0x0

    .line 3578
    const-string v0, "cutoutRing"

    .line 3579
    .line 3580
    invoke-static {v0}, Lf53;->c0(Ljava/lang/String;)V

    .line 3581
    .line 3582
    .line 3583
    throw v5

    .line 3584
    :catchall_3
    move-exception v0

    .line 3585
    monitor-exit v2

    .line 3586
    throw v0
.end method

.method public final onTrimMemory(I)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroid/app/Application;->onTrimMemory(I)V

    .line 2
    .line 3
    .line 4
    :try_start_0
    invoke-static {p0, p1}, Lbb4;->B(Lbtm/m/auraplayer/AuraApplication;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5
    .line 6
    .line 7
    return-void

    .line 8
    :catchall_0
    move-exception p0

    .line 9
    invoke-static {p0}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final p()Lvc0;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->l:Lvc0;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "llmTranslation"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final q()Le24;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->v:Le24;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "lyricsRepository"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final r()Lho3;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->F:Lho3;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "neteaseListenStore"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final s()Lli0;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->j:Lli0;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "nowPlaying"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final t()Lsq5;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->J:Lsq5;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "qq"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final u()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->O:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final v()Lhu5;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->m:Lhu5;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "rearPrivilege"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final w()Lpo3;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->H:Lpo3;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "session"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final x()Laz;
    .locals 0

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->q:Laz;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "settings"

    .line 7
    .line 8
    invoke-static {p0}, Lf53;->c0(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final y()Ljava/lang/String;
    .locals 9

    .line 1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->L:Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {p0}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    const-string p0, "guest"

    .line 18
    .line 19
    return-object p0

    .line 20
    :cond_0
    const/4 v0, 0x1

    .line 21
    new-array v1, v0, [C

    .line 22
    .line 23
    const/16 v2, 0x3b

    .line 24
    .line 25
    const/4 v3, 0x0

    .line 26
    aput-char v2, v1, v3

    .line 27
    .line 28
    invoke-static {p0, v1}, Lyr6;->X0(Ljava/lang/CharSequence;[C)Ljava/util/List;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    new-instance v2, Ljava/util/ArrayList;

    .line 33
    .line 34
    const/16 v4, 0xa

    .line 35
    .line 36
    invoke-static {v1, v4}, Lxx0;->s(Ljava/lang/Iterable;I)I

    .line 37
    .line 38
    .line 39
    move-result v4

    .line 40
    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 41
    .line 42
    .line 43
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    if-eqz v4, :cond_1

    .line 52
    .line 53
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    check-cast v4, Ljava/lang/String;

    .line 58
    .line 59
    invoke-static {v4}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 60
    .line 61
    .line 62
    move-result-object v4

    .line 63
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v4

    .line 67
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 72
    .line 73
    .line 74
    move-result v1

    .line 75
    move v4, v3

    .line 76
    :cond_2
    const/4 v5, 0x0

    .line 77
    if-ge v4, v1, :cond_3

    .line 78
    .line 79
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v6

    .line 83
    add-int/lit8 v4, v4, 0x1

    .line 84
    .line 85
    move-object v7, v6

    .line 86
    check-cast v7, Ljava/lang/String;

    .line 87
    .line 88
    const-string v8, "userid="

    .line 89
    .line 90
    invoke-static {v7, v8, v3}, Lfs6;->x0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 91
    .line 92
    .line 93
    move-result v7

    .line 94
    if-eqz v7, :cond_2

    .line 95
    .line 96
    goto :goto_1

    .line 97
    :cond_3
    move-object v6, v5

    .line 98
    :goto_1
    check-cast v6, Ljava/lang/String;

    .line 99
    .line 100
    if-eqz v6, :cond_4

    .line 101
    .line 102
    const/16 v1, 0x3d

    .line 103
    .line 104
    invoke-static {v6, v1, v6}, Lyr6;->Z0(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v1

    .line 108
    invoke-static {v1}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v5

    .line 116
    :cond_4
    const-string v1, ""

    .line 117
    .line 118
    if-nez v5, :cond_5

    .line 119
    .line 120
    move-object v5, v1

    .line 121
    :cond_5
    invoke-static {v5}, Lyr6;->L0(Ljava/lang/CharSequence;)Z

    .line 122
    .line 123
    .line 124
    move-result v2

    .line 125
    if-nez v2, :cond_6

    .line 126
    .line 127
    const-string p0, "k"

    .line 128
    .line 129
    invoke-virtual {p0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object p0

    .line 133
    return-object p0

    .line 134
    :cond_6
    const-string v2, "SHA-256"

    .line 135
    .line 136
    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 137
    .line 138
    .line 139
    move-result-object v2

    .line 140
    sget-object v4, Loo0;->a:Ljava/nio/charset/Charset;

    .line 141
    .line 142
    invoke-virtual {p0, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 143
    .line 144
    .line 145
    move-result-object p0

    .line 146
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 147
    .line 148
    .line 149
    invoke-virtual {v2, p0}, Ljava/security/MessageDigest;->digest([B)[B

    .line 150
    .line 151
    .line 152
    move-result-object p0

    .line 153
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 154
    .line 155
    .line 156
    invoke-static {v1}, Ltj4;->u(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    .line 158
    .line 159
    move-result-object v2

    .line 160
    array-length v4, p0

    .line 161
    move v5, v3

    .line 162
    :goto_2
    if-ge v3, v4, :cond_8

    .line 163
    .line 164
    aget-byte v6, p0, v3

    .line 165
    .line 166
    add-int/2addr v5, v0

    .line 167
    if-le v5, v0, :cond_7

    .line 168
    .line 169
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 170
    .line 171
    .line 172
    :cond_7
    invoke-static {v6}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 173
    .line 174
    .line 175
    move-result-object v6

    .line 176
    filled-new-array {v6}, [Ljava/lang/Object;

    .line 177
    .line 178
    .line 179
    move-result-object v6

    .line 180
    invoke-static {v6, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    move-result-object v6

    .line 184
    const-string v7, "%02x"

    .line 185
    .line 186
    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object v6

    .line 190
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 191
    .line 192
    .line 193
    add-int/lit8 v3, v3, 0x1

    .line 194
    .line 195
    goto :goto_2

    .line 196
    :cond_8
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 197
    .line 198
    .line 199
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object p0

    .line 203
    const/16 v0, 0xc

    .line 204
    .line 205
    invoke-static {v0, p0}, Lyr6;->j1(ILjava/lang/String;)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object p0

    .line 209
    const-string v0, "c"

    .line 210
    .line 211
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object p0

    .line 215
    return-object p0
.end method

.method public final z()Ljava/lang/String;
    .locals 7

    .line 1
    iget-object v0, p0, Lbtm/m/auraplayer/AuraApplication;->R:Lbi4;

    .line 2
    .line 3
    invoke-virtual {v0}, Lbi4;->b()Lhr6;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    iget-wide v0, v0, Lhr6;->a:J

    .line 10
    .line 11
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    const-wide/16 v3, 0x0

    .line 16
    .line 17
    cmp-long v0, v0, v3

    .line 18
    .line 19
    if-lez v0, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    const/4 v2, 0x0

    .line 23
    :goto_0
    if-eqz v2, :cond_1

    .line 24
    .line 25
    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    .line 26
    .line 27
    .line 28
    move-result-wide v0

    .line 29
    const-string p0, "u"

    .line 30
    .line 31
    invoke-static {p0, v0, v1}, Lj81;->k(Ljava/lang/String;J)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    :cond_1
    iget-object p0, p0, Lbtm/m/auraplayer/AuraApplication;->S:Ljava/lang/String;

    .line 37
    .line 38
    invoke-static {p0}, Lyr6;->l1(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    if-lez v0, :cond_4

    .line 51
    .line 52
    const-string v0, "SHA-256"

    .line 53
    .line 54
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    sget-object v1, Loo0;->a:Ljava/nio/charset/Charset;

    .line 59
    .line 60
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 72
    .line 73
    .line 74
    const-string v0, ""

    .line 75
    .line 76
    invoke-static {v0}, Ltj4;->u(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    array-length v2, p0

    .line 81
    const/4 v3, 0x0

    .line 82
    move v4, v3

    .line 83
    :goto_1
    if-ge v3, v2, :cond_3

    .line 84
    .line 85
    aget-byte v5, p0, v3

    .line 86
    .line 87
    const/4 v6, 0x1

    .line 88
    add-int/2addr v4, v6

    .line 89
    if-le v4, v6, :cond_2

    .line 90
    .line 91
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 92
    .line 93
    .line 94
    :cond_2
    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    filled-new-array {v5}, [Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v5

    .line 102
    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v5

    .line 106
    const-string v6, "%02x"

    .line 107
    .line 108
    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v5

    .line 112
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 113
    .line 114
    .line 115
    add-int/lit8 v3, v3, 0x1

    .line 116
    .line 117
    goto :goto_1

    .line 118
    :cond_3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    const/16 v0, 0xc

    .line 126
    .line 127
    invoke-static {v0, p0}, Lyr6;->j1(ILjava/lang/String;)Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    const-string v0, "c"

    .line 132
    .line 133
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    return-object p0

    .line 138
    :cond_4
    const-string p0, "guest"

    .line 139
    .line 140
    return-object p0
.end method
