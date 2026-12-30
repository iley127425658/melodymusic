.class public final synthetic Lrp;
.super Ljava/lang/Object;
.source "r8-map-id-0f75c16ffae9f7d4a9c42e2c89c42ab41df020adb6fd62f14396668bb093b1d0"

# interfaces
.implements Lnc2;


# instance fields
.field public final synthetic i:I

.field public synthetic j:Z

.field public synthetic k:Ljava/lang/Object;

.field public synthetic l:Ljava/lang/Object;

.field public synthetic m:Ljava/lang/Object;

.field public synthetic n:Ljava/lang/Object;

.field public synthetic o:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 20
    iput p1, p0, Lrp;->i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lx56;Llj6;ZLuf4;Loh;Liq6;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lrp;->i:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lrp;->k:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Lrp;->l:Ljava/lang/Object;

    .line 10
    .line 11
    iput-boolean p3, p0, Lrp;->j:Z

    .line 12
    .line 13
    iput-object p4, p0, Lrp;->m:Ljava/lang/Object;

    .line 14
    .line 15
    iput-object p5, p0, Lrp;->n:Ljava/lang/Object;

    .line 16
    .line 17
    iput-object p6, p0, Lrp;->o:Ljava/lang/Object;

    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
.locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lrp;->i:I

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x3

    .line 7
    const/4 v4, 0x0

    .line 8
    const/4 v5, 0x2

    .line 9
    sget-object v6, Ltb7;->a:Ltb7;

    .line 10
    .line 11
    const/4 v7, 0x1

    .line 12
    packed-switch v1, :pswitch_data_0

    .line 13
    .line 14
    .line 15
    iget-object v1, v0, Lrp;->k:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v1, Ly45;

    .line 18
    .line 19
    iget-object v2, v0, Lrp;->l:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v2, Lz56;

    .line 22
    .line 23
    iget-boolean v3, v0, Lrp;->j:Z

    .line 24
    .line 25
    iget-object v5, v0, Lrp;->m:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast v5, [I

    .line 28
    .line 29
    iget-object v8, v0, Lrp;->n:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast v8, Lyj2;

    .line 32
    .line 33
    iget-object v0, v0, Lrp;->o:Ljava/lang/Object;

    .line 34
    .line 35
    check-cast v0, Lp56;

    .line 36
    .line 37
    move-object/from16 v9, p1

    .line 38
    .line 39
    check-cast v9, Lge3;

    .line 40
    .line 41
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    .line 43
    .line 44
    iget-object v10, v9, Lge3;->i:Ltj0;

    .line 45
    .line 46
    invoke-virtual {v1}, Ly45;->h()I

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    iget-boolean v2, v2, Lz56;->d:Z

    .line 51
    .line 52
    const-wide v11, 0xffffffffL

    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    const/16 v13, 0x20

    .line 58
    .line 59
    if-eqz v2, :cond_0

    .line 60
    .line 61
    if-eqz v3, :cond_0

    .line 62
    .line 63
    aget v2, v5, v4

    .line 64
    .line 65
    if-eq v1, v2, :cond_0

    .line 66
    .line 67
    iget-boolean v2, v8, Lyj2;->s:Z

    .line 68
    .line 69
    if-nez v2, :cond_0

    .line 70
    .line 71
    invoke-interface {v10}, Lct1;->b()J

    .line 72
    .line 73
    .line 74
    move-result-wide v2

    .line 75
    shr-long/2addr v2, v13

    .line 76
    long-to-int v2, v2

    .line 77
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    .line 78
    .line 79
    .line 80
    move-result v2

    .line 81
    invoke-interface {v10}, Lct1;->b()J

    .line 82
    .line 83
    .line 84
    move-result-wide v14

    .line 85
    and-long/2addr v14, v11

    .line 86
    long-to-int v3, v14

    .line 87
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    .line 88
    .line 89
    .line 90
    move-result v3

    .line 91
    :try_start_0
    new-instance v10, Lxt;

    .line 92
    .line 93
    const/4 v14, 0x4

    .line 94
    invoke-direct {v10, v14}, Lxt;-><init>(I)V

    .line 95
    .line 96
    .line 97
    iput v2, v10, Lxt;->j:F

    .line 98
    .line 99
    iput v3, v10, Lxt;->k:F

    .line 100
    .line 101
    iput-object v0, v10, Lxt;->l:Ljava/lang/Object;

    .line 102
    .line 103
    iput-object v9, v10, Lxt;->m:Ljava/lang/Object;

    .line 104
    .line 105
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 106
    .line 107
    .line 108
    invoke-static {v9, v8, v10}, Lct1;->l(Lct1;Lyj2;Lnc2;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 109
    .line 110
    .line 111
    move-object v0, v6

    .line 112
    goto :goto_0

    .line 113
    :catchall_0
    move-exception v0

    .line 114
    invoke-static {v0}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    :goto_0
    instance-of v0, v0, Luy5;

    .line 119
    .line 120
    xor-int/2addr v0, v7

    .line 121
    aput v1, v5, v4

    .line 122
    .line 123
    move v4, v0

    .line 124
    :cond_0
    if-eqz v4, :cond_1

    .line 125
    .line 126
    iget-wide v0, v8, Lyj2;->u:J

    .line 127
    .line 128
    shr-long v2, v0, v13

    .line 129
    .line 130
    long-to-int v2, v2

    .line 131
    if-lez v2, :cond_1

    .line 132
    .line 133
    and-long/2addr v0, v11

    .line 134
    long-to-int v0, v0

    .line 135
    if-lez v0, :cond_1

    .line 136
    .line 137
    :try_start_1
    invoke-static {v9, v8}, Lak2;->M(Lct1;Lyj2;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 138
    .line 139
    .line 140
    move-object v0, v6

    .line 141
    goto :goto_1

    .line 142
    :catchall_1
    move-exception v0

    .line 143
    invoke-static {v0}, Lul2;->N(Ljava/lang/Throwable;)Luy5;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    :goto_1
    instance-of v0, v0, Luy5;

    .line 148
    .line 149
    if-eqz v0, :cond_2

    .line 150
    .line 151
    invoke-virtual {v9}, Lge3;->c()V

    .line 152
    .line 153
    .line 154
    goto :goto_2

    .line 155
    :cond_1
    invoke-virtual {v9}, Lge3;->c()V

    .line 156
    .line 157
    .line 158
    :cond_2
    :goto_2
    return-object v6

    .line 159
    :pswitch_0
    iget-object v1, v0, Lrp;->k:Ljava/lang/Object;

    .line 160
    .line 161
    check-cast v1, Lxr4;

    .line 162
    .line 163
    iget-boolean v2, v0, Lrp;->j:Z

    .line 164
    .line 165
    iget-object v8, v0, Lrp;->m:Ljava/lang/Object;

    .line 166
    .line 167
    check-cast v8, Lnn3;

    .line 168
    .line 169
    move-object/from16 v9, p0

    iget-object v9, v9, Lrp;->n:Ljava/lang/Object;

    .line 170
    .line 171
    check-cast v9, Lon3;

    .line 172
    .line 173
    iget-object v10, v0, Lrp;->l:Ljava/lang/Object;

    .line 174
    .line 175
    check-cast v10, Lv50;

    .line 176
    .line 177
    iget-object v0, v0, Lrp;->o:Ljava/lang/Object;

    .line 178
    .line 179
    check-cast v0, Lmq0;

    .line 180
    .line 181
    move-object/from16 v11, p1

    .line 182
    .line 183
    check-cast v11, Lrg3;

    .line 184
    .line 185
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 186
    .line 187
    .line 188
    if-nez v1, :cond_3

    .line 189
    .line 190
    if-eqz v2, :cond_3

    .line 191
    .line 192
    new-instance v0, Ljf;

    .line 193
    .line 194
    const/16 v1, 0xe

    .line 195
    .line 196
    invoke-direct {v0, v1}, Ljf;-><init>(I)V

    .line 197
    .line 198
    .line 199
    iput-object v8, v0, Ljf;->j:Ljava/lang/Object;

    .line 200
    .line 201
    iput-object v9, v0, Ljf;->k:Ljava/lang/Object;

    .line 202
    .line 203
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 204
    .line 205
    .line 206
    new-instance v1, Lj21;

    .line 207
    .line 208
    const v2, -0x6c2edb9c

    .line 209
    .line 210
    .line 211
    invoke-direct {v1, v2, v7, v0}, Lj21;-><init>(IZLxc2;)V

    .line 212
    .line 213
    .line 214
    const-string v0, "loading"

    .line 215
    .line 216
    invoke-static {v11, v0, v1, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 217
    .line 218
    .line 219
    goto/16 :goto_4

    .line 220
    .line 221
    :cond_3
    if-eqz v1, :cond_a

    .line 222
    .line 223
    iget-object v2, v1, Lxr4;->i:Ljava/util/List;

    .line 224
    .line 225
    iget v12, v1, Lxr4;->f:I

    .line 226
    .line 227
    const-wide/16 p0, 0x0

    .line 228
    .line 229
    if-gtz v12, :cond_4

    .line 230
    .line 231
    iget-wide v13, v1, Lxr4;->e:J

    .line 232
    .line 233
    cmp-long v12, v13, p0

    .line 234
    .line 235
    if-gtz v12, :cond_4

    .line 236
    .line 237
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 238
    .line 239
    .line 240
    move-result v12

    .line 241
    if-eqz v12, :cond_4

    .line 242
    .line 243
    goto/16 :goto_3

    .line 244
    .line 245
    :cond_4
    new-instance v4, Ljf;

    .line 246
    .line 247
    const/16 v8, 0xf

    .line 248
    .line 249
    invoke-direct {v4, v8}, Ljf;-><init>(I)V

    .line 250
    .line 251
    .line 252
    iput-object v1, v4, Ljf;->j:Ljava/lang/Object;

    .line 253
    .line 254
    iput-object v0, v4, Ljf;->k:Ljava/lang/Object;

    .line 255
    .line 256
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 257
    .line 258
    .line 259
    new-instance v0, Lj21;

    .line 260
    .line 261
    const v8, 0x716b6a49

    .line 262
    .line 263
    .line 264
    invoke-direct {v0, v8, v7, v4}, Lj21;-><init>(IZLxc2;)V

    .line 265
    .line 266
    .line 267
    const-string v4, "hero"

    .line 268
    .line 269
    invoke-static {v11, v4, v0, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 270
    .line 271
    .line 272
    invoke-static {v2}, Lwx0;->Z0(Ljava/util/List;)Ljava/lang/Object;

    .line 273
    .line 274
    .line 275
    move-result-object v0

    .line 276
    check-cast v0, Lsx5;

    .line 277
    .line 278
    if-eqz v0, :cond_5

    .line 279
    .line 280
    new-instance v4, Lao;

    .line 281
    .line 282
    const/16 v8, 0x13

    .line 283
    .line 284
    invoke-direct {v4, v8}, Lao;-><init>(I)V

    .line 285
    .line 286
    .line 287
    iput-object v1, v4, Lao;->k:Ljava/lang/Object;

    .line 288
    .line 289
    iput-object v0, v4, Lao;->l:Ljava/lang/Object;

    .line 290
    .line 291
    iput-object v10, v4, Lao;->j:Ljava/lang/Object;

    .line 292
    .line 293
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 294
    .line 295
    .line 296
    new-instance v0, Lj21;

    .line 297
    .line 298
    const v8, 0x42440b75

    .line 299
    .line 300
    .line 301
    invoke-direct {v0, v8, v7, v4}, Lj21;-><init>(IZLxc2;)V

    .line 302
    .line 303
    .line 304
    const-string v4, "top_song"

    .line 305
    .line 306
    invoke-static {v11, v4, v0, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 307
    .line 308
    .line 309
    :cond_5
    iget-object v0, v1, Lxr4;->k:Ljava/util/List;

    .line 310
    .line 311
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 312
    .line 313
    .line 314
    move-result v0

    .line 315
    if-eqz v0, :cond_6

    .line 316
    .line 317
    iget-object v0, v1, Lxr4;->a:Lnn3;

    .line 318
    .line 319
    sget-object v4, Lnn3;->l:Lnn3;

    .line 320
    .line 321
    if-ne v0, v4, :cond_7

    .line 322
    .line 323
    iget-wide v8, v1, Lxr4;->m:J

    .line 324
    .line 325
    cmp-long v0, v8, p0

    .line 326
    .line 327
    if-lez v0, :cond_7

    .line 328
    .line 329
    :cond_6
    new-instance v0, Lvv;

    .line 330
    .line 331
    const/16 v4, 0xc

    .line 332
    .line 333
    invoke-direct {v0, v4}, Lvv;-><init>(I)V

    .line 334
    .line 335
    .line 336
    iput-object v1, v0, Lvv;->j:Ljava/lang/Object;

    .line 337
    .line 338
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 339
    .line 340
    .line 341
    new-instance v4, Lj21;

    .line 342
    .line 343
    const v8, 0x6cdd22dc

    .line 344
    .line 345
    .line 346
    invoke-direct {v4, v8, v7, v0}, Lj21;-><init>(IZLxc2;)V

    .line 347
    .line 348
    .line 349
    const-string v0, "rhythm"

    .line 350
    .line 351
    invoke-static {v11, v0, v4, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 352
    .line 353
    .line 354
    :cond_7
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    .line 355
    .line 356
    .line 357
    move-result v0

    .line 358
    if-nez v0, :cond_8

    .line 359
    .line 360
    new-instance v0, Las4;

    .line 361
    .line 362
    invoke-direct {v0, v7}, Las4;-><init>(I)V

    .line 363
    .line 364
    .line 365
    iput-object v1, v0, Las4;->j:Lxr4;

    .line 366
    .line 367
    iput-object v10, v0, Las4;->k:Lv50;

    .line 368
    .line 369
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 370
    .line 371
    .line 372
    new-instance v2, Lj21;

    .line 373
    .line 374
    const v4, -0x7db6a2e3

    .line 375
    .line 376
    .line 377
    invoke-direct {v2, v4, v7, v0}, Lj21;-><init>(IZLxc2;)V

    .line 378
    .line 379
    .line 380
    const-string v0, "songs_section"

    .line 381
    .line 382
    invoke-static {v11, v0, v2, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 383
    .line 384
    .line 385
    :cond_8
    iget-object v0, v1, Lxr4;->j:Ljava/util/ArrayList;

    .line 386
    .line 387
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 388
    .line 389
    .line 390
    move-result v0

    .line 391
    if-nez v0, :cond_9

    .line 392
    .line 393
    new-instance v0, Las4;

    .line 394
    .line 395
    invoke-direct {v0, v5}, Las4;-><init>(I)V

    .line 396
    .line 397
    .line 398
    iput-object v1, v0, Las4;->j:Lxr4;

    .line 399
    .line 400
    iput-object v10, v0, Las4;->k:Lv50;

    .line 401
    .line 402
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 403
    .line 404
    .line 405
    new-instance v2, Lj21;

    .line 406
    .line 407
    const v4, -0x684a68a2

    .line 408
    .line 409
    .line 410
    invoke-direct {v2, v4, v7, v0}, Lj21;-><init>(IZLxc2;)V

    .line 411
    .line 412
    .line 413
    const-string v0, "artists_section"

    .line 414
    .line 415
    invoke-static {v11, v0, v2, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 416
    .line 417
    .line 418
    :cond_9
    new-instance v0, Las4;

    .line 419
    .line 420
    invoke-direct {v0, v3}, Las4;-><init>(I)V

    .line 421
    .line 422
    .line 423
    iput-object v10, v0, Las4;->k:Lv50;

    .line 424
    .line 425
    iput-object v1, v0, Las4;->j:Lxr4;

    .line 426
    .line 427
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 428
    .line 429
    .line 430
    new-instance v1, Lj21;

    .line 431
    .line 432
    const v2, 0x37914940

    .line 433
    .line 434
    .line 435
    invoke-direct {v1, v2, v7, v0}, Lj21;-><init>(IZLxc2;)V

    .line 436
    .line 437
    .line 438
    const-string v0, "sync_footer"

    .line 439
    .line 440
    invoke-static {v11, v0, v1, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 441
    .line 442
    .line 443
    goto :goto_4

    .line 444
    :cond_a
    :goto_3
    new-instance v0, Lao;

    .line 445
    .line 446
    const/16 v2, 0x12

    .line 447
    .line 448
    invoke-direct {v0, v2}, Lao;-><init>(I)V

    .line 449
    .line 450
    .line 451
    iput-object v8, v0, Lao;->k:Ljava/lang/Object;

    .line 452
    .line 453
    iput-object v1, v0, Lao;->l:Ljava/lang/Object;

    .line 454
    .line 455
    iput-object v9, v0, Lao;->j:Ljava/lang/Object;

    .line 456
    .line 457
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 458
    .line 459
    .line 460
    new-instance v2, Lj21;

    .line 461
    .line 462
    const v3, 0x5770e89b

    .line 463
    .line 464
    .line 465
    invoke-direct {v2, v3, v7, v0}, Lj21;-><init>(IZLxc2;)V

    .line 466
    .line 467
    .line 468
    const-string v0, "empty"

    .line 469
    .line 470
    invoke-static {v11, v0, v2, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 471
    .line 472
    .line 473
    new-instance v0, Las4;

    .line 474
    .line 475
    invoke-direct {v0, v4}, Las4;-><init>(I)V

    .line 476
    .line 477
    .line 478
    iput-object v10, v0, Las4;->k:Lv50;

    .line 479
    .line 480
    iput-object v1, v0, Las4;->j:Lxr4;

    .line 481
    .line 482
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 483
    .line 484
    .line 485
    new-instance v1, Lj21;

    .line 486
    .line 487
    const v2, -0x31daf2ee

    .line 488
    .line 489
    .line 490
    invoke-direct {v1, v2, v7, v0}, Lj21;-><init>(IZLxc2;)V

    .line 491
    .line 492
    .line 493
    const-string v0, "sync_footer_empty"

    .line 494
    .line 495
    invoke-static {v11, v0, v1, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 496
    .line 497
    .line 498
    :goto_4
    return-object v6

    .line 499
    :pswitch_1
    iget-object v1, v0, Lrp;->k:Ljava/lang/Object;

    .line 500
    .line 501
    check-cast v1, Ljava/lang/String;

    .line 502
    .line 503
    iget-object v2, v0, Lrp;->m:Ljava/lang/Object;

    .line 504
    .line 505
    check-cast v2, Ljava/util/List;

    .line 506
    .line 507
    iget-object v4, v0, Lrp;->l:Ljava/lang/Object;

    .line 508
    .line 509
    check-cast v4, Lv50;

    .line 510
    .line 511
    iget-boolean v8, v0, Lrp;->j:Z

    .line 512
    .line 513
    move-object/from16 v9, p0

    iget-object v9, v9, Lrp;->n:Ljava/lang/Object;

    .line 514
    .line 515
    check-cast v9, Lim2;

    .line 516
    .line 517
    iget-object v0, v0, Lrp;->o:Ljava/lang/Object;

    .line 518
    .line 519
    check-cast v0, Llc2;

    .line 520
    .line 521
    move-object/from16 v10, p1

    .line 522
    .line 523
    check-cast v10, Lrg3;

    .line 524
    .line 525
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 526
    .line 527
    .line 528
    const-string v11, "heartbeat_header_"

    .line 529
    .line 530
    invoke-virtual {v11, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 531
    .line 532
    .line 533
    move-result-object v11

    .line 534
    new-instance v12, Lw11;

    .line 535
    .line 536
    invoke-direct {v12, v7}, Lw11;-><init>(I)V

    .line 537
    .line 538
    .line 539
    iput-object v2, v12, Lw11;->k:Ljava/lang/Object;

    .line 540
    .line 541
    iput-object v4, v12, Lw11;->l:Ljava/lang/Object;

    .line 542
    .line 543
    iput-boolean v8, v12, Lw11;->j:Z

    .line 544
    .line 545
    iput-object v9, v12, Lw11;->m:Ljava/lang/Object;

    .line 546
    .line 547
    iput-object v0, v12, Lw11;->n:Ljava/lang/Object;

    .line 548
    .line 549
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 550
    .line 551
    .line 552
    new-instance v13, Lj21;

    .line 553
    .line 554
    const v14, -0x4f5b4c36

    .line 555
    .line 556
    .line 557
    invoke-direct {v13, v14, v7, v12}, Lj21;-><init>(IZLxc2;)V

    .line 558
    .line 559
    .line 560
    move-object/from16 v17, v10
    const-string v18, "private_radio_card"
    new-instance v19, LPrRadioLambda;
    const/16 v20, 0x0
    invoke-direct/range {v19 .. v20}, LPrRadioLambda;-><init>(Z)V
    const/16 v20, 0x2
    invoke-static/range {v17 .. v20}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V
    invoke-static {v10, v11, v13, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 561
    .line 562
    .line 563
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 564
    .line 565
    .line 566
    move-result v11

    .line 567
    if-eqz v11, :cond_b

    .line 568
    .line 569
    const-string v11, "heartbeat_state_"

    .line 570
    .line 571
    invoke-virtual {v11, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 572
    .line 573
    .line 574
    move-result-object v11

    .line 575
    new-instance v12, Lfk0;

    .line 576
    .line 577
    invoke-direct {v12, v5}, Lfk0;-><init>(I)V

    .line 578
    .line 579
    .line 580
    iput-boolean v8, v12, Lfk0;->j:Z

    .line 581
    .line 582
    iput-object v1, v12, Lfk0;->k:Ljava/lang/Object;

    .line 583
    .line 584
    iput-object v9, v12, Lfk0;->l:Ljava/lang/Object;

    .line 585
    .line 586
    iput-object v0, v12, Lfk0;->m:Ljava/lang/Object;

    .line 587
    .line 588
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 589
    .line 590
    .line 591
    new-instance v0, Lj21;

    .line 592
    .line 593
    const v8, 0x4237740f

    .line 594
    .line 595
    .line 596
    invoke-direct {v0, v8, v7, v12}, Lj21;-><init>(IZLxc2;)V

    .line 597
    .line 598
    .line 599
    invoke-static {v10, v11, v0, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 600
    .line 601
    .line 602
    :cond_b
    new-instance v0, Lni;

    .line 603
    .line 604
    const/16 v8, 0x10

    .line 605
    .line 606
    invoke-direct {v0, v8}, Lni;-><init>(I)V

    .line 607
    .line 608
    .line 609
    iput-object v1, v0, Lni;->j:Ljava/lang/String;

    .line 610
    .line 611
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 612
    .line 613
    .line 614
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 615
    .line 616
    .line 617
    move-result v8

    .line 618
    new-instance v9, Lpj2;

    .line 619
    .line 620
    invoke-direct {v9, v7}, Lpj2;-><init>(I)V

    .line 621
    .line 622
    .line 623
    iput-object v0, v9, Lpj2;->j:Ljava/lang/Object;

    .line 624
    .line 625
    iput-object v2, v9, Lpj2;->k:Ljava/lang/Object;

    .line 626
    .line 627
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 628
    .line 629
    .line 630
    new-instance v0, Liq;

    .line 631
    .line 632
    const/16 v11, 0x16

    .line 633
    .line 634
    invoke-direct {v0, v11}, Liq;-><init>(I)V

    .line 635
    .line 636
    .line 637
    iput-object v2, v0, Liq;->j:Ljava/util/List;

    .line 638
    .line 639
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 640
    .line 641
    .line 642
    new-instance v11, Lhu0;

    .line 643
    .line 644
    invoke-direct {v11, v3}, Lhu0;-><init>(I)V

    .line 645
    .line 646
    .line 647
    iput-object v2, v11, Lhu0;->j:Ljava/util/List;

    .line 648
    .line 649
    iput-object v4, v11, Lhu0;->k:Lv50;

    .line 650
    .line 651
    iput-object v2, v11, Lhu0;->l:Ljava/util/List;

    .line 652
    .line 653
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 654
    .line 655
    .line 656
    new-instance v2, Lj21;

    .line 657
    .line 658
    const v3, 0x2fd4df92

    .line 659
    .line 660
    .line 661
    invoke-direct {v2, v3, v7, v11}, Lj21;-><init>(IZLxc2;)V

    .line 662
    .line 663
    .line 664
    invoke-static {}, Laurabuyfix/ArtFx;->noteListEntry()V

    invoke-virtual {v10, v8, v9, v0, v2}, Lrg3;->n0(ILnc2;Lnc2;Lj21;)V

    .line 665
    .line 666
    const-string v0, "heartbeat_load_more_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v9, p0

    iget-object v9, v9, Lrp;->n:Ljava/lang/Object;

    check-cast v9, Lim2;

    new-instance v11, Laurabuyfix/HeartbeatMoreLambda;

    invoke-direct {v11, v9}, Laurabuyfix/HeartbeatMoreLambda;-><init>(Lim2;)V

    new-instance v12, Lj21;

    const v13, 0x5a1c2d3e

    const/4 v14, 0x1

    invoke-direct {v12, v13, v14, v11}, Lj21;-><init>(IZLxc2;)V

    invoke-static {v10, v0, v12, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 667
    const-string v0, "heartbeat_bottom_space_"

    .line 668
    .line 669
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 670
    .line 671
    .line 672
    move-result-object v0

    .line 673
    sget-object v1, Ld9;->f:Lj21;

    .line 674
    .line 675
    invoke-static {v10, v0, v1, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 676
    .line 677
    .line 678
    return-object v6

    .line 679
    :pswitch_2
    iget-object v1, v0, Lrp;->k:Ljava/lang/Object;

    .line 680
    .line 681
    check-cast v1, Lni3;

    .line 682
    .line 683
    iget-object v2, v1, Lni3;->o:Lb55;

    .line 684
    .line 685
    iget-boolean v3, v0, Lrp;->j:Z

    .line 686
    .line 687
    iget-object v5, v0, Lrp;->l:Ljava/lang/Object;

    .line 688
    .line 689
    check-cast v5, Lhj7;

    .line 690
    .line 691
    iget-object v8, v0, Lrp;->m:Ljava/lang/Object;

    .line 692
    .line 693
    check-cast v8, Li17;

    .line 694
    .line 695
    move-object/from16 v9, p0

    iget-object v9, v9, Lrp;->n:Ljava/lang/Object;

    .line 696
    .line 697
    move-object v11, v9

    .line 698
    check-cast v11, Lo17;

    .line 699
    .line 700
    iget-object v0, v0, Lrp;->o:Ljava/lang/Object;

    .line 701
    .line 702
    move-object v12, v0

    .line 703
    check-cast v12, Lhc1;

    .line 704
    .line 705
    move-object/from16 v0, p1

    .line 706
    .line 707
    check-cast v0, Lnd3;

    .line 708
    .line 709
    iput-object v0, v1, Lni3;->h:Lnd3;

    .line 710
    .line 711
    invoke-virtual {v1}, Lni3;->d()Ld27;

    .line 712
    .line 713
    .line 714
    move-result-object v9

    .line 715
    if-eqz v9, :cond_c

    .line 716
    .line 717
    iput-object v0, v9, Ld27;->b:Lnd3;

    .line 718
    .line 719
    :cond_c
    if-eqz v3, :cond_11

    .line 720
    .line 721
    invoke-virtual {v1}, Lni3;->a()Lkl2;

    .line 722
    .line 723
    .line 724
    move-result-object v0

    .line 725
    sget-object v3, Lkl2;->j:Lkl2;

    .line 726
    .line 727
    if-ne v0, v3, :cond_e

    .line 728
    .line 729
    iget-object v0, v1, Lni3;->l:Lb55;

    .line 730
    .line 731
    invoke-virtual {v0}, Lb55;->getValue()Ljava/lang/Object;

    .line 732
    .line 733
    .line 734
    move-result-object v0

    .line 735
    check-cast v0, Ljava/lang/Boolean;

    .line 736
    .line 737
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 738
    .line 739
    .line 740
    move-result v0

    .line 741
    if-eqz v0, :cond_d

    .line 742
    .line 743
    check-cast v5, Loh3;

    .line 744
    .line 745
    invoke-virtual {v5}, Loh3;->c()Z

    .line 746
    .line 747
    .line 748
    move-result v0

    .line 749
    if-eqz v0, :cond_d

    .line 750
    .line 751
    invoke-virtual {v8}, Li17;->t()V

    .line 752
    .line 753
    .line 754
    goto :goto_5

    .line 755
    :cond_d
    invoke-virtual {v8}, Li17;->o()V

    .line 756
    .line 757
    .line 758
    :goto_5
    invoke-static {v8, v7}, Lqm2;->T(Li17;Z)Z

    .line 759
    .line 760
    .line 761
    move-result v0

    .line 762
    iget-object v3, v1, Lni3;->m:Lb55;

    .line 763
    .line 764
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 765
    .line 766
    .line 767
    move-result-object v0

    .line 768
    invoke-virtual {v3, v0}, Lb55;->setValue(Ljava/lang/Object;)V

    .line 769
    .line 770
    .line 771
    invoke-static {v8, v4}, Lqm2;->T(Li17;Z)Z

    .line 772
    .line 773
    .line 774
    move-result v0

    .line 775
    iget-object v3, v1, Lni3;->n:Lb55;

    .line 776
    .line 777
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 778
    .line 779
    .line 780
    move-result-object v0

    .line 781
    invoke-virtual {v3, v0}, Lb55;->setValue(Ljava/lang/Object;)V

    .line 782
    .line 783
    .line 784
    iget-wide v7, v11, Lo17;->b:J

    .line 785
    .line 786
    invoke-static {v7, v8}, Ll27;->d(J)Z

    .line 787
    .line 788
    .line 789
    move-result v0

    .line 790
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 791
    .line 792
    .line 793
    move-result-object v0

    .line 794
    invoke-virtual {v2, v0}, Lb55;->setValue(Ljava/lang/Object;)V

    .line 795
    .line 796
    .line 797
    goto :goto_6

    .line 798
    :cond_e
    invoke-virtual {v1}, Lni3;->a()Lkl2;

    .line 799
    .line 800
    .line 801
    move-result-object v0

    .line 802
    sget-object v3, Lkl2;->k:Lkl2;

    .line 803
    .line 804
    if-ne v0, v3, :cond_f

    .line 805
    .line 806
    invoke-static {v8, v7}, Lqm2;->T(Li17;Z)Z

    .line 807
    .line 808
    .line 809
    move-result v0

    .line 810
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 811
    .line 812
    .line 813
    move-result-object v0

    .line 814
    invoke-virtual {v2, v0}, Lb55;->setValue(Ljava/lang/Object;)V

    .line 815
    .line 816
    .line 817
    :cond_f
    :goto_6
    invoke-static {v1, v11, v12}, Lql7;->X(Lni3;Lo17;Lhc1;)V

    .line 818
    .line 819
    .line 820
    invoke-virtual {v1}, Lni3;->d()Ld27;

    .line 821
    .line 822
    .line 823
    move-result-object v0

    .line 824
    if-eqz v0, :cond_11

    .line 825
    .line 826
    iget-object v2, v1, Lni3;->e:Lw17;

    .line 827
    .line 828
    if-eqz v2, :cond_11

    .line 829
    .line 830
    invoke-virtual {v1}, Lni3;->b()Z

    .line 831
    .line 832
    .line 833
    move-result v1

    .line 834
    if-eqz v1, :cond_11

    .line 835
    .line 836
    iget-object v1, v0, Ld27;->b:Lnd3;

    .line 837
    .line 838
    if-eqz v1, :cond_11

    .line 839
    .line 840
    invoke-interface {v1}, Lnd3;->k()Z

    .line 841
    .line 842
    .line 843
    move-result v3

    .line 844
    if-nez v3, :cond_10

    .line 845
    .line 846
    goto :goto_7

    .line 847
    :cond_10
    iget-object v3, v0, Ld27;->c:Lnd3;

    .line 848
    .line 849
    if-eqz v3, :cond_11

    .line 850
    .line 851
    iget-object v13, v0, Ld27;->a:Lc27;

    .line 852
    .line 853
    new-instance v14, Lmb;

    .line 854
    .line 855
    const/16 v0, 0xd

    .line 856
    .line 857
    invoke-direct {v14, v0}, Lmb;-><init>(I)V

    .line 858
    .line 859
    .line 860
    iput-object v1, v14, Lmb;->j:Ljava/lang/Object;

    .line 861
    .line 862
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 863
    .line 864
    .line 865
    invoke-static {v1}, Ld9;->e0(Lnd3;)Lkv5;

    .line 866
    .line 867
    .line 868
    move-result-object v15

    .line 869
    invoke-interface {v1, v3, v4}, Lnd3;->g0(Lnd3;Z)Lkv5;

    .line 870
    .line 871
    .line 872
    move-result-object v16

    .line 873
    iget-object v0, v2, Lw17;->a:Lt17;

    .line 874
    .line 875
    iget-object v0, v0, Lt17;->b:Ljava/util/concurrent/atomic/AtomicReference;

    .line 876
    .line 877
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 878
    .line 879
    .line 880
    move-result-object v0

    .line 881
    check-cast v0, Lw17;

    .line 882
    .line 883
    invoke-static {v0, v2}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 884
    .line 885
    .line 886
    move-result v0

    .line 887
    if-eqz v0, :cond_11

    .line 888
    .line 889
    iget-object v10, v2, Lw17;->b:Ln95;

    .line 890
    .line 891
    invoke-interface/range {v10 .. v16}, Ln95;->d(Lo17;Lhc1;Lc27;Lmb;Lkv5;Lkv5;)V

    .line 892
    .line 893
    .line 894
    :cond_11
    :goto_7
    return-object v6

    .line 895
    :pswitch_3
    iget-object v1, v0, Lrp;->k:Ljava/lang/Object;

    .line 896
    .line 897
    check-cast v1, Lx56;

    .line 898
    .line 899
    iget-object v3, v0, Lrp;->l:Ljava/lang/Object;

    .line 900
    .line 901
    check-cast v3, Llj6;

    .line 902
    .line 903
    iget-boolean v5, v0, Lrp;->j:Z

    .line 904
    .line 905
    iget-object v8, v0, Lrp;->m:Ljava/lang/Object;

    .line 906
    .line 907
    check-cast v8, Luf4;

    .line 908
    .line 909
    move-object/from16 v9, p0

    iget-object v9, v9, Lrp;->n:Ljava/lang/Object;

    .line 910
    .line 911
    check-cast v9, Loh;

    .line 912
    .line 913
    iget-object v0, v0, Lrp;->o:Ljava/lang/Object;

    .line 914
    .line 915
    check-cast v0, Liq6;

    .line 916
    .line 917
    move-object/from16 v10, p1

    .line 918
    .line 919
    check-cast v10, Lck2;

    .line 920
    .line 921
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 922
    .line 923
    .line 924
    const/4 v11, 0x0

    .line 925
    if-eqz v1, :cond_12

    .line 926
    .line 927
    invoke-virtual {v3}, Llj6;->size()I

    .line 928
    .line 929
    .line 930
    move-result v1

    .line 931
    if-ne v1, v7, :cond_12

    .line 932
    .line 933
    move v1, v11

    .line 934
    goto :goto_8

    .line 935
    :cond_12
    if-eqz v5, :cond_13

    .line 936
    .line 937
    iget-object v0, v8, Luf4;->c:Lx45;

    .line 938
    .line 939
    invoke-virtual {v0}, Lx45;->h()F

    .line 940
    .line 941
    .line 942
    move-result v0

    .line 943
    iget v1, v9, Loh;->i:F

    .line 944
    .line 945
    div-float/2addr v0, v1

    .line 946
    const/high16 v1, 0x3f800000    # 1.0f

    .line 947
    .line 948
    invoke-static {v0, v11, v1}, Lul2;->H(FFF)F

    .line 949
    .line 950
    .line 951
    move-result v0

    .line 952
    const/high16 v1, 0x41000000    # 8.0f

    .line 953
    .line 954
    mul-float/2addr v0, v1

    .line 955
    const/high16 v1, 0x41400000    # 12.0f

    .line 956
    .line 957
    sub-float/2addr v1, v0

    .line 958
    goto :goto_8

    .line 959
    :cond_13
    invoke-interface {v0}, Liq6;->getValue()Ljava/lang/Object;

    .line 960
    .line 961
    .line 962
    move-result-object v0

    .line 963
    check-cast v0, Ljava/lang/Number;

    .line 964
    .line 965
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 966
    .line 967
    .line 968
    move-result v1

    .line 969
    :goto_8
    const v0, 0x3c23d70a    # 0.01f

    .line 970
    .line 971
    .line 972
    cmpl-float v0, v1, v0

    .line 973
    .line 974
    if-lez v0, :cond_14

    .line 975
    .line 976
    add-float/2addr v1, v11

    .line 977
    invoke-interface {v10}, Lzl1;->a()F

    .line 978
    .line 979
    .line 980
    move-result v0

    .line 981
    mul-float/2addr v0, v1

    .line 982
    invoke-static {v0, v0, v4}, Ln74;->d(FFI)Lgc0;

    .line 983
    .line 984
    .line 985
    move-result-object v2

    .line 986
    :cond_14
    invoke-interface {v10, v2}, Lck2;->G(Lcx5;)V

    .line 987
    .line 988
    .line 989
    return-object v6

    .line 990
    :pswitch_4
    iget-object v1, v0, Lrp;->k:Ljava/lang/Object;

    .line 991
    .line 992
    check-cast v1, Ldx1;

    .line 993
    .line 994
    iget-boolean v4, v0, Lrp;->j:Z

    .line 995
    .line 996
    iget-object v8, v0, Lrp;->l:Ljava/lang/Object;

    .line 997
    .line 998
    check-cast v8, Lv50;

    .line 999
    .line 1000
    iget-object v9, v0, Lrp;->m:Ljava/lang/Object;

    .line 1001
    .line 1002
    check-cast v9, Lik4;

    .line 1003
    .line 1004
    iget-object v10, v0, Lrp;->o:Ljava/lang/Object;

    .line 1005
    .line 1006
    check-cast v10, Lnc2;

    .line 1007
    .line 1008
    iget-object v0, v0, Lrp;->n:Ljava/lang/Object;

    .line 1009
    .line 1010
    check-cast v0, Lik4;

    .line 1011
    .line 1012
    move-object/from16 v11, p1

    .line 1013
    .line 1014
    check-cast v11, Lrg3;

    .line 1015
    .line 1016
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1017
    .line 1018
    .line 1019
    new-instance v12, Lfo;

    .line 1020
    .line 1021
    invoke-direct {v12, v5}, Lfo;-><init>(I)V

    .line 1022
    .line 1023
    .line 1024
    iput-object v1, v12, Lfo;->k:Ldx1;

    .line 1025
    .line 1026
    iput-boolean v4, v12, Lfo;->j:Z

    .line 1027
    .line 1028
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1029
    .line 1030
    .line 1031
    new-instance v4, Lj21;

    .line 1032
    .line 1033
    const v13, 0x175daa

    .line 1034
    .line 1035
    .line 1036
    invoke-direct {v4, v13, v7, v12}, Lj21;-><init>(IZLxc2;)V

    .line 1037
    .line 1038
    .line 1039
    invoke-static {v11, v2, v4, v3}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 1040
    .line 1041
    .line 1042
    new-instance v4, Lzn;

    .line 1043
    .line 1044
    invoke-direct {v4, v5}, Lzn;-><init>(I)V

    .line 1045
    .line 1046
    .line 1047
    iput-object v8, v4, Lzn;->k:Ljava/lang/Object;

    .line 1048
    .line 1049
    iput-object v9, v4, Lzn;->j:Ljava/lang/Object;

    .line 1050
    .line 1051
    iput-object v1, v4, Lzn;->n:Ljava/lang/Object;

    .line 1052
    .line 1053
    iput-object v10, v4, Lzn;->l:Ljava/lang/Object;

    .line 1054
    .line 1055
    iput-object v0, v4, Lzn;->m:Ljava/lang/Object;

    .line 1056
    .line 1057
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1058
    .line 1059
    .line 1060
    new-instance v0, Lj21;

    .line 1061
    .line 1062
    const v1, 0x5d023453

    .line 1063
    .line 1064
    .line 1065
    invoke-direct {v0, v1, v7, v4}, Lj21;-><init>(IZLxc2;)V

    .line 1066
    .line 1067
    .line 1068
    invoke-static {v11, v2, v0, v3}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 1069
    .line 1070
    .line 1071
    move-object/from16 v0, p0
    iget-object v0, v0, Lrp;->k:Ljava/lang/Object;
    invoke-static {v11, v0}, Laurabuyfix/SfxSettingsPage;->appendItems(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, Lv45;->a:Lj21;

    .line 1072
    .line 1073
    invoke-static {v11, v2, v0, v3}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 1074
    .line 1075
    .line 1076
    return-object v6

    .line 1077
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
