.class public Lorg/lsposed/lspd/Main;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# direct methods
.method public static main([Ljava/lang/String;)V
    .locals 13

    .line 1
    const-wide v0, -0xab4fffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 7
    .line 8
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-static {}, Landroid/os/Process;->is64Bit()Z

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    const/4 v3, 0x0

    .line 21
    if-eqz v1, :cond_0

    .line 22
    .line 23
    sget-object v1, Landroid/os/Build;->SUPPORTED_64_BIT_ABIS:[Ljava/lang/String;

    .line 24
    .line 25
    aget-object v1, v1, v3

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    sget-object v1, Landroid/os/Build;->SUPPORTED_32_BIT_ABIS:[Ljava/lang/String;

    .line 29
    .line 30
    aget-object v1, v1, v3

    .line 31
    .line 32
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    const-wide v5, -0xac4fffffc05L

    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    const-wide v0, -0xacbfffffc05L

    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    const-wide v0, -0xacdfffffc05L

    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    invoke-static {v0}, Ljava/lang/System;->mapLibraryName(Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    const-string v0, "/data/adb/modules/zygisk_lsposed/libdaemon.so"

    .line 87
    invoke-static {v0}, Ljava/lang/System;->load(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    array-length v0, p0

    .line 91
    const/4 v1, 0x2

    .line 92
    const/4 v4, 0x1

    .line 93
    if-ne v0, v1, :cond_1

    .line 94
    .line 95
    const-wide v5, -0xad4fffffc05L

    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    aget-object v5, p0, v3

    .line 105
    .line 106
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    move-result v0

    .line 110
    if-eqz v0, :cond_1

    .line 111
    .line 112
    aget-object p0, p0, v4

    .line 113
    .line 114
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 115
    .line 116
    const-wide v0, -0x16efffffc05L

    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    return-void

    .line 129
    :cond_1
    array-length v0, p0

    .line 130
    const/4 v5, 0x3

    .line 131
    if-ne v0, v5, :cond_2

    .line 132
    .line 133
    const-wide v6, -0xae0fffffc05L

    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v0

    .line 142
    aget-object v6, p0, v3

    .line 143
    .line 144
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    move-result v0

    .line 148
    if-eqz v0, :cond_2

    .line 149
    .line 150
    aget-object v0, p0, v4

    .line 151
    .line 152
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 153
    .line 154
    .line 155
    move-result v0

    .line 156
    aget-object p0, p0, v1

    .line 157
    .line 158
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 159
    .line 160
    .line 161
    move-result p0

    .line 162
    sget v1, Lorg/lsposed/lspd/service/LSPSystemServerService;->c:I

    .line 163
    .line 164
    const-wide v5, -0x5030fffffc05L

    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    const-wide v5, -0x503ffffffc05L

    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 181
    .line 182
    .line 183
    const-wide v5, -0x5060fffffc05L

    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    :try_start_0
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v1

    .line 192
    new-instance v5, Lf1;

    .line 193
    .line 194
    invoke-direct {v5, p0}, Lf1;-><init>(I)V

    .line 195
    .line 196
    .line 197
    invoke-static {v1, v5}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 198
    .line 199
    .line 200
    invoke-static {v0}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    .line 201
    .line 202
    .line 203
    move-result-object p0

    .line 204
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    new-array v1, v4, [B

    .line 209
    .line 210
    aput-byte v4, v1, v3

    .line 211
    .line 212
    invoke-static {v0, v1, v3, v4}, Landroid/system/Os;->write(Ljava/io/FileDescriptor;[BII)I

    .line 213
    .line 214
    .line 215
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 216
    .line 217
    .line 218
    invoke-static {}, Landroid/os/Looper;->loop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 219
    .line 220
    .line 221
    return-void

    .line 222
    :catchall_0
    move-exception p0

    .line 223
    const-wide v0, -0x5067fffffc05L

    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 229
    .line 230
    .line 231
    move-result-object v0

    .line 232
    const-wide v3, -0x5076fffffc05L

    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 238
    .line 239
    .line 240
    move-result-object v1

    .line 241
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 242
    .line 243
    .line 244
    new-instance v0, Ljava/lang/RuntimeException;

    .line 245
    .line 246
    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 247
    .line 248
    .line 249
    throw v0

    .line 250
    :cond_2
    array-length v0, p0

    .line 251
    if-gt v0, v4, :cond_f

    .line 252
    .line 253
    array-length v0, p0

    .line 254
    if-ne v0, v4, :cond_3

    .line 255
    .line 256
    const-wide v6, -0xaf7fffffc05L

    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 262
    .line 263
    .line 264
    move-result-object v0

    .line 265
    aget-object v6, p0, v3

    .line 266
    .line 267
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 268
    .line 269
    .line 270
    move-result v0

    .line 271
    if-nez v0, :cond_3

    .line 272
    .line 273
    goto/16 :goto_6

    .line 274
    .line 275
    :cond_3
    array-length v0, p0

    .line 276
    if-ne v0, v4, :cond_4

    .line 277
    .line 278
    const-wide v0, -0xb29fffffc05L

    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object v0

    .line 287
    aget-object p0, p0, v3

    .line 288
    .line 289
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 290
    .line 291
    .line 292
    move-result p0

    .line 293
    if-eqz p0, :cond_4

    .line 294
    .line 295
    move p0, v4

    .line 296
    goto :goto_1

    .line 297
    :cond_4
    move p0, v3

    .line 298
    :goto_1
    invoke-static {v3}, Ld6;->r(I)Z

    .line 299
    .line 300
    .line 301
    move-result v0

    .line 302
    if-nez v0, :cond_c

    .line 303
    .line 304
    if-eqz p0, :cond_b

    .line 305
    .line 306
    const-wide v0, -0xb6efffffc05L

    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    :try_start_1
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object p0

    .line 315
    filled-new-array {p0}, [Ljava/lang/String;

    .line 316
    .line 317
    .line 318
    move-result-object p0

    .line 319
    invoke-static {p0}, Lm7;->k([Ljava/lang/String;)Lf;

    .line 320
    .line 321
    .line 322
    move-result-object p0

    .line 323
    iget p0, p0, Lf;->a:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 324
    .line 325
    if-nez p0, :cond_5

    .line 326
    .line 327
    goto/16 :goto_4

    .line 328
    .line 329
    :catchall_1
    move-exception p0

    .line 330
    const-wide v0, -0xb73fffffc05L

    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 336
    .line 337
    .line 338
    move-result-object v0

    .line 339
    const-wide v6, -0xb82fffffc05L

    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 345
    .line 346
    .line 347
    move-result-object v1

    .line 348
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 349
    .line 350
    .line 351
    :cond_5
    invoke-static {}, Landroid/system/Os;->getpid()I

    .line 352
    .line 353
    .line 354
    move-result p0

    .line 355
    const-wide v0, -0xbacfffffc05L

    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 361
    .line 362
    .line 363
    move-result-object v0

    .line 364
    filled-new-array {v0}, [Ljava/lang/String;

    .line 365
    .line 366
    .line 367
    move-result-object v0

    .line 368
    invoke-static {v0}, Lv7;->q([Ljava/lang/String;)[I

    .line 369
    .line 370
    .line 371
    move-result-object v0

    .line 372
    if-eqz v0, :cond_8

    .line 373
    .line 374
    array-length v1, v0

    .line 375
    move v6, v3

    .line 376
    move v7, v6

    .line 377
    :goto_2
    if-ge v6, v1, :cond_9

    .line 378
    .line 379
    aget v8, v0, v6

    .line 380
    .line 381
    if-ne v8, p0, :cond_6

    .line 382
    .line 383
    goto :goto_3

    .line 384
    :cond_6
    :try_start_2
    new-instance v9, Ljava/lang/StringBuilder;

    .line 385
    .line 386
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 387
    .line 388
    .line 389
    const-wide v10, -0xbb1fffffc05L

    .line 390
    .line 391
    .line 392
    .line 393
    .line 394
    invoke-static {v10, v11, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 395
    .line 396
    .line 397
    move-result-object v10

    .line 398
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    .line 400
    .line 401
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 402
    .line 403
    .line 404
    const-wide v10, -0xbb8fffffc05L

    .line 405
    .line 406
    .line 407
    .line 408
    .line 409
    invoke-static {v10, v11, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 410
    .line 411
    .line 412
    move-result-object v10

    .line 413
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 414
    .line 415
    .line 416
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 417
    .line 418
    .line 419
    move-result-object v9

    .line 420
    invoke-static {v9}, Landroid/system/Os;->readlink(Ljava/lang/String;)Ljava/lang/String;

    .line 421
    .line 422
    .line 423
    move-result-object v9

    .line 424
    const-wide v10, -0xbbdfffffc05L

    .line 425
    .line 426
    .line 427
    .line 428
    .line 429
    invoke-static {v10, v11, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 430
    .line 431
    .line 432
    move-result-object v10

    .line 433
    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 434
    .line 435
    .line 436
    move-result v9

    .line 437
    if-nez v9, :cond_7

    .line 438
    .line 439
    goto :goto_3

    .line 440
    :cond_7
    const-wide v9, -0xbd5fffffc05L

    .line 441
    .line 442
    .line 443
    .line 444
    .line 445
    invoke-static {v9, v10, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 446
    .line 447
    .line 448
    move-result-object v9

    .line 449
    new-instance v10, Ljava/lang/StringBuilder;

    .line 450
    .line 451
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 452
    .line 453
    .line 454
    const-wide v11, -0xbe4fffffc05L

    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    invoke-static {v11, v12, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 460
    .line 461
    .line 462
    move-result-object v11

    .line 463
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 464
    .line 465
    .line 466
    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 467
    .line 468
    .line 469
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 470
    .line 471
    .line 472
    move-result-object v10

    .line 473
    invoke-static {v9, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 474
    .line 475
    .line 476
    :try_start_3
    sget v7, Landroid/system/OsConstants;->SIGKILL:I

    .line 477
    .line 478
    invoke-static {v8, v7}, Landroid/system/Os;->kill(II)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 479
    .line 480
    .line 481
    :catchall_2
    move v7, v4

    .line 482
    :catchall_3
    :goto_3
    add-int/lit8 v6, v6, 0x1

    .line 483
    .line 484
    goto :goto_2

    .line 485
    :cond_8
    move v7, v3

    .line 486
    :cond_9
    if-nez v7, :cond_a

    .line 487
    .line 488
    const-wide v0, -0xbf2fffffc05L

    .line 489
    .line 490
    .line 491
    .line 492
    .line 493
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 494
    .line 495
    .line 496
    move-result-object p0

    .line 497
    const-wide v0, -0xc01fffffc05L

    .line 498
    .line 499
    .line 500
    .line 501
    .line 502
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 503
    .line 504
    .line 505
    move-result-object v0

    .line 506
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    .line 508
    .line 509
    :cond_a
    :goto_4
    invoke-static {v5}, Ld6;->r(I)Z

    .line 510
    .line 511
    .line 512
    move-result p0

    .line 513
    if-nez p0, :cond_c

    .line 514
    .line 515
    const-wide v0, -0xb31fffffc05L

    .line 516
    .line 517
    .line 518
    .line 519
    .line 520
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 521
    .line 522
    .line 523
    move-result-object p0

    .line 524
    const-wide v0, -0xb40fffffc05L

    .line 525
    .line 526
    .line 527
    .line 528
    .line 529
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 530
    .line 531
    .line 532
    move-result-object v0

    .line 533
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    .line 535
    .line 536
    invoke-static {v4}, Ljava/lang/System;->exit(I)V

    .line 537
    .line 538
    .line 539
    goto :goto_5

    .line 540
    :cond_b
    invoke-static {v3}, Ljava/lang/System;->exit(I)V

    .line 541
    .line 542
    .line 543
    :cond_c
    :goto_5
    sget-object p0, Lua;->a:Ljava/io/File;

    .line 544
    .line 545
    const-wide v0, -0x65b2fffffc05L

    .line 546
    .line 547
    .line 548
    .line 549
    .line 550
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 551
    .line 552
    .line 553
    move-result-object p0

    .line 554
    const-wide v0, -0x65c1fffffc05L

    .line 555
    .line 556
    .line 557
    .line 558
    .line 559
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 560
    .line 561
    .line 562
    move-result-object v0

    .line 563
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 564
    .line 565
    .line 566
    const-wide v0, -0x65d4fffffc05L

    .line 567
    .line 568
    .line 569
    .line 570
    .line 571
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 572
    .line 573
    .line 574
    move-result-object p0

    .line 575
    const-wide v0, -0x65e3fffffc05L

    .line 576
    .line 577
    .line 578
    .line 579
    .line 580
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 581
    .line 582
    .line 583
    move-result-object v0

    .line 584
    const-wide v5, -0x65f3fffffc05L

    .line 585
    .line 586
    .line 587
    .line 588
    .line 589
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 590
    .line 591
    .line 592
    move-result-object v1

    .line 593
    const/16 v5, 0x1f12

    .line 594
    .line 595
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 596
    .line 597
    .line 598
    move-result-object v5

    .line 599
    filled-new-array {v1, v5}, [Ljava/lang/Object;

    .line 600
    .line 601
    .line 602
    move-result-object v1

    .line 603
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 604
    .line 605
    .line 606
    move-result-object v0

    .line 607
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 608
    .line 609
    .line 610
    new-instance p0, Lsa;

    .line 611
    .line 612
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 613
    .line 614
    .line 615
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 616
    .line 617
    .line 618
    new-instance p0, Lorg/lsposed/lspd/service/LogcatService;

    .line 619
    .line 620
    invoke-direct {p0}, Lorg/lsposed/lspd/service/LogcatService;-><init>()V

    .line 621
    .line 622
    .line 623
    sput-object p0, Lua;->f:Lorg/lsposed/lspd/service/LogcatService;

    .line 624
    .line 625
    invoke-virtual {p0}, Lorg/lsposed/lspd/service/LogcatService;->d()V

    .line 626
    .line 627
    .line 628
    invoke-static {}, Lorg/lsposed/lspd/service/Dex2OatService;->g()V

    .line 629
    .line 630
    .line 631
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 632
    .line 633
    const/16 v0, 0x1e

    .line 634
    .line 635
    if-lt p0, v0, :cond_d

    .line 636
    .line 637
    invoke-static {}, Lua;->a()V

    .line 638
    .line 639
    .line 640
    :cond_d
    const/4 p0, -0x2

    .line 641
    invoke-static {p0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 642
    .line 643
    .line 644
    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 645
    .line 646
    .line 647
    sget p0, La;->a:I

    .line 648
    .line 649
    const-wide v0, -0x8033fffffc05L

    .line 650
    .line 651
    .line 652
    .line 653
    .line 654
    :try_start_4
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 655
    .line 656
    .line 657
    move-result-object p0

    .line 658
    const-class v0, Landroid/app/ActivityManager;

    .line 659
    .line 660
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 661
    .line 662
    .line 663
    move-result-object v0

    .line 664
    invoke-static {p0, v3, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_4} :catch_0

    .line 665
    .line 666
    .line 667
    new-instance p0, La;

    .line 668
    .line 669
    invoke-direct {p0}, Landroid/app/ActivityManagerInternal;-><init>()V

    .line 670
    .line 671
    .line 672
    const-class v0, Landroid/app/ActivityManagerInternal;

    .line 673
    .line 674
    invoke-static {v0, p0}, Lcom/android/server/LocalServices;->addService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 675
    .line 676
    .line 677
    :catch_0
    new-instance p0, Lk9;

    .line 678
    .line 679
    invoke-direct {p0}, Lk9;-><init>()V

    .line 680
    .line 681
    .line 682
    sput-object p0, Lua;->b:Lk9;

    .line 683
    .line 684
    new-instance p0, Lk8;

    .line 685
    .line 686
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 687
    .line 688
    .line 689
    sget-object v0, Ln1;->f:[Ljava/lang/String;

    .line 690
    .line 691
    const-wide v5, -0xd73fffffc05L

    .line 692
    .line 693
    .line 694
    .line 695
    .line 696
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 697
    .line 698
    .line 699
    move-result-object v1

    .line 700
    invoke-virtual {p0, p0, v1}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 701
    .line 702
    .line 703
    sput-object p0, Lua;->c:Lk8;

    .line 704
    .line 705
    new-instance p0, Lv8;

    .line 706
    .line 707
    invoke-direct {p0, v3}, Lb8;-><init>(B)V

    .line 708
    .line 709
    .line 710
    const-string v1, "org.lsposed.lspd.ILSPManagerService"

    .line 711
    .line 712
    invoke-virtual {p0, p0, v1}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 713
    .line 714
    .line 715
    const/4 v1, 0x0

    .line 716
    iput-object v1, p0, Lv8;->b:Lu8;

    .line 717
    .line 718
    iput-boolean v3, p0, Lv8;->c:Z

    .line 719
    .line 720
    sput-object p0, Lua;->d:Lv8;

    .line 721
    .line 722
    new-instance p0, Lorg/lsposed/lspd/service/LSPSystemServerService;

    .line 723
    .line 724
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 725
    .line 726
    .line 727
    const-wide v5, -0xce0fffffc05L

    .line 728
    .line 729
    .line 730
    .line 731
    .line 732
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 733
    .line 734
    .line 735
    move-result-object v0

    .line 736
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 737
    .line 738
    .line 739
    iput-boolean v3, p0, Lorg/lsposed/lspd/service/LSPSystemServerService;->a:Z

    .line 740
    .line 741
    iput-object v1, p0, Lorg/lsposed/lspd/service/LSPSystemServerService;->b:Landroid/os/IBinder;

    .line 742
    .line 743
    const-wide v0, -0x51b6fffffc05L

    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 749
    .line 750
    .line 751
    const-wide v0, -0x51c5fffffc05L

    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 757
    .line 758
    .line 759
    sput-object p0, Lua;->e:Lorg/lsposed/lspd/service/LSPSystemServerService;

    .line 760
    .line 761
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 762
    .line 763
    .line 764
    move-result-object p0

    .line 765
    invoke-static {}, Landroid/app/ActivityThread;->systemMain()Landroid/app/ActivityThread;

    .line 766
    .line 767
    .line 768
    new-instance v0, Ld9;

    .line 769
    .line 770
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 771
    .line 772
    .line 773
    new-instance v1, Ljava/lang/Thread;

    .line 774
    .line 775
    new-instance v4, Lc9;

    .line 776
    .line 777
    invoke-direct {v4, v0}, Lc9;-><init>(Ld9;)V

    .line 778
    .line 779
    .line 780
    invoke-direct {v1, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 781
    .line 782
    .line 783
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 784
    .line 785
    .line 786
    const-wide v0, -0x65f9fffffc05L

    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 792
    .line 793
    .line 794
    move-result-object v0

    .line 795
    invoke-static {v0, v3}, Landroid/ddm/DdmHandleAppName;->setAppName(Ljava/lang/String;I)V

    .line 796
    .line 797
    .line 798
    const-wide v0, -0x660cfffffc05L

    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 804
    .line 805
    .line 806
    move-result-object v0

    .line 807
    invoke-static {v0}, Lua;->c(Ljava/lang/String;)V

    .line 808
    .line 809
    .line 810
    const-wide v0, -0x6614fffffc05L

    .line 811
    .line 812
    .line 813
    .line 814
    .line 815
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 816
    .line 817
    .line 818
    move-result-object v0

    .line 819
    invoke-static {v0}, Lua;->c(Ljava/lang/String;)V

    .line 820
    .line 821
    .line 822
    const-wide v0, -0x661dfffffc05L

    .line 823
    .line 824
    .line 825
    .line 826
    .line 827
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 828
    .line 829
    .line 830
    move-result-object v0

    .line 831
    invoke-static {v0}, Lua;->c(Ljava/lang/String;)V

    .line 832
    .line 833
    .line 834
    const-wide v0, -0x6622fffffc05L

    .line 835
    .line 836
    .line 837
    .line 838
    .line 839
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 840
    .line 841
    .line 842
    move-result-object v0

    .line 843
    invoke-static {v0}, Lua;->c(Ljava/lang/String;)V

    .line 844
    .line 845
    .line 846
    invoke-static {}, Lorg/lsposed/lspd/service/Dex2OatService;->f()V

    .line 847
    .line 848
    .line 849
    invoke-static {}, Ld6;->p()V

    .line 850
    .line 851
    .line 852
    sget-object v0, Laa;->h:Laa;

    .line 853
    .line 854
    sget-object v0, Lua;->b:Lk9;

    .line 855
    .line 856
    new-instance v1, Ll2;

    .line 857
    .line 858
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 859
    .line 860
    .line 861
    sput-object v1, Lj1;->c:Ll2;

    .line 862
    .line 863
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 864
    .line 865
    .line 866
    sput-object v0, Lj1;->b:Lk9;

    .line 867
    .line 868
    invoke-static {v0, v3}, Lj1;->b(Landroid/os/IBinder;Z)V

    .line 869
    .line 870
    .line 871
    iget-boolean p0, p0, Lk7;->b:Z

    .line 872
    .line 873
    if-nez p0, :cond_e

    .line 874
    .line 875
    sget-object p0, Lua;->f:Lorg/lsposed/lspd/service/LogcatService;

    .line 876
    .line 877
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 878
    .line 879
    .line 880
    const-wide v0, -0x5cf9fffffc05L

    .line 881
    .line 882
    .line 883
    .line 884
    .line 885
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 886
    .line 887
    .line 888
    move-result-object p0

    .line 889
    const-wide v0, -0x5d07fffffc05L

    .line 890
    .line 891
    .line 892
    .line 893
    .line 894
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 895
    .line 896
    .line 897
    move-result-object v0

    .line 898
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 899
    .line 900
    .line 901
    :cond_e
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 902
    .line 903
    .line 904
    new-instance p0, Ljava/lang/RuntimeException;

    .line 905
    .line 906
    const-wide v0, -0x6629fffffc05L

    .line 907
    .line 908
    .line 909
    .line 910
    .line 911
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 912
    .line 913
    .line 914
    move-result-object v0

    .line 915
    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 916
    .line 917
    .line 918
    throw p0

    .line 919
    :cond_f
    :goto_6
    const-wide v3, -0xafffffffc05L

    .line 920
    .line 921
    .line 922
    .line 923
    .line 924
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 925
    .line 926
    .line 927
    move-result-object v0

    .line 928
    new-instance v3, Ljava/lang/StringBuilder;

    .line 929
    .line 930
    const-wide v4, -0xb0efffffc05L

    .line 931
    .line 932
    .line 933
    .line 934
    .line 935
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 936
    .line 937
    .line 938
    move-result-object v4

    .line 939
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 940
    .line 941
    .line 942
    const-wide v4, -0xb27fffffc05L

    .line 943
    .line 944
    .line 945
    .line 946
    .line 947
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 948
    .line 949
    .line 950
    move-result-object v2

    .line 951
    invoke-static {v2, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 952
    .line 953
    .line 954
    move-result-object p0

    .line 955
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 956
    .line 957
    .line 958
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 959
    .line 960
    .line 961
    move-result-object p0

    .line 962
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 963
    .line 964
    .line 965
    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 966
    .line 967
    .line 968
    return-void
.end method
