.class public final Laurabuyfix/SettingsWidgetItem;
.super Ljava/lang/Object;
.source "r8-map-id-0f75c16ffae9f7d4a9c42e2c89c42ab41df020adb6fd62f14396668bb093b1d0"

# interfaces
.implements Lcd2;


# instance fields
.field public final synthetic i:I

.field public synthetic j:Lnc2;

.field public synthetic k:Z

.field public synthetic l:Lsb6;

.field public synthetic m:Z


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Laurabuyfix/SettingsWidgetItem;->i:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Laurabuyfix/SettingsWidgetItem;->i:I

    .line 4
    .line 5
    sget-object v2, Ltb7;->a:Ltb7;

    .line 6
    .line 7
    const/16 v3, 0x10

    .line 8
    .line 9
    const/4 v4, 0x0

    .line 10
    const/4 v5, 0x1

    .line 11
    packed-switch v1, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    iget-object v1, v0, Laurabuyfix/SettingsWidgetItem;->j:Lnc2;

    .line 15
    .line 16
    iget-boolean v6, v0, Laurabuyfix/SettingsWidgetItem;->k:Z

    .line 17
    .line 18
    iget-object v7, v0, Laurabuyfix/SettingsWidgetItem;->l:Lsb6;

    .line 19
    .line 20
    iget-boolean v0, v0, Laurabuyfix/SettingsWidgetItem;->m:Z

    .line 21
    .line 22
    move-object/from16 v8, p1

    .line 23
    .line 24
    check-cast v8, Lxe3;

    .line 25
    .line 26
    move-object/from16 v14, p2

    .line 27
    .line 28
    check-cast v14, Lyd2;

    .line 29
    .line 30
    move-object/from16 v9, p3

    .line 31
    .line 32
    check-cast v9, Ljava/lang/Integer;

    .line 33
    .line 34
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    .line 35
    .line 36
    .line 37
    move-result v9

    .line 38
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    and-int/lit8 v8, v9, 0x11

    .line 42
    .line 43
    if-eq v8, v3, :cond_0

    .line 44
    .line 45
    move v3, v5

    .line 46
    goto :goto_0

    .line 47
    :cond_0
    move v3, v4

    .line 48
    :goto_0
    and-int/2addr v5, v9

    .line 49
    invoke-virtual {v14, v5, v3}, Lyd2;->U(IZ)Z

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    if-eqz v3, :cond_8

    .line 54
    .line 55
    const-string v3, "desktop_widgets"

    .line 56
    .line 57
    const-string v5, "\u684c\u9762\u5c0f\u90e8\u4ef6"

    .line 58
    .line 59
    invoke-static {v3, v5}, Lrm2;->e0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v9

    .line 63
    sget-object v3, Lxl2;->c:Lge7;

    .line 64
    .line 65
    if-nez v3, :cond_1

    .line 66
    .line 67
    new-instance v15, Lge7;

    .line 68
    .line 69
    sget-object v17, Liv6;->j:Liv6;

    .line 70
    .line 71
    const/16 v19, 0x0

    .line 72
    .line 73
    const/16 v20, 0xff8

    .line 74
    .line 75
    const-string v16, "Widget"

    .line 76
    .line 77
    const-string v18, "?[v&V+[[9`)`%`QHtBNAVI&l9%h,3[i7C<Bh{8,{.[<Oq0yG~oSg0#](p!6:T9E-f]3Ft8fyh(|8|WVZ_U)!-E%!4,!!}%Y^U-Wxo%cN.svP,&@#Pm!!j=!!1#Xg[#4Ou0GOfy5(ym-bhP=%:.a#Gx%h2#%5VZ+_r~q(Q50/M#v.`\'m8&!+3#!V\'j9:%358Wr/O_M12plg9%.,#P^)jrV!UnyDO#e[j)@:M5HWHx_g)!=%%~o!Q9T9P,IxF:I0z?ES31o:P,&P)!dC%!fCsw&!.#k.gk=%#P)!=%!!=!P#1Y<!gD#P<[#sH6LXR9@#t3uYKm#P`!0m%~t,0mQ9`!0mI%#5K+2!H#v.5UTLh?/X5p5Q(),,ll5MRg&!}%o:U-(phh835bY#}%o:U-Gx#P/#,,k>9MCEz*mn~EH)v.4(QLua\'PT\'CGh7;_u;jBf?&ST\'CGh7{oSg|%o:U-Nx`hT2Eb>%#-o:U-Ix#P*!U\'GG,8&b7RjBd?QRz(ZRh7{oSg;%35FZ(wD]42U_fi>,35FZ!wiD,~z(ZRh78_m;NC?E@%U\'GG,8jr&~^:=,ljX#g]p5.bsQr1E)O?xR6i[^s5SRo7Yp]l9KyV)ZPt,<o7Ypl>CMjh8-wuVRN7~jml5MXga%>I/GS2Cs#(TL}ahP@!>#FZ!wF.C(Tp==-6Vy&Z!wuD,~@!m:E-#w{.x,|J}S/6ayVZHx0P*!A!o:U-Zu7hw,;EORG.k:U-Ix#P*!U\'CGh7,pe;lB*@KTZ5CGh7~oSg1!v.4(QLK?[T.b[h^\',,ll5MRg&!}%o:U-Nx`hT2Gb>%#-o:U-Ix#P*!U\'GG,8&b6%DAd?QRz(ZRh7{oSgfG(<G0xU\'GCC~omg9%]:~+1lrIwK<]?(<M3h?(+E_%R7-niWua(P(!9!|!@#U-lr5~J7?!"

    .line 78
    .line 79
    invoke-direct/range {v15 .. v20}, Lge7;-><init>(Ljava/lang/String;Liv6;Ljava/lang/String;II)V

    .line 80
    .line 81
    .line 82
    sput-object v15, Lxl2;->c:Lge7;

    .line 83
    .line 84
    move-object v3, v15

    .line 85
    :cond_1
    invoke-static {v3}, Ljv6;->a(Lge7;)Lxy2;

    .line 86
    .line 87
    .line 88
    move-result-object v3

    .line 89
    const-wide v10, -0xcb7f0400000000L    # -5.62433193679873E304

    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    invoke-static {v7, v0, v3, v10, v11}, Ln74;->a0(Lsb6;ZLxy2;J)Lj21;

    .line 95
    .line 96
    .line 97
    move-result-object v12

    .line 98
    invoke-virtual {v14, v1}, Lyd2;->g(Ljava/lang/Object;)Z

    .line 99
    .line 100
    .line 101
    move-result v3

    .line 102
    invoke-virtual {v14}, Lyd2;->R()Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v5

    .line 106
    sget-object v8, Ly31;->a:Ly50;

    .line 107
    .line 108
    if-nez v3, :cond_2

    .line 109
    .line 110
    if-ne v5, v8, :cond_3

    .line 111
    .line 112
    :cond_2
    new-instance v5, Ldc6;

    .line 113
    .line 114
    const/16 v3, 0xa

    .line 115
    .line 116
    invoke-direct {v5, v3}, Ldc6;-><init>(I)V

    .line 117
    .line 118
    .line 119
    iput-object v1, v5, Ldc6;->j:Lnc2;

    .line 120
    .line 121
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 122
    .line 123
    .line 124
    invoke-virtual {v14, v5}, Lyd2;->m0(Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    :cond_3
    move-object v13, v5

    .line 128
    check-cast v13, Llc2;

    .line 129
    .line 130
    const/4 v15, 0x0

    .line 131
    const/16 v16, 0x6

    .line 132
    .line 133
    const/4 v10, 0x0

    .line 134
    const/4 v11, 0x0

    .line 135
    invoke-static/range {v9 .. v16}, Lh21;->d(Ljava/lang/String;Ljava/lang/String;ZLbd2;Llc2;Lyd2;II)V

    .line 136
    .line 137
    .line 138
    if-eqz v6, :cond_7

    .line 139
    .line 140
    const v3, 0x168db48d

    .line 141
    .line 142
    .line 143
    invoke-virtual {v14, v3}, Lyd2;->d0(I)V

    .line 144
    .line 145
    .line 146
    const-string v3, "rear_screen"

    .line 147
    .line 148
    const-string v5, "\u80cc\u5c4f"

    .line 149
    .line 150
    invoke-static {v3, v5}, Lrm2;->e0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v9

    .line 154
    sget-object v3, Lyl2;->d:Lge7;

    .line 155
    .line 156
    if-nez v3, :cond_4

    .line 157
    .line 158
    new-instance v15, Lge7;

    .line 159
    .line 160
    sget-object v17, Liv6;->j:Liv6;

    .line 161
    .line 162
    const/16 v19, 0x0

    .line 163
    .line 164
    const/16 v20, 0xff8

    .line 165
    .line 166
    const-string v16, "RearScreen"

    .line 167
    .line 168
    const-string v18, "=[3&-1l49@!5):r([A}P*#i._+0OutP+@\'Wh0#FJ`!6:&!fEg*IKfa3i&w:4K</![[#!yy%~=%k.T!(iL0uDSP&%+#P.=!^U*!xG!!A\'(##4-%o+>E6RTS#!E5!!h-t?:o=[@*+Kt3M!+Kd5*-CC>!%-f=d&G7:.8!G74].(ua0!|S;AHJ|QBFIEQ%b.Z&q?dUVPN.e#A/dj&k|Alrk#@1<043rD4!<\'RmH#f(i4GW+_b9M#17&kC<~[s)U`C[7&n<|Sl1/bdSqKPPv&>_Gh-*x[R&.1F:r,cuF:S2#s{Q^2dtj1v3u!k*m(fP6%i4&*=[5~:#?8;tj*T?[S9A\'b[Q>1u#J1*1@hq1{(;Qo(fQe0f6lgf(p~v%r1NVGWuaDPW&m<_k_Lxb)ZvuY%Y3~j>UCMWhX-`xVR.7rMhkzKyVH-"

    .line 169
    .line 170
    invoke-direct/range {v15 .. v20}, Lge7;-><init>(Ljava/lang/String;Liv6;Ljava/lang/String;II)V

    .line 171
    .line 172
    .line 173
    sput-object v15, Lyl2;->d:Lge7;

    .line 174
    .line 175
    move-object v3, v15

    .line 176
    :cond_4
    invoke-static {v3}, Ljv6;->a(Lge7;)Lxy2;

    .line 177
    .line 178
    .line 179
    move-result-object v3

    .line 180
    const-wide v5, -0xe333c800000000L

    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    invoke-static {v7, v0, v3, v5, v6}, Ln74;->a0(Lsb6;ZLxy2;J)Lj21;

    .line 186
    .line 187
    .line 188
    move-result-object v12

    .line 189
    invoke-virtual {v14, v1}, Lyd2;->g(Ljava/lang/Object;)Z

    .line 190
    .line 191
    .line 192
    move-result v0

    .line 193
    invoke-virtual {v14}, Lyd2;->R()Ljava/lang/Object;

    .line 194
    .line 195
    .line 196
    move-result-object v3

    .line 197
    if-nez v0, :cond_5

    .line 198
    .line 199
    if-ne v3, v8, :cond_6

    .line 200
    .line 201
    :cond_5
    new-instance v3, Ldc6;

    .line 202
    .line 203
    const/16 v0, 0xb

    .line 204
    .line 205
    invoke-direct {v3, v0}, Ldc6;-><init>(I)V

    .line 206
    .line 207
    .line 208
    iput-object v1, v3, Ldc6;->j:Lnc2;

    .line 209
    .line 210
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 211
    .line 212
    .line 213
    invoke-virtual {v14, v3}, Lyd2;->m0(Ljava/lang/Object;)V

    .line 214
    .line 215
    .line 216
    :cond_6
    move-object v13, v3

    .line 217
    check-cast v13, Llc2;

    .line 218
    .line 219
    const/4 v15, 0x0

    .line 220
    const/16 v16, 0x6

    .line 221
    .line 222
    const/4 v10, 0x0

    .line 223
    const/4 v11, 0x0

    .line 224
    invoke-static/range {v9 .. v16}, Lh21;->d(Ljava/lang/String;Ljava/lang/String;ZLbd2;Llc2;Lyd2;II)V

    .line 225
    .line 226
    .line 227
    invoke-virtual {v14, v4}, Lyd2;->q(Z)V

    .line 228
    .line 229
    .line 230
    goto :goto_1

    .line 231
    :cond_7
    const v0, 0x16918491

    .line 232
    .line 233
    .line 234
    invoke-virtual {v14, v0}, Lyd2;->d0(I)V

    .line 235
    .line 236
    .line 237
    invoke-virtual {v14, v4}, Lyd2;->q(Z)V

    .line 238
    .line 239
    .line 240
    goto :goto_1

    .line 241
    :cond_8
    invoke-virtual {v14}, Lyd2;->X()V

    .line 242
    .line 243
    .line 244
    :goto_1
    return-object v2

    .line 245
    :pswitch_0
    iget-object v1, v0, Laurabuyfix/SettingsWidgetItem;->j:Lnc2;

    .line 246
    .line 247
    iget-boolean v6, v0, Laurabuyfix/SettingsWidgetItem;->k:Z

    .line 248
    .line 249
    iget-object v7, v0, Laurabuyfix/SettingsWidgetItem;->l:Lsb6;

    .line 250
    .line 251
    iget-boolean v0, v0, Laurabuyfix/SettingsWidgetItem;->m:Z

    .line 252
    .line 253
    move-object/from16 v8, p1

    .line 254
    .line 255
    check-cast v8, Lxe3;

    .line 256
    .line 257
    move-object/from16 v9, p2

    .line 258
    .line 259
    check-cast v9, Lyd2;

    .line 260
    .line 261
    move-object/from16 v10, p3

    .line 262
    .line 263
    check-cast v10, Ljava/lang/Integer;

    .line 264
    .line 265
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    .line 266
    .line 267
    .line 268
    move-result v10

    .line 269
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 270
    .line 271
    .line 272
    and-int/lit8 v8, v10, 0x11

    .line 273
    .line 274
    if-eq v8, v3, :cond_9

    .line 275
    .line 276
    move v4, v5

    .line 277
    :cond_9
    and-int/lit8 v3, v10, 0x1

    .line 278
    .line 279
    invoke-virtual {v9, v3, v4}, Lyd2;->U(IZ)Z

    .line 280
    .line 281
    .line 282
    move-result v3

    .line 283
    if-eqz v3, :cond_a

    .line 284
    .line 285
    sget-object v3, Lhf4;->b:Lhf4;

    .line 286
    .line 287
    const/high16 v4, 0x3f800000    # 1.0f

    .line 288
    .line 289
    invoke-static {v3, v4}, Lbh6;->g(Lkf4;F)Lkf4;

    .line 290
    .line 291
    .line 292
    move-result-object v3

    .line 293
    new-instance v11, Li35;

    .line 294
    .line 295
    const/4 v4, 0x0

    .line 296
    invoke-direct {v11, v4, v4, v4, v4}, Li35;-><init>(FFFF)V

    .line 297
    .line 298
    .line 299
    new-instance v4, Laurabuyfix/SettingsWidgetItem;

    .line 300
    .line 301
    invoke-direct {v4, v5}, Laurabuyfix/SettingsWidgetItem;-><init>(I)V

    .line 302
    .line 303
    .line 304
    iput-object v1, v4, Laurabuyfix/SettingsWidgetItem;->j:Lnc2;

    .line 305
    .line 306
    iput-boolean v6, v4, Laurabuyfix/SettingsWidgetItem;->k:Z

    .line 307
    .line 308
    iput-object v7, v4, Laurabuyfix/SettingsWidgetItem;->l:Lsb6;

    .line 309
    .line 310
    iput-boolean v0, v4, Laurabuyfix/SettingsWidgetItem;->m:Z

    .line 311
    .line 312
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 313
    .line 314
    .line 315
    const v0, -0x3b29d5ef

    .line 316
    .line 317
    .line 318
    invoke-static {v0, v4, v9}, Lf53;->Y(ILxc2;Lyd2;)Lj21;

    .line 319
    .line 320
    .line 321
    move-result-object v17

    .line 322
    const v19, 0x300001b6

    .line 323
    .line 324
    .line 325
    const/16 v20, 0x1f8

    .line 326
    .line 327
    const/high16 v10, 0x41b40000    # 22.5f

    .line 328
    .line 329
    const/4 v12, 0x0

    .line 330
    const/4 v13, 0x0

    .line 331
    const/4 v14, 0x0

    .line 332
    const/4 v15, 0x0

    .line 333
    const/16 v16, 0x0

    .line 334
    .line 335
    move-object/from16 v18, v9

    .line 336
    .line 337
    move-object v9, v3

    .line 338
    invoke-static/range {v9 .. v20}, Lt56;->a(Lkf4;FLg35;Lwj0;Ljm5;ZLlc2;Llc2;Lcd2;Lyd2;II)V

    .line 339
    .line 340
    .line 341
    goto :goto_2

    .line 342
    :cond_a
    move-object/from16 v18, v9

    .line 343
    .line 344
    invoke-virtual/range {v18 .. v18}, Lyd2;->X()V

    .line 345
    .line 346
    .line 347
    :goto_2
    return-object v2

    .line 348
    nop

    .line 349
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
