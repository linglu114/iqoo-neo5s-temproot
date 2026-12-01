.class public final synthetic Lf6;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method public synthetic constructor <init>(Landroid/database/sqlite/SQLiteDatabase;B)V
    .locals 0

    .line 1
    iput-byte p2, p0, Lf6;->a:B

    .line 2
    .line 3
    iput-object p1, p0, Lf6;->b:Landroid/database/sqlite/SQLiteDatabase;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    .line 1
    iget-byte v0, p0, Lf6;->a:B

    .line 2
    .line 3
    iget-object v1, p0, Lf6;->b:Landroid/database/sqlite/SQLiteDatabase;

    .line 4
    .line 5
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    const-wide v3, -0x2e6dfffffc05L

    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    .line 24
    .line 25
    .line 26
    const/4 p0, 0x3

    .line 27
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->setVersion(I)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :pswitch_0
    const-wide v3, -0x2eb6fffffc05L

    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    .line 45
    .line 46
    .line 47
    const-wide v3, -0x2ed8fffffc05L

    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    .line 61
    .line 62
    .line 63
    const-wide v3, -0x2ef5fffffc05L

    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    .line 77
    .line 78
    .line 79
    const-wide v3, -0x2f1cfffffc05L

    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    .line 93
    .line 94
    .line 95
    const-wide v3, -0x2f47fffffc05L

    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    .line 109
    .line 110
    .line 111
    const-wide v3, -0x3004fffffc05L

    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    .line 125
    .line 126
    .line 127
    const-wide v3, -0x30f4fffffc05L

    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object p0

    .line 136
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 137
    .line 138
    .line 139
    move-result-object p0

    .line 140
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    .line 141
    .line 142
    .line 143
    new-instance p0, Lf6;

    .line 144
    .line 145
    const/4 v0, 0x0

    .line 146
    invoke-direct {p0, v1, v0}, Lf6;-><init>(Landroid/database/sqlite/SQLiteDatabase;B)V

    .line 147
    .line 148
    .line 149
    invoke-static {v1, p0}, Lk7;->p(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Runnable;)V

    .line 150
    .line 151
    .line 152
    new-instance p0, Lf6;

    .line 153
    .line 154
    const/4 v0, 0x1

    .line 155
    invoke-direct {p0, v1, v0}, Lf6;-><init>(Landroid/database/sqlite/SQLiteDatabase;B)V

    .line 156
    .line 157
    .line 158
    invoke-static {v1, p0}, Lk7;->p(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Runnable;)V

    .line 159
    .line 160
    .line 161
    const-wide v3, -0x3142fffffc05L

    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object p0

    .line 170
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 171
    .line 172
    .line 173
    move-result-object p0

    .line 174
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    .line 175
    .line 176
    .line 177
    const-wide v3, -0x3158fffffc05L

    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object p0

    .line 186
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    .line 191
    .line 192
    .line 193
    const/4 p0, 0x2

    .line 194
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->setVersion(I)V

    .line 195
    .line 196
    .line 197
    return-void

    .line 198
    :pswitch_1
    const-wide v3, -0x318efffffc05L

    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object p0

    .line 207
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 208
    .line 209
    .line 210
    move-result-object p0

    .line 211
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    .line 212
    .line 213
    .line 214
    return-void

    .line 215
    :pswitch_2
    const-wide v0, -0x299cfffffc05L

    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v4

    .line 224
    const-wide v0, -0x29a8fffffc05L

    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v0

    .line 233
    filled-new-array {v0}, [Ljava/lang/String;

    .line 234
    .line 235
    .line 236
    move-result-object v5

    .line 237
    const-wide v0, -0x29adfffffc05L

    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 243
    .line 244
    .line 245
    move-result-object v6

    .line 246
    const/4 v9, 0x0

    .line 247
    const/4 v10, 0x0

    .line 248
    iget-object v3, p0, Lf6;->b:Landroid/database/sqlite/SQLiteDatabase;

    .line 249
    .line 250
    const/4 v7, 0x0

    .line 251
    const/4 v8, 0x0

    .line 252
    invoke-virtual/range {v3 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 253
    .line 254
    .line 255
    move-result-object p0

    .line 256
    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    .line 257
    .line 258
    .line 259
    move-result v0

    .line 260
    if-eqz v0, :cond_0

    .line 261
    .line 262
    const-wide v0, -0x29cdfffffc05L

    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object v0

    .line 271
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 272
    .line 273
    .line 274
    move-result v0

    .line 275
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getBlob(I)[B

    .line 276
    .line 277
    .line 278
    move-result-object v0

    .line 279
    invoke-static {v0}, Lab;->b([B)Ljava/lang/Object;

    .line 280
    .line 281
    .line 282
    move-result-object v0

    .line 283
    instance-of v1, v0, Ljava/util/Set;

    .line 284
    .line 285
    if-eqz v1, :cond_0

    .line 286
    .line 287
    check-cast v0, Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 288
    .line 289
    goto :goto_0

    .line 290
    :catchall_0
    move-exception v0

    .line 291
    move-object v1, v0

    .line 292
    goto :goto_2

    .line 293
    :cond_0
    const/4 v0, 0x0

    .line 294
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 295
    .line 296
    .line 297
    if-eqz v0, :cond_1

    .line 298
    .line 299
    new-instance p0, Landroid/content/ContentValues;

    .line 300
    .line 301
    invoke-direct {p0}, Landroid/content/ContentValues;-><init>()V

    .line 302
    .line 303
    .line 304
    const-wide v4, -0x29d2fffffc05L

    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object v1

    .line 313
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 314
    .line 315
    invoke-virtual {p0, v1, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 316
    .line 317
    .line 318
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 319
    .line 320
    .line 321
    move-result-object v0

    .line 322
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 323
    .line 324
    .line 325
    move-result v1

    .line 326
    if-eqz v1, :cond_1

    .line 327
    .line 328
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 329
    .line 330
    .line 331
    move-result-object v1

    .line 332
    check-cast v1, Ljava/lang/String;

    .line 333
    .line 334
    const-wide v4, -0x29e8fffffc05L

    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 340
    .line 341
    .line 342
    move-result-object v4

    .line 343
    const-wide v5, -0x29f6fffffc05L

    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 349
    .line 350
    .line 351
    move-result-object v5

    .line 352
    filled-new-array {v1}, [Ljava/lang/String;

    .line 353
    .line 354
    .line 355
    move-result-object v1

    .line 356
    invoke-virtual {v3, v4, p0, v5, v1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 357
    .line 358
    .line 359
    goto :goto_1

    .line 360
    :cond_1
    return-void

    .line 361
    :goto_2
    if-eqz p0, :cond_2

    .line 362
    .line 363
    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 364
    .line 365
    .line 366
    goto :goto_3

    .line 367
    :catchall_1
    move-exception v0

    .line 368
    move-object p0, v0

    .line 369
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 370
    .line 371
    .line 372
    :cond_2
    :goto_3
    throw v1

    .line 373
    :pswitch_3
    const-wide v3, -0x2a0afffffc05L

    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 379
    .line 380
    .line 381
    move-result-object p0

    .line 382
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 383
    .line 384
    .line 385
    return-void

    .line 386
    :pswitch_4
    const-wide v3, -0x2aeefffffc05L

    .line 387
    .line 388
    .line 389
    .line 390
    .line 391
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 392
    .line 393
    .line 394
    move-result-object p0

    .line 395
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 396
    .line 397
    .line 398
    move-result-object p0

    .line 399
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J

    .line 400
    .line 401
    .line 402
    const-wide v0, -0x2c06fffffc05L

    .line 403
    .line 404
    .line 405
    .line 406
    .line 407
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 408
    .line 409
    .line 410
    const-wide v0, -0x2c15fffffc05L

    .line 411
    .line 412
    .line 413
    .line 414
    .line 415
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 416
    .line 417
    .line 418
    return-void

    .line 419
    :pswitch_5
    const-wide v3, -0x2c27fffffc05L

    .line 420
    .line 421
    .line 422
    .line 423
    .line 424
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 425
    .line 426
    .line 427
    move-result-object p0

    .line 428
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 429
    .line 430
    .line 431
    const-wide v3, -0x2ce1fffffc05L

    .line 432
    .line 433
    .line 434
    .line 435
    .line 436
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 437
    .line 438
    .line 439
    move-result-object p0

    .line 440
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 441
    .line 442
    .line 443
    return-void

    .line 444
    :pswitch_6
    const-wide v3, -0x2d3dfffffc05L

    .line 445
    .line 446
    .line 447
    .line 448
    .line 449
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 450
    .line 451
    .line 452
    move-result-object p0

    .line 453
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 454
    .line 455
    .line 456
    const-wide v3, -0x2dd2fffffc05L

    .line 457
    .line 458
    .line 459
    .line 460
    .line 461
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 462
    .line 463
    .line 464
    move-result-object p0

    .line 465
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 466
    .line 467
    .line 468
    return-void

    .line 469
    :pswitch_7
    const-wide v3, -0x2e0afffffc05L

    .line 470
    .line 471
    .line 472
    .line 473
    .line 474
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 475
    .line 476
    .line 477
    move-result-object p0

    .line 478
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 479
    .line 480
    .line 481
    return-void

    .line 482
    :pswitch_8
    :try_start_2
    new-instance p0, Lf6;

    .line 483
    .line 484
    const/16 v0, 0x8

    .line 485
    .line 486
    invoke-direct {p0, v1, v0}, Lf6;-><init>(Landroid/database/sqlite/SQLiteDatabase;B)V

    .line 487
    .line 488
    .line 489
    invoke-static {v1, p0}, Lk7;->p(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 490
    .line 491
    .line 492
    goto :goto_4

    .line 493
    :catchall_2
    move-exception v0

    .line 494
    move-object p0, v0

    .line 495
    const-wide v0, -0x3170fffffc05L

    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 501
    .line 502
    .line 503
    move-result-object v0

    .line 504
    const-wide v3, -0x317ffffffc05L

    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 510
    .line 511
    .line 512
    move-result-object v1

    .line 513
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 514
    .line 515
    .line 516
    :goto_4
    return-void

    .line 517
    :pswitch_9
    const-wide v3, -0x31bdfffffc05L

    .line 518
    .line 519
    .line 520
    .line 521
    .line 522
    :try_start_3
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 523
    .line 524
    .line 525
    move-result-object p0

    .line 526
    invoke-virtual {v1, p0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 527
    .line 528
    .line 529
    move-result-object p0

    .line 530
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteStatement;->execute()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 531
    .line 532
    .line 533
    goto :goto_5

    .line 534
    :catchall_3
    move-exception v0

    .line 535
    move-object p0, v0

    .line 536
    const-wide v0, -0x31e8fffffc05L

    .line 537
    .line 538
    .line 539
    .line 540
    .line 541
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 542
    .line 543
    .line 544
    move-result-object v0

    .line 545
    const-wide v3, -0x31f7fffffc05L

    .line 546
    .line 547
    .line 548
    .line 549
    .line 550
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 551
    .line 552
    .line 553
    move-result-object v1

    .line 554
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 555
    .line 556
    .line 557
    :goto_5
    return-void

    .line 558
    nop

    .line 559
    :pswitch_data_0
    .packed-switch 0x0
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
