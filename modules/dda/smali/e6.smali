.class public final synthetic Le6;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:B


# direct methods
.method public synthetic constructor <init>(B)V
    .locals 0

    .line 1
    iput-byte p1, p0, Le6;->a:B

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public synthetic constructor <init>(Lk9;B)V
    .locals 0

    .line 7
    iput-byte p2, p0, Le6;->a:B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-byte v0, v0, Le6;->a:B

    .line 4
    .line 5
    const v1, -0xb704f

    .line 6
    .line 7
    .line 8
    const/4 v2, -0x1

    .line 9
    const/4 v3, 0x1

    .line 10
    const/4 v4, 0x2

    .line 11
    const/4 v5, 0x0

    .line 12
    const/4 v6, 0x0

    .line 13
    packed-switch v0, :pswitch_data_0

    .line 14
    .line 15
    .line 16
    move-object/from16 v1, p1

    .line 17
    .line 18
    check-cast v1, Lta;

    .line 19
    .line 20
    monitor-enter v1

    .line 21
    :try_start_0
    iput-object v6, v1, Lta;->a:Landroid/os/IBinder;

    .line 22
    .line 23
    monitor-exit v1

    .line 24
    return-void

    .line 25
    :catchall_0
    move-exception v0

    .line 26
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    throw v0

    .line 28
    :pswitch_0
    move-object/from16 v0, p1

    .line 29
    .line 30
    check-cast v0, Landroid/content/Intent;

    .line 31
    .line 32
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 33
    .line 34
    if-nez v0, :cond_0

    .line 35
    .line 36
    goto/16 :goto_1

    .line 37
    .line 38
    :cond_0
    const-wide v6, -0x4673fffffc05L

    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    invoke-static {v6, v7, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    const-wide v6, -0x467dfffffc05L

    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    invoke-static {v6, v7, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    const-wide v6, -0x4687fffffc05L

    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    invoke-static {v6, v7, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    const-wide v6, -0x4689fffffc05L

    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    invoke-static {v6, v7, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 74
    .line 75
    .line 76
    move-result-object v2

    .line 77
    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    const-wide v6, -0x4691fffffc05L

    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    invoke-static {v6, v7, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    .line 89
    .line 90
    .line 91
    move-result-object v2

    .line 92
    if-eqz v2, :cond_3

    .line 93
    .line 94
    invoke-virtual {v2}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    .line 95
    .line 96
    .line 97
    move-result-object v6

    .line 98
    invoke-interface {v6}, Ljava/util/Set;->isEmpty()Z

    .line 99
    .line 100
    .line 101
    move-result v7

    .line 102
    if-nez v7, :cond_3

    .line 103
    .line 104
    const-wide v7, -0x4693fffffc05L

    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    invoke-static {v7, v8, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    invoke-interface {v6}, Ljava/util/Set;->size()I

    .line 113
    .line 114
    .line 115
    const-wide v7, -0x469efffffc05L

    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    invoke-static {v7, v8, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 124
    .line 125
    .line 126
    move-result-object v6

    .line 127
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 128
    .line 129
    .line 130
    move-result v7

    .line 131
    if-eqz v7, :cond_2

    .line 132
    .line 133
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object v7

    .line 137
    check-cast v7, Ljava/lang/String;

    .line 138
    .line 139
    const-wide v8, -0x46a3fffffc05L

    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    invoke-static {v8, v9, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    const-wide v8, -0x46a8fffffc05L

    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    invoke-static {v8, v9, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    invoke-virtual {v2, v7}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 156
    .line 157
    .line 158
    move-result-object v7

    .line 159
    if-nez v7, :cond_1

    .line 160
    .line 161
    const-wide v7, -0x46aafffffc05L

    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    invoke-static {v7, v8, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    goto :goto_0

    .line 170
    :cond_1
    const-wide v8, -0x46affffffc05L

    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    invoke-static {v8, v9, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    const-wide v8, -0x46b1fffffc05L

    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    invoke-static {v8, v9, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    const-wide v7, -0x46b4fffffc05L

    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    invoke-static {v7, v8, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    goto :goto_0

    .line 198
    :cond_2
    const-wide v6, -0x46b6fffffc05L

    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    invoke-static {v6, v7, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    :cond_3
    const-wide v6, -0x46bbfffffc05L

    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    invoke-static {v6, v7, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    const-wide v6, -0x46bdfffffc05L

    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    invoke-static {v6, v7, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 220
    .line 221
    .line 222
    sget-object v2, Laa;->h:Laa;

    .line 223
    .line 224
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 225
    .line 226
    .line 227
    iget-object v2, v2, Laa;->b:Lz9;

    .line 228
    .line 229
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v6

    .line 233
    if-nez v6, :cond_4

    .line 234
    .line 235
    goto/16 :goto_1

    .line 236
    .line 237
    :cond_4
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 238
    .line 239
    .line 240
    move-result-object v7

    .line 241
    if-nez v7, :cond_5

    .line 242
    .line 243
    goto/16 :goto_1

    .line 244
    .line 245
    :cond_5
    invoke-virtual {v7}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v7

    .line 249
    const-wide v8, -0x433bfffffc05L

    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    invoke-static {v8, v9, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 255
    .line 256
    .line 257
    move-result-object v8

    .line 258
    const/16 v9, 0x270f

    .line 259
    .line 260
    invoke-virtual {v0, v8, v9}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 261
    .line 262
    .line 263
    move-result v8

    .line 264
    if-eq v8, v9, :cond_d

    .line 265
    .line 266
    if-gtz v8, :cond_6

    .line 267
    .line 268
    goto/16 :goto_1

    .line 269
    .line 270
    :cond_6
    const-wide v9, -0x4354fffffc05L

    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    invoke-static {v9, v10, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 276
    .line 277
    .line 278
    move-result-object v9

    .line 279
    const/16 v10, -0x2710

    .line 280
    .line 281
    invoke-virtual {v0, v9, v10}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 282
    .line 283
    .line 284
    move-result v9

    .line 285
    if-ne v9, v10, :cond_7

    .line 286
    .line 287
    const v9, 0x186a0

    .line 288
    .line 289
    .line 290
    rem-int v9, v8, v9

    .line 291
    .line 292
    :cond_7
    const-wide v10, -0x4375fffffc05L

    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    invoke-static {v10, v11, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 298
    .line 299
    .line 300
    const-wide v10, -0x4392fffffc05L

    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    invoke-static {v10, v11, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 306
    .line 307
    .line 308
    const-wide v10, -0x43a8fffffc05L

    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    invoke-static {v10, v11, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 314
    .line 315
    .line 316
    const-wide v10, -0x43b1fffffc05L

    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    invoke-static {v10, v11, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 322
    .line 323
    .line 324
    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    .line 325
    .line 326
    .line 327
    move-result v10

    .line 328
    const v11, 0x1f50b9c2

    .line 329
    .line 330
    .line 331
    if-eq v10, v11, :cond_a

    .line 332
    .line 333
    const v11, 0x5c1076e2

    .line 334
    .line 335
    .line 336
    if-eq v10, v11, :cond_8

    .line 337
    .line 338
    goto :goto_1

    .line 339
    :cond_8
    const-wide v10, -0x43bafffffc05L

    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    invoke-static {v10, v11, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 345
    .line 346
    .line 347
    move-result-object v10

    .line 348
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 349
    .line 350
    .line 351
    move-result v6

    .line 352
    if-eqz v6, :cond_d

    .line 353
    .line 354
    const-wide v10, -0x4404fffffc05L

    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    invoke-static {v10, v11, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 360
    .line 361
    .line 362
    move-result-object v1

    .line 363
    invoke-virtual {v0, v1, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 364
    .line 365
    .line 366
    move-result v0

    .line 367
    if-eqz v0, :cond_9

    .line 368
    .line 369
    invoke-static {v2, v4, v9, v8, v7}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    .line 370
    .line 371
    .line 372
    move-result-object v0

    .line 373
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 374
    .line 375
    .line 376
    goto :goto_1

    .line 377
    :cond_9
    invoke-static {v2, v3, v9, v8, v7}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    .line 378
    .line 379
    .line 380
    move-result-object v0

    .line 381
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 382
    .line 383
    .line 384
    goto :goto_1

    .line 385
    :cond_a
    const-wide v3, -0x43defffffc05L

    .line 386
    .line 387
    .line 388
    .line 389
    .line 390
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 391
    .line 392
    .line 393
    move-result-object v3

    .line 394
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 395
    .line 396
    .line 397
    move-result v3

    .line 398
    if-eqz v3, :cond_d

    .line 399
    .line 400
    const-wide v3, -0x4423fffffc05L

    .line 401
    .line 402
    .line 403
    .line 404
    .line 405
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 406
    .line 407
    .line 408
    move-result-object v3

    .line 409
    invoke-virtual {v0, v3, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 410
    .line 411
    .line 412
    move-result v3

    .line 413
    if-eqz v3, :cond_b

    .line 414
    .line 415
    goto :goto_1

    .line 416
    :cond_b
    const-wide v3, -0x4442fffffc05L

    .line 417
    .line 418
    .line 419
    .line 420
    .line 421
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 422
    .line 423
    .line 424
    move-result-object v1

    .line 425
    invoke-virtual {v0, v1, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 426
    .line 427
    .line 428
    move-result v0

    .line 429
    if-eqz v0, :cond_c

    .line 430
    .line 431
    const/4 v0, 0x4

    .line 432
    invoke-static {v2, v0, v9, v8, v7}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    .line 433
    .line 434
    .line 435
    move-result-object v0

    .line 436
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 437
    .line 438
    .line 439
    goto :goto_1

    .line 440
    :cond_c
    const/4 v0, 0x3

    .line 441
    invoke-static {v2, v0, v9, v8, v7}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    .line 442
    .line 443
    .line 444
    move-result-object v0

    .line 445
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 446
    .line 447
    .line 448
    :cond_d
    :goto_1
    return-void

    .line 449
    :pswitch_1
    move-object/from16 v0, p1

    .line 450
    .line 451
    check-cast v0, Landroid/content/Intent;

    .line 452
    .line 453
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 454
    .line 455
    const-wide v7, -0x46eefffffc05L

    .line 456
    .line 457
    .line 458
    .line 459
    .line 460
    invoke-static {v7, v8, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 461
    .line 462
    .line 463
    const-wide v7, -0x46fdfffffc05L

    .line 464
    .line 465
    .line 466
    .line 467
    .line 468
    invoke-static {v7, v8, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 469
    .line 470
    .line 471
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 472
    .line 473
    .line 474
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 475
    .line 476
    .line 477
    move-result-object v2

    .line 478
    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    .line 479
    .line 480
    .line 481
    move-result-object v0

    .line 482
    if-eqz v0, :cond_1c

    .line 483
    .line 484
    if-nez v2, :cond_e

    .line 485
    .line 486
    goto/16 :goto_a

    .line 487
    .line 488
    :cond_e
    const-wide v7, -0x4713fffffc05L

    .line 489
    .line 490
    .line 491
    .line 492
    .line 493
    invoke-static {v7, v8, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 494
    .line 495
    .line 496
    move-result-object v7

    .line 497
    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    .line 498
    .line 499
    .line 500
    move-result-object v0

    .line 501
    if-nez v0, :cond_f

    .line 502
    .line 503
    goto/16 :goto_a

    .line 504
    .line 505
    :cond_f
    invoke-virtual {v2}, Landroid/net/Uri;->getEncodedAuthority()Ljava/lang/String;

    .line 506
    .line 507
    .line 508
    move-result-object v7

    .line 509
    if-nez v7, :cond_10

    .line 510
    .line 511
    goto/16 :goto_a

    .line 512
    .line 513
    :cond_10
    const-wide v8, -0x471cfffffc05L

    .line 514
    .line 515
    .line 516
    .line 517
    .line 518
    invoke-static {v8, v9, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 519
    .line 520
    .line 521
    move-result-object v8

    .line 522
    invoke-virtual {v7, v8, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 523
    .line 524
    .line 525
    move-result-object v7

    .line 526
    array-length v8, v7

    .line 527
    if-eq v8, v4, :cond_11

    .line 528
    .line 529
    goto/16 :goto_a

    .line 530
    .line 531
    :cond_11
    aget-object v4, v7, v5

    .line 532
    .line 533
    :try_start_1
    aget-object v7, v7, v3

    .line 534
    .line 535
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 536
    .line 537
    .line 538
    move-result v7
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_2

    .line 539
    invoke-virtual {v2}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    .line 540
    .line 541
    .line 542
    move-result-object v8

    .line 543
    const-wide v9, -0x471efffffc05L

    .line 544
    .line 545
    .line 546
    .line 547
    .line 548
    invoke-static {v9, v10, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 549
    .line 550
    .line 551
    move-result-object v9

    .line 552
    invoke-virtual {v2, v9}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    .line 553
    .line 554
    .line 555
    move-result-object v2

    .line 556
    if-nez v2, :cond_12

    .line 557
    .line 558
    goto/16 :goto_a

    .line 559
    .line 560
    :cond_12
    new-instance v9, Ljava/util/ArrayList;

    .line 561
    .line 562
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 563
    .line 564
    .line 565
    invoke-static {v0}, Lf8;->b(Landroid/os/IBinder;)Lg8;

    .line 566
    .line 567
    .line 568
    move-result-object v10

    .line 569
    invoke-static {v4, v7, v0}, Lb9;->q(Ljava/lang/String;ILandroid/os/IBinder;)Z

    .line 570
    .line 571
    .line 572
    move-result v0

    .line 573
    if-nez v0, :cond_13

    .line 574
    .line 575
    goto/16 :goto_a

    .line 576
    .line 577
    :cond_13
    :try_start_2
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 578
    .line 579
    .line 580
    move-result-object v0

    .line 581
    :cond_14
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 582
    .line 583
    .line 584
    move-result v11

    .line 585
    if-eqz v11, :cond_17

    .line 586
    .line 587
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 588
    .line 589
    .line 590
    move-result-object v11

    .line 591
    check-cast v11, Ljava/lang/String;

    .line 592
    .line 593
    sget-object v12, Lf5;->d:Landroid/content/pm/IPackageManager;

    .line 594
    .line 595
    if-nez v12, :cond_15

    .line 596
    .line 597
    move-object v12, v6

    .line 598
    goto :goto_3

    .line 599
    :cond_15
    sget v13, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 600
    .line 601
    const/16 v14, 0x21

    .line 602
    .line 603
    if-lt v13, v14, :cond_16

    .line 604
    .line 605
    const-wide/16 v13, 0x0

    .line 606
    .line 607
    invoke-interface {v12, v11, v13, v14, v7}, Landroid/content/pm/IPackageManager;->getApplicationInfo(Ljava/lang/String;JI)Landroid/content/pm/ApplicationInfo;

    .line 608
    .line 609
    .line 610
    move-result-object v12

    .line 611
    goto :goto_3

    .line 612
    :cond_16
    invoke-interface {v12, v11, v5, v7}, Landroid/content/pm/IPackageManager;->getApplicationInfo(Ljava/lang/String;II)Landroid/content/pm/ApplicationInfo;

    .line 613
    .line 614
    .line 615
    move-result-object v12

    .line 616
    :goto_3
    if-eqz v12, :cond_14

    .line 617
    .line 618
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 619
    .line 620
    .line 621
    goto :goto_2

    .line 622
    :catchall_1
    move-exception v0

    .line 623
    goto/16 :goto_9

    .line 624
    .line 625
    :catch_0
    move-exception v0

    .line 626
    goto/16 :goto_7

    .line 627
    .line 628
    :cond_17
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    .line 629
    .line 630
    .line 631
    move-result v0

    .line 632
    sparse-switch v0, :sswitch_data_0

    .line 633
    .line 634
    .line 635
    goto/16 :goto_4

    .line 636
    .line 637
    :sswitch_0
    const-wide v5, -0x4739fffffc05L

    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 643
    .line 644
    .line 645
    move-result-object v0

    .line 646
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 647
    .line 648
    .line 649
    move-result v0

    .line 650
    if-eqz v0, :cond_19

    .line 651
    .line 652
    invoke-static {v3}, Lk7;->t(Z)Lk7;

    .line 653
    .line 654
    .line 655
    move-result-object v0

    .line 656
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 657
    .line 658
    .line 659
    const-wide v5, -0x209afffffc05L

    .line 660
    .line 661
    .line 662
    .line 663
    .line 664
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 665
    .line 666
    .line 667
    move-result-object v3

    .line 668
    new-instance v5, Ln6;

    .line 669
    .line 670
    invoke-direct {v5, v0, v3, v7, v4}, Ln6;-><init>(Lk7;Ljava/lang/String;ILjava/lang/String;)V

    .line 671
    .line 672
    .line 673
    invoke-virtual {v0, v5}, Lk7;->q(Ljava/lang/Runnable;)V

    .line 674
    .line 675
    .line 676
    const-wide v5, -0x4765fffffc05L

    .line 677
    .line 678
    .line 679
    .line 680
    .line 681
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 682
    .line 683
    .line 684
    move-result-object v0

    .line 685
    move-object v3, v10

    .line 686
    check-cast v3, Le8;

    .line 687
    .line 688
    invoke-virtual {v3, v0}, Le8;->c(Ljava/lang/String;)V

    .line 689
    .line 690
    .line 691
    goto :goto_4

    .line 692
    :sswitch_1
    const-wide v5, -0x472dfffffc05L

    .line 693
    .line 694
    .line 695
    .line 696
    .line 697
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 698
    .line 699
    .line 700
    move-result-object v0

    .line 701
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 702
    .line 703
    .line 704
    move-result v0

    .line 705
    if-eqz v0, :cond_19

    .line 706
    .line 707
    const-wide v5, -0x474ffffffc05L

    .line 708
    .line 709
    .line 710
    .line 711
    .line 712
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 713
    .line 714
    .line 715
    move-result-object v0

    .line 716
    move-object v3, v10

    .line 717
    check-cast v3, Le8;

    .line 718
    .line 719
    invoke-virtual {v3, v0}, Le8;->c(Ljava/lang/String;)V

    .line 720
    .line 721
    .line 722
    goto :goto_4

    .line 723
    :sswitch_2
    const-wide v5, -0x4725fffffc05L

    .line 724
    .line 725
    .line 726
    .line 727
    .line 728
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 729
    .line 730
    .line 731
    move-result-object v0

    .line 732
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 733
    .line 734
    .line 735
    move-result v0

    .line 736
    if-eqz v0, :cond_19

    .line 737
    .line 738
    invoke-static {v3}, Lk7;->t(Z)Lk7;

    .line 739
    .line 740
    .line 741
    move-result-object v0

    .line 742
    invoke-virtual {v0, v4, v9, v7}, Lk7;->F(Ljava/lang/String;Ljava/util/ArrayList;I)Z

    .line 743
    .line 744
    .line 745
    move-result v0

    .line 746
    if-eqz v0, :cond_18

    .line 747
    .line 748
    move-object v0, v10

    .line 749
    check-cast v0, Le8;

    .line 750
    .line 751
    invoke-virtual {v0, v9}, Le8;->b(Ljava/util/ArrayList;)V

    .line 752
    .line 753
    .line 754
    goto :goto_4

    .line 755
    :cond_18
    const-wide v5, -0x473ffffffc05L

    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 761
    .line 762
    .line 763
    move-result-object v0

    .line 764
    move-object v3, v10

    .line 765
    check-cast v3, Le8;

    .line 766
    .line 767
    invoke-virtual {v3, v0}, Le8;->c(Ljava/lang/String;)V

    .line 768
    .line 769
    .line 770
    goto :goto_4

    .line 771
    :sswitch_3
    const-wide v5, -0x4732fffffc05L

    .line 772
    .line 773
    .line 774
    .line 775
    .line 776
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 777
    .line 778
    .line 779
    move-result-object v0

    .line 780
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 781
    .line 782
    .line 783
    move-result v0

    .line 784
    if-eqz v0, :cond_19

    .line 785
    .line 786
    const-wide v5, -0x475dfffffc05L

    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 792
    .line 793
    .line 794
    move-result-object v0

    .line 795
    move-object v3, v10

    .line 796
    check-cast v3, Le8;

    .line 797
    .line 798
    invoke-virtual {v3, v0}, Le8;->c(Ljava/lang/String;)V

    .line 799
    .line 800
    .line 801
    :cond_19
    :goto_4
    const-wide v5, -0x4775fffffc05L

    .line 802
    .line 803
    .line 804
    .line 805
    .line 806
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 807
    .line 808
    .line 809
    move-result-object v0

    .line 810
    const-wide v5, -0x4784fffffc05L

    .line 811
    .line 812
    .line 813
    .line 814
    .line 815
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 816
    .line 817
    .line 818
    move-result-object v3

    .line 819
    const-wide v5, -0x47a2fffffc05L

    .line 820
    .line 821
    .line 822
    .line 823
    .line 824
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 825
    .line 826
    .line 827
    move-result-object v1

    .line 828
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 829
    .line 830
    .line 831
    move-result v1

    .line 832
    if-eqz v1, :cond_1a

    .line 833
    .line 834
    goto :goto_5

    .line 835
    :cond_1a
    move-object v9, v8

    .line 836
    :goto_5
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 837
    .line 838
    .line 839
    move-result-object v1

    .line 840
    filled-new-array {v9, v8, v4, v1}, [Ljava/lang/Object;

    .line 841
    .line 842
    .line 843
    move-result-object v1

    .line 844
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 845
    .line 846
    .line 847
    move-result-object v1

    .line 848
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 849
    .line 850
    .line 851
    :catch_1
    :goto_6
    invoke-static {v4, v7}, Lb9;->a(Ljava/lang/String;I)V

    .line 852
    .line 853
    .line 854
    goto :goto_a

    .line 855
    :goto_7
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 856
    .line 857
    .line 858
    move-result-object v1

    .line 859
    if-eqz v1, :cond_1b

    .line 860
    .line 861
    goto :goto_8

    .line 862
    :cond_1b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 863
    .line 864
    .line 865
    move-result-object v0

    .line 866
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 867
    .line 868
    .line 869
    move-result-object v1

    .line 870
    :goto_8
    check-cast v10, Le8;

    .line 871
    .line 872
    invoke-virtual {v10, v1}, Le8;->c(Ljava/lang/String;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 873
    .line 874
    .line 875
    goto :goto_6

    .line 876
    :goto_9
    invoke-static {v4, v7}, Lb9;->a(Ljava/lang/String;I)V

    .line 877
    .line 878
    .line 879
    throw v0

    .line 880
    :catch_2
    :cond_1c
    :goto_a
    return-void

    .line 881
    :pswitch_2
    move-object/from16 v0, p1

    .line 882
    .line 883
    check-cast v0, Landroid/content/Intent;

    .line 884
    .line 885
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 886
    .line 887
    .line 888
    move-result-object v0

    .line 889
    if-nez v0, :cond_1d

    .line 890
    .line 891
    goto/16 :goto_b

    .line 892
    .line 893
    :cond_1d
    invoke-virtual {v0}, Landroid/net/Uri;->getEncodedAuthority()Ljava/lang/String;

    .line 894
    .line 895
    .line 896
    move-result-object v0

    .line 897
    if-nez v0, :cond_1e

    .line 898
    .line 899
    goto/16 :goto_b

    .line 900
    .line 901
    :cond_1e
    sget-object v6, Lab;->a:[Ljava/lang/String;

    .line 902
    .line 903
    const-wide v7, -0x46ecfffffc05L

    .line 904
    .line 905
    .line 906
    .line 907
    .line 908
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 909
    .line 910
    .line 911
    move-result-object v7

    .line 912
    invoke-virtual {v0, v7, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 913
    .line 914
    .line 915
    move-result-object v0

    .line 916
    array-length v7, v0

    .line 917
    if-eq v7, v4, :cond_1f

    .line 918
    .line 919
    goto/16 :goto_b

    .line 920
    .line 921
    :cond_1f
    aget-object v11, v0, v5

    .line 922
    .line 923
    :try_start_4
    aget-object v0, v0, v3

    .line 924
    .line 925
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 926
    .line 927
    .line 928
    move-result v0
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_3

    .line 929
    invoke-static {v3}, Lk7;->t(Z)Lk7;

    .line 930
    .line 931
    .line 932
    move-result-object v4

    .line 933
    invoke-virtual {v4, v0, v11, v5}, Lk7;->j(ILjava/lang/String;Z)Z

    .line 934
    .line 935
    .line 936
    move-result v4

    .line 937
    if-eqz v4, :cond_20

    .line 938
    .line 939
    sget-object v4, Lb9;->a:Ljava/lang/String;

    .line 940
    .line 941
    :try_start_5
    new-instance v4, Ls7;

    .line 942
    .line 943
    invoke-direct {v4}, Ls7;-><init>()V

    .line 944
    .line 945
    .line 946
    const v5, 0x7f030016

    .line 947
    .line 948
    .line 949
    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 950
    .line 951
    .line 952
    move-result-object v5

    .line 953
    filled-new-array {v11}, [Ljava/lang/Object;

    .line 954
    .line 955
    .line 956
    move-result-object v7

    .line 957
    const v8, 0x7f030015

    .line 958
    .line 959
    .line 960
    invoke-virtual {v4, v8, v7}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 961
    .line 962
    .line 963
    move-result-object v4

    .line 964
    new-instance v13, Lw9;

    .line 965
    .line 966
    const-wide v7, -0x6e16fffffc05L

    .line 967
    .line 968
    .line 969
    .line 970
    .line 971
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 972
    .line 973
    .line 974
    move-result-object v7

    .line 975
    invoke-direct {v13, v7}, Lw9;-><init>(Ljava/lang/String;)V

    .line 976
    .line 977
    .line 978
    iput-object v5, v13, Lw9;->b:Ljava/lang/CharSequence;

    .line 979
    .line 980
    iput-object v4, v13, Lw9;->c:Ljava/lang/CharSequence;

    .line 981
    .line 982
    invoke-static {}, Lb9;->i()Landroid/graphics/drawable/Icon;

    .line 983
    .line 984
    .line 985
    move-result-object v5

    .line 986
    iput-object v5, v13, Lw9;->d:Landroid/graphics/drawable/Icon;

    .line 987
    .line 988
    invoke-static {v11, v0}, Lb9;->f(Ljava/lang/String;I)Landroid/app/PendingIntent;

    .line 989
    .line 990
    .line 991
    move-result-object v5

    .line 992
    iput-object v5, v13, Lw9;->e:Landroid/app/PendingIntent;

    .line 993
    .line 994
    iput v2, v13, Lw9;->f:I

    .line 995
    .line 996
    iput v1, v13, Lw9;->g:I

    .line 997
    .line 998
    iput-boolean v3, v13, Lw9;->h:Z

    .line 999
    .line 1000
    iput-object v4, v13, Lw9;->l:Ljava/lang/CharSequence;

    .line 1001
    .line 1002
    iget-object v1, v13, Lw9;->j:Landroid/os/Bundle;

    .line 1003
    .line 1004
    const-wide v2, -0x6e2dfffffc05L

    .line 1005
    .line 1006
    .line 1007
    .line 1008
    .line 1009
    invoke-static {v2, v3, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1010
    .line 1011
    .line 1012
    move-result-object v2

    .line 1013
    const-wide v3, -0x6e3ffffffc05L

    .line 1014
    .line 1015
    .line 1016
    .line 1017
    .line 1018
    invoke-static {v3, v4, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1019
    .line 1020
    .line 1021
    move-result-object v3

    .line 1022
    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1023
    .line 1024
    .line 1025
    sget-object v8, Lua;->g:Lc8;

    .line 1026
    .line 1027
    const-wide v1, -0x6e47fffffc05L

    .line 1028
    .line 1029
    .line 1030
    .line 1031
    .line 1032
    invoke-static {v1, v2, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1033
    .line 1034
    .line 1035
    move-result-object v9

    .line 1036
    sget-object v10, Lb9;->a:Ljava/lang/String;

    .line 1037
    .line 1038
    const-wide v1, -0x6e4ffffffc05L

    .line 1039
    .line 1040
    .line 1041
    .line 1042
    .line 1043
    invoke-static {v1, v2, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1044
    .line 1045
    .line 1046
    move-result-object v1

    .line 1047
    invoke-static {v0, v1, v11}, Lb9;->p(ILjava/lang/String;Ljava/lang/String;)I

    .line 1048
    .line 1049
    .line 1050
    move-result v12

    .line 1051
    invoke-virtual/range {v8 .. v13}, Lc8;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILw9;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 1052
    .line 1053
    .line 1054
    goto :goto_b

    .line 1055
    :catchall_2
    move-exception v0

    .line 1056
    const-wide v1, -0x6e66fffffc05L

    .line 1057
    .line 1058
    .line 1059
    .line 1060
    .line 1061
    invoke-static {v1, v2, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1062
    .line 1063
    .line 1064
    move-result-object v1

    .line 1065
    const-wide v2, -0x6e75fffffc05L

    .line 1066
    .line 1067
    .line 1068
    .line 1069
    .line 1070
    invoke-static {v2, v3, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1071
    .line 1072
    .line 1073
    move-result-object v2

    .line 1074
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1075
    .line 1076
    .line 1077
    :catch_3
    :cond_20
    :goto_b
    return-void

    .line 1078
    :pswitch_3
    move-object/from16 v0, p1

    .line 1079
    .line 1080
    check-cast v0, Landroid/content/Intent;

    .line 1081
    .line 1082
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 1083
    .line 1084
    .line 1085
    move-result-object v0

    .line 1086
    invoke-static {v0}, Lv8;->s(Landroid/net/Uri;)V

    .line 1087
    .line 1088
    .line 1089
    return-void

    .line 1090
    :pswitch_4
    move-object/from16 v0, p1

    .line 1091
    .line 1092
    check-cast v0, Landroid/content/Intent;

    .line 1093
    .line 1094
    invoke-static {v6}, Lv8;->s(Landroid/net/Uri;)V

    .line 1095
    .line 1096
    .line 1097
    return-void

    .line 1098
    :pswitch_5
    move-object/from16 v0, p1

    .line 1099
    .line 1100
    check-cast v0, Landroid/content/Intent;

    .line 1101
    .line 1102
    sget-object v6, Lab;->a:[Ljava/lang/String;

    .line 1103
    .line 1104
    sget-boolean v7, Lqa;->a:Z

    .line 1105
    .line 1106
    if-nez v7, :cond_21

    .line 1107
    .line 1108
    goto/16 :goto_c

    .line 1109
    .line 1110
    :cond_21
    sget-object v7, Lqa;->h:Ljava/lang/String;

    .line 1111
    .line 1112
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 1113
    .line 1114
    .line 1115
    move-result-object v8

    .line 1116
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1117
    .line 1118
    .line 1119
    move-result v8

    .line 1120
    if-eqz v8, :cond_22

    .line 1121
    .line 1122
    sget-object v0, Lua;->k:Ljava/util/concurrent/ExecutorService;

    .line 1123
    .line 1124
    new-instance v1, Lc9;

    .line 1125
    .line 1126
    invoke-direct {v1, v4}, Lc9;-><init>(B)V

    .line 1127
    .line 1128
    .line 1129
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 1130
    .line 1131
    .line 1132
    goto/16 :goto_c

    .line 1133
    .line 1134
    :cond_22
    sget-object v4, Lqa;->i:Ljava/lang/String;

    .line 1135
    .line 1136
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 1137
    .line 1138
    .line 1139
    move-result-object v8

    .line 1140
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1141
    .line 1142
    .line 1143
    move-result v4

    .line 1144
    if-eqz v4, :cond_23

    .line 1145
    .line 1146
    :try_start_6
    invoke-static {}, Lc5;->o()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 1147
    .line 1148
    .line 1149
    goto/16 :goto_c

    .line 1150
    .line 1151
    :catchall_3
    move-exception v0

    .line 1152
    const-wide v1, -0x46ccfffffc05L

    .line 1153
    .line 1154
    .line 1155
    .line 1156
    .line 1157
    invoke-static {v1, v2, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1158
    .line 1159
    .line 1160
    move-result-object v1

    .line 1161
    const-wide v2, -0x46dbfffffc05L

    .line 1162
    .line 1163
    .line 1164
    .line 1165
    .line 1166
    invoke-static {v2, v3, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1167
    .line 1168
    .line 1169
    move-result-object v2

    .line 1170
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1171
    .line 1172
    .line 1173
    goto/16 :goto_c

    .line 1174
    .line 1175
    :cond_23
    sget-object v4, Lqa;->j:Ljava/lang/String;

    .line 1176
    .line 1177
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 1178
    .line 1179
    .line 1180
    move-result-object v8

    .line 1181
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1182
    .line 1183
    .line 1184
    move-result v4

    .line 1185
    if-eqz v4, :cond_24

    .line 1186
    .line 1187
    invoke-static {v3}, Lk7;->t(Z)Lk7;

    .line 1188
    .line 1189
    .line 1190
    move-result-object v0

    .line 1191
    invoke-virtual {v0}, Lk7;->l()I

    .line 1192
    .line 1193
    .line 1194
    move-result v0

    .line 1195
    sget-object v4, Lb9;->a:Ljava/lang/String;

    .line 1196
    .line 1197
    :try_start_7
    new-instance v4, Landroid/content/Intent;

    .line 1198
    .line 1199
    sget-object v8, Lb9;->f:Ljava/lang/String;

    .line 1200
    .line 1201
    invoke-direct {v4, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1202
    .line 1203
    .line 1204
    const-wide v8, -0x6c25fffffc05L

    .line 1205
    .line 1206
    .line 1207
    .line 1208
    .line 1209
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1210
    .line 1211
    .line 1212
    move-result-object v8

    .line 1213
    invoke-virtual {v4, v8}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1214
    .line 1215
    .line 1216
    new-instance v8, Landroid/content/Intent;

    .line 1217
    .line 1218
    invoke-direct {v8, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1219
    .line 1220
    .line 1221
    const-wide v9, -0x6c2dfffffc05L

    .line 1222
    .line 1223
    .line 1224
    .line 1225
    .line 1226
    invoke-static {v9, v10, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1227
    .line 1228
    .line 1229
    move-result-object v7

    .line 1230
    invoke-virtual {v8, v7}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1231
    .line 1232
    .line 1233
    new-instance v7, Landroid/content/Intent;

    .line 1234
    .line 1235
    sget-object v9, Lqa;->g:Ljava/lang/String;

    .line 1236
    .line 1237
    invoke-direct {v7, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1238
    .line 1239
    .line 1240
    const-wide v9, -0x6c35fffffc05L

    .line 1241
    .line 1242
    .line 1243
    .line 1244
    .line 1245
    invoke-static {v9, v10, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1246
    .line 1247
    .line 1248
    move-result-object v9

    .line 1249
    invoke-virtual {v7, v9}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1250
    .line 1251
    .line 1252
    new-instance v9, Ls7;

    .line 1253
    .line 1254
    invoke-direct {v9}, Ls7;-><init>()V

    .line 1255
    .line 1256
    .line 1257
    const/high16 v10, 0xc000000

    .line 1258
    .line 1259
    invoke-static {v9, v3, v4, v10}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 1260
    .line 1261
    .line 1262
    move-result-object v4

    .line 1263
    new-instance v11, Lw9;

    .line 1264
    .line 1265
    const-wide v12, -0x6c3dfffffc05L

    .line 1266
    .line 1267
    .line 1268
    .line 1269
    .line 1270
    invoke-static {v12, v13, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1271
    .line 1272
    .line 1273
    move-result-object v12

    .line 1274
    invoke-direct {v11, v12}, Lw9;-><init>(Ljava/lang/String;)V

    .line 1275
    .line 1276
    .line 1277
    const v12, 0x7f030003

    .line 1278
    .line 1279
    .line 1280
    invoke-virtual {v9, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1281
    .line 1282
    .line 1283
    move-result-object v12

    .line 1284
    iput-object v12, v11, Lw9;->b:Ljava/lang/CharSequence;

    .line 1285
    .line 1286
    invoke-static {}, Ld6;->k()V

    .line 1287
    .line 1288
    .line 1289
    sget-object v12, Ld6;->o:Landroid/content/res/Resources;

    .line 1290
    .line 1291
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1292
    .line 1293
    .line 1294
    move-result-object v13

    .line 1295
    filled-new-array {v13}, [Ljava/lang/Object;

    .line 1296
    .line 1297
    .line 1298
    move-result-object v13

    .line 1299
    const/high16 v14, 0x7f020000

    .line 1300
    .line 1301
    invoke-virtual {v12, v14, v0, v13}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 1302
    .line 1303
    .line 1304
    move-result-object v0

    .line 1305
    iput-object v0, v11, Lw9;->c:Ljava/lang/CharSequence;

    .line 1306
    .line 1307
    invoke-static {}, Lb9;->i()Landroid/graphics/drawable/Icon;

    .line 1308
    .line 1309
    .line 1310
    move-result-object v0

    .line 1311
    iput-object v0, v11, Lw9;->d:Landroid/graphics/drawable/Icon;

    .line 1312
    .line 1313
    iput v2, v11, Lw9;->f:I

    .line 1314
    .line 1315
    iput v1, v11, Lw9;->g:I

    .line 1316
    .line 1317
    iput-object v4, v11, Lw9;->e:Landroid/app/PendingIntent;

    .line 1318
    .line 1319
    iput-boolean v5, v11, Lw9;->h:Z

    .line 1320
    .line 1321
    iput-boolean v3, v11, Lw9;->i:Z

    .line 1322
    .line 1323
    new-instance v0, Landroid/app/Notification$Action$Builder;

    .line 1324
    .line 1325
    const v1, 0x7f010001

    .line 1326
    .line 1327
    .line 1328
    invoke-static {v9, v1}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 1329
    .line 1330
    .line 1331
    move-result-object v1

    .line 1332
    const v2, 0x1040013

    .line 1333
    .line 1334
    .line 1335
    invoke-virtual {v9, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1336
    .line 1337
    .line 1338
    move-result-object v2

    .line 1339
    invoke-static {v9, v3, v8, v10}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 1340
    .line 1341
    .line 1342
    move-result-object v5

    .line 1343
    invoke-direct {v0, v1, v2, v5}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 1344
    .line 1345
    .line 1346
    invoke-virtual {v0}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 1347
    .line 1348
    .line 1349
    move-result-object v0

    .line 1350
    new-instance v1, Landroid/app/Notification$Action$Builder;

    .line 1351
    .line 1352
    const v2, 0x7f010002

    .line 1353
    .line 1354
    .line 1355
    invoke-static {v9, v2}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 1356
    .line 1357
    .line 1358
    move-result-object v2

    .line 1359
    const v5, 0x1040009

    .line 1360
    .line 1361
    .line 1362
    invoke-virtual {v9, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1363
    .line 1364
    .line 1365
    move-result-object v5

    .line 1366
    invoke-static {v9, v3, v7, v10}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 1367
    .line 1368
    .line 1369
    move-result-object v3

    .line 1370
    invoke-direct {v1, v2, v5, v3}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 1371
    .line 1372
    .line 1373
    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 1374
    .line 1375
    .line 1376
    move-result-object v1

    .line 1377
    new-instance v2, Landroid/app/Notification$Action$Builder;

    .line 1378
    .line 1379
    const v3, 0x7f010003

    .line 1380
    .line 1381
    .line 1382
    invoke-static {v9, v3}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 1383
    .line 1384
    .line 1385
    move-result-object v3

    .line 1386
    const v5, 0x7f03000f

    .line 1387
    .line 1388
    .line 1389
    invoke-virtual {v9, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1390
    .line 1391
    .line 1392
    move-result-object v5

    .line 1393
    invoke-direct {v2, v3, v5, v4}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 1394
    .line 1395
    .line 1396
    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 1397
    .line 1398
    .line 1399
    move-result-object v2

    .line 1400
    filled-new-array {v0, v1, v2}, [Landroid/app/Notification$Action;

    .line 1401
    .line 1402
    .line 1403
    move-result-object v0

    .line 1404
    iput-object v0, v11, Lw9;->k:[Landroid/app/Notification$Action;

    .line 1405
    .line 1406
    iget-object v0, v11, Lw9;->j:Landroid/os/Bundle;

    .line 1407
    .line 1408
    const-wide v1, -0x6c4ffffffc05L

    .line 1409
    .line 1410
    .line 1411
    .line 1412
    .line 1413
    invoke-static {v1, v2, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1414
    .line 1415
    .line 1416
    move-result-object v1

    .line 1417
    const-wide v2, -0x6c61fffffc05L

    .line 1418
    .line 1419
    .line 1420
    .line 1421
    .line 1422
    invoke-static {v2, v3, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1423
    .line 1424
    .line 1425
    move-result-object v2

    .line 1426
    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1427
    .line 1428
    .line 1429
    invoke-static {}, Lb9;->d()V

    .line 1430
    .line 1431
    .line 1432
    move-object/from16 v16, v11

    .line 1433
    .line 1434
    sget-object v11, Lua;->g:Lc8;

    .line 1435
    .line 1436
    const-wide v0, -0x6c69fffffc05L

    .line 1437
    .line 1438
    .line 1439
    .line 1440
    .line 1441
    invoke-static {v0, v1, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1442
    .line 1443
    .line 1444
    move-result-object v12

    .line 1445
    sget-object v13, Lb9;->a:Ljava/lang/String;

    .line 1446
    .line 1447
    const/4 v14, 0x0

    .line 1448
    const/16 v15, 0x7d0

    .line 1449
    .line 1450
    invoke-virtual/range {v11 .. v16}, Lc8;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILw9;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 1451
    .line 1452
    .line 1453
    goto :goto_c

    .line 1454
    :catchall_4
    move-exception v0

    .line 1455
    const-wide v1, -0x6c71fffffc05L

    .line 1456
    .line 1457
    .line 1458
    .line 1459
    .line 1460
    invoke-static {v1, v2, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1461
    .line 1462
    .line 1463
    move-result-object v1

    .line 1464
    const-wide v2, -0x6c80fffffc05L

    .line 1465
    .line 1466
    .line 1467
    .line 1468
    .line 1469
    invoke-static {v2, v3, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1470
    .line 1471
    .line 1472
    move-result-object v2

    .line 1473
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1474
    .line 1475
    .line 1476
    goto :goto_c

    .line 1477
    :cond_24
    sget-object v1, Lqa;->g:Ljava/lang/String;

    .line 1478
    .line 1479
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 1480
    .line 1481
    .line 1482
    move-result-object v0

    .line 1483
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1484
    .line 1485
    .line 1486
    move-result v0

    .line 1487
    if-eqz v0, :cond_25

    .line 1488
    .line 1489
    invoke-static {}, Lb9;->n()V

    .line 1490
    .line 1491
    .line 1492
    :cond_25
    :goto_c
    return-void

    .line 1493
    :pswitch_6
    move-object/from16 v0, p1

    .line 1494
    .line 1495
    check-cast v0, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 1496
    .line 1497
    invoke-static {v0}, Lv8;->t(Lorg/lsposed/lspd/models/ModuleInfo;)V

    .line 1498
    .line 1499
    .line 1500
    return-void

    .line 1501
    :pswitch_7
    move-object/from16 v0, p1

    .line 1502
    .line 1503
    check-cast v0, Lj8;

    .line 1504
    .line 1505
    invoke-static {v0}, Lk8;->f(Lj8;)V

    .line 1506
    .line 1507
    .line 1508
    return-void

    .line 1509
    :pswitch_8
    move-object/from16 v0, p1

    .line 1510
    .line 1511
    check-cast v0, Lt9;

    .line 1512
    .line 1513
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 1514
    .line 1515
    const-wide v2, -0xe92fffffc05L

    .line 1516
    .line 1517
    .line 1518
    .line 1519
    .line 1520
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1521
    .line 1522
    .line 1523
    const-wide v2, -0xea1fffffc05L

    .line 1524
    .line 1525
    .line 1526
    .line 1527
    .line 1528
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1529
    .line 1530
    .line 1531
    iget-object v0, v0, Lt9;->a:Ljava/lang/String;

    .line 1532
    .line 1533
    return-void

    .line 1534
    :pswitch_9
    move-object/from16 v0, p1

    .line 1535
    .line 1536
    check-cast v0, Ljava/lang/String;

    .line 1537
    .line 1538
    sget-object v1, Lk7;->B:Lk7;

    .line 1539
    .line 1540
    if-nez v1, :cond_26

    .line 1541
    .line 1542
    goto :goto_d

    .line 1543
    :cond_26
    invoke-virtual {v1, v0, v6}, Lk7;->H(Ljava/lang/String;Ljava/util/HashMap;)Z

    .line 1544
    .line 1545
    .line 1546
    :goto_d
    return-void

    .line 1547
    :pswitch_a
    move-object/from16 v0, p1

    .line 1548
    .line 1549
    check-cast v0, Landroid/os/SharedMemory;

    .line 1550
    .line 1551
    invoke-virtual {v0}, Landroid/os/SharedMemory;->close()V

    .line 1552
    .line 1553
    .line 1554
    return-void

    .line 1555
    :pswitch_b
    move-object/from16 v0, p1

    .line 1556
    .line 1557
    check-cast v0, Ljava/nio/file/Path;

    .line 1558
    .line 1559
    invoke-interface {v0}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    .line 1560
    .line 1561
    .line 1562
    move-result-object v0

    .line 1563
    const-wide v1, -0x3227fffffc05L

    .line 1564
    .line 1565
    .line 1566
    .line 1567
    .line 1568
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 1569
    .line 1570
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1571
    .line 1572
    .line 1573
    move-result-object v1

    .line 1574
    invoke-static {v0, v1}, Landroid/os/SELinux;->setFileContext(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1575
    .line 1576
    .line 1577
    return-void

    .line 1578
    nop

    .line 1579
    :pswitch_data_0
    .packed-switch 0x0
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

    .line 1580
    .line 1581
    .line 1582
    .line 1583
    .line 1584
    .line 1585
    .line 1586
    .line 1587
    .line 1588
    .line 1589
    .line 1590
    .line 1591
    .line 1592
    .line 1593
    .line 1594
    .line 1595
    .line 1596
    .line 1597
    .line 1598
    .line 1599
    .line 1600
    .line 1601
    .line 1602
    .line 1603
    .line 1604
    .line 1605
    .line 1606
    .line 1607
    :sswitch_data_0
    .sparse-switch
        -0x4f997a55 -> :sswitch_3
        -0x2f44fcb3 -> :sswitch_2
        0x2efe0c -> :sswitch_1
        0x597c48d -> :sswitch_0
    .end sparse-switch
.end method
