.class public final synthetic Lh6;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic a:Lk7;

.field public final synthetic b:Ljava/util/Set;

.field public final synthetic c:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method public synthetic constructor <init>(Lk7;Ljava/util/concurrent/ConcurrentHashMap$KeySetView;Ljava/util/concurrent/ConcurrentHashMap;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lh6;->a:Lk7;

    .line 5
    .line 6
    iput-object p2, p0, Lh6;->b:Ljava/util/Set;

    .line 7
    .line 8
    iput-object p3, p0, Lh6;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 15

    .line 1
    iget-object v1, p0, Lh6;->a:Lk7;

    .line 2
    .line 3
    iget-object v2, p0, Lh6;->b:Ljava/util/Set;

    .line 4
    .line 5
    iget-object v3, p0, Lh6;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 6
    .line 7
    move-object/from16 v4, p1

    .line 8
    .line 9
    check-cast v4, Lt9;

    .line 10
    .line 11
    iget-object v0, v1, Lk7;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 12
    .line 13
    iget-object v5, v4, Lt9;->a:Ljava/lang/String;

    .line 14
    .line 15
    invoke-virtual {v0, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    move-object v5, v0

    .line 20
    check-cast v5, Lt9;

    .line 21
    .line 22
    if-eqz v5, :cond_0

    .line 23
    .line 24
    iget-object v0, v5, Lt9;->d:Ljava/lang/String;

    .line 25
    .line 26
    move-object v7, v0

    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const/4 v7, 0x0

    .line 29
    :goto_0
    sget-object v8, Laa;->h:Laa;

    .line 30
    .line 31
    iget-object v9, v4, Lt9;->a:Ljava/lang/String;

    .line 32
    .line 33
    monitor-enter v8

    .line 34
    :try_start_0
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 35
    .line 36
    const-wide v10, -0x44d3fffffc05L

    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    invoke-static {v10, v11, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    const-wide v10, -0x44f0fffffc05L

    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    invoke-static {v10, v11, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    iget-object v0, v8, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 53
    .line 54
    invoke-virtual {v0, v9}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    check-cast v0, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 59
    .line 60
    invoke-static {v7, v0}, Laa;->a(Ljava/lang/String;Lorg/lsposed/lspd/models/ModuleInfo;)Z

    .line 61
    .line 62
    .line 63
    move-result v10

    .line 64
    const/4 v11, -0x1

    .line 65
    const/4 v12, 0x0

    .line 66
    if-eqz v10, :cond_1

    .line 67
    .line 68
    monitor-exit v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    move-object/from16 p1, v7

    .line 70
    .line 71
    goto/16 :goto_3

    .line 72
    .line 73
    :catchall_0
    move-exception v0

    .line 74
    goto/16 :goto_8

    .line 75
    .line 76
    :cond_1
    const v0, 0x4c2280

    .line 77
    .line 78
    .line 79
    :try_start_1
    invoke-static {v0, v12, v9}, Lf5;->j(IILjava/lang/String;)Landroid/content/pm/PackageInfo;

    .line 80
    .line 81
    .line 82
    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 83
    move-object/from16 p1, v7

    .line 84
    .line 85
    goto :goto_1

    .line 86
    :catchall_1
    move-exception v0

    .line 87
    :try_start_2
    sget-object v10, Lab;->a:[Ljava/lang/String;

    .line 88
    .line 89
    const-wide v13, -0x4513fffffc05L

    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    invoke-static {v13, v14, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v10

    .line 98
    new-instance v13, Ljava/lang/StringBuilder;

    .line 99
    .line 100
    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    .line 101
    .line 102
    .line 103
    sget-object v14, Lab;->a:[Ljava/lang/String;

    .line 104
    .line 105
    move-object/from16 p1, v7

    .line 106
    .line 107
    const-wide v6, -0x4530fffffc05L

    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    invoke-static {v6, v7, v14}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v6

    .line 116
    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v6

    .line 126
    invoke-static {v10, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 127
    .line 128
    .line 129
    const/4 v0, 0x0

    .line 130
    :goto_1
    if-eqz v0, :cond_3

    .line 131
    .line 132
    iget-object v6, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 133
    .line 134
    if-nez v6, :cond_2

    .line 135
    .line 136
    goto :goto_2

    .line 137
    :cond_2
    invoke-virtual {v8, v0, v12, v12, v11}, Laa;->h(Landroid/content/pm/PackageInfo;ZZI)V

    .line 138
    .line 139
    .line 140
    iget-object v0, v8, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 141
    .line 142
    invoke-virtual {v0, v9}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object v0

    .line 146
    check-cast v0, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 147
    .line 148
    monitor-exit v8

    .line 149
    goto :goto_3

    .line 150
    :cond_3
    :goto_2
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 151
    .line 152
    const-wide v6, -0x4545fffffc05L

    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    invoke-static {v6, v7, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v6

    .line 161
    new-instance v7, Ljava/lang/StringBuilder;

    .line 162
    .line 163
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 164
    .line 165
    .line 166
    const-wide v13, -0x4562fffffc05L

    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    invoke-static {v13, v14, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    .line 177
    .line 178
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    .line 180
    .line 181
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v0

    .line 185
    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    .line 187
    .line 188
    monitor-exit v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 189
    const/4 v0, 0x0

    .line 190
    :goto_3
    if-nez v0, :cond_4

    .line 191
    .line 192
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 193
    .line 194
    const-wide v5, -0x264ffffffc05L

    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object v1

    .line 203
    new-instance v3, Ljava/lang/StringBuilder;

    .line 204
    .line 205
    const-wide v5, -0x265efffffc05L

    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object v0

    .line 214
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 215
    .line 216
    .line 217
    iget-object v0, v4, Lt9;->a:Ljava/lang/String;

    .line 218
    .line 219
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    .line 221
    .line 222
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v0

    .line 226
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    .line 228
    .line 229
    iget-object v0, v4, Lt9;->a:Ljava/lang/String;

    .line 230
    .line 231
    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 232
    .line 233
    .line 234
    goto/16 :goto_6

    .line 235
    .line 236
    :cond_4
    iget-object v6, v0, Lorg/lsposed/lspd/models/ModuleInfo;->j:Landroid/content/pm/PackageInfo;

    .line 237
    .line 238
    iget-object v7, v0, Lorg/lsposed/lspd/models/ModuleInfo;->b:Ljava/lang/String;

    .line 239
    .line 240
    move-object/from16 v8, p1

    .line 241
    .line 242
    invoke-static {v7, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 243
    .line 244
    .line 245
    move-result v7

    .line 246
    if-eqz v7, :cond_7

    .line 247
    .line 248
    invoke-virtual {v6}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    .line 249
    .line 250
    .line 251
    move-result-wide v2

    .line 252
    iput-wide v2, v5, Lt9;->c:J

    .line 253
    .line 254
    iget v2, v5, Lt9;->b:I

    .line 255
    .line 256
    iget v3, v0, Lorg/lsposed/lspd/models/ModuleInfo;->c:I

    .line 257
    .line 258
    if-eq v2, v3, :cond_5

    .line 259
    .line 260
    iget-object v3, v1, Lk7;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 261
    .line 262
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 263
    .line 264
    .line 265
    move-result-object v2

    .line 266
    new-instance v4, Lq6;

    .line 267
    .line 268
    invoke-direct {v4, v5, v12}, Lq6;-><init>(Ljava/lang/Object;B)V

    .line 269
    .line 270
    .line 271
    invoke-virtual {v3, v2, v4}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfPresent(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    iget-object v1, v1, Lk7;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 275
    .line 276
    iget v2, v0, Lorg/lsposed/lspd/models/ModuleInfo;->c:I

    .line 277
    .line 278
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 279
    .line 280
    .line 281
    move-result-object v2

    .line 282
    new-instance v3, Lq1;

    .line 283
    .line 284
    const/4 v4, 0x3

    .line 285
    invoke-direct {v3, v4}, Lq1;-><init>(B)V

    .line 286
    .line 287
    .line 288
    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 289
    .line 290
    .line 291
    move-result-object v1

    .line 292
    check-cast v1, Ljava/util/Set;

    .line 293
    .line 294
    iget-object v0, v0, Lorg/lsposed/lspd/models/ModuleInfo;->a:Ljava/lang/String;

    .line 295
    .line 296
    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 297
    .line 298
    .line 299
    :cond_5
    iget v0, v5, Lt9;->b:I

    .line 300
    .line 301
    if-eq v0, v11, :cond_6

    .line 302
    .line 303
    iget-object v0, v5, Lt9;->f:Landroid/content/pm/ApplicationInfo;

    .line 304
    .line 305
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 306
    .line 307
    if-eq v0, v11, :cond_6

    .line 308
    .line 309
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 310
    .line 311
    const-wide v1, -0x267efffffc05L

    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 317
    .line 318
    .line 319
    const-wide v1, -0x268dfffffc05L

    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 325
    .line 326
    .line 327
    goto/16 :goto_6

    .line 328
    .line 329
    :cond_6
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 330
    .line 331
    const-wide v1, -0x26aefffffc05L

    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 337
    .line 338
    .line 339
    const-wide v1, -0x26bdfffffc05L

    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 345
    .line 346
    .line 347
    iget-object v0, v6, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 348
    .line 349
    iput-object v0, v5, Lt9;->f:Landroid/content/pm/ApplicationInfo;

    .line 350
    .line 351
    goto :goto_6

    .line 352
    :cond_7
    iget-object v1, v6, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 353
    .line 354
    sget-object v7, Laa;->h:Laa;

    .line 355
    .line 356
    monitor-enter v7

    .line 357
    :try_start_3
    iget-object v8, v7, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 358
    .line 359
    invoke-virtual {v8, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    .line 361
    .line 362
    move-result-object v1

    .line 363
    check-cast v1, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 364
    .line 365
    if-eqz v1, :cond_8

    .line 366
    .line 367
    iget-object v1, v1, Lorg/lsposed/lspd/models/ModuleInfo;->b:Ljava/lang/String;

    .line 368
    .line 369
    monitor-exit v7

    .line 370
    goto :goto_4

    .line 371
    :catchall_2
    move-exception v0

    .line 372
    goto :goto_7

    .line 373
    :cond_8
    monitor-exit v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 374
    const/4 v1, 0x0

    .line 375
    :goto_4
    iput-object v1, v4, Lt9;->d:Ljava/lang/String;

    .line 376
    .line 377
    if-nez v1, :cond_9

    .line 378
    .line 379
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 380
    .line 381
    const-wide v5, -0x26f0fffffc05L

    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 387
    .line 388
    .line 389
    move-result-object v1

    .line 390
    new-instance v3, Ljava/lang/StringBuilder;

    .line 391
    .line 392
    const-wide v5, -0x26fffffffc05L

    .line 393
    .line 394
    .line 395
    .line 396
    .line 397
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 398
    .line 399
    .line 400
    move-result-object v0

    .line 401
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 402
    .line 403
    .line 404
    iget-object v0, v4, Lt9;->a:Ljava/lang/String;

    .line 405
    .line 406
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 407
    .line 408
    .line 409
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 410
    .line 411
    .line 412
    move-result-object v0

    .line 413
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    .line 415
    .line 416
    iget-object v0, v4, Lt9;->a:Ljava/lang/String;

    .line 417
    .line 418
    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 419
    .line 420
    .line 421
    goto :goto_6

    .line 422
    :cond_9
    iget-object v2, v4, Lt9;->a:Ljava/lang/String;

    .line 423
    .line 424
    invoke-virtual {v3, v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 425
    .line 426
    .line 427
    iget v0, v0, Lorg/lsposed/lspd/models/ModuleInfo;->c:I

    .line 428
    .line 429
    iput v0, v4, Lt9;->b:I

    .line 430
    .line 431
    invoke-virtual {v6}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    .line 432
    .line 433
    .line 434
    move-result-wide v0

    .line 435
    iput-wide v0, v4, Lt9;->c:J

    .line 436
    .line 437
    iget-object v0, v6, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 438
    .line 439
    iput-object v0, v4, Lt9;->f:Landroid/content/pm/ApplicationInfo;

    .line 440
    .line 441
    if-eqz v5, :cond_a

    .line 442
    .line 443
    iget-object v0, v5, Lt9;->g:Lp8;

    .line 444
    .line 445
    goto :goto_5

    .line 446
    :cond_a
    new-instance v0, Lp8;

    .line 447
    .line 448
    iget-object v1, v4, Lt9;->a:Ljava/lang/String;

    .line 449
    .line 450
    invoke-direct {v0, v1}, Lp8;-><init>(Ljava/lang/String;)V

    .line 451
    .line 452
    .line 453
    :goto_5
    iput-object v0, v4, Lt9;->g:Lp8;

    .line 454
    .line 455
    const/4 v12, 0x1

    .line 456
    :goto_6
    return v12

    .line 457
    :goto_7
    :try_start_4
    monitor-exit v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 458
    throw v0

    .line 459
    :goto_8
    :try_start_5
    monitor-exit v8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 460
    throw v0
.end method
