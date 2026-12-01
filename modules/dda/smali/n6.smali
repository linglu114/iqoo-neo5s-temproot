.class public final synthetic Ln6;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lk7;Ljava/lang/String;ILjava/lang/String;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-byte v0, p0, Ln6;->a:B

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Ln6;->e:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Ln6;->b:Ljava/lang/String;

    .line 10
    .line 11
    iput p3, p0, Ln6;->d:I

    .line 12
    .line 13
    iput-object p4, p0, Ln6;->c:Ljava/lang/String;

    .line 14
    .line 15
    return-void
.end method

.method public synthetic constructor <init>(Lorg/lsposed/lspd/service/Dex2OatService;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    .line 16
    const/4 v0, 0x1

    iput-byte v0, p0, Ln6;->a:B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln6;->e:Ljava/lang/Object;

    iput-object p2, p0, Ln6;->b:Ljava/lang/String;

    iput-object p3, p0, Ln6;->c:Ljava/lang/String;

    iput p4, p0, Ln6;->d:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-byte v1, v0, Ln6;->a:B

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object v1, v0, Ln6;->e:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, Lorg/lsposed/lspd/service/Dex2OatService;

    .line 11
    .line 12
    iget-object v4, v0, Ln6;->b:Ljava/lang/String;

    .line 13
    .line 14
    iget-object v5, v0, Ln6;->c:Ljava/lang/String;

    .line 15
    .line 16
    iget v6, v0, Ln6;->d:I

    .line 17
    .line 18
    sget-boolean v0, Lorg/lsposed/lspd/service/Dex2OatService;->c:Z

    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    sget-object v7, Lab;->a:[Ljava/lang/String;

    .line 24
    .line 25
    const-wide v8, -0x3a7efffffc05L

    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    const-wide v8, -0x3a8dfffffc05L

    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    const-wide v8, -0x3aa8fffffc05L

    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    const-wide v8, -0x3aaefffffc05L

    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    invoke-static {v4}, Lorg/lsposed/lspd/service/Dex2OatService;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v8

    .line 61
    if-nez v8, :cond_0

    .line 62
    .line 63
    const-wide v0, -0x3ab4fffffc05L

    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    invoke-static {v0, v1, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    new-instance v1, Ljava/lang/StringBuilder;

    .line 73
    .line 74
    const-wide v2, -0x3ac3fffffc05L

    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    invoke-static {v2, v3, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v2

    .line 83
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    const-wide v2, -0x3adafffffc05L

    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    invoke-static {v2, v3, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v2

    .line 98
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    const-wide v2, -0x3ae0fffffc05L

    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    invoke-static {v2, v3, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v2

    .line 113
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v1

    .line 123
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    .line 125
    .line 126
    goto/16 :goto_6

    .line 127
    .line 128
    :cond_0
    new-instance v4, Ljava/util/LinkedList;

    .line 129
    .line 130
    invoke-direct {v4}, Ljava/util/LinkedList;-><init>()V

    .line 131
    .line 132
    .line 133
    const/16 v0, 0x3e8

    .line 134
    .line 135
    if-ne v6, v0, :cond_1

    .line 136
    .line 137
    const-wide v9, -0x3ae6fffffc05L

    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    invoke-static {v9, v10, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v0

    .line 146
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 147
    .line 148
    .line 149
    move-result v0

    .line 150
    if-eqz v0, :cond_1

    .line 151
    .line 152
    const-wide v5, -0x3aedfffffc05L

    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    invoke-static {v5, v6, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v0

    .line 161
    invoke-virtual {v4, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    goto/16 :goto_4

    .line 165
    .line 166
    :cond_1
    :try_start_0
    sget-object v0, Lf5;->d:Landroid/content/pm/IPackageManager;

    .line 167
    .line 168
    if-nez v0, :cond_2

    .line 169
    .line 170
    :goto_0
    const/4 v9, 0x0

    .line 171
    goto :goto_1

    .line 172
    :cond_2
    invoke-interface {v0, v6}, Landroid/content/pm/IPackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 176
    move-object v9, v0

    .line 177
    goto :goto_1

    .line 178
    :catchall_0
    move-exception v0

    .line 179
    const-wide v9, -0x843efffffc05L

    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    invoke-static {v9, v10, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v9

    .line 188
    new-instance v10, Ljava/lang/StringBuilder;

    .line 189
    .line 190
    const-wide v11, -0x844dfffffc05L

    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    invoke-static {v11, v12, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v11

    .line 199
    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 200
    .line 201
    .line 202
    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 203
    .line 204
    .line 205
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v10

    .line 209
    invoke-static {v9, v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 210
    .line 211
    .line 212
    goto :goto_0

    .line 213
    :goto_1
    if-nez v9, :cond_3

    .line 214
    .line 215
    goto/16 :goto_6

    .line 216
    .line 217
    :cond_3
    array-length v0, v9

    .line 218
    const/4 v10, 0x1

    .line 219
    const/4 v11, 0x0

    .line 220
    if-ne v0, v10, :cond_5

    .line 221
    .line 222
    aget-object v0, v9, v11

    .line 223
    .line 224
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 225
    .line 226
    .line 227
    move-result v0

    .line 228
    if-eqz v0, :cond_4

    .line 229
    .line 230
    goto/16 :goto_6

    .line 231
    .line 232
    :cond_4
    aget-object v0, v9, v11

    .line 233
    .line 234
    invoke-virtual {v4, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 235
    .line 236
    .line 237
    goto :goto_4

    .line 238
    :cond_5
    const v0, 0x186a0

    .line 239
    .line 240
    .line 241
    div-int v10, v6, v0

    .line 242
    .line 243
    array-length v12, v9

    .line 244
    :goto_2
    if-ge v11, v12, :cond_8

    .line 245
    .line 246
    aget-object v0, v9, v11

    .line 247
    .line 248
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 249
    .line 250
    .line 251
    move-result v13

    .line 252
    if-eqz v13, :cond_6

    .line 253
    .line 254
    goto :goto_3

    .line 255
    :cond_6
    :try_start_1
    invoke-static {v0, v10}, Lf5;->g(Ljava/lang/String;I)Landroid/util/Pair;

    .line 256
    .line 257
    .line 258
    move-result-object v13

    .line 259
    iget-object v13, v13, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 260
    .line 261
    check-cast v13, Ljava/util/Set;

    .line 262
    .line 263
    invoke-interface {v13, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 264
    .line 265
    .line 266
    move-result v13

    .line 267
    if-eqz v13, :cond_7

    .line 268
    .line 269
    invoke-virtual {v4, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 270
    .line 271
    .line 272
    goto :goto_3

    .line 273
    :catchall_1
    move-exception v0

    .line 274
    const-wide v13, -0x3af4fffffc05L

    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    invoke-static {v13, v14, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 280
    .line 281
    .line 282
    move-result-object v13

    .line 283
    new-instance v14, Ljava/lang/StringBuilder;

    .line 284
    .line 285
    const-wide v2, -0x3b03fffffc05L

    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    invoke-static {v2, v3, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 291
    .line 292
    .line 293
    move-result-object v2

    .line 294
    invoke-direct {v14, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 295
    .line 296
    .line 297
    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    .line 299
    .line 300
    const-wide v2, -0x3b2afffffc05L

    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    invoke-static {v2, v3, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 306
    .line 307
    .line 308
    move-result-object v2

    .line 309
    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 310
    .line 311
    .line 312
    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 313
    .line 314
    .line 315
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 316
    .line 317
    .line 318
    move-result-object v2

    .line 319
    invoke-static {v13, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 320
    .line 321
    .line 322
    :cond_7
    :goto_3
    add-int/lit8 v11, v11, 0x1

    .line 323
    .line 324
    goto :goto_2

    .line 325
    :cond_8
    :goto_4
    const-wide v2, -0x3b2efffffc05L

    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    invoke-static {v2, v3, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 331
    .line 332
    .line 333
    const-wide v2, -0x3b3dfffffc05L

    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    invoke-static {v2, v3, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 339
    .line 340
    .line 341
    const-wide v2, -0x3b58fffffc05L

    .line 342
    .line 343
    .line 344
    .line 345
    .line 346
    invoke-static {v2, v3, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 347
    .line 348
    .line 349
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 350
    .line 351
    .line 352
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 353
    .line 354
    .line 355
    move-result-object v0

    .line 356
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 357
    .line 358
    .line 359
    move-result v2

    .line 360
    if-eqz v2, :cond_9

    .line 361
    .line 362
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 363
    .line 364
    .line 365
    move-result-object v2

    .line 366
    check-cast v2, Ljava/lang/String;

    .line 367
    .line 368
    new-instance v3, Landroid/content/ContentValues;

    .line 369
    .line 370
    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 371
    .line 372
    .line 373
    const-wide v4, -0x3b63fffffc05L

    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    invoke-static {v4, v5, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 379
    .line 380
    .line 381
    move-result-object v4

    .line 382
    invoke-virtual {v3, v4, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    .line 384
    .line 385
    const-wide v4, -0x3b6bfffffc05L

    .line 386
    .line 387
    .line 388
    .line 389
    .line 390
    invoke-static {v4, v5, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 391
    .line 392
    .line 393
    move-result-object v2

    .line 394
    invoke-virtual {v3, v2, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    .line 396
    .line 397
    iget-object v2, v1, Lorg/lsposed/lspd/service/Dex2OatService;->b:Landroid/database/sqlite/SQLiteDatabase;

    .line 398
    .line 399
    const-wide v4, -0x3b73fffffc05L

    .line 400
    .line 401
    .line 402
    .line 403
    .line 404
    invoke-static {v4, v5, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 405
    .line 406
    .line 407
    move-result-object v4

    .line 408
    const/4 v5, 0x0

    .line 409
    const/4 v15, 0x4

    .line 410
    invoke-virtual {v2, v4, v5, v3, v15}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 411
    .line 412
    .line 413
    goto :goto_5

    .line 414
    :cond_9
    :goto_6
    return-void

    .line 415
    :pswitch_0
    iget-object v1, v0, Ln6;->e:Ljava/lang/Object;

    .line 416
    .line 417
    check-cast v1, Lk7;

    .line 418
    .line 419
    iget-object v2, v0, Ln6;->b:Ljava/lang/String;

    .line 420
    .line 421
    iget v3, v0, Ln6;->d:I

    .line 422
    .line 423
    iget-object v0, v0, Ln6;->c:Ljava/lang/String;

    .line 424
    .line 425
    new-instance v4, Landroid/content/ContentValues;

    .line 426
    .line 427
    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 428
    .line 429
    .line 430
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 431
    .line 432
    invoke-virtual {v4, v2, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 433
    .line 434
    .line 435
    iget-object v1, v1, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 436
    .line 437
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 438
    .line 439
    const-wide v5, -0x2384fffffc05L

    .line 440
    .line 441
    .line 442
    .line 443
    .line 444
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 445
    .line 446
    .line 447
    move-result-object v5

    .line 448
    const-wide v6, -0x2392fffffc05L

    .line 449
    .line 450
    .line 451
    .line 452
    .line 453
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 454
    .line 455
    .line 456
    move-result-object v6

    .line 457
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 458
    .line 459
    .line 460
    move-result-object v7

    .line 461
    filled-new-array {v7, v0}, [Ljava/lang/String;

    .line 462
    .line 463
    .line 464
    move-result-object v7

    .line 465
    invoke-virtual {v1, v5, v4, v6, v7}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 466
    .line 467
    .line 468
    move-result v5

    .line 469
    if-lez v5, :cond_a

    .line 470
    .line 471
    goto :goto_7

    .line 472
    :cond_a
    const-wide v5, -0x23b6fffffc05L

    .line 473
    .line 474
    .line 475
    .line 476
    .line 477
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 478
    .line 479
    .line 480
    move-result-object v5

    .line 481
    invoke-virtual {v4, v5, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 482
    .line 483
    .line 484
    const-wide v5, -0x23c6fffffc05L

    .line 485
    .line 486
    .line 487
    .line 488
    .line 489
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 490
    .line 491
    .line 492
    move-result-object v0

    .line 493
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 494
    .line 495
    .line 496
    move-result-object v3

    .line 497
    invoke-virtual {v4, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 498
    .line 499
    .line 500
    const-wide v5, -0x23cefffffc05L

    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 506
    .line 507
    .line 508
    move-result-object v0

    .line 509
    const/4 v5, 0x0

    .line 510
    const/4 v15, 0x4

    .line 511
    invoke-virtual {v1, v0, v5, v4, v15}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 512
    .line 513
    .line 514
    :goto_7
    return-void

    .line 515
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
