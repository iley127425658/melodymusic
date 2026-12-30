.class public final synthetic Lqr0;
.super Ljava/lang/Object;
.source "r8-map-id-0f75c16ffae9f7d4a9c42e2c89c42ab41df020adb6fd62f14396668bb093b1d0"

# interfaces
.implements Lnc2;


# instance fields
.field public final synthetic i:I

.field public synthetic j:Ljava/util/List;

.field public synthetic k:Lv50;


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lqr0;->i:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
.locals 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lqr0;->i:I

    .line 4
    .line 5
    const/16 v4, 0x13

    .line 6
    .line 7
    const/16 v5, 0x18

    .line 8
    .line 9
    const-string v6, "all"

    .line 10
    .line 11
    const/4 v7, 0x3

    .line 12
    const/16 v8, 0x11

    .line 13
    .line 14
    const/4 v9, 0x0

    .line 15
    const/4 v10, 0x0

    .line 16
    const/4 v11, 0x5

    .line 17
    const/16 v12, 0x14

    .line 18
    .line 19
    const/4 v13, 0x4

    .line 20
    const/16 v14, 0xc

    .line 21
    .line 22
    const/4 v15, 0x2

    .line 23
    const v2, 0x2fd4df92

    .line 24
    .line 25
    .line 26
    const/4 v3, 0x1

    .line 27
    sget-object v16, Ltb7;->a:Ltb7;

    .line 28
    .line 29
    packed-switch v1, :pswitch_data_0

    .line 30
    .line 31
    .line 32
    iget-object v1, v0, Lqr0;->k:Lv50;

    .line 33
    .line 34
    iget-object v0, v0, Lqr0;->j:Ljava/util/List;

    .line 35
    .line 36
    move-object/from16 v2, p1

    .line 37
    .line 38
    check-cast v2, Ljava/lang/Integer;

    .line 39
    .line 40
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 41
    .line 42
    .line 43
    move-result v2

    .line 44
    new-instance v3, Lwo;

    .line 45
    .line 46
    invoke-direct {v3, v11}, Lwo;-><init>(I)V

    .line 47
    .line 48
    .line 49
    iput-object v0, v3, Lwo;->k:Ljava/util/List;

    .line 50
    .line 51
    iput v2, v3, Lwo;->j:I

    .line 52
    .line 53
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v1, v3}, Lv50;->S5(Lnc2;)V

    .line 57
    .line 58
    .line 59
    return-object v16

    .line 60
    :pswitch_0
    iget-object v1, v0, Lqr0;->k:Lv50;

    .line 61
    .line 62
    iget-object v0, v0, Lqr0;->j:Ljava/util/List;

    .line 63
    .line 64
    move-object/from16 v2, p1

    .line 65
    .line 66
    check-cast v2, Ljava/lang/Integer;

    .line 67
    .line 68
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 69
    .line 70
    .line 71
    move-result v2

    .line 72
    new-instance v3, Lwo;

    .line 73
    .line 74
    invoke-direct {v3, v13}, Lwo;-><init>(I)V

    .line 75
    .line 76
    .line 77
    iput-object v0, v3, Lwo;->k:Ljava/util/List;

    .line 78
    .line 79
    iput v2, v3, Lwo;->j:I

    .line 80
    .line 81
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v1, v3}, Lv50;->S5(Lnc2;)V

    .line 85
    .line 86
    .line 87
    return-object v16

    .line 88
    :pswitch_1
    iget-object v1, v0, Lqr0;->j:Ljava/util/List;

    .line 89
    .line 90
    iget-object v0, v0, Lqr0;->k:Lv50;

    .line 91
    .line 92
    move-object/from16 v2, p1

    .line 93
    .line 94
    check-cast v2, Ljava/lang/Integer;

    .line 95
    .line 96
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 97
    .line 98
    .line 99
    move-result v2

    .line 100
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v1

    .line 104
    check-cast v1, Ley0;

    .line 105
    .line 106
    sget-object v2, Ley0;->k:Ley0;

    .line 107
    .line 108
    if-ne v1, v2, :cond_0

    .line 109
    .line 110
    iget-object v2, v0, Lv50;->b:Lbtm/m/auraplayer/AuraApplication;

    .line 111
    .line 112
    invoke-virtual {v2}, Lbtm/m/auraplayer/AuraApplication;->x()Laz;

    .line 113
    .line 114
    .line 115
    move-result-object v2

    .line 116
    iget-object v2, v2, Laz;->j:Ljava/lang/Object;

    .line 117
    .line 118
    check-cast v2, Lb55;

    .line 119
    .line 120
    invoke-virtual {v2, v10}, Lb55;->setValue(Ljava/lang/Object;)V

    .line 121
    .line 122
    .line 123
    :cond_0
    new-instance v2, Lia6;

    .line 124
    .line 125
    invoke-direct {v2, v15}, Lia6;-><init>(I)V

    .line 126
    .line 127
    .line 128
    iput-object v1, v2, Lia6;->j:Ljava/lang/Object;

    .line 129
    .line 130
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v0, v2}, Lv50;->S5(Lnc2;)V

    .line 134
    .line 135
    .line 136
    return-object v16

    .line 137
    :pswitch_2
    iget-object v1, v0, Lqr0;->k:Lv50;

    .line 138
    .line 139
    iget-object v0, v0, Lqr0;->j:Ljava/util/List;

    .line 140
    .line 141
    move-object/from16 v2, p1

    .line 142
    .line 143
    check-cast v2, Ljava/lang/Integer;

    .line 144
    .line 145
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 146
    .line 147
    .line 148
    move-result v2

    .line 149
    new-instance v3, Lwo;

    .line 150
    .line 151
    invoke-direct {v3, v7}, Lwo;-><init>(I)V

    .line 152
    .line 153
    .line 154
    iput-object v0, v3, Lwo;->k:Ljava/util/List;

    .line 155
    .line 156
    iput v2, v3, Lwo;->j:I

    .line 157
    .line 158
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 159
    .line 160
    .line 161
    invoke-virtual {v1, v3}, Lv50;->S5(Lnc2;)V

    .line 162
    .line 163
    .line 164
    return-object v16

    .line 165
    :pswitch_3
    iget-object v1, v0, Lqr0;->k:Lv50;

    .line 166
    .line 167
    iget-object v0, v0, Lqr0;->j:Ljava/util/List;

    .line 168
    .line 169
    move-object/from16 v2, p1

    .line 170
    .line 171
    check-cast v2, Ljava/lang/Integer;

    .line 172
    .line 173
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 174
    .line 175
    .line 176
    move-result v2

    .line 177
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    move-result-object v0

    .line 181
    check-cast v0, Ljava/lang/Number;

    .line 182
    .line 183
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 184
    .line 185
    .line 186
    move-result v0

    .line 187
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 188
    .line 189
    .line 190
    const/16 v2, 0x200

    .line 191
    .line 192
    const/16 v3, 0x2000

    .line 193
    .line 194
    invoke-static {v0, v2, v3}, Lul2;->I(III)I

    .line 195
    .line 196
    .line 197
    move-result v0

    .line 198
    iget-object v4, v1, Lv50;->h1:Ly45;

    .line 199
    .line 200
    invoke-virtual {v4, v0}, Ly45;->i(I)V

    .line 201
    .line 202
    .line 203
    iget-object v4, v1, Lv50;->b1:Lz95;

    .line 204
    .line 205
    iget-object v4, v4, Lz95;->a:Landroid/content/SharedPreferences;

    .line 206
    .line 207
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 208
    .line 209
    .line 210
    move-result-object v4

    .line 211
    const-string v5, "audio_cache_max_mb"

    .line 212
    .line 213
    invoke-static {v0, v2, v3}, Lul2;->I(III)I

    .line 214
    .line 215
    .line 216
    move-result v2

    .line 217
    invoke-interface {v4, v5, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 218
    .line 219
    .line 220
    move-result-object v2

    .line 221
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 222
    .line 223
    .line 224
    invoke-static {v1}, Lwg7;->a(Lvg7;)Lgq0;

    .line 225
    .line 226
    .line 227
    move-result-object v2

    .line 228
    sget-object v3, Lzo1;->a:Lvj1;

    .line 229
    .line 230
    sget-object v3, Lvi1;->k:Lvi1;

    .line 231
    .line 232
    new-instance v4, Loy;

    .line 233
    .line 234
    const/4 v5, 0x6

    .line 235
    invoke-direct {v4, v1, v0, v10, v5}, Loy;-><init>(Lv50;ILm81;I)V

    .line 236
    .line 237
    .line 238
    invoke-static {v2, v3, v10, v4, v15}, Lle0;->g0(Lx91;Lo91;Laa1;Lbd2;I)Lzp6;

    .line 239
    .line 240
    .line 241
    return-object v16

    .line 242
    :pswitch_4
    iget-object v1, v0, Lqr0;->k:Lv50;

    .line 243
    .line 244
    iget-object v0, v0, Lqr0;->j:Ljava/util/List;

    .line 245
    .line 246
    move-object/from16 v2, p1

    .line 247
    .line 248
    check-cast v2, Ljava/lang/Integer;

    .line 249
    .line 250
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 251
    .line 252
    .line 253
    move-result v2

    .line 254
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 255
    .line 256
    .line 257
    move-result-object v0

    .line 258
    check-cast v0, Lnr6;

    .line 259
    .line 260
    iget-object v2, v1, Lv50;->f1:Lb55;

    .line 261
    .line 262
    invoke-virtual {v2, v0}, Lb55;->setValue(Ljava/lang/Object;)V

    .line 263
    .line 264
    .line 265
    iget-object v1, v1, Lv50;->b1:Lz95;

    .line 266
    .line 267
    iget-object v1, v1, Lz95;->a:Landroid/content/SharedPreferences;

    .line 268
    .line 269
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 270
    .line 271
    .line 272
    move-result-object v1

    .line 273
    if-eqz v0, :cond_1

    .line 274
    .line 275
    iget-object v0, v0, Lnr6;->i:Ljava/lang/String;

    .line 276
    .line 277
    goto :goto_0

    .line 278
    :cond_1
    const-string v0, "follow"

    .line 279
    .line 280
    :goto_0
    const-string v2, "cellular_quality"

    .line 281
    .line 282
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 283
    .line 284
    .line 285
    move-result-object v0

    .line 286
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 287
    .line 288
    .line 289
    return-object v16

    .line 290
    :pswitch_5
    iget-object v1, v0, Lqr0;->k:Lv50;

    .line 291
    .line 292
    iget-object v0, v0, Lqr0;->j:Ljava/util/List;

    .line 293
    .line 294
    move-object/from16 v2, p1

    .line 295
    .line 296
    check-cast v2, Ljava/lang/Integer;

    .line 297
    .line 298
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 299
    .line 300
    .line 301
    move-result v2

    .line 302
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 303
    .line 304
    .line 305
    move-result-object v0

    .line 306
    check-cast v0, Lnr6;

    .line 307
    .line 308
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 309
    .line 310
    .line 311
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 312
    .line 313
    .line 314
    invoke-virtual {v1}, Lv50;->T1()Lnr6;

    .line 315
    .line 316
    .line 317
    move-result-object v2

    .line 318
    if-ne v2, v0, :cond_2

    .line 319
    .line 320
    goto :goto_1

    .line 321
    :cond_2
    iget-object v2, v1, Lv50;->d1:Lb55;

    .line 322
    .line 323
    invoke-virtual {v2, v0}, Lb55;->setValue(Ljava/lang/Object;)V

    .line 324
    .line 325
    .line 326
    iget-object v2, v1, Lv50;->b1:Lz95;

    .line 327
    .line 328
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 329
    .line 330
    .line 331
    iget-object v2, v2, Lz95;->a:Landroid/content/SharedPreferences;

    .line 332
    .line 333
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 334
    .line 335
    .line 336
    move-result-object v2

    .line 337
    const-string v4, "qq_quality"

    .line 338
    .line 339
    iget-object v5, v0, Lnr6;->i:Ljava/lang/String;

    .line 340
    .line 341
    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 342
    .line 343
    .line 344
    move-result-object v2

    .line 345
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 346
    .line 347
    .line 348
    invoke-virtual {v1, v3, v0}, Lv50;->d0(ZLnr6;)V

    .line 349
    .line 350
    .line 351
    :goto_1
    return-object v16

    .line 352
    :pswitch_6
    iget-object v1, v0, Lqr0;->j:Ljava/util/List;

    .line 353
    .line 354
    iget-object v0, v0, Lqr0;->k:Lv50;

    .line 355
    .line 356
    move-object/from16 v2, p1

    .line 357
    .line 358
    check-cast v2, Ljava/lang/Integer;

    .line 359
    .line 360
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 361
    .line 362
    .line 363
    move-result v2

    .line 364
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 365
    .line 366
    .line 367
    move-result-object v1

    .line 368
    check-cast v1, Ljava/lang/String;

    .line 369
    .line 370
    invoke-static {v1, v6}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 371
    .line 372
    .line 373
    move-result v2

    .line 374
    if-eqz v2, :cond_3

    .line 375
    .line 376
    new-instance v1, Lwb6;

    .line 377
    .line 378
    invoke-direct {v1, v3}, Lwb6;-><init>(I)V

    .line 379
    .line 380
    .line 381
    invoke-virtual {v0, v1}, Lv50;->S5(Lnc2;)V

    .line 382
    .line 383
    .line 384
    goto :goto_2

    .line 385
    :cond_3
    invoke-virtual {v0, v1}, Lv50;->A4(Ljava/lang/String;)V

    .line 386
    .line 387
    .line 388
    :goto_2
    return-object v16

    .line 389
    :pswitch_7
    iget-object v1, v0, Lqr0;->k:Lv50;

    .line 390
    .line 391
    iget-object v0, v0, Lqr0;->j:Ljava/util/List;

    .line 392
    .line 393
    move-object/from16 v2, p1

    .line 394
    .line 395
    check-cast v2, Ljava/lang/Integer;

    .line 396
    .line 397
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 398
    .line 399
    .line 400
    move-result v2

    .line 401
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 402
    .line 403
    .line 404
    move-result-object v0

    .line 405
    check-cast v0, Lnr6;

    .line 406
    .line 407
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 408
    .line 409
    .line 410
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 411
    .line 412
    .line 413
    invoke-virtual {v1}, Lv50;->G1()Lnr6;

    .line 414
    .line 415
    .line 416
    move-result-object v2

    .line 417
    if-ne v2, v0, :cond_4

    .line 418
    .line 419
    goto :goto_3

    .line 420
    :cond_4
    iget-object v2, v1, Lv50;->c1:Lb55;

    .line 421
    .line 422
    invoke-virtual {v2, v0}, Lb55;->setValue(Ljava/lang/Object;)V

    .line 423
    .line 424
    .line 425
    iget-object v2, v1, Lv50;->b1:Lz95;

    .line 426
    .line 427
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 428
    .line 429
    .line 430
    iget-object v2, v2, Lz95;->a:Landroid/content/SharedPreferences;

    .line 431
    .line 432
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 433
    .line 434
    .line 435
    move-result-object v2

    .line 436
    iget-object v3, v0, Lnr6;->i:Ljava/lang/String;

    .line 437
    .line 438
    const-string v4, "netease_quality"

    .line 439
    .line 440
    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 441
    .line 442
    .line 443
    move-result-object v2

    .line 444
    const-string v4, "quality"

    .line 445
    .line 446
    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 447
    .line 448
    .line 449
    move-result-object v2

    .line 450
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 451
    .line 452
    .line 453
    invoke-virtual {v1, v9, v0}, Lv50;->d0(ZLnr6;)V

    .line 454
    .line 455
    .line 456
    :goto_3
    return-object v16

    .line 457
    :pswitch_8
    iget-object v1, v0, Lqr0;->j:Ljava/util/List;

    .line 458
    .line 459
    iget-object v0, v0, Lqr0;->k:Lv50;

    .line 460
    .line 461
    move-object/from16 v2, p1

    .line 462
    .line 463
    check-cast v2, Ljava/lang/Integer;

    .line 464
    .line 465
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 466
    .line 467
    .line 468
    move-result v2

    .line 469
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 470
    .line 471
    .line 472
    move-result-object v1

    .line 473
    check-cast v1, Lk35;

    .line 474
    .line 475
    sget-object v2, Lk35;->l:Lk35;

    .line 476
    .line 477
    if-eq v1, v2, :cond_5

    .line 478
    .line 479
    iget-object v2, v0, Lv50;->b:Lbtm/m/auraplayer/AuraApplication;

    .line 480
    .line 481
    invoke-virtual {v2}, Lbtm/m/auraplayer/AuraApplication;->x()Laz;

    .line 482
    .line 483
    .line 484
    move-result-object v2

    .line 485
    iget-object v2, v2, Laz;->k:Ljava/lang/Object;

    .line 486
    .line 487
    check-cast v2, Lb55;

    .line 488
    .line 489
    invoke-virtual {v2, v10}, Lb55;->setValue(Ljava/lang/Object;)V

    .line 490
    .line 491
    .line 492
    :cond_5
    new-instance v2, Lia6;

    .line 493
    .line 494
    invoke-direct {v2, v3}, Lia6;-><init>(I)V

    .line 495
    .line 496
    .line 497
    iput-object v1, v2, Lia6;->j:Ljava/lang/Object;

    .line 498
    .line 499
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 500
    .line 501
    .line 502
    invoke-virtual {v0, v2}, Lv50;->S5(Lnc2;)V

    .line 503
    .line 504
    .line 505
    return-object v16

    .line 506
    :pswitch_9
    iget-object v1, v0, Lqr0;->k:Lv50;

    .line 507
    .line 508
    iget-object v0, v0, Lqr0;->j:Ljava/util/List;

    .line 509
    .line 510
    move-object/from16 v2, p1

    .line 511
    .line 512
    check-cast v2, Ljava/lang/Integer;

    .line 513
    .line 514
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 515
    .line 516
    .line 517
    move-result v2

    .line 518
    new-instance v3, Lwo;

    .line 519
    .line 520
    invoke-direct {v3, v15}, Lwo;-><init>(I)V

    .line 521
    .line 522
    .line 523
    iput-object v0, v3, Lwo;->k:Ljava/util/List;

    .line 524
    .line 525
    iput v2, v3, Lwo;->j:I

    .line 526
    .line 527
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 528
    .line 529
    .line 530
    invoke-virtual {v1, v3}, Lv50;->S5(Lnc2;)V

    .line 531
    .line 532
    .line 533
    move-object/from16 v17, v1

    move-object/from16 v18, v0

    move/from16 v19, v2

    invoke-static/range {v17 .. v19}, Laurabuyfix/SourceSync;->onSearchSource(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-object v16

    .line 534
    :pswitch_a
    iget-object v1, v0, Lqr0;->j:Ljava/util/List;

    .line 535
    .line 536
    iget-object v0, v0, Lqr0;->k:Lv50;

    .line 537
    .line 538
    move-object/from16 v2, p1

    .line 539
    .line 540
    check-cast v2, Ljava/lang/Integer;

    .line 541
    .line 542
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 543
    .line 544
    .line 545
    move-result v2

    .line 546
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 547
    .line 548
    .line 549
    move-result-object v1

    .line 550
    check-cast v1, Ljava/lang/String;

    .line 551
    .line 552
    new-instance v2, Lhw3;

    .line 553
    .line 554
    invoke-direct {v2, v7}, Lhw3;-><init>(I)V

    .line 555
    .line 556
    .line 557
    iput-object v1, v2, Lhw3;->j:Ljava/lang/String;

    .line 558
    .line 559
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 560
    .line 561
    .line 562
    invoke-virtual {v0, v2}, Lv50;->S5(Lnc2;)V

    .line 563
    .line 564
    .line 565
    sget-object v0, Lew2;->a:Lb55;

    .line 566
    .line 567
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 568
    .line 569
    .line 570
    sget-object v0, Lew2;->a:Lb55;

    .line 571
    .line 572
    invoke-virtual {v0, v1}, Lb55;->setValue(Ljava/lang/Object;)V

    .line 573
    .line 574
    .line 575
    return-object v16

    .line 576
    :pswitch_b
    iget-object v1, v0, Lqr0;->j:Ljava/util/List;

    .line 577
    .line 578
    iget-object v0, v0, Lqr0;->k:Lv50;

    .line 579
    .line 580
    move-object/from16 v2, p1

    .line 581
    .line 582
    check-cast v2, Ljava/lang/Integer;

    .line 583
    .line 584
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 585
    .line 586
    .line 587
    move-result v2

    .line 588
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 589
    .line 590
    .line 591
    move-result-object v1

    .line 592
    check-cast v1, Ljava/lang/String;

    .line 593
    .line 594
    invoke-static {v1, v6}, Lf53;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 595
    .line 596
    .line 597
    move-result v2

    .line 598
    if-eqz v2, :cond_6

    .line 599
    .line 600
    new-instance v1, Lbu4;

    .line 601
    .line 602
    invoke-direct {v1, v11}, Lbu4;-><init>(I)V

    .line 603
    .line 604
    .line 605
    invoke-virtual {v0, v1}, Lv50;->S5(Lnc2;)V

    .line 606
    .line 607
    .line 608
    goto :goto_4

    .line 609
    :cond_6
    invoke-virtual {v0, v1}, Lv50;->A4(Ljava/lang/String;)V

    .line 610
    .line 611
    .line 612
    :goto_4
    return-object v16

    .line 613
    :pswitch_c
    iget-object v1, v0, Lqr0;->k:Lv50;

    .line 614
    .line 615
    iget-object v0, v0, Lqr0;->j:Ljava/util/List;

    .line 616
    .line 617
    move-object/from16 v2, p1

    .line 618
    .line 619
    check-cast v2, Ljava/lang/Integer;

    .line 620
    .line 621
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 622
    .line 623
    .line 624
    move-result v2

    .line 625
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 626
    .line 627
    .line 628
    move-result-object v0

    .line 629
    check-cast v0, Lnr6;

    .line 630
    .line 631
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 632
    .line 633
    .line 634
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 635
    .line 636
    .line 637
    invoke-virtual {v1}, Lv50;->A1()Lnr6;

    .line 638
    .line 639
    .line 640
    move-result-object v2

    .line 641
    if-ne v2, v0, :cond_7

    .line 642
    .line 643
    goto :goto_5

    .line 644
    :cond_7
    iget-object v2, v1, Lv50;->e1:Lb55;

    .line 645
    .line 646
    invoke-virtual {v2, v0}, Lb55;->setValue(Ljava/lang/Object;)V

    .line 647
    .line 648
    .line 649
    iget-object v1, v1, Lv50;->b1:Lz95;

    .line 650
    .line 651
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 652
    .line 653
    .line 654
    iget-object v1, v1, Lz95;->a:Landroid/content/SharedPreferences;

    .line 655
    .line 656
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 657
    .line 658
    .line 659
    move-result-object v1

    .line 660
    const-string v2, "kugou_quality"

    .line 661
    .line 662
    iget-object v0, v0, Lnr6;->i:Ljava/lang/String;

    .line 663
    .line 664
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 665
    .line 666
    .line 667
    move-result-object v0

    .line 668
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 669
    .line 670
    .line 671
    :goto_5
    return-object v16

    .line 672
    :pswitch_d
    iget-object v1, v0, Lqr0;->j:Ljava/util/List;

    .line 673
    .line 674
    iget-object v0, v0, Lqr0;->k:Lv50;

    .line 675
    .line 676
    move-object/from16 v4, p1

    .line 677
    .line 678
    check-cast v4, Lrg3;

    .line 679
    .line 680
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 681
    .line 682
    .line 683
    new-instance v6, Lzw0;

    .line 684
    .line 685
    invoke-direct {v6, v13}, Lzw0;-><init>(I)V

    .line 686
    .line 687
    .line 688
    iput-object v1, v6, Lzw0;->j:Ljava/util/List;

    .line 689
    .line 690
    iput-object v0, v6, Lzw0;->k:Lv50;

    .line 691
    .line 692
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 693
    .line 694
    .line 695
    new-instance v7, Lj21;

    .line 696
    .line 697
    const v8, -0x3cfa1660

    .line 698
    .line 699
    .line 700
    invoke-direct {v7, v8, v3, v6}, Lj21;-><init>(IZLxc2;)V

    .line 701
    .line 702
    .line 703
    const-string v6, "guess_header"

    .line 704
    .line 705
    move-object/from16 v23, v4
    const-string v24, "private_radio_card"
    new-instance v25, LPrRadioLambda;
    const/16 v26, 0x0
    invoke-direct/range {v25 .. v26}, LPrRadioLambda;-><init>(Z)V
    const/16 v26, 0x2
    invoke-static/range {v23 .. v26}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V
    invoke-static {v4, v6, v7, v15}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 706
    .line 707
    .line 708
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 709
    .line 710
    .line 711
    move-result v6

    .line 712
    if-eqz v6, :cond_8

    .line 713
    .line 714
    new-instance v6, Lph;

    .line 715
    .line 716
    invoke-direct {v6, v14}, Lph;-><init>(I)V

    .line 717
    .line 718
    .line 719
    iput-object v0, v6, Lph;->j:Lv50;

    .line 720
    .line 721
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 722
    .line 723
    .line 724
    new-instance v7, Lj21;

    .line 725
    .line 726
    const v8, 0x6ef5e83b

    .line 727
    .line 728
    .line 729
    invoke-direct {v7, v8, v3, v6}, Lj21;-><init>(IZLxc2;)V

    .line 730
    .line 731
    .line 732
    const-string v6, "guess_state"

    .line 733
    .line 734
    invoke-static {v4, v6, v7, v15}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 735
    .line 736
    .line 737
    :cond_8
    new-instance v6, Lm33;

    .line 738
    .line 739
    const/16 v7, 0x8

    .line 740
    .line 741
    invoke-direct {v6, v7}, Lm33;-><init>(I)V

    .line 742
    .line 743
    .line 744
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 745
    .line 746
    .line 747
    move-result v7

    .line 748
    new-instance v8, Lpj2;

    .line 749
    .line 750
    invoke-direct {v8, v11}, Lpj2;-><init>(I)V

    .line 751
    .line 752
    .line 753
    iput-object v6, v8, Lpj2;->j:Ljava/lang/Object;

    .line 754
    .line 755
    iput-object v1, v8, Lpj2;->k:Ljava/lang/Object;

    .line 756
    .line 757
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 758
    .line 759
    .line 760
    new-instance v6, Liq;

    .line 761
    .line 762
    invoke-direct {v6, v5}, Liq;-><init>(I)V

    .line 763
    .line 764
    .line 765
    iput-object v1, v6, Liq;->j:Ljava/util/List;

    .line 766
    .line 767
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 768
    .line 769
    .line 770
    new-instance v5, Lhu0;

    .line 771
    .line 772
    invoke-direct {v5, v13}, Lhu0;-><init>(I)V

    .line 773
    .line 774
    .line 775
    iput-object v1, v5, Lhu0;->j:Ljava/util/List;

    .line 776
    .line 777
    iput-object v0, v5, Lhu0;->k:Lv50;

    .line 778
    .line 779
    iput-object v1, v5, Lhu0;->l:Ljava/util/List;

    .line 780
    .line 781
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 782
    .line 783
    .line 784
    new-instance v0, Lj21;

    .line 785
    .line 786
    invoke-direct {v0, v2, v3, v5}, Lj21;-><init>(IZLxc2;)V

    .line 787
    .line 788
    .line 789
    invoke-virtual {v4, v7, v8, v6, v0}, Lrg3;->n0(ILnc2;Lnc2;Lj21;)V

    .line 790
    .line 791
    .line 792
    const-string v0, "guess_bottom_space"

    .line 793
    .line 794
    sget-object v1, Lzf1;->e:Lj21;

    .line 795
    .line 796
    invoke-static {v4, v0, v1, v15}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V

    .line 797
    .line 798
    .line 799
    return-object v16

    .line 800
    :pswitch_e
    iget-object v1, v0, Lqr0;->j:Ljava/util/List;

    .line 801
    .line 802
    iget-object v0, v0, Lqr0;->k:Lv50;

    .line 803
    .line 804
    move-object/from16 v4, p1

    .line 805
    .line 806
    check-cast v4, Lrg3;

    .line 807
    .line 808
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 809
    .line 810
    .line 811
    invoke-static {v1, v14}, Lwx0;->s1(Ljava/lang/Iterable;I)Ljava/util/List;

    .line 812
    .line 813
    .line 814
    move-result-object v1

    .line 815
    new-instance v5, Ljl0;

    .line 816
    .line 817
    invoke-direct {v5, v14}, Ljl0;-><init>(I)V

    .line 818
    .line 819
    .line 820
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 821
    .line 822
    .line 823
    move-result v6

    .line 824
    new-instance v7, Lbb;

    .line 825
    .line 826
    const/16 v9, 0x17

    .line 827
    .line 828
    invoke-direct {v7, v9}, Lbb;-><init>(I)V

    .line 829
    .line 830
    .line 831
    iput-object v5, v7, Lbb;->j:Ljava/lang/Object;

    .line 832
    .line 833
    iput-object v1, v7, Lbb;->k:Ljava/lang/Object;

    .line 834
    .line 835
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 836
    .line 837
    .line 838
    new-instance v5, Liq;

    .line 839
    .line 840
    invoke-direct {v5, v8}, Liq;-><init>(I)V

    .line 841
    .line 842
    .line 843
    iput-object v1, v5, Liq;->j:Ljava/util/List;

    .line 844
    .line 845
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 846
    .line 847
    .line 848
    new-instance v8, Lnt0;

    .line 849
    .line 850
    invoke-direct {v8, v13}, Lnt0;-><init>(I)V

    .line 851
    .line 852
    .line 853
    iput-object v1, v8, Lnt0;->j:Ljava/util/List;

    .line 854
    .line 855
    iput-object v0, v8, Lnt0;->k:Lv50;

    .line 856
    .line 857
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 858
    .line 859
    .line 860
    new-instance v0, Lj21;

    .line 861
    .line 862
    invoke-direct {v0, v2, v3, v8}, Lj21;-><init>(IZLxc2;)V

    .line 863
    .line 864
    .line 865
    invoke-virtual {v4, v6, v7, v5, v0}, Lrg3;->n0(ILnc2;Lnc2;Lj21;)V

    .line 866
    .line 867
    .line 868
    return-object v16

    .line 869
    :pswitch_f
    iget-object v1, v0, Lqr0;->j:Ljava/util/List;

    .line 870
    .line 871
    iget-object v0, v0, Lqr0;->k:Lv50;

    .line 872
    .line 873
    move-object/from16 v5, p1

    .line 874
    .line 875
    check-cast v5, Lrg3;

    .line 876
    .line 877
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 878
    .line 879
    .line 880
    invoke-static {v1, v12}, Lwx0;->s1(Ljava/lang/Iterable;I)Ljava/util/List;

    .line 881
    .line 882
    .line 883
    move-result-object v6

    .line 884
    new-instance v7, Ljl0;

    .line 885
    .line 886
    invoke-direct {v7, v4}, Ljl0;-><init>(I)V

    .line 887
    .line 888
    .line 889
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 890
    .line 891
    .line 892
    move-result v4

    .line 893
    new-instance v8, Lbb;

    .line 894
    .line 895
    invoke-direct {v8, v12}, Lbb;-><init>(I)V

    .line 896
    .line 897
    .line 898
    iput-object v7, v8, Lbb;->j:Ljava/lang/Object;

    .line 899
    .line 900
    iput-object v6, v8, Lbb;->k:Ljava/lang/Object;

    .line 901
    .line 902
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 903
    .line 904
    .line 905
    new-instance v7, Liq;

    .line 906
    .line 907
    const/16 v9, 0xe

    .line 908
    .line 909
    invoke-direct {v7, v9}, Liq;-><init>(I)V

    .line 910
    .line 911
    .line 912
    iput-object v6, v7, Liq;->j:Ljava/util/List;

    .line 913
    .line 914
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 915
    .line 916
    .line 917
    new-instance v9, Lhu0;

    .line 918
    .line 919
    invoke-direct {v9, v3}, Lhu0;-><init>(I)V

    .line 920
    .line 921
    .line 922
    iput-object v6, v9, Lhu0;->j:Ljava/util/List;

    .line 923
    .line 924
    iput-object v0, v9, Lhu0;->k:Lv50;

    .line 925
    .line 926
    iput-object v1, v9, Lhu0;->l:Ljava/util/List;

    .line 927
    .line 928
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 929
    .line 930
    .line 931
    new-instance v0, Lj21;

    .line 932
    .line 933
    invoke-direct {v0, v2, v3, v9}, Lj21;-><init>(IZLxc2;)V

    .line 934
    .line 935
    .line 936
    invoke-virtual {v5, v4, v8, v7, v0}, Lrg3;->n0(ILnc2;Lnc2;Lj21;)V

    .line 937
    .line 938
    .line 939
    return-object v16

    .line 940
    :pswitch_10
    iget-object v1, v0, Lqr0;->k:Lv50;

    .line 941
    .line 942
    iget-object v0, v0, Lqr0;->j:Ljava/util/List;

    .line 943
    .line 944
    move-object/from16 v2, p1

    .line 945
    .line 946
    check-cast v2, Ljava/lang/Integer;

    .line 947
    .line 948
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 949
    .line 950
    .line 951
    move-result v2

    .line 952
    invoke-virtual {v1, v2, v0}, Lv50;->D3(ILjava/util/List;)V

    .line 953
    .line 954
    .line 955
    return-object v16

    .line 956
    :pswitch_11
    iget-object v1, v0, Lqr0;->j:Ljava/util/List;

    .line 957
    .line 958
    iget-object v0, v0, Lqr0;->k:Lv50;

    .line 959
    .line 960
    move-object/from16 v2, p1

    .line 961
    .line 962
    check-cast v2, Lrg3;

    .line 963
    .line 964
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 965
    .line 966
    .line 967
    new-instance v4, Lsd;

    .line 968
    .line 969
    invoke-direct {v4, v14}, Lsd;-><init>(I)V

    .line 970
    .line 971
    .line 972
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 973
    .line 974
    .line 975
    move-result v6

    .line 976
    new-instance v7, Lbb;

    .line 977
    .line 978
    invoke-direct {v7, v5}, Lbb;-><init>(I)V

    .line 979
    .line 980
    .line 981
    iput-object v4, v7, Lbb;->j:Ljava/lang/Object;

    .line 982
    .line 983
    iput-object v1, v7, Lbb;->k:Ljava/lang/Object;

    .line 984
    .line 985
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 986
    .line 987
    .line 988
    new-instance v4, Liq;

    .line 989
    .line 990
    const/16 v5, 0x12

    .line 991
    .line 992
    invoke-direct {v4, v5}, Liq;-><init>(I)V

    .line 993
    .line 994
    .line 995
    iput-object v1, v4, Liq;->j:Ljava/util/List;

    .line 996
    .line 997
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 998
    .line 999
    .line 1000
    new-instance v5, Lhu0;

    .line 1001
    .line 1002
    invoke-direct {v5, v15}, Lhu0;-><init>(I)V

    .line 1003
    .line 1004
    .line 1005
    iput-object v1, v5, Lhu0;->j:Ljava/util/List;

    .line 1006
    .line 1007
    iput-object v0, v5, Lhu0;->k:Lv50;

    .line 1008
    .line 1009
    iput-object v1, v5, Lhu0;->l:Ljava/util/List;

    .line 1010
    .line 1011
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1012
    .line 1013
    .line 1014
    new-instance v0, Lj21;

    .line 1015
    .line 1016
    const v1, 0x799532c4

    .line 1017
    .line 1018
    .line 1019
    invoke-direct {v0, v1, v3, v5}, Lj21;-><init>(IZLxc2;)V

    .line 1020
    .line 1021
    .line 1022
    invoke-virtual {v2, v6, v7, v4, v0}, Lrg3;->n0(ILnc2;Lnc2;Lj21;)V

    .line 1023
    .line 1024
    .line 1025
    return-object v16

    .line 1026
    :pswitch_12
    iget-object v1, v0, Lqr0;->j:Ljava/util/List;

    .line 1027
    .line 1028
    iget-object v0, v0, Lqr0;->k:Lv50;

    .line 1029
    .line 1030
    move-object/from16 v4, p1

    .line 1031
    .line 1032
    check-cast v4, Lrg3;

    .line 1033
    .line 1034
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1035
    .line 1036
    .line 1037
    new-instance v5, Ljl0;

    .line 1038
    .line 1039
    invoke-direct {v5, v12}, Ljl0;-><init>(I)V

    .line 1040
    .line 1041
    .line 1042
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 1043
    .line 1044
    .line 1045
    move-result v6

    .line 1046
    new-instance v7, Lbb;

    .line 1047
    .line 1048
    const/16 v8, 0x10

    .line 1049
    .line 1050
    invoke-direct {v7, v8}, Lbb;-><init>(I)V

    .line 1051
    .line 1052
    .line 1053
    iput-object v5, v7, Lbb;->j:Ljava/lang/Object;

    .line 1054
    .line 1055
    iput-object v1, v7, Lbb;->k:Ljava/lang/Object;

    .line 1056
    .line 1057
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1058
    .line 1059
    .line 1060
    new-instance v5, Liq;

    .line 1061
    .line 1062
    const/16 v8, 0xb

    .line 1063
    .line 1064
    invoke-direct {v5, v8}, Liq;-><init>(I)V

    .line 1065
    .line 1066
    .line 1067
    iput-object v1, v5, Liq;->j:Ljava/util/List;

    .line 1068
    .line 1069
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1070
    .line 1071
    .line 1072
    new-instance v8, Laurabuyfix/UnifiedHomeCard;

    .line 1073
    .line 1074
    invoke-direct {v8, v9}, Laurabuyfix/UnifiedHomeCard;-><init>(I)V

    .line 1075
    .line 1076
    .line 1077
    iput-object v1, v8, Laurabuyfix/UnifiedHomeCard;->j:Ljava/util/List;

    .line 1078
    .line 1079
    iput-object v0, v8, Laurabuyfix/UnifiedHomeCard;->k:Lv50;

    .line 1080
    .line 1081
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1082
    .line 1083
    .line 1084
    new-instance v0, Lj21;

    .line 1085
    .line 1086
    invoke-direct {v0, v2, v3, v8}, Lj21;-><init>(IZLxc2;)V

    .line 1087
    .line 1088
    .line 1089
    invoke-virtual {v4, v6, v7, v5, v0}, Lrg3;->n0(ILnc2;Lnc2;Lj21;)V

    .line 1090
    .line 1091
    .line 1092
    return-object v16

    .line 1093
    :pswitch_13
    iget-object v1, v0, Lqr0;->j:Ljava/util/List;

    .line 1094
    .line 1095
    iget-object v0, v0, Lqr0;->k:Lv50;

    .line 1096
    .line 1097
    move-object/from16 v4, p1

    .line 1098
    .line 1099
    check-cast v4, Lrg3;

    .line 1100
    .line 1101
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1102
    .line 1103
    .line 1104
    new-instance v5, Ljl0;

    .line 1105
    .line 1106
    const/16 v9, 0xe

    .line 1107
    .line 1108
    invoke-direct {v5, v9}, Ljl0;-><init>(I)V

    .line 1109
    .line 1110
    .line 1111
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 1112
    .line 1113
    .line 1114
    move-result v6

    .line 1115
    new-instance v7, Lbb;

    .line 1116
    .line 1117
    invoke-direct {v7, v8}, Lbb;-><init>(I)V

    .line 1118
    .line 1119
    .line 1120
    iput-object v5, v7, Lbb;->j:Ljava/lang/Object;

    .line 1121
    .line 1122
    iput-object v1, v7, Lbb;->k:Ljava/lang/Object;

    .line 1123
    .line 1124
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1125
    .line 1126
    .line 1127
    new-instance v5, Liq;

    .line 1128
    .line 1129
    invoke-direct {v5, v14}, Liq;-><init>(I)V

    .line 1130
    .line 1131
    .line 1132
    iput-object v1, v5, Liq;->j:Ljava/util/List;

    .line 1133
    .line 1134
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1135
    .line 1136
    .line 1137
    new-instance v8, Laurabuyfix/UnifiedHomeCard;

    .line 1138
    .line 1139
    invoke-direct {v8, v3}, Laurabuyfix/UnifiedHomeCard;-><init>(I)V

    .line 1140
    .line 1141
    .line 1142
    iput-object v1, v8, Laurabuyfix/UnifiedHomeCard;->j:Ljava/util/List;

    .line 1143
    .line 1144
    iput-object v0, v8, Laurabuyfix/UnifiedHomeCard;->k:Lv50;

    .line 1145
    .line 1146
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1147
    .line 1148
    .line 1149
    new-instance v0, Lj21;

    .line 1150
    .line 1151
    invoke-direct {v0, v2, v3, v8}, Lj21;-><init>(IZLxc2;)V

    .line 1152
    .line 1153
    .line 1154
    invoke-virtual {v4, v6, v7, v5, v0}, Lrg3;->n0(ILnc2;Lnc2;Lj21;)V

    .line 1155
    .line 1156
    .line 1157
    return-object v16

    .line 1158
    :pswitch_14
    iget-object v1, v0, Lqr0;->k:Lv50;

    .line 1159
    .line 1160
    iget-object v0, v0, Lqr0;->j:Ljava/util/List;

    .line 1161
    .line 1162
    move-object/from16 v2, p1

    .line 1163
    .line 1164
    check-cast v2, Ljava/lang/Integer;

    .line 1165
    .line 1166
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 1167
    .line 1168
    .line 1169
    move-result v2

    .line 1170
    invoke-virtual {v1, v2, v0}, Lv50;->D3(ILjava/util/List;)V

    .line 1171
    .line 1172
    .line 1173
    return-object v16

    .line 1174
    :pswitch_15
    iget-object v1, v0, Lqr0;->j:Ljava/util/List;

    .line 1175
    .line 1176
    iget-object v0, v0, Lqr0;->k:Lv50;

    .line 1177
    .line 1178
    move-object/from16 v4, p1

    .line 1179
    .line 1180
    check-cast v4, Lrg3;

    .line 1181
    .line 1182
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1183
    .line 1184
    .line 1185
    invoke-static {v1, v14}, Lwx0;->s1(Ljava/lang/Iterable;I)Ljava/util/List;

    .line 1186
    .line 1187
    .line 1188
    move-result-object v1

    .line 1189
    new-instance v5, Ljl0;

    .line 1190
    .line 1191
    const/16 v6, 0x12

    .line 1192
    .line 1193
    invoke-direct {v5, v6}, Ljl0;-><init>(I)V

    .line 1194
    .line 1195
    .line 1196
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 1197
    .line 1198
    .line 1199
    move-result v6

    .line 1200
    new-instance v7, Lbb;

    .line 1201
    .line 1202
    const/16 v8, 0x15

    .line 1203
    .line 1204
    invoke-direct {v7, v8}, Lbb;-><init>(I)V

    .line 1205
    .line 1206
    .line 1207
    iput-object v5, v7, Lbb;->j:Ljava/lang/Object;

    .line 1208
    .line 1209
    iput-object v1, v7, Lbb;->k:Ljava/lang/Object;

    .line 1210
    .line 1211
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1212
    .line 1213
    .line 1214
    new-instance v5, Liq;

    .line 1215
    .line 1216
    const/16 v8, 0xf

    .line 1217
    .line 1218
    invoke-direct {v5, v8}, Liq;-><init>(I)V

    .line 1219
    .line 1220
    .line 1221
    iput-object v1, v5, Liq;->j:Ljava/util/List;

    .line 1222
    .line 1223
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1224
    .line 1225
    .line 1226
    new-instance v8, Lnt0;

    .line 1227
    .line 1228
    invoke-direct {v8, v15}, Lnt0;-><init>(I)V

    .line 1229
    .line 1230
    .line 1231
    iput-object v1, v8, Lnt0;->j:Ljava/util/List;

    .line 1232
    .line 1233
    iput-object v0, v8, Lnt0;->k:Lv50;

    .line 1234
    .line 1235
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1236
    .line 1237
    .line 1238
    new-instance v0, Lj21;

    .line 1239
    .line 1240
    invoke-direct {v0, v2, v3, v8}, Lj21;-><init>(IZLxc2;)V

    .line 1241
    .line 1242
    .line 1243
    invoke-virtual {v4, v6, v7, v5, v0}, Lrg3;->n0(ILnc2;Lnc2;Lj21;)V

    .line 1244
    .line 1245
    .line 1246
    return-object v16

    .line 1247
    :pswitch_16
    iget-object v1, v0, Lqr0;->j:Ljava/util/List;

    .line 1248
    .line 1249
    iget-object v0, v0, Lqr0;->k:Lv50;

    .line 1250
    .line 1251
    move-object/from16 v5, p1

    .line 1252
    .line 1253
    check-cast v5, Lrg3;

    .line 1254
    .line 1255
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1256
    .line 1257
    .line 1258
    invoke-static {v1, v12}, Lwx0;->s1(Ljava/lang/Iterable;I)Ljava/util/List;

    .line 1259
    .line 1260
    .line 1261
    move-result-object v6

    .line 1262
    new-instance v7, Ljl0;

    .line 1263
    .line 1264
    invoke-direct {v7, v8}, Ljl0;-><init>(I)V

    .line 1265
    .line 1266
    .line 1267
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 1268
    .line 1269
    .line 1270
    move-result v8

    .line 1271
    new-instance v10, Lbb;

    .line 1272
    .line 1273
    invoke-direct {v10, v4}, Lbb;-><init>(I)V

    .line 1274
    .line 1275
    .line 1276
    iput-object v7, v10, Lbb;->j:Ljava/lang/Object;

    .line 1277
    .line 1278
    iput-object v6, v10, Lbb;->k:Ljava/lang/Object;

    .line 1279
    .line 1280
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1281
    .line 1282
    .line 1283
    new-instance v4, Liq;

    .line 1284
    .line 1285
    const/16 v7, 0xd

    .line 1286
    .line 1287
    invoke-direct {v4, v7}, Liq;-><init>(I)V

    .line 1288
    .line 1289
    .line 1290
    iput-object v6, v4, Liq;->j:Ljava/util/List;

    .line 1291
    .line 1292
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1293
    .line 1294
    .line 1295
    new-instance v7, Lhu0;

    .line 1296
    .line 1297
    invoke-direct {v7, v9}, Lhu0;-><init>(I)V

    .line 1298
    .line 1299
    .line 1300
    iput-object v6, v7, Lhu0;->j:Ljava/util/List;

    .line 1301
    .line 1302
    iput-object v0, v7, Lhu0;->k:Lv50;

    .line 1303
    .line 1304
    iput-object v1, v7, Lhu0;->l:Ljava/util/List;

    .line 1305
    .line 1306
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1307
    .line 1308
    .line 1309
    new-instance v0, Lj21;

    .line 1310
    .line 1311
    invoke-direct {v0, v2, v3, v7}, Lj21;-><init>(IZLxc2;)V

    .line 1312
    .line 1313
    .line 1314
    invoke-virtual {v5, v8, v10, v4, v0}, Lrg3;->n0(ILnc2;Lnc2;Lj21;)V

    .line 1315
    .line 1316
    .line 1317
    return-object v16

    .line 1318
    .line 1319
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
