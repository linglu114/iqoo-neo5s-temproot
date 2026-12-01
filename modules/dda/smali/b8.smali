.class public abstract Lb8;
.super Landroid/os/Binder;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Landroid/os/IInterface;


# instance fields
.field public final synthetic a:B


# direct methods
.method public synthetic constructor <init>(B)V
    .locals 0

    .line 1
    iput-byte p1, p0, Lb8;->a:B

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private final h(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    const/4 v4, 0x1

    .line 10
    if-lt v1, v4, :cond_0

    .line 11
    .line 12
    const v5, 0xffffff

    .line 13
    .line 14
    .line 15
    if-gt v1, v5, :cond_0

    .line 16
    .line 17
    const-string v5, "org.lsposed.lspd.ILSPManagerService"

    .line 18
    .line 19
    invoke-virtual {v2, v5}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    :cond_0
    const/4 v5, -0x1

    .line 23
    const/4 v6, 0x3

    .line 24
    const/4 v7, 0x2

    .line 25
    const/4 v9, 0x0

    .line 26
    packed-switch v1, :pswitch_data_0

    .line 27
    .line 28
    .line 29
    :pswitch_0
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    return v0

    .line 34
    :pswitch_1
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-eqz v0, :cond_1

    .line 39
    .line 40
    move v9, v4

    .line 41
    :cond_1
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    .line 47
    .line 48
    const-wide v1, -0x2148fffffc05L

    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    sget-object v5, Lab;->a:[Ljava/lang/String;

    .line 54
    .line 55
    invoke-static {v1, v2, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    invoke-virtual {v0, v2, v1}, Lk7;->J(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    iput-boolean v9, v0, Lk7;->h:Z

    .line 67
    .line 68
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 69
    .line 70
    .line 71
    return v4

    .line 72
    :pswitch_2
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    iget-boolean v0, v0, Lk7;->h:Z

    .line 77
    .line 78
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 82
    .line 83
    .line 84
    return v4

    .line 85
    :pswitch_3
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 86
    .line 87
    .line 88
    move-result v0

    .line 89
    if-eqz v0, :cond_2

    .line 90
    .line 91
    move v9, v4

    .line 92
    :cond_2
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 97
    .line 98
    .line 99
    const-wide v1, -0x2132fffffc05L

    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    sget-object v5, Lab;->a:[Ljava/lang/String;

    .line 105
    .line 106
    invoke-static {v1, v2, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v1

    .line 110
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 111
    .line 112
    .line 113
    move-result-object v2

    .line 114
    invoke-virtual {v0, v2, v1}, Lk7;->J(Ljava/lang/Object;Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    iput-boolean v9, v0, Lk7;->g:Z

    .line 118
    .line 119
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 120
    .line 121
    .line 122
    return v4

    .line 123
    :pswitch_4
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    iget-boolean v0, v0, Lk7;->g:Z

    .line 128
    .line 129
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 130
    .line 131
    .line 132
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 133
    .line 134
    .line 135
    return v4

    .line 136
    :pswitch_5
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 137
    .line 138
    const-wide v5, -0x56d4fffffc05L

    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    invoke-static {v0, v9}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    .line 148
    .line 149
    .line 150
    move-result v0

    .line 151
    if-eqz v0, :cond_6

    .line 152
    .line 153
    const-wide v5, -0x56e8fffffc05L

    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 167
    .line 168
    .line 169
    move-result v0

    .line 170
    if-eqz v0, :cond_3

    .line 171
    .line 172
    goto :goto_5

    .line 173
    :cond_3
    sget v0, Ld9;->a:I

    .line 174
    .line 175
    :try_start_0
    new-instance v2, Landroid/net/LocalSocket;

    .line 176
    .line 177
    invoke-direct {v2, v7}, Landroid/net/LocalSocket;-><init>(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 178
    .line 179
    .line 180
    :try_start_1
    new-instance v0, Landroid/net/LocalSocketAddress;

    .line 181
    .line 182
    const-wide v5, -0x7197fffffc05L

    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object v5

    .line 191
    sget-object v6, Landroid/net/LocalSocketAddress$Namespace;->FILESYSTEM:Landroid/net/LocalSocketAddress$Namespace;

    .line 192
    .line 193
    invoke-direct {v0, v5, v6}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;Landroid/net/LocalSocketAddress$Namespace;)V

    .line 194
    .line 195
    .line 196
    invoke-virtual {v2, v0}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 197
    .line 198
    .line 199
    invoke-virtual {v2}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    .line 200
    .line 201
    .line 202
    move-result-object v0

    .line 203
    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    .line 204
    .line 205
    .line 206
    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 207
    if-ne v0, v4, :cond_4

    .line 208
    .line 209
    move v0, v4

    .line 210
    goto :goto_0

    .line 211
    :cond_4
    move v0, v9

    .line 212
    :goto_0
    :try_start_2
    invoke-virtual {v2}, Landroid/net/LocalSocket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 213
    .line 214
    .line 215
    move v9, v0

    .line 216
    goto :goto_3

    .line 217
    :catch_0
    move-exception v0

    .line 218
    goto :goto_2

    .line 219
    :catchall_0
    move-exception v0

    .line 220
    move-object v5, v0

    .line 221
    :try_start_3
    invoke-virtual {v2}, Landroid/net/LocalSocket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 222
    .line 223
    .line 224
    goto :goto_1

    .line 225
    :catchall_1
    move-exception v0

    .line 226
    :try_start_4
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 227
    .line 228
    .line 229
    :goto_1
    throw v5
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 230
    :goto_2
    const-wide v5, -0x71b3fffffc05L

    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v2

    .line 239
    const-wide v5, -0x71c2fffffc05L

    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 245
    .line 246
    .line 247
    move-result-object v1

    .line 248
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 249
    .line 250
    .line 251
    :goto_3
    if-eqz v9, :cond_5

    .line 252
    .line 253
    goto :goto_4

    .line 254
    :cond_5
    move v7, v4

    .line 255
    :goto_4
    move v9, v7

    .line 256
    :cond_6
    :goto_5
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 257
    .line 258
    .line 259
    invoke-virtual {v3, v9}, Landroid/os/Parcel;->writeInt(I)V

    .line 260
    .line 261
    .line 262
    move/from16 v16, v4

    .line 263
    .line 264
    goto/16 :goto_36

    .line 265
    .line 266
    :pswitch_6
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 267
    .line 268
    .line 269
    move-result-object v0

    .line 270
    sget-object v1, Lr0;->c:Lq0;

    .line 271
    .line 272
    invoke-virtual {v2, v1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 273
    .line 274
    .line 275
    move-result-object v5

    .line 276
    invoke-virtual {v2, v1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 277
    .line 278
    .line 279
    move-result-object v1

    .line 280
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 281
    .line 282
    .line 283
    move-result-object v2

    .line 284
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 285
    .line 286
    .line 287
    if-eqz v5, :cond_9

    .line 288
    .line 289
    if-nez v1, :cond_7

    .line 290
    .line 291
    goto :goto_7

    .line 292
    :cond_7
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 293
    .line 294
    .line 295
    move-result v6

    .line 296
    if-eqz v6, :cond_8

    .line 297
    .line 298
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 299
    .line 300
    .line 301
    move-result v6

    .line 302
    if-eqz v6, :cond_8

    .line 303
    .line 304
    :goto_6
    move v9, v4

    .line 305
    goto :goto_7

    .line 306
    :cond_8
    new-instance v6, Lt6;

    .line 307
    .line 308
    invoke-direct {v6, v2, v1, v0, v5}, Lt6;-><init>(Lk7;Ljava/util/ArrayList;Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 309
    .line 310
    .line 311
    invoke-virtual {v2, v6}, Lk7;->q(Ljava/lang/Runnable;)V

    .line 312
    .line 313
    .line 314
    invoke-virtual {v2, v9}, Lk7;->I(Z)V

    .line 315
    .line 316
    .line 317
    goto :goto_6

    .line 318
    :cond_9
    :goto_7
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 319
    .line 320
    .line 321
    invoke-virtual {v3, v9}, Landroid/os/Parcel;->writeInt(I)V

    .line 322
    .line 323
    .line 324
    return v4

    .line 325
    :pswitch_7
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 326
    .line 327
    .line 328
    move-result v0

    .line 329
    if-eqz v0, :cond_a

    .line 330
    .line 331
    move v9, v4

    .line 332
    :cond_a
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 333
    .line 334
    .line 335
    move-result-object v0

    .line 336
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 337
    .line 338
    .line 339
    const-wide v1, -0x211dfffffc05L

    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    sget-object v5, Lab;->a:[Ljava/lang/String;

    .line 345
    .line 346
    invoke-static {v1, v2, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 347
    .line 348
    .line 349
    move-result-object v1

    .line 350
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 351
    .line 352
    .line 353
    move-result-object v2

    .line 354
    invoke-virtual {v0, v2, v1}, Lk7;->J(Ljava/lang/Object;Ljava/lang/String;)V

    .line 355
    .line 356
    .line 357
    iput-boolean v9, v0, Lk7;->e:Z

    .line 358
    .line 359
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 360
    .line 361
    .line 362
    return v4

    .line 363
    :pswitch_8
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 364
    .line 365
    .line 366
    move-result-object v0

    .line 367
    iget-boolean v0, v0, Lk7;->e:Z

    .line 368
    .line 369
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 370
    .line 371
    .line 372
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 373
    .line 374
    .line 375
    return v4

    .line 376
    :pswitch_9
    sget-object v0, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 377
    .line 378
    invoke-static {v2, v0}, Lb5;->p(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 379
    .line 380
    .line 381
    move-result-object v0

    .line 382
    move-object v1, v0

    .line 383
    check-cast v1, Landroid/os/ParcelFileDescriptor;

    .line 384
    .line 385
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 386
    .line 387
    .line 388
    move-result-object v0

    .line 389
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 390
    .line 391
    .line 392
    move-result v2

    .line 393
    sget-object v10, Ld6;->a:Ljava/nio/file/Path;

    .line 394
    .line 395
    sget-object v10, Lab;->a:[Ljava/lang/String;

    .line 396
    .line 397
    :try_start_5
    new-instance v11, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    .line 398
    .line 399
    invoke-direct {v11, v1}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    .line 400
    .line 401
    .line 402
    const/16 v12, 0x2000

    .line 403
    .line 404
    :try_start_6
    new-array v12, v12, [B

    .line 405
    .line 406
    new-instance v13, Ljava/io/ByteArrayOutputStream;

    .line 407
    .line 408
    invoke-direct {v13}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 409
    .line 410
    .line 411
    move v14, v9

    .line 412
    :goto_8
    invoke-virtual {v11, v12}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;->read([B)I

    .line 413
    .line 414
    .line 415
    move-result v15

    .line 416
    if-eq v15, v5, :cond_c

    .line 417
    .line 418
    add-int/2addr v14, v15

    .line 419
    sget v5, Ld6;->r:I

    .line 420
    .line 421
    if-gt v14, v5, :cond_b

    .line 422
    .line 423
    invoke-virtual {v13, v12, v9, v15}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 424
    .line 425
    .line 426
    const/4 v5, -0x1

    .line 427
    goto :goto_8

    .line 428
    :catchall_2
    move-exception v0

    .line 429
    move-object/from16 p4, v1

    .line 430
    .line 431
    :goto_9
    move-object v1, v0

    .line 432
    goto/16 :goto_18

    .line 433
    .line 434
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 435
    .line 436
    new-instance v2, Ljava/lang/StringBuilder;

    .line 437
    .line 438
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 439
    .line 440
    .line 441
    const-wide v6, -0x6062fffffc05L

    .line 442
    .line 443
    .line 444
    .line 445
    .line 446
    invoke-static {v6, v7, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 447
    .line 448
    .line 449
    move-result-object v3

    .line 450
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 451
    .line 452
    .line 453
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 454
    .line 455
    .line 456
    const-wide v5, -0x608ffffffc05L

    .line 457
    .line 458
    .line 459
    .line 460
    .line 461
    invoke-static {v5, v6, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 462
    .line 463
    .line 464
    move-result-object v3

    .line 465
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 466
    .line 467
    .line 468
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 469
    .line 470
    .line 471
    move-result-object v2

    .line 472
    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 473
    .line 474
    .line 475
    throw v0

    .line 476
    :cond_c
    new-instance v5, Lorg/json/JSONObject;

    .line 477
    .line 478
    new-instance v12, Ljava/lang/String;

    .line 479
    .line 480
    invoke-virtual {v13}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 481
    .line 482
    .line 483
    move-result-object v14

    .line 484
    invoke-virtual {v13}, Ljava/io/ByteArrayOutputStream;->size()I

    .line 485
    .line 486
    .line 487
    move-result v13

    .line 488
    sget-object v15, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 489
    .line 490
    invoke-direct {v12, v14, v9, v13, v15}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 491
    .line 492
    .line 493
    invoke-direct {v5, v12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 494
    .line 495
    .line 496
    const-wide v12, -0x6096fffffc05L

    .line 497
    .line 498
    .line 499
    .line 500
    .line 501
    invoke-static {v12, v13, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 502
    .line 503
    .line 504
    move-result-object v12

    .line 505
    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    .line 506
    .line 507
    .line 508
    move-result v12

    .line 509
    if-eq v12, v6, :cond_e

    .line 510
    .line 511
    if-eq v12, v7, :cond_e

    .line 512
    .line 513
    if-ne v12, v4, :cond_d

    .line 514
    .line 515
    goto :goto_a

    .line 516
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 517
    .line 518
    new-instance v2, Ljava/lang/StringBuilder;

    .line 519
    .line 520
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 521
    .line 522
    .line 523
    const-wide v5, -0x6147fffffc05L

    .line 524
    .line 525
    .line 526
    .line 527
    .line 528
    invoke-static {v5, v6, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 529
    .line 530
    .line 531
    move-result-object v3

    .line 532
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 533
    .line 534
    .line 535
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 536
    .line 537
    .line 538
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 539
    .line 540
    .line 541
    move-result-object v2

    .line 542
    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 543
    .line 544
    .line 545
    throw v0

    .line 546
    :cond_e
    :goto_a
    const-wide v13, -0x609efffffc05L

    .line 547
    .line 548
    .line 549
    .line 550
    .line 551
    invoke-static {v13, v14, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 552
    .line 553
    .line 554
    move-result-object v13

    .line 555
    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 556
    .line 557
    .line 558
    move-result-object v5

    .line 559
    move v13, v9

    .line 560
    :goto_b
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    .line 561
    .line 562
    .line 563
    move-result v14

    .line 564
    if-ge v13, v14, :cond_20

    .line 565
    .line 566
    invoke-virtual {v5, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 567
    .line 568
    .line 569
    move-result-object v14

    .line 570
    const-wide v7, -0x60a6fffffc05L

    .line 571
    .line 572
    .line 573
    .line 574
    .line 575
    invoke-static {v7, v8, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 576
    .line 577
    .line 578
    move-result-object v7

    .line 579
    invoke-virtual {v14, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 580
    .line 581
    .line 582
    move-result-object v7

    .line 583
    if-eqz v0, :cond_f

    .line 584
    .line 585
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 586
    .line 587
    .line 588
    move-result v8

    .line 589
    if-nez v8, :cond_f

    .line 590
    .line 591
    move-object v7, v0

    .line 592
    move-object/from16 p4, v1

    .line 593
    .line 594
    move-object/from16 p0, v5

    .line 595
    .line 596
    goto/16 :goto_15

    .line 597
    .line 598
    :cond_f
    new-instance v8, Landroid/util/SparseBooleanArray;

    .line 599
    .line 600
    invoke-direct {v8}, Landroid/util/SparseBooleanArray;-><init>()V

    .line 601
    .line 602
    .line 603
    if-ne v12, v6, :cond_12

    .line 604
    .line 605
    move/from16 v16, v4

    .line 606
    .line 607
    move-object/from16 p0, v5

    .line 608
    .line 609
    const-wide v4, -0x60aefffffc05L

    .line 610
    .line 611
    .line 612
    .line 613
    .line 614
    invoke-static {v4, v5, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 615
    .line 616
    .line 617
    move-result-object v4

    .line 618
    invoke-virtual {v14, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 619
    .line 620
    .line 621
    move-result-object v4

    .line 622
    move v5, v9

    .line 623
    :goto_c
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    .line 624
    .line 625
    .line 626
    move-result v15

    .line 627
    if-ge v5, v15, :cond_11

    .line 628
    .line 629
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 630
    .line 631
    .line 632
    move-result-object v15

    .line 633
    move-object/from16 p2, v7

    .line 634
    .line 635
    const-wide v6, -0x60b5fffffc05L

    .line 636
    .line 637
    .line 638
    .line 639
    .line 640
    invoke-static {v6, v7, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 641
    .line 642
    .line 643
    move-result-object v6

    .line 644
    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    .line 645
    .line 646
    .line 647
    move-result v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 648
    if-eqz v0, :cond_10

    .line 649
    .line 650
    if-eq v6, v2, :cond_10

    .line 651
    .line 652
    move-object v7, v0

    .line 653
    move-object/from16 p4, v1

    .line 654
    .line 655
    goto :goto_d

    .line 656
    :cond_10
    move-object v7, v0

    .line 657
    move-object/from16 p4, v1

    .line 658
    .line 659
    const-wide v0, -0x60bcfffffc05L

    .line 660
    .line 661
    .line 662
    .line 663
    .line 664
    :try_start_7
    invoke-static {v0, v1, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 665
    .line 666
    .line 667
    move-result-object v0

    .line 668
    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 669
    .line 670
    .line 671
    move-result v0

    .line 672
    invoke-virtual {v8, v6, v0}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 673
    .line 674
    .line 675
    :goto_d
    add-int/lit8 v5, v5, 0x1

    .line 676
    .line 677
    move-object/from16 v1, p4

    .line 678
    .line 679
    move-object v0, v7

    .line 680
    const/4 v6, 0x3

    .line 681
    move-object/from16 v7, p2

    .line 682
    .line 683
    goto :goto_c

    .line 684
    :catchall_3
    move-exception v0

    .line 685
    goto/16 :goto_9

    .line 686
    .line 687
    :cond_11
    move-object/from16 p4, v1

    .line 688
    .line 689
    move-object/from16 p2, v7

    .line 690
    .line 691
    move-object v7, v0

    .line 692
    goto :goto_e

    .line 693
    :cond_12
    move-object/from16 p4, v1

    .line 694
    .line 695
    move/from16 v16, v4

    .line 696
    .line 697
    move-object/from16 p0, v5

    .line 698
    .line 699
    move-object/from16 p2, v7

    .line 700
    .line 701
    move-object v7, v0

    .line 702
    if-eqz v7, :cond_13

    .line 703
    .line 704
    if-eqz v2, :cond_13

    .line 705
    .line 706
    goto/16 :goto_15

    .line 707
    .line 708
    :cond_13
    const-wide v0, -0x60c4fffffc05L

    .line 709
    .line 710
    .line 711
    .line 712
    .line 713
    invoke-static {v0, v1, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 714
    .line 715
    .line 716
    move-result-object v0

    .line 717
    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 718
    .line 719
    .line 720
    move-result v0

    .line 721
    invoke-virtual {v8, v9, v0}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 722
    .line 723
    .line 724
    :goto_e
    invoke-static {v8}, Lc5;->q(Landroid/util/SparseBooleanArray;)[I

    .line 725
    .line 726
    .line 727
    move-result-object v0

    .line 728
    array-length v1, v0

    .line 729
    move v4, v9

    .line 730
    move v5, v4

    .line 731
    :goto_f
    if-ge v4, v1, :cond_16

    .line 732
    .line 733
    aget v6, v0, v4

    .line 734
    .line 735
    invoke-virtual {v8, v6}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 736
    .line 737
    .line 738
    move-result v15

    .line 739
    if-eqz v15, :cond_15

    .line 740
    .line 741
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 742
    .line 743
    .line 744
    move-result-object v15

    .line 745
    move-object/from16 v9, p2

    .line 746
    .line 747
    move/from16 p2, v1

    .line 748
    .line 749
    move/from16 v1, v16

    .line 750
    .line 751
    invoke-virtual {v15, v6, v9, v1}, Lk7;->j(ILjava/lang/String;Z)Z

    .line 752
    .line 753
    .line 754
    move-result v6

    .line 755
    if-nez v5, :cond_14

    .line 756
    .line 757
    move v5, v6

    .line 758
    :cond_14
    move-object v15, v0

    .line 759
    const-wide v0, -0x60cbfffffc05L

    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    invoke-static {v0, v1, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 765
    .line 766
    .line 767
    const-wide v0, -0x60dafffffc05L

    .line 768
    .line 769
    .line 770
    .line 771
    .line 772
    invoke-static {v0, v1, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 773
    .line 774
    .line 775
    const-wide v0, -0x60f3fffffc05L

    .line 776
    .line 777
    .line 778
    .line 779
    .line 780
    invoke-static {v0, v1, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 781
    .line 782
    .line 783
    const-wide v0, -0x60fefffffc05L

    .line 784
    .line 785
    .line 786
    .line 787
    .line 788
    invoke-static {v0, v1, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 789
    .line 790
    .line 791
    goto :goto_10

    .line 792
    :cond_15
    move-object/from16 v9, p2

    .line 793
    .line 794
    move-object v15, v0

    .line 795
    move/from16 p2, v1

    .line 796
    .line 797
    move/from16 v1, v16

    .line 798
    .line 799
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 800
    .line 801
    .line 802
    move-result-object v0

    .line 803
    invoke-virtual {v0, v6, v9, v1}, Lk7;->g(ILjava/lang/String;Z)V

    .line 804
    .line 805
    .line 806
    :goto_10
    add-int/lit8 v4, v4, 0x1

    .line 807
    .line 808
    move/from16 v1, p2

    .line 809
    .line 810
    move-object/from16 p2, v9

    .line 811
    .line 812
    move-object v0, v15

    .line 813
    const/4 v9, 0x0

    .line 814
    const/16 v16, 0x1

    .line 815
    .line 816
    goto :goto_f

    .line 817
    :cond_16
    move-object/from16 v9, p2

    .line 818
    .line 819
    if-eqz v5, :cond_1f

    .line 820
    .line 821
    const-wide v0, -0x6101fffffc05L

    .line 822
    .line 823
    .line 824
    .line 825
    .line 826
    invoke-static {v0, v1, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 827
    .line 828
    .line 829
    move-result-object v0

    .line 830
    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 831
    .line 832
    .line 833
    move-result-object v0

    .line 834
    new-instance v1, Ljava/util/ArrayList;

    .line 835
    .line 836
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 837
    .line 838
    .line 839
    const/4 v4, 0x0

    .line 840
    :goto_11
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 841
    .line 842
    .line 843
    move-result v5

    .line 844
    if-ge v4, v5, :cond_1a

    .line 845
    .line 846
    const/4 v5, 0x3

    .line 847
    if-eq v12, v5, :cond_18

    .line 848
    .line 849
    const/4 v5, 0x2

    .line 850
    if-ne v12, v5, :cond_17

    .line 851
    .line 852
    goto :goto_12

    .line 853
    :cond_17
    new-instance v5, Lr0;

    .line 854
    .line 855
    invoke-direct {v5}, Lr0;-><init>()V

    .line 856
    .line 857
    .line 858
    const/4 v6, 0x0

    .line 859
    iput v6, v5, Lr0;->b:I

    .line 860
    .line 861
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    .line 862
    .line 863
    .line 864
    move-result-object v6

    .line 865
    iput-object v6, v5, Lr0;->a:Ljava/lang/String;

    .line 866
    .line 867
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 868
    .line 869
    .line 870
    goto :goto_13

    .line 871
    :cond_18
    :goto_12
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 872
    .line 873
    .line 874
    move-result-object v5

    .line 875
    new-instance v6, Lr0;

    .line 876
    .line 877
    invoke-direct {v6}, Lr0;-><init>()V

    .line 878
    .line 879
    .line 880
    const-wide v14, -0x6107fffffc05L

    .line 881
    .line 882
    .line 883
    .line 884
    .line 885
    invoke-static {v14, v15, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 886
    .line 887
    .line 888
    move-result-object v8

    .line 889
    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    .line 890
    .line 891
    .line 892
    move-result v8

    .line 893
    iput v8, v6, Lr0;->b:I

    .line 894
    .line 895
    if-eqz v7, :cond_19

    .line 896
    .line 897
    if-eq v8, v2, :cond_19

    .line 898
    .line 899
    goto :goto_13

    .line 900
    :cond_19
    const-wide v14, -0x610efffffc05L

    .line 901
    .line 902
    .line 903
    .line 904
    .line 905
    invoke-static {v14, v15, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 906
    .line 907
    .line 908
    move-result-object v8

    .line 909
    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 910
    .line 911
    .line 912
    move-result-object v5

    .line 913
    iput-object v5, v6, Lr0;->a:Ljava/lang/String;

    .line 914
    .line 915
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 916
    .line 917
    .line 918
    :goto_13
    add-int/lit8 v4, v4, 0x1

    .line 919
    .line 920
    goto :goto_11

    .line 921
    :cond_1a
    if-eqz v7, :cond_1e

    .line 922
    .line 923
    const/16 v16, 0x1

    .line 924
    .line 925
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 926
    .line 927
    .line 928
    move-result-object v0

    .line 929
    invoke-virtual {v0, v9}, Lk7;->w(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 930
    .line 931
    .line 932
    move-result-object v0

    .line 933
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 934
    .line 935
    .line 936
    move-result v4

    .line 937
    if-nez v4, :cond_1e

    .line 938
    .line 939
    new-instance v4, Ljava/util/ArrayList;

    .line 940
    .line 941
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 942
    .line 943
    .line 944
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 945
    .line 946
    .line 947
    move-result v5

    .line 948
    const/4 v6, 0x0

    .line 949
    :cond_1b
    :goto_14
    if-ge v6, v5, :cond_1d

    .line 950
    .line 951
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 952
    .line 953
    .line 954
    move-result-object v8

    .line 955
    add-int/lit8 v6, v6, 0x1

    .line 956
    .line 957
    check-cast v8, Lr0;

    .line 958
    .line 959
    if-nez v8, :cond_1c

    .line 960
    .line 961
    goto :goto_14

    .line 962
    :cond_1c
    iget v14, v8, Lr0;->b:I

    .line 963
    .line 964
    if-eq v14, v2, :cond_1b

    .line 965
    .line 966
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 967
    .line 968
    .line 969
    goto :goto_14

    .line 970
    :cond_1d
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 971
    .line 972
    .line 973
    move-object v1, v4

    .line 974
    :cond_1e
    const-wide v4, -0x6116fffffc05L

    .line 975
    .line 976
    .line 977
    .line 978
    .line 979
    invoke-static {v4, v5, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 980
    .line 981
    .line 982
    const-wide v4, -0x6125fffffc05L

    .line 983
    .line 984
    .line 985
    .line 986
    .line 987
    invoke-static {v4, v5, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 988
    .line 989
    .line 990
    const-wide v4, -0x6144fffffc05L

    .line 991
    .line 992
    .line 993
    .line 994
    .line 995
    invoke-static {v4, v5, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 996
    .line 997
    .line 998
    invoke-static {v1}, Ld6;->e(Ljava/util/ArrayList;)Ljava/lang/String;

    .line 999
    .line 1000
    .line 1001
    const/16 v16, 0x1

    .line 1002
    .line 1003
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 1004
    .line 1005
    .line 1006
    move-result-object v0

    .line 1007
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1008
    .line 1009
    .line 1010
    new-instance v4, Lr6;

    .line 1011
    .line 1012
    const/4 v6, 0x0

    .line 1013
    invoke-direct {v4, v0, v9, v1, v6}, Lr6;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;B)V

    .line 1014
    .line 1015
    .line 1016
    invoke-virtual {v0, v4}, Lk7;->q(Ljava/lang/Runnable;)V

    .line 1017
    .line 1018
    .line 1019
    invoke-static {v9}, Lv8;->p(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 1020
    .line 1021
    .line 1022
    :cond_1f
    :goto_15
    add-int/lit8 v13, v13, 0x1

    .line 1023
    .line 1024
    move-object/from16 v5, p0

    .line 1025
    .line 1026
    move-object/from16 v1, p4

    .line 1027
    .line 1028
    move-object v0, v7

    .line 1029
    const/4 v4, 0x1

    .line 1030
    const/4 v6, 0x3

    .line 1031
    const/4 v7, 0x2

    .line 1032
    const/4 v9, 0x0

    .line 1033
    goto/16 :goto_b

    .line 1034
    .line 1035
    :cond_20
    move-object/from16 p4, v1

    .line 1036
    .line 1037
    :try_start_8
    invoke-virtual {v11}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 1038
    .line 1039
    .line 1040
    if-eqz p4, :cond_21

    .line 1041
    .line 1042
    :try_start_9
    invoke-virtual/range {p4 .. p4}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_3
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 1043
    .line 1044
    .line 1045
    :cond_21
    const/4 v1, 0x1

    .line 1046
    goto :goto_16

    .line 1047
    :catchall_4
    move-exception v0

    .line 1048
    const/4 v1, 0x1

    .line 1049
    goto :goto_1d

    .line 1050
    :catch_1
    move-exception v0

    .line 1051
    goto :goto_1c

    .line 1052
    :catch_2
    move-exception v0

    .line 1053
    goto :goto_1c

    .line 1054
    :catch_3
    move-exception v0

    .line 1055
    goto :goto_1c

    .line 1056
    :goto_16
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 1057
    .line 1058
    .line 1059
    move-result-object v0

    .line 1060
    invoke-virtual {v0, v1}, Lk7;->I(Z)V

    .line 1061
    .line 1062
    .line 1063
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1064
    .line 1065
    const/4 v2, -0x1

    .line 1066
    const/4 v15, 0x0

    .line 1067
    invoke-static {v15, v2, v0, v15}, Lv8;->o(Ljava/lang/String;ILjava/lang/Boolean;Lorg/lsposed/lspd/models/ModuleInfo;)V

    .line 1068
    .line 1069
    .line 1070
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1071
    .line 1072
    .line 1073
    return v1

    .line 1074
    :catchall_5
    move-exception v0

    .line 1075
    :goto_17
    move-object v1, v0

    .line 1076
    goto :goto_1a

    .line 1077
    :goto_18
    :try_start_a
    invoke-virtual {v11}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 1078
    .line 1079
    .line 1080
    goto :goto_19

    .line 1081
    :catchall_6
    move-exception v0

    .line 1082
    :try_start_b
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 1083
    .line 1084
    .line 1085
    :goto_19
    throw v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 1086
    :catchall_7
    move-exception v0

    .line 1087
    move-object/from16 p4, v1

    .line 1088
    .line 1089
    goto :goto_17

    .line 1090
    :goto_1a
    if-eqz p4, :cond_22

    .line 1091
    .line 1092
    :try_start_c
    invoke-virtual/range {p4 .. p4}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    .line 1093
    .line 1094
    .line 1095
    goto :goto_1b

    .line 1096
    :catchall_8
    move-exception v0

    .line 1097
    :try_start_d
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 1098
    .line 1099
    .line 1100
    :cond_22
    :goto_1b
    throw v1
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_3
    .catch Lorg/json/JSONException; {:try_start_d .. :try_end_d} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d .. :try_end_d} :catch_1
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 1101
    :goto_1c
    const-wide v1, -0x6165fffffc05L

    .line 1102
    .line 1103
    .line 1104
    .line 1105
    .line 1106
    :try_start_e
    invoke-static {v1, v2, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1107
    .line 1108
    .line 1109
    move-result-object v1

    .line 1110
    const-wide v2, -0x6174fffffc05L

    .line 1111
    .line 1112
    .line 1113
    .line 1114
    .line 1115
    invoke-static {v2, v3, v10}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1116
    .line 1117
    .line 1118
    move-result-object v2

    .line 1119
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1120
    .line 1121
    .line 1122
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 1123
    .line 1124
    invoke-virtual {v0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    .line 1125
    .line 1126
    .line 1127
    move-result-object v2

    .line 1128
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1129
    .line 1130
    .line 1131
    throw v1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    .line 1132
    :goto_1d
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 1133
    .line 1134
    .line 1135
    move-result-object v2

    .line 1136
    invoke-virtual {v2, v1}, Lk7;->I(Z)V

    .line 1137
    .line 1138
    .line 1139
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1140
    .line 1141
    const/4 v2, -0x1

    .line 1142
    const/4 v15, 0x0

    .line 1143
    invoke-static {v15, v2, v1, v15}, Lv8;->o(Ljava/lang/String;ILjava/lang/Boolean;Lorg/lsposed/lspd/models/ModuleInfo;)V

    .line 1144
    .line 1145
    .line 1146
    throw v0

    .line 1147
    :pswitch_a
    sget-object v0, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1148
    .line 1149
    invoke-static {v2, v0}, Lb5;->p(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 1150
    .line 1151
    .line 1152
    move-result-object v0

    .line 1153
    move-object v1, v0

    .line 1154
    check-cast v1, Landroid/os/ParcelFileDescriptor;

    .line 1155
    .line 1156
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1157
    .line 1158
    .line 1159
    move-result-object v0

    .line 1160
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1161
    .line 1162
    .line 1163
    move-result v2

    .line 1164
    sget-object v4, Ld6;->a:Ljava/nio/file/Path;

    .line 1165
    .line 1166
    sget-object v4, Lab;->a:[Ljava/lang/String;

    .line 1167
    .line 1168
    :try_start_f
    new-instance v5, Ljava/util/zip/GZIPOutputStream;

    .line 1169
    .line 1170
    new-instance v6, Ljava/io/FileOutputStream;

    .line 1171
    .line 1172
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    .line 1173
    .line 1174
    .line 1175
    move-result-object v7

    .line 1176
    invoke-direct {v6, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 1177
    .line 1178
    .line 1179
    invoke-direct {v5, v6}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    .line 1180
    .line 1181
    .line 1182
    :try_start_10
    new-instance v6, Lorg/json/JSONObject;

    .line 1183
    .line 1184
    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 1185
    .line 1186
    .line 1187
    const-wide v7, -0x6009fffffc05L

    .line 1188
    .line 1189
    .line 1190
    .line 1191
    .line 1192
    invoke-static {v7, v8, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1193
    .line 1194
    .line 1195
    move-result-object v7

    .line 1196
    const/4 v8, 0x3

    .line 1197
    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1198
    .line 1199
    .line 1200
    new-instance v7, Lorg/json/JSONArray;

    .line 1201
    .line 1202
    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 1203
    .line 1204
    .line 1205
    if-eqz v0, :cond_24

    .line 1206
    .line 1207
    sget-object v8, Laa;->h:Laa;

    .line 1208
    .line 1209
    invoke-virtual {v8, v0, v2}, Laa;->c(Ljava/lang/String;I)Lorg/lsposed/lspd/models/ModuleInfo;

    .line 1210
    .line 1211
    .line 1212
    move-result-object v8

    .line 1213
    if-eqz v8, :cond_23

    .line 1214
    .line 1215
    invoke-static {v8, v2}, Ld6;->a(Lorg/lsposed/lspd/models/ModuleInfo;I)Lorg/json/JSONObject;

    .line 1216
    .line 1217
    .line 1218
    move-result-object v0

    .line 1219
    invoke-virtual {v7, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1220
    .line 1221
    .line 1222
    goto :goto_1f

    .line 1223
    :catchall_9
    move-exception v0

    .line 1224
    move-object v2, v0

    .line 1225
    goto :goto_20

    .line 1226
    :cond_23
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 1227
    .line 1228
    const-wide v6, -0x6011fffffc05L

    .line 1229
    .line 1230
    .line 1231
    .line 1232
    .line 1233
    invoke-static {v6, v7, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1234
    .line 1235
    .line 1236
    move-result-object v3

    .line 1237
    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1238
    .line 1239
    .line 1240
    move-result-object v0

    .line 1241
    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 1242
    .line 1243
    .line 1244
    throw v2

    .line 1245
    :cond_24
    sget-object v0, Laa;->h:Laa;

    .line 1246
    .line 1247
    invoke-virtual {v0}, Laa;->b()Ljava/util/List;

    .line 1248
    .line 1249
    .line 1250
    move-result-object v0

    .line 1251
    if-eqz v0, :cond_26

    .line 1252
    .line 1253
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 1254
    .line 1255
    .line 1256
    move-result-object v0

    .line 1257
    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 1258
    .line 1259
    .line 1260
    move-result v2

    .line 1261
    if-eqz v2, :cond_25

    .line 1262
    .line 1263
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1264
    .line 1265
    .line 1266
    move-result-object v2

    .line 1267
    check-cast v2, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 1268
    .line 1269
    const/4 v8, -0x1

    .line 1270
    invoke-static {v2, v8}, Ld6;->a(Lorg/lsposed/lspd/models/ModuleInfo;I)Lorg/json/JSONObject;

    .line 1271
    .line 1272
    .line 1273
    move-result-object v2

    .line 1274
    invoke-virtual {v7, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1275
    .line 1276
    .line 1277
    goto :goto_1e

    .line 1278
    :cond_25
    :goto_1f
    const-wide v8, -0x6044fffffc05L

    .line 1279
    .line 1280
    .line 1281
    .line 1282
    .line 1283
    invoke-static {v8, v9, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1284
    .line 1285
    .line 1286
    move-result-object v0

    .line 1287
    invoke-virtual {v6, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1288
    .line 1289
    .line 1290
    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 1291
    .line 1292
    .line 1293
    move-result-object v0

    .line 1294
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1295
    .line 1296
    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 1297
    .line 1298
    .line 1299
    move-result-object v0

    .line 1300
    invoke-virtual {v5, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    .line 1301
    .line 1302
    .line 1303
    :try_start_11
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_a

    .line 1304
    .line 1305
    .line 1306
    :try_start_12
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_12
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_12} :catch_5
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_4

    .line 1307
    .line 1308
    .line 1309
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1310
    .line 1311
    .line 1312
    const/16 v16, 0x1

    .line 1313
    .line 1314
    return v16

    .line 1315
    :catch_4
    move-exception v0

    .line 1316
    goto :goto_24

    .line 1317
    :catch_5
    move-exception v0

    .line 1318
    goto :goto_24

    .line 1319
    :catchall_a
    move-exception v0

    .line 1320
    move-object v2, v0

    .line 1321
    goto :goto_22

    .line 1322
    :cond_26
    :try_start_13
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1323
    .line 1324
    const-wide v2, -0x6024fffffc05L

    .line 1325
    .line 1326
    .line 1327
    .line 1328
    .line 1329
    invoke-static {v2, v3, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1330
    .line 1331
    .line 1332
    move-result-object v2

    .line 1333
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1334
    .line 1335
    .line 1336
    throw v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    .line 1337
    :goto_20
    :try_start_14
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_b

    .line 1338
    .line 1339
    .line 1340
    goto :goto_21

    .line 1341
    :catchall_b
    move-exception v0

    .line 1342
    :try_start_15
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 1343
    .line 1344
    .line 1345
    :goto_21
    throw v2
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_a

    .line 1346
    :goto_22
    if-eqz v1, :cond_27

    .line 1347
    .line 1348
    :try_start_16
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_c

    .line 1349
    .line 1350
    .line 1351
    goto :goto_23

    .line 1352
    :catchall_c
    move-exception v0

    .line 1353
    :try_start_17
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 1354
    .line 1355
    .line 1356
    :cond_27
    :goto_23
    throw v2
    :try_end_17
    .catch Lorg/json/JSONException; {:try_start_17 .. :try_end_17} :catch_5
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_4

    .line 1357
    :goto_24
    const-wide v1, -0x604cfffffc05L

    .line 1358
    .line 1359
    .line 1360
    .line 1361
    .line 1362
    invoke-static {v1, v2, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1363
    .line 1364
    .line 1365
    move-result-object v1

    .line 1366
    const-wide v2, -0x605bfffffc05L

    .line 1367
    .line 1368
    .line 1369
    .line 1370
    .line 1371
    invoke-static {v2, v3, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1372
    .line 1373
    .line 1374
    move-result-object v2

    .line 1375
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1376
    .line 1377
    .line 1378
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 1379
    .line 1380
    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    .line 1381
    .line 1382
    .line 1383
    throw v1

    .line 1384
    :pswitch_b
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1385
    .line 1386
    .line 1387
    move-result-object v0

    .line 1388
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1389
    .line 1390
    .line 1391
    move-result v1

    .line 1392
    if-eqz v1, :cond_28

    .line 1393
    .line 1394
    const/4 v9, 0x1

    .line 1395
    :goto_25
    const/16 v16, 0x1

    .line 1396
    .line 1397
    goto :goto_26

    .line 1398
    :cond_28
    const/4 v9, 0x0

    .line 1399
    goto :goto_25

    .line 1400
    :goto_26
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 1401
    .line 1402
    .line 1403
    move-result-object v1

    .line 1404
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1405
    .line 1406
    .line 1407
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 1408
    .line 1409
    const-wide v4, -0x20b0fffffc05L

    .line 1410
    .line 1411
    .line 1412
    .line 1413
    .line 1414
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1415
    .line 1416
    .line 1417
    const-wide v4, -0x20bffffffc05L

    .line 1418
    .line 1419
    .line 1420
    .line 1421
    .line 1422
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1423
    .line 1424
    .line 1425
    const-wide v4, -0x20d6fffffc05L

    .line 1426
    .line 1427
    .line 1428
    .line 1429
    .line 1430
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1431
    .line 1432
    .line 1433
    const-wide v4, -0x20d8fffffc05L

    .line 1434
    .line 1435
    .line 1436
    .line 1437
    .line 1438
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1439
    .line 1440
    .line 1441
    move-result-object v2

    .line 1442
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 1443
    .line 1444
    .line 1445
    move-result-object v4

    .line 1446
    new-instance v5, Ljava/util/HashMap;

    .line 1447
    .line 1448
    iget-object v6, v1, Lk7;->x:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1449
    .line 1450
    new-instance v7, Lq1;

    .line 1451
    .line 1452
    const/4 v8, 0x2

    .line 1453
    invoke-direct {v7, v8}, Lq1;-><init>(B)V

    .line 1454
    .line 1455
    .line 1456
    invoke-virtual {v6, v0, v7}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 1457
    .line 1458
    .line 1459
    move-result-object v6

    .line 1460
    check-cast v6, Ljava/util/HashMap;

    .line 1461
    .line 1462
    invoke-direct {v5, v6}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 1463
    .line 1464
    .line 1465
    invoke-virtual {v5, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1466
    .line 1467
    .line 1468
    invoke-virtual {v1, v0, v5}, Lk7;->H(Ljava/lang/String;Ljava/util/HashMap;)Z

    .line 1469
    .line 1470
    .line 1471
    move-result v0

    .line 1472
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1473
    .line 1474
    .line 1475
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1476
    .line 1477
    .line 1478
    const/4 v1, 0x1

    .line 1479
    return v1

    .line 1480
    :pswitch_c
    move v1, v4

    .line 1481
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 1482
    .line 1483
    .line 1484
    move-result-object v0

    .line 1485
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1486
    .line 1487
    .line 1488
    new-instance v2, Ljava/util/ArrayList;

    .line 1489
    .line 1490
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1491
    .line 1492
    .line 1493
    iget-object v0, v0, Lk7;->x:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1494
    .line 1495
    new-instance v4, Lk6;

    .line 1496
    .line 1497
    invoke-direct {v4, v2, v1}, Lk6;-><init>(Ljava/lang/Object;B)V

    .line 1498
    .line 1499
    .line 1500
    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 1501
    .line 1502
    .line 1503
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1504
    .line 1505
    .line 1506
    invoke-virtual {v3, v2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 1507
    .line 1508
    .line 1509
    return v1

    .line 1510
    :pswitch_d
    const/4 v15, 0x0

    .line 1511
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 1512
    .line 1513
    :try_start_18
    invoke-static {}, Ld6;->c()V

    .line 1514
    .line 1515
    .line 1516
    sget-object v0, Ld6;->k:Ljava/nio/file/Path;

    .line 1517
    .line 1518
    const-wide v4, -0x5ea5fffffc05L

    .line 1519
    .line 1520
    .line 1521
    .line 1522
    .line 1523
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1524
    .line 1525
    .line 1526
    move-result-object v2

    .line 1527
    invoke-static {v2}, Ld6;->h(Ljava/lang/String;)Ljava/lang/String;

    .line 1528
    .line 1529
    .line 1530
    move-result-object v2

    .line 1531
    invoke-interface {v0, v2}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 1532
    .line 1533
    .line 1534
    move-result-object v0

    .line 1535
    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    .line 1536
    .line 1537
    .line 1538
    move-result-object v0

    .line 1539
    new-instance v2, Ljava/io/PrintWriter;

    .line 1540
    .line 1541
    new-instance v4, Ljava/io/FileOutputStream;

    .line 1542
    .line 1543
    invoke-direct {v4, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1544
    .line 1545
    .line 1546
    invoke-direct {v2, v4}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_d

    .line 1547
    .line 1548
    .line 1549
    :try_start_19
    sget-object v4, Lua;->c:Lk8;

    .line 1550
    .line 1551
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1552
    .line 1553
    .line 1554
    invoke-static {v2}, Lk8;->c(Ljava/io/PrintWriter;)V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_e

    .line 1555
    .line 1556
    .line 1557
    :try_start_1a
    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V

    .line 1558
    .line 1559
    .line 1560
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 1561
    .line 1562
    .line 1563
    move-result-object v8
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_d

    .line 1564
    goto :goto_2b

    .line 1565
    :catchall_d
    move-exception v0

    .line 1566
    goto :goto_2a

    .line 1567
    :goto_27
    move-object v4, v0

    .line 1568
    goto :goto_28

    .line 1569
    :catchall_e
    move-exception v0

    .line 1570
    goto :goto_27

    .line 1571
    :goto_28
    :try_start_1b
    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_f

    .line 1572
    .line 1573
    .line 1574
    goto :goto_29

    .line 1575
    :catchall_f
    move-exception v0

    .line 1576
    :try_start_1c
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 1577
    .line 1578
    .line 1579
    :goto_29
    throw v4
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_d

    .line 1580
    :goto_2a
    const-wide v4, -0x5929fffffc05L

    .line 1581
    .line 1582
    .line 1583
    .line 1584
    .line 1585
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1586
    .line 1587
    .line 1588
    move-result-object v2

    .line 1589
    const-wide v4, -0x5938fffffc05L

    .line 1590
    .line 1591
    .line 1592
    .line 1593
    .line 1594
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1595
    .line 1596
    .line 1597
    move-result-object v1

    .line 1598
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1599
    .line 1600
    .line 1601
    move-object v8, v15

    .line 1602
    :goto_2b
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1603
    .line 1604
    .line 1605
    invoke-virtual {v3, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1606
    .line 1607
    .line 1608
    :cond_29
    :goto_2c
    const/16 v16, 0x1

    .line 1609
    .line 1610
    goto/16 :goto_36

    .line 1611
    .line 1612
    :pswitch_e
    move/from16 v16, v4

    .line 1613
    .line 1614
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 1615
    .line 1616
    .line 1617
    move-result-object v0

    .line 1618
    iget-boolean v0, v0, Lk7;->d:Z

    .line 1619
    .line 1620
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1621
    .line 1622
    .line 1623
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1624
    .line 1625
    .line 1626
    return v16

    .line 1627
    :pswitch_f
    move/from16 v16, v4

    .line 1628
    .line 1629
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1630
    .line 1631
    .line 1632
    move-result v0

    .line 1633
    if-eqz v0, :cond_2a

    .line 1634
    .line 1635
    move/from16 v9, v16

    .line 1636
    .line 1637
    goto :goto_2d

    .line 1638
    :cond_2a
    const/4 v9, 0x0

    .line 1639
    :goto_2d
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 1640
    .line 1641
    .line 1642
    move-result-object v0

    .line 1643
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1644
    .line 1645
    .line 1646
    const-wide v1, -0x210bfffffc05L

    .line 1647
    .line 1648
    .line 1649
    .line 1650
    .line 1651
    sget-object v4, Lab;->a:[Ljava/lang/String;

    .line 1652
    .line 1653
    invoke-static {v1, v2, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1654
    .line 1655
    .line 1656
    move-result-object v1

    .line 1657
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 1658
    .line 1659
    .line 1660
    move-result-object v2

    .line 1661
    invoke-virtual {v0, v2, v1}, Lk7;->J(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1662
    .line 1663
    .line 1664
    iput-boolean v9, v0, Lk7;->d:Z

    .line 1665
    .line 1666
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1667
    .line 1668
    .line 1669
    return v16

    .line 1670
    :pswitch_10
    move/from16 v16, v4

    .line 1671
    .line 1672
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1673
    .line 1674
    .line 1675
    move-result-object v0

    .line 1676
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1677
    .line 1678
    .line 1679
    move-result v1

    .line 1680
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 1681
    .line 1682
    .line 1683
    move-result-object v2

    .line 1684
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1685
    .line 1686
    .line 1687
    new-instance v4, Landroid/content/ContentValues;

    .line 1688
    .line 1689
    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 1690
    .line 1691
    .line 1692
    sget-object v5, Lab;->a:[Ljava/lang/String;

    .line 1693
    .line 1694
    const-wide v6, -0x2052fffffc05L

    .line 1695
    .line 1696
    .line 1697
    .line 1698
    .line 1699
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1700
    .line 1701
    .line 1702
    move-result-object v6

    .line 1703
    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 1704
    .line 1705
    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1706
    .line 1707
    .line 1708
    iget-object v2, v2, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 1709
    .line 1710
    const-wide v6, -0x2068fffffc05L

    .line 1711
    .line 1712
    .line 1713
    .line 1714
    .line 1715
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1716
    .line 1717
    .line 1718
    move-result-object v6

    .line 1719
    const-wide v7, -0x2076fffffc05L

    .line 1720
    .line 1721
    .line 1722
    .line 1723
    .line 1724
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1725
    .line 1726
    .line 1727
    move-result-object v5

    .line 1728
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 1729
    .line 1730
    .line 1731
    move-result-object v1

    .line 1732
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 1733
    .line 1734
    .line 1735
    move-result-object v0

    .line 1736
    invoke-virtual {v2, v6, v4, v5, v0}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1737
    .line 1738
    .line 1739
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1740
    .line 1741
    .line 1742
    const/16 v16, 0x1

    .line 1743
    .line 1744
    return v16

    .line 1745
    :pswitch_11
    const/4 v15, 0x0

    .line 1746
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1747
    .line 1748
    .line 1749
    move-result-object v0

    .line 1750
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1751
    .line 1752
    .line 1753
    move-result v1

    .line 1754
    sget-object v2, Laa;->h:Laa;

    .line 1755
    .line 1756
    invoke-virtual {v2, v0, v1}, Laa;->c(Ljava/lang/String;I)Lorg/lsposed/lspd/models/ModuleInfo;

    .line 1757
    .line 1758
    .line 1759
    move-result-object v0

    .line 1760
    if-nez v0, :cond_2b

    .line 1761
    .line 1762
    move-object v8, v15

    .line 1763
    goto :goto_2e

    .line 1764
    :cond_2b
    new-instance v8, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 1765
    .line 1766
    invoke-direct {v8, v0}, Lorg/lsposed/lspd/models/ModuleInfo;-><init>(Lorg/lsposed/lspd/models/ModuleInfo;)V

    .line 1767
    .line 1768
    .line 1769
    invoke-static {v8}, Lv8;->t(Lorg/lsposed/lspd/models/ModuleInfo;)V

    .line 1770
    .line 1771
    .line 1772
    :goto_2e
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1773
    .line 1774
    .line 1775
    invoke-static {v3, v8}, Lb5;->w(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 1776
    .line 1777
    .line 1778
    const/16 v16, 0x1

    .line 1779
    .line 1780
    return v16

    .line 1781
    :pswitch_12
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1782
    .line 1783
    .line 1784
    move-result v0

    .line 1785
    sget-object v1, Laa;->h:Laa;

    .line 1786
    .line 1787
    monitor-enter v1

    .line 1788
    :try_start_1d
    iget-boolean v2, v1, Laa;->e:Z

    .line 1789
    .line 1790
    if-nez v2, :cond_2c

    .line 1791
    .line 1792
    invoke-virtual {v1}, Laa;->f()V

    .line 1793
    .line 1794
    .line 1795
    goto :goto_2f

    .line 1796
    :catchall_10
    move-exception v0

    .line 1797
    goto :goto_30

    .line 1798
    :cond_2c
    :goto_2f
    iget-object v2, v1, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1799
    .line 1800
    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 1801
    .line 1802
    .line 1803
    move-result-object v2

    .line 1804
    invoke-interface {v2}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 1805
    .line 1806
    .line 1807
    move-result-object v2

    .line 1808
    new-instance v4, Ly6;

    .line 1809
    .line 1810
    const/4 v5, 0x4

    .line 1811
    invoke-direct {v4, v0, v5}, Ly6;-><init>(IB)V

    .line 1812
    .line 1813
    .line 1814
    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 1815
    .line 1816
    .line 1817
    move-result-object v0

    .line 1818
    new-instance v2, Lq1;

    .line 1819
    .line 1820
    const/16 v4, 0xb

    .line 1821
    .line 1822
    invoke-direct {v2, v4}, Lq1;-><init>(B)V

    .line 1823
    .line 1824
    .line 1825
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 1826
    .line 1827
    .line 1828
    move-result-object v0

    .line 1829
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 1830
    .line 1831
    .line 1832
    move-result-object v2

    .line 1833
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 1834
    .line 1835
    .line 1836
    move-result-object v0

    .line 1837
    check-cast v0, Ljava/util/List;

    .line 1838
    .line 1839
    new-instance v2, Lma;

    .line 1840
    .line 1841
    invoke-direct {v2, v0}, Lma;-><init>(Ljava/util/List;)V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_10

    .line 1842
    .line 1843
    .line 1844
    :try_start_1e
    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_11

    .line 1845
    new-instance v1, Le6;

    .line 1846
    .line 1847
    const/4 v4, 0x5

    .line 1848
    invoke-direct {v1, v4}, Le6;-><init>(B)V

    .line 1849
    .line 1850
    .line 1851
    invoke-interface {v0, v1}, Ljava/lang/Iterable;->forEach(Ljava/util/function/Consumer;)V

    .line 1852
    .line 1853
    .line 1854
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1855
    .line 1856
    .line 1857
    invoke-static {v3, v2}, Lb5;->w(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 1858
    .line 1859
    .line 1860
    const/16 v16, 0x1

    .line 1861
    .line 1862
    return v16

    .line 1863
    :catchall_11
    move-exception v0

    .line 1864
    goto :goto_31

    .line 1865
    :goto_30
    :try_start_1f
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 1866
    .line 1867
    const-wide v3, -0x44a0fffffc05L

    .line 1868
    .line 1869
    .line 1870
    .line 1871
    .line 1872
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1873
    .line 1874
    .line 1875
    move-result-object v3

    .line 1876
    const-wide v4, -0x44bdfffffc05L

    .line 1877
    .line 1878
    .line 1879
    .line 1880
    .line 1881
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1882
    .line 1883
    .line 1884
    move-result-object v2

    .line 1885
    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1886
    .line 1887
    .line 1888
    throw v0

    .line 1889
    :goto_31
    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_11

    .line 1890
    throw v0

    .line 1891
    :pswitch_13
    const/4 v15, 0x0

    .line 1892
    invoke-virtual {v2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 1893
    .line 1894
    .line 1895
    move-result-object v0

    .line 1896
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 1897
    .line 1898
    const-wide v2, -0x53bcfffffc05L

    .line 1899
    .line 1900
    .line 1901
    .line 1902
    .line 1903
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1904
    .line 1905
    .line 1906
    const-wide v2, -0x53cbfffffc05L

    .line 1907
    .line 1908
    .line 1909
    .line 1910
    .line 1911
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1912
    .line 1913
    .line 1914
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 1915
    .line 1916
    .line 1917
    sget-object v1, Lv8;->e:Ljava/lang/Object;

    .line 1918
    .line 1919
    monitor-enter v1

    .line 1920
    :try_start_20
    sget-object v2, Lv8;->f:Ljava/util/LinkedHashSet;

    .line 1921
    .line 1922
    invoke-virtual {v2}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 1923
    .line 1924
    .line 1925
    move-result-object v2

    .line 1926
    :cond_2d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 1927
    .line 1928
    .line 1929
    move-result v3

    .line 1930
    if-eqz v3, :cond_2e

    .line 1931
    .line 1932
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1933
    .line 1934
    .line 1935
    move-result-object v3

    .line 1936
    check-cast v3, Ls8;

    .line 1937
    .line 1938
    iget-object v4, v3, Ls8;->a:Landroid/os/IBinder;

    .line 1939
    .line 1940
    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1941
    .line 1942
    .line 1943
    move-result v4

    .line 1944
    if-eqz v4, :cond_2d

    .line 1945
    .line 1946
    move-object v8, v3

    .line 1947
    goto :goto_32

    .line 1948
    :catchall_12
    move-exception v0

    .line 1949
    goto :goto_33

    .line 1950
    :cond_2e
    move-object v8, v15

    .line 1951
    :goto_32
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_12

    .line 1952
    if-eqz v8, :cond_29

    .line 1953
    .line 1954
    invoke-virtual {v8}, Ls8;->binderDied()V

    .line 1955
    .line 1956
    .line 1957
    const/16 v16, 0x1

    .line 1958
    .line 1959
    return v16

    .line 1960
    :goto_33
    :try_start_21
    monitor-exit v1
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_12

    .line 1961
    throw v0

    .line 1962
    :pswitch_14
    const/4 v15, 0x0

    .line 1963
    invoke-virtual {v2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 1964
    .line 1965
    .line 1966
    move-result-object v0

    .line 1967
    new-instance v1, Ls8;

    .line 1968
    .line 1969
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 1970
    .line 1971
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 1972
    .line 1973
    .line 1974
    iput-object v0, v1, Ls8;->a:Landroid/os/IBinder;

    .line 1975
    .line 1976
    if-nez v0, :cond_2f

    .line 1977
    .line 1978
    move-object v8, v15

    .line 1979
    goto :goto_34

    .line 1980
    :cond_2f
    const-string v3, "org.lsposed.lspd.ILSPManagerDispatchService"

    .line 1981
    .line 1982
    invoke-interface {v0, v3}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 1983
    .line 1984
    .line 1985
    move-result-object v3

    .line 1986
    if-eqz v3, :cond_30

    .line 1987
    .line 1988
    instance-of v4, v3, La8;

    .line 1989
    .line 1990
    if-eqz v4, :cond_30

    .line 1991
    .line 1992
    move-object v8, v3

    .line 1993
    check-cast v8, La8;

    .line 1994
    .line 1995
    goto :goto_34

    .line 1996
    :cond_30
    new-instance v8, La8;

    .line 1997
    .line 1998
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 1999
    .line 2000
    .line 2001
    iput-object v0, v8, La8;->a:Landroid/os/IBinder;

    .line 2002
    .line 2003
    :goto_34
    iput-object v8, v1, Ls8;->b:La8;

    .line 2004
    .line 2005
    const/4 v6, 0x0

    .line 2006
    :try_start_22
    invoke-interface {v0, v1, v6}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_22} :catch_6

    .line 2007
    .line 2008
    .line 2009
    goto :goto_35

    .line 2010
    :catch_6
    move-exception v0

    .line 2011
    const-wide v3, -0x4f83fffffc05L

    .line 2012
    .line 2013
    .line 2014
    .line 2015
    .line 2016
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2017
    .line 2018
    .line 2019
    move-result-object v3

    .line 2020
    const-wide v4, -0x4f92fffffc05L

    .line 2021
    .line 2022
    .line 2023
    .line 2024
    .line 2025
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2026
    .line 2027
    .line 2028
    move-result-object v2

    .line 2029
    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2030
    .line 2031
    .line 2032
    :goto_35
    sget-object v2, Lv8;->e:Ljava/lang/Object;

    .line 2033
    .line 2034
    monitor-enter v2

    .line 2035
    :try_start_23
    sget-object v0, Lv8;->f:Ljava/util/LinkedHashSet;

    .line 2036
    .line 2037
    invoke-virtual {v0, v1}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    .line 2038
    .line 2039
    .line 2040
    monitor-exit v2

    .line 2041
    goto/16 :goto_2c

    .line 2042
    .line 2043
    :goto_36
    return v16

    .line 2044
    :catchall_13
    move-exception v0

    .line 2045
    monitor-exit v2
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_13

    .line 2046
    throw v0

    .line 2047
    :pswitch_15
    move/from16 v16, v4

    .line 2048
    .line 2049
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 2050
    .line 2051
    .line 2052
    move-result-object v0

    .line 2053
    invoke-virtual {v0}, Lk7;->f()I

    .line 2054
    .line 2055
    .line 2056
    move-result v0

    .line 2057
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2058
    .line 2059
    .line 2060
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2061
    .line 2062
    .line 2063
    return v16

    .line 2064
    :pswitch_16
    move/from16 v16, v4

    .line 2065
    .line 2066
    sget-boolean v0, Lqa;->a:Z

    .line 2067
    .line 2068
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2069
    .line 2070
    .line 2071
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2072
    .line 2073
    .line 2074
    return v16

    .line 2075
    :pswitch_17
    move/from16 v16, v4

    .line 2076
    .line 2077
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2078
    .line 2079
    .line 2080
    move-result v0

    .line 2081
    if-eqz v0, :cond_31

    .line 2082
    .line 2083
    move/from16 v9, v16

    .line 2084
    .line 2085
    goto :goto_37

    .line 2086
    :cond_31
    const/4 v9, 0x0

    .line 2087
    :goto_37
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 2088
    .line 2089
    .line 2090
    move-result-object v0

    .line 2091
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2092
    .line 2093
    .line 2094
    const-wide v1, -0x20f0fffffc05L

    .line 2095
    .line 2096
    .line 2097
    .line 2098
    .line 2099
    sget-object v4, Lab;->a:[Ljava/lang/String;

    .line 2100
    .line 2101
    invoke-static {v1, v2, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2102
    .line 2103
    .line 2104
    move-result-object v1

    .line 2105
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 2106
    .line 2107
    .line 2108
    move-result-object v2

    .line 2109
    invoke-virtual {v0, v2, v1}, Lk7;->J(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2110
    .line 2111
    .line 2112
    iput-boolean v9, v0, Lk7;->f:Z

    .line 2113
    .line 2114
    if-eqz v9, :cond_32

    .line 2115
    .line 2116
    invoke-static {}, Lb9;->o()V

    .line 2117
    .line 2118
    .line 2119
    goto :goto_38

    .line 2120
    :cond_32
    invoke-static {}, Lb9;->c()V

    .line 2121
    .line 2122
    .line 2123
    :goto_38
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2124
    .line 2125
    .line 2126
    const/4 v1, 0x1

    .line 2127
    return v1

    .line 2128
    :pswitch_18
    move v1, v4

    .line 2129
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 2130
    .line 2131
    .line 2132
    move-result-object v0

    .line 2133
    iget-boolean v0, v0, Lk7;->f:Z

    .line 2134
    .line 2135
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2136
    .line 2137
    .line 2138
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2139
    .line 2140
    .line 2141
    return v1

    .line 2142
    :pswitch_19
    move v1, v4

    .line 2143
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2144
    .line 2145
    const/16 v2, 0x1d

    .line 2146
    .line 2147
    if-lt v0, v2, :cond_33

    .line 2148
    .line 2149
    sget-byte v9, Lorg/lsposed/lspd/service/Dex2OatService;->e:B

    .line 2150
    .line 2151
    goto :goto_39

    .line 2152
    :cond_33
    const/4 v9, 0x0

    .line 2153
    :goto_39
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2154
    .line 2155
    .line 2156
    invoke-virtual {v3, v9}, Landroid/os/Parcel;->writeInt(I)V

    .line 2157
    .line 2158
    .line 2159
    return v1

    .line 2160
    :pswitch_1a
    move v1, v4

    .line 2161
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2162
    .line 2163
    .line 2164
    move-result v0

    .line 2165
    if-eqz v0, :cond_34

    .line 2166
    .line 2167
    move v0, v1

    .line 2168
    goto :goto_3a

    .line 2169
    :cond_34
    const/4 v0, 0x0

    .line 2170
    :goto_3a
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 2171
    .line 2172
    .line 2173
    move-result-object v2

    .line 2174
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2175
    .line 2176
    .line 2177
    const-wide v4, -0x1fbdfffffc05L

    .line 2178
    .line 2179
    .line 2180
    .line 2181
    .line 2182
    sget-object v6, Lab;->a:[Ljava/lang/String;

    .line 2183
    .line 2184
    invoke-static {v4, v5, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2185
    .line 2186
    .line 2187
    move-result-object v4

    .line 2188
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 2189
    .line 2190
    .line 2191
    move-result-object v5

    .line 2192
    invoke-virtual {v2, v5, v4}, Lk7;->J(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2193
    .line 2194
    .line 2195
    iget v4, v2, Lk7;->c:I

    .line 2196
    .line 2197
    if-eqz v0, :cond_35

    .line 2198
    .line 2199
    or-int/2addr v4, v1

    .line 2200
    iput v4, v2, Lk7;->c:I

    .line 2201
    .line 2202
    goto :goto_3b

    .line 2203
    :cond_35
    and-int/lit8 v4, v4, -0x2

    .line 2204
    .line 2205
    iput v4, v2, Lk7;->c:I

    .line 2206
    .line 2207
    :goto_3b
    and-int/lit8 v2, v4, 0x1

    .line 2208
    .line 2209
    if-eqz v2, :cond_36

    .line 2210
    .line 2211
    move v2, v1

    .line 2212
    goto :goto_3c

    .line 2213
    :cond_36
    const/4 v2, 0x0

    .line 2214
    :goto_3c
    if-ne v2, v0, :cond_37

    .line 2215
    .line 2216
    move v9, v1

    .line 2217
    goto :goto_3d

    .line 2218
    :cond_37
    const/4 v9, 0x0

    .line 2219
    :goto_3d
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2220
    .line 2221
    .line 2222
    invoke-virtual {v3, v9}, Landroid/os/Parcel;->writeInt(I)V

    .line 2223
    .line 2224
    .line 2225
    return v1

    .line 2226
    :pswitch_1b
    move v1, v4

    .line 2227
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 2228
    .line 2229
    .line 2230
    move-result-object v0

    .line 2231
    iget v0, v0, Lk7;->c:I

    .line 2232
    .line 2233
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2234
    .line 2235
    .line 2236
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2237
    .line 2238
    .line 2239
    return v1

    .line 2240
    :pswitch_1c
    move v1, v4

    .line 2241
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 2242
    .line 2243
    .line 2244
    move-result-object v2

    .line 2245
    invoke-virtual {v0, v2}, Lb8;->i(Ljava/lang/String;)Z

    .line 2246
    .line 2247
    .line 2248
    move-result v0

    .line 2249
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2250
    .line 2251
    .line 2252
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2253
    .line 2254
    .line 2255
    return v1

    .line 2256
    :pswitch_1d
    move v1, v4

    .line 2257
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 2258
    .line 2259
    .line 2260
    move-result-object v3

    .line 2261
    sget-object v4, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 2262
    .line 2263
    invoke-static {v2, v4}, Lb5;->p(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 2264
    .line 2265
    .line 2266
    move-result-object v2

    .line 2267
    check-cast v2, Landroid/os/ParcelFileDescriptor;

    .line 2268
    .line 2269
    invoke-virtual {v0, v3, v2}, Lb8;->b(Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)V

    .line 2270
    .line 2271
    .line 2272
    return v1

    .line 2273
    :pswitch_1e
    move v1, v4

    .line 2274
    sget-object v4, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 2275
    .line 2276
    invoke-static {v2, v4}, Lb5;->p(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 2277
    .line 2278
    .line 2279
    move-result-object v2

    .line 2280
    check-cast v2, Landroid/content/Intent;

    .line 2281
    .line 2282
    check-cast v0, Lv8;

    .line 2283
    .line 2284
    invoke-virtual {v0, v2, v1}, Lv8;->w(Landroid/content/Intent;Z)V

    .line 2285
    .line 2286
    .line 2287
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2288
    .line 2289
    .line 2290
    return v1

    .line 2291
    :pswitch_1f
    move v1, v4

    .line 2292
    sget-object v4, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 2293
    .line 2294
    invoke-static {v2, v4}, Lb5;->p(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 2295
    .line 2296
    .line 2297
    move-result-object v2

    .line 2298
    check-cast v2, Landroid/os/ParcelFileDescriptor;

    .line 2299
    .line 2300
    invoke-virtual {v0, v2}, Lb8;->d(Landroid/os/ParcelFileDescriptor;)V

    .line 2301
    .line 2302
    .line 2303
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2304
    .line 2305
    .line 2306
    return v1

    .line 2307
    :pswitch_20
    move v1, v4

    .line 2308
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2309
    .line 2310
    .line 2311
    move-result v2

    .line 2312
    if-eqz v2, :cond_38

    .line 2313
    .line 2314
    move v9, v1

    .line 2315
    goto :goto_3e

    .line 2316
    :cond_38
    const/4 v9, 0x0

    .line 2317
    :goto_3e
    invoke-virtual {v0, v9}, Lb8;->j(Z)V

    .line 2318
    .line 2319
    .line 2320
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2321
    .line 2322
    .line 2323
    return v1

    .line 2324
    :pswitch_21
    move v1, v4

    .line 2325
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 2326
    .line 2327
    const-wide v4, -0x5738fffffc05L

    .line 2328
    .line 2329
    .line 2330
    .line 2331
    .line 2332
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2333
    .line 2334
    .line 2335
    move-result-object v2

    .line 2336
    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 2337
    .line 2338
    .line 2339
    move-result-object v2

    .line 2340
    const-wide v4, -0x5750fffffc05L

    .line 2341
    .line 2342
    .line 2343
    .line 2344
    .line 2345
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2346
    .line 2347
    .line 2348
    move-result-object v0

    .line 2349
    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 2350
    .line 2351
    .line 2352
    move-result v0

    .line 2353
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2354
    .line 2355
    .line 2356
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2357
    .line 2358
    .line 2359
    return v1

    .line 2360
    :pswitch_22
    move v1, v4

    .line 2361
    sget-object v0, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 2362
    .line 2363
    invoke-static {v2, v0}, Lb5;->p(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 2364
    .line 2365
    .line 2366
    move-result-object v0

    .line 2367
    check-cast v0, Landroid/content/Intent;

    .line 2368
    .line 2369
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2370
    .line 2371
    .line 2372
    move-result v4

    .line 2373
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2374
    .line 2375
    .line 2376
    move-result v2

    .line 2377
    invoke-virtual {v0}, Landroid/content/Intent;->getType()Ljava/lang/String;

    .line 2378
    .line 2379
    .line 2380
    move-result-object v5

    .line 2381
    invoke-static {v0, v5, v4, v2}, Lf5;->u(Landroid/content/Intent;Ljava/lang/String;II)Lma;

    .line 2382
    .line 2383
    .line 2384
    move-result-object v0

    .line 2385
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2386
    .line 2387
    .line 2388
    invoke-static {v3, v0}, Lb5;->w(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 2389
    .line 2390
    .line 2391
    return v1

    .line 2392
    :pswitch_23
    move v1, v4

    .line 2393
    sget-object v4, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 2394
    .line 2395
    invoke-static {v2, v4}, Lb5;->p(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 2396
    .line 2397
    .line 2398
    move-result-object v4

    .line 2399
    check-cast v4, Landroid/content/Intent;

    .line 2400
    .line 2401
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2402
    .line 2403
    .line 2404
    move-result v2

    .line 2405
    invoke-virtual {v0, v4, v2}, Lb8;->m(Landroid/content/Intent;I)I

    .line 2406
    .line 2407
    .line 2408
    move-result v0

    .line 2409
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2410
    .line 2411
    .line 2412
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2413
    .line 2414
    .line 2415
    return v1

    .line 2416
    :pswitch_24
    move v1, v4

    .line 2417
    sget-object v0, Lua;->e:Lorg/lsposed/lspd/service/LSPSystemServerService;

    .line 2418
    .line 2419
    iget-boolean v0, v0, Lorg/lsposed/lspd/service/LSPSystemServerService;->a:Z

    .line 2420
    .line 2421
    if-lez v0, :cond_39

    .line 2422
    .line 2423
    move v9, v1

    .line 2424
    goto :goto_3f

    .line 2425
    :cond_39
    const/4 v9, 0x0

    .line 2426
    :goto_3f
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2427
    .line 2428
    .line 2429
    invoke-virtual {v3, v9}, Landroid/os/Parcel;->writeInt(I)V

    .line 2430
    .line 2431
    .line 2432
    return v1

    .line 2433
    :pswitch_25
    move v1, v4

    .line 2434
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 2435
    .line 2436
    .line 2437
    move-result-object v4

    .line 2438
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2439
    .line 2440
    .line 2441
    move-result v2

    .line 2442
    invoke-virtual {v0, v4, v2}, Lb8;->g(Ljava/lang/String;I)I

    .line 2443
    .line 2444
    .line 2445
    move-result v0

    .line 2446
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2447
    .line 2448
    .line 2449
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2450
    .line 2451
    .line 2452
    return v1

    .line 2453
    :pswitch_26
    new-instance v0, Ljava/util/LinkedList;

    .line 2454
    .line 2455
    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 2456
    .line 2457
    .line 2458
    invoke-static {}, Lm7;->e()Ljava/util/List;

    .line 2459
    .line 2460
    .line 2461
    move-result-object v1

    .line 2462
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 2463
    .line 2464
    .line 2465
    move-result-object v1

    .line 2466
    :goto_40
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 2467
    .line 2468
    .line 2469
    move-result v2

    .line 2470
    if-eqz v2, :cond_3a

    .line 2471
    .line 2472
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 2473
    .line 2474
    .line 2475
    move-result-object v2

    .line 2476
    check-cast v2, Landroid/content/pm/UserInfo;

    .line 2477
    .line 2478
    new-instance v4, Lbb;

    .line 2479
    .line 2480
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 2481
    .line 2482
    .line 2483
    const/4 v6, 0x0

    .line 2484
    iput v6, v4, Lbb;->a:I

    .line 2485
    .line 2486
    iget v5, v2, Landroid/content/pm/UserInfo;->id:I

    .line 2487
    .line 2488
    iput v5, v4, Lbb;->a:I

    .line 2489
    .line 2490
    iget-object v2, v2, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    .line 2491
    .line 2492
    iput-object v2, v4, Lbb;->b:Ljava/lang/String;

    .line 2493
    .line 2494
    invoke-virtual {v0, v4}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 2495
    .line 2496
    .line 2497
    goto :goto_40

    .line 2498
    :cond_3a
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2499
    .line 2500
    .line 2501
    invoke-static {v3, v0}, Lb5;->v(Landroid/os/Parcel;Ljava/util/AbstractList;)V

    .line 2502
    .line 2503
    .line 2504
    const/4 v1, 0x1

    .line 2505
    return v1

    .line 2506
    :pswitch_27
    move v1, v4

    .line 2507
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 2508
    .line 2509
    .line 2510
    move-result-object v4

    .line 2511
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2512
    .line 2513
    .line 2514
    move-result v2

    .line 2515
    invoke-virtual {v0, v4, v2}, Lb8;->n(Ljava/lang/String;I)Z

    .line 2516
    .line 2517
    .line 2518
    move-result v0

    .line 2519
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2520
    .line 2521
    .line 2522
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2523
    .line 2524
    .line 2525
    return v1

    .line 2526
    :pswitch_28
    move v1, v4

    .line 2527
    invoke-static {}, Lc5;->o()V

    .line 2528
    .line 2529
    .line 2530
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2531
    .line 2532
    .line 2533
    return v1

    .line 2534
    :pswitch_29
    move v1, v4

    .line 2535
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 2536
    .line 2537
    .line 2538
    move-result-object v0

    .line 2539
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2540
    .line 2541
    .line 2542
    move-result v2

    .line 2543
    invoke-static {}, Ln1;->b()Landroid/app/IActivityManager;

    .line 2544
    .line 2545
    .line 2546
    move-result-object v4

    .line 2547
    if-nez v4, :cond_3b

    .line 2548
    .line 2549
    goto :goto_41

    .line 2550
    :cond_3b
    invoke-interface {v4, v0, v2}, Landroid/app/IActivityManager;->forceStopPackage(Ljava/lang/String;I)V

    .line 2551
    .line 2552
    .line 2553
    :goto_41
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2554
    .line 2555
    .line 2556
    return v1

    .line 2557
    :pswitch_2a
    move v1, v4

    .line 2558
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 2559
    .line 2560
    .line 2561
    move-result-object v0

    .line 2562
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2563
    .line 2564
    .line 2565
    move-result v4

    .line 2566
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2567
    .line 2568
    .line 2569
    move-result v2

    .line 2570
    invoke-static {v4, v2, v0}, Lf5;->j(IILjava/lang/String;)Landroid/content/pm/PackageInfo;

    .line 2571
    .line 2572
    .line 2573
    move-result-object v0

    .line 2574
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2575
    .line 2576
    .line 2577
    invoke-static {v3, v0}, Lb5;->w(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 2578
    .line 2579
    .line 2580
    return v1

    .line 2581
    :pswitch_2b
    move v1, v4

    .line 2582
    move v6, v9

    .line 2583
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2584
    .line 2585
    .line 2586
    move-result v0

    .line 2587
    if-eqz v0, :cond_3c

    .line 2588
    .line 2589
    move v9, v1

    .line 2590
    goto :goto_42

    .line 2591
    :cond_3c
    move v9, v6

    .line 2592
    :goto_42
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 2593
    .line 2594
    .line 2595
    move-result-object v0

    .line 2596
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2597
    .line 2598
    .line 2599
    sget-object v0, Lua;->f:Lorg/lsposed/lspd/service/LogcatService;

    .line 2600
    .line 2601
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2602
    .line 2603
    .line 2604
    invoke-static {v9}, Lorg/lsposed/lspd/service/LogcatService;->c(Z)V

    .line 2605
    .line 2606
    .line 2607
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2608
    .line 2609
    .line 2610
    invoke-virtual {v3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2611
    .line 2612
    .line 2613
    return v1

    .line 2614
    :pswitch_2c
    move v1, v4

    .line 2615
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2616
    .line 2617
    .line 2618
    const/16 v0, 0x66

    .line 2619
    .line 2620
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2621
    .line 2622
    .line 2623
    return v1

    .line 2624
    :pswitch_2d
    move v1, v4

    .line 2625
    const-wide v4, -0x568dfffffc05L

    .line 2626
    .line 2627
    .line 2628
    .line 2629
    .line 2630
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 2631
    .line 2632
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2633
    .line 2634
    .line 2635
    move-result-object v0

    .line 2636
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2637
    .line 2638
    .line 2639
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2640
    .line 2641
    .line 2642
    return v1

    .line 2643
    :pswitch_2e
    move v1, v4

    .line 2644
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2645
    .line 2646
    .line 2647
    const/16 v0, 0x1f12

    .line 2648
    .line 2649
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2650
    .line 2651
    .line 2652
    return v1

    .line 2653
    :pswitch_2f
    move v1, v4

    .line 2654
    invoke-virtual {v0}, Lb8;->e()Landroid/os/ParcelFileDescriptor;

    .line 2655
    .line 2656
    .line 2657
    move-result-object v0

    .line 2658
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2659
    .line 2660
    .line 2661
    invoke-static {v3, v0}, Lb5;->w(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 2662
    .line 2663
    .line 2664
    return v1

    .line 2665
    :pswitch_30
    move v1, v4

    .line 2666
    invoke-virtual {v0}, Lb8;->f()Landroid/os/ParcelFileDescriptor;

    .line 2667
    .line 2668
    .line 2669
    move-result-object v0

    .line 2670
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2671
    .line 2672
    .line 2673
    invoke-static {v3, v0}, Lb5;->w(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 2674
    .line 2675
    .line 2676
    return v1

    .line 2677
    :pswitch_31
    move v1, v4

    .line 2678
    move v6, v9

    .line 2679
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2680
    .line 2681
    .line 2682
    move-result v0

    .line 2683
    if-eqz v0, :cond_3d

    .line 2684
    .line 2685
    move v9, v1

    .line 2686
    goto :goto_43

    .line 2687
    :cond_3d
    move v9, v6

    .line 2688
    :goto_43
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 2689
    .line 2690
    .line 2691
    move-result-object v0

    .line 2692
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2693
    .line 2694
    .line 2695
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 2696
    .line 2697
    sget-object v2, Lua;->f:Lorg/lsposed/lspd/service/LogcatService;

    .line 2698
    .line 2699
    if-eqz v9, :cond_3e

    .line 2700
    .line 2701
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2702
    .line 2703
    .line 2704
    const-wide v4, -0x5cd9fffffc05L

    .line 2705
    .line 2706
    .line 2707
    .line 2708
    .line 2709
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2710
    .line 2711
    .line 2712
    move-result-object v2

    .line 2713
    const-wide v4, -0x5ce7fffffc05L

    .line 2714
    .line 2715
    .line 2716
    .line 2717
    .line 2718
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2719
    .line 2720
    .line 2721
    move-result-object v4

    .line 2722
    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2723
    .line 2724
    .line 2725
    goto :goto_44

    .line 2726
    :cond_3e
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2727
    .line 2728
    .line 2729
    const-wide v4, -0x5cf9fffffc05L

    .line 2730
    .line 2731
    .line 2732
    .line 2733
    .line 2734
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2735
    .line 2736
    .line 2737
    move-result-object v2

    .line 2738
    const-wide v4, -0x5d07fffffc05L

    .line 2739
    .line 2740
    .line 2741
    .line 2742
    .line 2743
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2744
    .line 2745
    .line 2746
    move-result-object v4

    .line 2747
    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2748
    .line 2749
    .line 2750
    :goto_44
    const-wide v4, -0x1faafffffc05L

    .line 2751
    .line 2752
    .line 2753
    .line 2754
    .line 2755
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2756
    .line 2757
    .line 2758
    move-result-object v1

    .line 2759
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 2760
    .line 2761
    .line 2762
    move-result-object v2

    .line 2763
    invoke-virtual {v0, v2, v1}, Lk7;->J(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2764
    .line 2765
    .line 2766
    iput-boolean v9, v0, Lk7;->b:Z

    .line 2767
    .line 2768
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2769
    .line 2770
    .line 2771
    const/16 v16, 0x1

    .line 2772
    .line 2773
    return v16

    .line 2774
    :pswitch_32
    move/from16 v16, v4

    .line 2775
    .line 2776
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 2777
    .line 2778
    .line 2779
    move-result-object v0

    .line 2780
    iget-boolean v0, v0, Lk7;->b:Z

    .line 2781
    .line 2782
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2783
    .line 2784
    .line 2785
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2786
    .line 2787
    .line 2788
    return v16

    .line 2789
    :pswitch_33
    move/from16 v16, v4

    .line 2790
    .line 2791
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 2792
    .line 2793
    .line 2794
    move-result-object v0

    .line 2795
    invoke-virtual {v0}, Lk7;->l()I

    .line 2796
    .line 2797
    .line 2798
    move-result v0

    .line 2799
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2800
    .line 2801
    .line 2802
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2803
    .line 2804
    .line 2805
    return v16

    .line 2806
    :pswitch_34
    move/from16 v16, v4

    .line 2807
    .line 2808
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 2809
    .line 2810
    .line 2811
    move-result-object v0

    .line 2812
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 2813
    .line 2814
    .line 2815
    move-result-object v1

    .line 2816
    invoke-virtual {v1, v0}, Lk7;->w(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 2817
    .line 2818
    .line 2819
    move-result-object v0

    .line 2820
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2821
    .line 2822
    .line 2823
    invoke-static {v3, v0}, Lb5;->v(Landroid/os/Parcel;Ljava/util/AbstractList;)V

    .line 2824
    .line 2825
    .line 2826
    return v16

    .line 2827
    :pswitch_35
    move/from16 v16, v4

    .line 2828
    .line 2829
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 2830
    .line 2831
    .line 2832
    move-result-object v1

    .line 2833
    sget-object v4, Lr0;->c:Lq0;

    .line 2834
    .line 2835
    invoke-virtual {v2, v4}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 2836
    .line 2837
    .line 2838
    move-result-object v2

    .line 2839
    invoke-virtual {v0, v1, v2}, Lb8;->l(Ljava/lang/String;Ljava/util/ArrayList;)Z

    .line 2840
    .line 2841
    .line 2842
    move-result v0

    .line 2843
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2844
    .line 2845
    .line 2846
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2847
    .line 2848
    .line 2849
    return v16

    .line 2850
    :pswitch_36
    move/from16 v16, v4

    .line 2851
    .line 2852
    move v6, v9

    .line 2853
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 2854
    .line 2855
    .line 2856
    move-result-object v1

    .line 2857
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2858
    .line 2859
    .line 2860
    move-result v4

    .line 2861
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2862
    .line 2863
    .line 2864
    move-result v2

    .line 2865
    if-eqz v2, :cond_3f

    .line 2866
    .line 2867
    move/from16 v9, v16

    .line 2868
    .line 2869
    goto :goto_45

    .line 2870
    :cond_3f
    move v9, v6

    .line 2871
    :goto_45
    invoke-virtual {v0, v4, v1, v9}, Lb8;->k(ILjava/lang/String;Z)Z

    .line 2872
    .line 2873
    .line 2874
    move-result v0

    .line 2875
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2876
    .line 2877
    .line 2878
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2879
    .line 2880
    .line 2881
    return v16

    .line 2882
    :pswitch_37
    move/from16 v16, v4

    .line 2883
    .line 2884
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 2885
    .line 2886
    .line 2887
    move-result-object v0

    .line 2888
    invoke-virtual {v0}, Lk7;->k()Ljava/util/LinkedList;

    .line 2889
    .line 2890
    .line 2891
    move-result-object v0

    .line 2892
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2893
    .line 2894
    .line 2895
    invoke-static {v3, v0}, Lb5;->v(Landroid/os/Parcel;Ljava/util/AbstractList;)V

    .line 2896
    .line 2897
    .line 2898
    return v16

    .line 2899
    :pswitch_38
    move/from16 v16, v4

    .line 2900
    .line 2901
    move v6, v9

    .line 2902
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2903
    .line 2904
    .line 2905
    move-result v1

    .line 2906
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 2907
    .line 2908
    .line 2909
    move-result v2

    .line 2910
    if-eqz v2, :cond_40

    .line 2911
    .line 2912
    move/from16 v9, v16

    .line 2913
    .line 2914
    goto :goto_46

    .line 2915
    :cond_40
    move v9, v6

    .line 2916
    :goto_46
    invoke-virtual {v0, v1, v9}, Lb8;->c(IZ)Lma;

    .line 2917
    .line 2918
    .line 2919
    move-result-object v0

    .line 2920
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2921
    .line 2922
    .line 2923
    invoke-static {v3, v0}, Lb5;->w(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 2924
    .line 2925
    .line 2926
    return v16

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_0
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_0
        :pswitch_0
        :pswitch_32
        :pswitch_31
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_0
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1d
        :pswitch_1c
        :pswitch_0
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_0
        :pswitch_0
        :pswitch_18
        :pswitch_17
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
    .end packed-switch
.end method


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .locals 1

    .line 1
    iget-byte v0, p0, Lb8;->a:B

    .line 2
    .line 3
    return-object p0
.end method

.method public abstract b(Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)V
.end method

.method public c(IZ)Lma;
    .locals 0

    .line 1
    invoke-static {p1, p2}, Lf5;->h(IZ)Lma;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public abstract d(Landroid/os/ParcelFileDescriptor;)V
.end method

.method public abstract e()Landroid/os/ParcelFileDescriptor;
.end method

.method public abstract f()Landroid/os/ParcelFileDescriptor;
.end method

.method public abstract g(Ljava/lang/String;I)I
.end method

.method public abstract i(Ljava/lang/String;)Z
.end method

.method public abstract j(Z)V
.end method

.method public k(ILjava/lang/String;Z)Z
    .locals 1

    .line 1
    const/4 p0, 0x0

    .line 2
    const/4 v0, 0x1

    .line 3
    if-eqz p3, :cond_0

    .line 4
    .line 5
    invoke-static {v0}, Lk7;->t(Z)Lk7;

    .line 6
    .line 7
    .line 8
    move-result-object p3

    .line 9
    invoke-virtual {p3, p1, p2, p0}, Lk7;->j(ILjava/lang/String;Z)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0

    .line 14
    :cond_0
    invoke-static {v0}, Lk7;->t(Z)Lk7;

    .line 15
    .line 16
    .line 17
    move-result-object p3

    .line 18
    invoke-virtual {p3, p1, p2, p0}, Lk7;->g(ILjava/lang/String;Z)V

    .line 19
    .line 20
    .line 21
    return v0
.end method

.method public l(Ljava/lang/String;Ljava/util/ArrayList;)Z
    .locals 3

    .line 1
    const/4 p0, 0x1

    .line 2
    invoke-static {p0}, Lk7;->t(Z)Lk7;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    if-nez p2, :cond_0

    .line 11
    .line 12
    return v1

    .line 13
    :cond_0
    new-instance v2, Lr6;

    .line 14
    .line 15
    invoke-direct {v2, v0, p1, p2, v1}, Lr6;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;B)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, v2}, Lk7;->q(Ljava/lang/Runnable;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v1}, Lk7;->I(Z)V

    .line 22
    .line 23
    .line 24
    invoke-static {p1}, Lv8;->p(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    return p0
.end method

.method public abstract m(Landroid/content/Intent;I)I
.end method

.method public abstract n(Ljava/lang/String;I)Z
.end method

.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    iget-byte v4, v0, Lb8;->a:B

    .line 10
    .line 11
    packed-switch v4, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    const/4 v4, 0x1

    .line 15
    if-lt v1, v4, :cond_0

    .line 16
    .line 17
    const v5, 0xffffff

    .line 18
    .line 19
    .line 20
    if-gt v1, v5, :cond_0

    .line 21
    .line 22
    const-string v5, "io.github.libxposed.service.IXposedService"

    .line 23
    .line 24
    invoke-virtual {v2, v5}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    :cond_0
    const/4 v5, 0x2

    .line 28
    if-eq v1, v5, :cond_2a

    .line 29
    .line 30
    const/4 v6, 0x3

    .line 31
    if-eq v1, v6, :cond_29

    .line 32
    .line 33
    const/4 v7, 0x4

    .line 34
    if-eq v1, v7, :cond_28

    .line 35
    .line 36
    const/4 v8, 0x5

    .line 37
    if-eq v1, v8, :cond_27

    .line 38
    .line 39
    const/4 v8, 0x6

    .line 40
    if-eq v1, v8, :cond_25

    .line 41
    .line 42
    const/4 v8, 0x0

    .line 43
    const v9, 0x186a0

    .line 44
    .line 45
    .line 46
    const/4 v10, 0x0

    .line 47
    packed-switch v1, :pswitch_data_1

    .line 48
    .line 49
    .line 50
    packed-switch v1, :pswitch_data_2

    .line 51
    .line 52
    .line 53
    packed-switch v1, :pswitch_data_3

    .line 54
    .line 55
    .line 56
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 57
    .line 58
    .line 59
    move-result v4

    .line 60
    goto/16 :goto_18

    .line 61
    .line 62
    :pswitch_0
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    check-cast v0, Lz8;

    .line 67
    .line 68
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 69
    .line 70
    const-wide v5, -0x8955fffffc05L

    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v5

    .line 79
    invoke-static {v1, v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    invoke-virtual {v0}, Lz8;->o()I

    .line 83
    .line 84
    .line 85
    move-result v5

    .line 86
    invoke-static {v1}, Ld6;->f(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    :try_start_0
    iget-object v0, v0, Lz8;->c:Ljava/lang/String;

    .line 90
    .line 91
    const-wide v6, -0x8969fffffc05L

    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v2

    .line 100
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 101
    .line 102
    .line 103
    move-result v6

    .line 104
    invoke-static {v5, v6, v0, v2}, Ld6;->q(IILjava/lang/String;Ljava/lang/String;)Ljava/nio/file/Path;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    invoke-interface {v0, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    .line 113
    .line 114
    .line 115
    move-result-object v0

    .line 116
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 117
    .line 118
    .line 119
    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 120
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 121
    .line 122
    .line 123
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 124
    .line 125
    .line 126
    goto/16 :goto_18

    .line 127
    .line 128
    :catch_0
    move-exception v0

    .line 129
    new-instance v1, Landroid/os/RemoteException;

    .line 130
    .line 131
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    invoke-direct {v1, v0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    throw v1

    .line 139
    :pswitch_1
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v1

    .line 143
    check-cast v0, Lz8;

    .line 144
    .line 145
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 146
    .line 147
    const-wide v5, -0x893bfffffc05L

    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v5

    .line 156
    invoke-static {v1, v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    invoke-virtual {v0}, Lz8;->o()I

    .line 160
    .line 161
    .line 162
    move-result v5

    .line 163
    invoke-static {v1}, Ld6;->f(Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    :try_start_1
    iget-object v0, v0, Lz8;->c:Ljava/lang/String;

    .line 167
    .line 168
    const-wide v6, -0x894ffffffc05L

    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v2

    .line 177
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 178
    .line 179
    .line 180
    move-result v6

    .line 181
    invoke-static {v5, v6, v0, v2}, Ld6;->q(IILjava/lang/String;Ljava/lang/String;)Ljava/nio/file/Path;

    .line 182
    .line 183
    .line 184
    move-result-object v0

    .line 185
    invoke-interface {v0, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 186
    .line 187
    .line 188
    move-result-object v0

    .line 189
    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    .line 190
    .line 191
    .line 192
    move-result-object v0

    .line 193
    const/high16 v1, 0x38000000

    .line 194
    .line 195
    invoke-static {v0, v1}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    .line 196
    .line 197
    .line 198
    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 199
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 200
    .line 201
    .line 202
    if-eqz v0, :cond_1

    .line 203
    .line 204
    invoke-virtual {v3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 205
    .line 206
    .line 207
    invoke-interface {v0, v3, v4}, Landroid/os/Parcelable;->writeToParcel(Landroid/os/Parcel;I)V

    .line 208
    .line 209
    .line 210
    goto/16 :goto_18

    .line 211
    .line 212
    :cond_1
    invoke-virtual {v3, v8}, Landroid/os/Parcel;->writeInt(I)V

    .line 213
    .line 214
    .line 215
    goto/16 :goto_18

    .line 216
    .line 217
    :catch_1
    move-exception v0

    .line 218
    new-instance v1, Landroid/os/RemoteException;

    .line 219
    .line 220
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    invoke-direct {v1, v0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 225
    .line 226
    .line 227
    throw v1

    .line 228
    :pswitch_2
    check-cast v0, Lz8;

    .line 229
    .line 230
    invoke-virtual {v0}, Lz8;->o()I

    .line 231
    .line 232
    .line 233
    move-result v1

    .line 234
    :try_start_2
    iget-object v0, v0, Lz8;->c:Ljava/lang/String;

    .line 235
    .line 236
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 237
    .line 238
    const-wide v5, -0x8935fffffc05L

    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 244
    .line 245
    .line 246
    move-result-object v2

    .line 247
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 248
    .line 249
    .line 250
    move-result v5

    .line 251
    invoke-static {v1, v5, v0, v2}, Ld6;->q(IILjava/lang/String;Ljava/lang/String;)Ljava/nio/file/Path;

    .line 252
    .line 253
    .line 254
    move-result-object v0

    .line 255
    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    .line 256
    .line 257
    .line 258
    move-result-object v0

    .line 259
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    .line 260
    .line 261
    .line 262
    move-result-object v0

    .line 263
    if-nez v0, :cond_2

    .line 264
    .line 265
    new-array v0, v8, [Ljava/lang/String;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 266
    .line 267
    :cond_2
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 268
    .line 269
    .line 270
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 271
    .line 272
    .line 273
    goto/16 :goto_18

    .line 274
    .line 275
    :catch_2
    move-exception v0

    .line 276
    new-instance v1, Landroid/os/RemoteException;

    .line 277
    .line 278
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 279
    .line 280
    .line 281
    move-result-object v0

    .line 282
    invoke-direct {v1, v0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 283
    .line 284
    .line 285
    throw v1

    .line 286
    :pswitch_3
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 287
    .line 288
    .line 289
    move-result-object v1

    .line 290
    check-cast v0, Lz8;

    .line 291
    .line 292
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 293
    .line 294
    const-wide v5, -0x891afffffc05L

    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 300
    .line 301
    .line 302
    move-result-object v5

    .line 303
    invoke-static {v1, v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 304
    .line 305
    .line 306
    invoke-virtual {v0}, Lz8;->o()I

    .line 307
    .line 308
    .line 309
    move-result v5

    .line 310
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 311
    .line 312
    .line 313
    move-result-object v6

    .line 314
    iget-object v7, v0, Lz8;->c:Ljava/lang/String;

    .line 315
    .line 316
    iget-object v8, v6, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 317
    .line 318
    const-wide v11, -0x19a4fffffc05L

    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    invoke-static {v11, v12, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 324
    .line 325
    .line 326
    move-result-object v9

    .line 327
    const-wide v11, -0x19b3fffffc05L

    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    invoke-static {v11, v12, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 333
    .line 334
    .line 335
    move-result-object v11

    .line 336
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 337
    .line 338
    .line 339
    move-result-object v12

    .line 340
    filled-new-array {v7, v12, v1}, [Ljava/lang/String;

    .line 341
    .line 342
    .line 343
    move-result-object v12

    .line 344
    invoke-virtual {v8, v9, v11, v12}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 345
    .line 346
    .line 347
    iget-object v6, v6, Lk7;->w:Ljava/util/concurrent/ConcurrentHashMap;

    .line 348
    .line 349
    new-instance v8, Landroid/util/Pair;

    .line 350
    .line 351
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 352
    .line 353
    .line 354
    move-result-object v9

    .line 355
    invoke-direct {v8, v7, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 356
    .line 357
    .line 358
    invoke-virtual {v6, v8, v10}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 359
    .line 360
    .line 361
    move-result-object v6

    .line 362
    check-cast v6, Ljava/util/Map;

    .line 363
    .line 364
    if-eqz v6, :cond_3

    .line 365
    .line 366
    invoke-interface {v6, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    .line 368
    .line 369
    :cond_3
    new-instance v6, Landroid/os/Bundle;

    .line 370
    .line 371
    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 372
    .line 373
    .line 374
    const-wide v7, -0x892ffffffc05L

    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 380
    .line 381
    .line 382
    move-result-object v2

    .line 383
    invoke-virtual {v6, v2, v4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 384
    .line 385
    .line 386
    iget-object v0, v0, Lz8;->d:Lp8;

    .line 387
    .line 388
    invoke-virtual {v0, v5, v1, v6}, Lp8;->c(ILjava/lang/String;Landroid/os/Bundle;)V

    .line 389
    .line 390
    .line 391
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 392
    .line 393
    .line 394
    goto/16 :goto_18

    .line 395
    .line 396
    :pswitch_4
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 397
    .line 398
    .line 399
    move-result-object v1

    .line 400
    sget-object v5, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 401
    .line 402
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 403
    .line 404
    .line 405
    move-result v6

    .line 406
    if-eqz v6, :cond_4

    .line 407
    .line 408
    invoke-interface {v5, v2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 409
    .line 410
    .line 411
    move-result-object v2

    .line 412
    goto :goto_0

    .line 413
    :cond_4
    move-object v2, v10

    .line 414
    :goto_0
    check-cast v2, Landroid/os/Bundle;

    .line 415
    .line 416
    move-object v5, v0

    .line 417
    check-cast v5, Lz8;

    .line 418
    .line 419
    sget-object v6, Lab;->a:[Ljava/lang/String;

    .line 420
    .line 421
    const-wide v7, -0x886cfffffc05L

    .line 422
    .line 423
    .line 424
    .line 425
    .line 426
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 427
    .line 428
    .line 429
    move-result-object v0

    .line 430
    invoke-static {v1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 431
    .line 432
    .line 433
    const-wide v7, -0x8881fffffc05L

    .line 434
    .line 435
    .line 436
    .line 437
    .line 438
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 439
    .line 440
    .line 441
    move-result-object v0

    .line 442
    invoke-static {v2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 443
    .line 444
    .line 445
    invoke-virtual {v5}, Lz8;->o()I

    .line 446
    .line 447
    .line 448
    move-result v9

    .line 449
    new-instance v12, Landroid/util/ArrayMap;

    .line 450
    .line 451
    invoke-direct {v12}, Landroid/util/ArrayMap;-><init>()V

    .line 452
    .line 453
    .line 454
    const-wide v7, -0x8895fffffc05L

    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 460
    .line 461
    .line 462
    move-result-object v0

    .line 463
    invoke-virtual {v2, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    .line 464
    .line 465
    .line 466
    move-result v11

    .line 467
    const-wide v7, -0x889bfffffc05L

    .line 468
    .line 469
    .line 470
    .line 471
    .line 472
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 473
    .line 474
    .line 475
    move-result-object v0

    .line 476
    invoke-virtual {v2, v0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 477
    .line 478
    .line 479
    move-result v0

    .line 480
    if-eqz v0, :cond_5

    .line 481
    .line 482
    const-wide v7, -0x88a2fffffc05L

    .line 483
    .line 484
    .line 485
    .line 486
    .line 487
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 488
    .line 489
    .line 490
    move-result-object v0

    .line 491
    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    .line 492
    .line 493
    .line 494
    move-result-object v0

    .line 495
    check-cast v0, Ljava/util/Set;

    .line 496
    .line 497
    if-eqz v0, :cond_5

    .line 498
    .line 499
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 500
    .line 501
    .line 502
    move-result-object v0

    .line 503
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 504
    .line 505
    .line 506
    move-result v7

    .line 507
    if-eqz v7, :cond_5

    .line 508
    .line 509
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 510
    .line 511
    .line 512
    move-result-object v7

    .line 513
    check-cast v7, Ljava/lang/String;

    .line 514
    .line 515
    invoke-virtual {v12, v7, v10}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 516
    .line 517
    .line 518
    goto :goto_1

    .line 519
    :cond_5
    const-wide v7, -0x88a9fffffc05L

    .line 520
    .line 521
    .line 522
    .line 523
    .line 524
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 525
    .line 526
    .line 527
    move-result-object v0

    .line 528
    invoke-virtual {v2, v0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 529
    .line 530
    .line 531
    move-result v0

    .line 532
    if-eqz v0, :cond_7

    .line 533
    .line 534
    const-wide v7, -0x88adfffffc05L

    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    :try_start_3
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 540
    .line 541
    .line 542
    move-result-object v0

    .line 543
    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    .line 544
    .line 545
    .line 546
    move-result-object v0

    .line 547
    check-cast v0, Ljava/util/Map;

    .line 548
    .line 549
    if-eqz v0, :cond_6

    .line 550
    .line 551
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 552
    .line 553
    .line 554
    move-result-object v0

    .line 555
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 556
    .line 557
    .line 558
    move-result-object v0

    .line 559
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 560
    .line 561
    .line 562
    move-result v7

    .line 563
    if-eqz v7, :cond_7

    .line 564
    .line 565
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 566
    .line 567
    .line 568
    move-result-object v7

    .line 569
    check-cast v7, Ljava/util/Map$Entry;

    .line 570
    .line 571
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 572
    .line 573
    .line 574
    move-result-object v8

    .line 575
    check-cast v8, Ljava/lang/String;

    .line 576
    .line 577
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 578
    .line 579
    .line 580
    move-result-object v7

    .line 581
    invoke-virtual {v12, v8, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 582
    .line 583
    .line 584
    goto :goto_2

    .line 585
    :catchall_0
    move-exception v0

    .line 586
    goto :goto_3

    .line 587
    :cond_6
    const-wide v7, -0x88b1fffffc05L

    .line 588
    .line 589
    .line 590
    .line 591
    .line 592
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 593
    .line 594
    .line 595
    move-result-object v0

    .line 596
    const-wide v7, -0x88c6fffffc05L

    .line 597
    .line 598
    .line 599
    .line 600
    .line 601
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 602
    .line 603
    .line 604
    move-result-object v7

    .line 605
    invoke-static {v0, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 606
    .line 607
    .line 608
    goto :goto_4

    .line 609
    :goto_3
    const-wide v7, -0x88ebfffffc05L

    .line 610
    .line 611
    .line 612
    .line 613
    .line 614
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 615
    .line 616
    .line 617
    move-result-object v7

    .line 618
    const-wide v13, -0x8900fffffc05L

    .line 619
    .line 620
    .line 621
    .line 622
    .line 623
    invoke-static {v13, v14, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 624
    .line 625
    .line 626
    move-result-object v6

    .line 627
    invoke-static {v7, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 628
    .line 629
    .line 630
    :cond_7
    :goto_4
    :try_start_4
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 631
    .line 632
    .line 633
    move-result-object v7

    .line 634
    iget-object v8, v5, Lz8;->c:Ljava/lang/String;

    .line 635
    .line 636
    move-object v10, v1

    .line 637
    invoke-virtual/range {v7 .. v12}, Lk7;->M(Ljava/lang/String;ILjava/lang/String;ZLandroid/util/ArrayMap;)V

    .line 638
    .line 639
    .line 640
    iget-object v0, v5, Lz8;->d:Lp8;

    .line 641
    .line 642
    invoke-virtual {v0, v9, v10, v2}, Lp8;->c(ILjava/lang/String;Landroid/os/Bundle;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 643
    .line 644
    .line 645
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 646
    .line 647
    .line 648
    goto/16 :goto_18

    .line 649
    .line 650
    :catchall_1
    move-exception v0

    .line 651
    new-instance v1, Landroid/os/RemoteException;

    .line 652
    .line 653
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 654
    .line 655
    .line 656
    move-result-object v0

    .line 657
    invoke-direct {v1, v0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 658
    .line 659
    .line 660
    throw v1

    .line 661
    :pswitch_5
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 662
    .line 663
    .line 664
    move-result-object v1

    .line 665
    check-cast v0, Lz8;

    .line 666
    .line 667
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 668
    .line 669
    const-wide v5, -0x8853fffffc05L

    .line 670
    .line 671
    .line 672
    .line 673
    .line 674
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 675
    .line 676
    .line 677
    move-result-object v5

    .line 678
    invoke-static {v1, v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 679
    .line 680
    .line 681
    invoke-virtual {v0}, Lz8;->o()I

    .line 682
    .line 683
    .line 684
    move-result v5

    .line 685
    new-instance v6, Landroid/os/Bundle;

    .line 686
    .line 687
    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 688
    .line 689
    .line 690
    const-wide v7, -0x8868fffffc05L

    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 696
    .line 697
    .line 698
    move-result-object v2

    .line 699
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 700
    .line 701
    .line 702
    move-result-object v7

    .line 703
    iget-object v0, v0, Lz8;->c:Ljava/lang/String;

    .line 704
    .line 705
    invoke-virtual {v7, v5, v0, v1}, Lk7;->v(ILjava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    .line 706
    .line 707
    .line 708
    move-result-object v0

    .line 709
    invoke-virtual {v6, v2, v0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 710
    .line 711
    .line 712
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 713
    .line 714
    .line 715
    invoke-virtual {v3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 716
    .line 717
    .line 718
    invoke-virtual {v6, v3, v4}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 719
    .line 720
    .line 721
    goto/16 :goto_18

    .line 722
    .line 723
    :pswitch_6
    invoke-virtual {v2}, Landroid/os/Parcel;->readLong()J

    .line 724
    .line 725
    .line 726
    move-result-wide v5

    .line 727
    sget-object v1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 728
    .line 729
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 730
    .line 731
    .line 732
    move-result v8

    .line 733
    if-eqz v8, :cond_8

    .line 734
    .line 735
    invoke-interface {v1, v2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 736
    .line 737
    .line 738
    move-result-object v1

    .line 739
    goto :goto_5

    .line 740
    :cond_8
    move-object v1, v10

    .line 741
    :goto_5
    check-cast v1, Landroid/os/Bundle;

    .line 742
    .line 743
    invoke-virtual {v2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 744
    .line 745
    .line 746
    move-result-object v2

    .line 747
    if-nez v2, :cond_9

    .line 748
    .line 749
    move-object v8, v10

    .line 750
    goto :goto_6

    .line 751
    :cond_9
    const-string v8, "io.github.libxposed.service.IHotReloadCallback"

    .line 752
    .line 753
    invoke-interface {v2, v8}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 754
    .line 755
    .line 756
    move-result-object v8

    .line 757
    if-eqz v8, :cond_a

    .line 758
    .line 759
    instance-of v11, v8, Ly7;

    .line 760
    .line 761
    if-eqz v11, :cond_a

    .line 762
    .line 763
    check-cast v8, Ly7;

    .line 764
    .line 765
    goto :goto_6

    .line 766
    :cond_a
    new-instance v8, Lx7;

    .line 767
    .line 768
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 769
    .line 770
    .line 771
    iput-object v2, v8, Lx7;->a:Landroid/os/IBinder;

    .line 772
    .line 773
    :goto_6
    check-cast v0, Lz8;

    .line 774
    .line 775
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 776
    .line 777
    const-wide v11, -0x896ffffffc05L

    .line 778
    .line 779
    .line 780
    .line 781
    .line 782
    invoke-static {v11, v12, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 783
    .line 784
    .line 785
    move-result-object v11

    .line 786
    invoke-static {v8, v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 787
    .line 788
    .line 789
    invoke-virtual {v0}, Lz8;->o()I

    .line 790
    .line 791
    .line 792
    move-result v11

    .line 793
    sget-object v12, Lua;->c:Lk8;

    .line 794
    .line 795
    iget-object v0, v0, Lz8;->c:Ljava/lang/String;

    .line 796
    .line 797
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 798
    .line 799
    .line 800
    const-wide v12, -0x8a18fffffc05L

    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    invoke-static {v12, v13, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 806
    .line 807
    .line 808
    move-result-object v12

    .line 809
    invoke-static {v0, v12}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 810
    .line 811
    .line 812
    const-wide v12, -0x8a33fffffc05L

    .line 813
    .line 814
    .line 815
    .line 816
    .line 817
    invoke-static {v12, v13, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 818
    .line 819
    .line 820
    sget-object v12, Lk8;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 821
    .line 822
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 823
    .line 824
    .line 825
    move-result-object v5

    .line 826
    invoke-virtual {v12, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 827
    .line 828
    .line 829
    move-result-object v5

    .line 830
    check-cast v5, Lj8;

    .line 831
    .line 832
    if-eqz v5, :cond_10

    .line 833
    .line 834
    iget-object v6, v5, Lj8;->b:Ljava/lang/String;

    .line 835
    .line 836
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 837
    .line 838
    .line 839
    move-result v6

    .line 840
    if-eqz v6, :cond_10

    .line 841
    .line 842
    iget-object v6, v5, Lj8;->a:Li8;

    .line 843
    .line 844
    iget v12, v6, Li8;->a:I

    .line 845
    .line 846
    div-int/2addr v12, v9

    .line 847
    if-ne v12, v11, :cond_f

    .line 848
    .line 849
    iget-object v9, v6, Li8;->g:Lz7;

    .line 850
    .line 851
    monitor-enter v5

    .line 852
    :try_start_5
    iget-boolean v12, v5, Lj8;->h:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 853
    .line 854
    monitor-exit v5

    .line 855
    if-nez v12, :cond_e

    .line 856
    .line 857
    iget-object v6, v6, Li8;->d:Landroid/os/IBinder;

    .line 858
    .line 859
    invoke-interface {v6}, Landroid/os/IBinder;->isBinderAlive()Z

    .line 860
    .line 861
    .line 862
    move-result v6

    .line 863
    if-eqz v6, :cond_e

    .line 864
    .line 865
    if-nez v9, :cond_b

    .line 866
    .line 867
    goto :goto_7

    .line 868
    :cond_b
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 869
    .line 870
    .line 871
    move-result-object v6

    .line 872
    iget-object v6, v6, Lk7;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 873
    .line 874
    invoke-virtual {v6, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 875
    .line 876
    .line 877
    move-result-object v6

    .line 878
    check-cast v6, Lt9;

    .line 879
    .line 880
    if-eqz v6, :cond_d

    .line 881
    .line 882
    iget-object v7, v6, Lt9;->e:Lna;

    .line 883
    .line 884
    if-eqz v7, :cond_d

    .line 885
    .line 886
    iget v7, v7, Lna;->d:I

    .line 887
    .line 888
    invoke-static {v7}, Lorg/lsposed/lspd/models/ModuleInfo;->b(I)Z

    .line 889
    .line 890
    .line 891
    move-result v7

    .line 892
    if-nez v7, :cond_d

    .line 893
    .line 894
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 895
    .line 896
    .line 897
    move-result-object v7

    .line 898
    invoke-virtual {v7, v0, v11}, Lk7;->z(Ljava/lang/String;I)Z

    .line 899
    .line 900
    .line 901
    move-result v0

    .line 902
    if-eqz v0, :cond_c

    .line 903
    .line 904
    invoke-static {v5, v6, v1, v8}, Lk8;->b(Lj8;Lt9;Landroid/os/Bundle;Ly7;)V

    .line 905
    .line 906
    .line 907
    goto :goto_8

    .line 908
    :cond_c
    new-instance v0, Ljava/lang/SecurityException;

    .line 909
    .line 910
    const-wide v3, -0x8abafffffc05L

    .line 911
    .line 912
    .line 913
    .line 914
    .line 915
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 916
    .line 917
    .line 918
    move-result-object v1

    .line 919
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 920
    .line 921
    .line 922
    throw v0

    .line 923
    :cond_d
    new-instance v0, Ljava/lang/SecurityException;

    .line 924
    .line 925
    const-wide v3, -0x8a93fffffc05L

    .line 926
    .line 927
    .line 928
    .line 929
    .line 930
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 931
    .line 932
    .line 933
    move-result-object v1

    .line 934
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 935
    .line 936
    .line 937
    throw v0

    .line 938
    :cond_e
    :goto_7
    invoke-static {v5}, Lk8;->f(Lj8;)V

    .line 939
    .line 940
    .line 941
    :try_start_6
    invoke-interface {v8, v10, v7}, Ly7;->a(Ljava/lang/String;I)V
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_6} :catch_3

    .line 942
    .line 943
    .line 944
    :catch_3
    :goto_8
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 945
    .line 946
    .line 947
    goto/16 :goto_18

    .line 948
    .line 949
    :catchall_2
    move-exception v0

    .line 950
    :try_start_7
    monitor-exit v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 951
    throw v0

    .line 952
    :cond_f
    new-instance v0, Ljava/lang/SecurityException;

    .line 953
    .line 954
    const-wide v3, -0x8a65fffffc05L

    .line 955
    .line 956
    .line 957
    .line 958
    .line 959
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 960
    .line 961
    .line 962
    move-result-object v1

    .line 963
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 964
    .line 965
    .line 966
    throw v0

    .line 967
    :cond_10
    new-instance v0, Ljava/lang/SecurityException;

    .line 968
    .line 969
    const-wide v3, -0x8a4bfffffc05L

    .line 970
    .line 971
    .line 972
    .line 973
    .line 974
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 975
    .line 976
    .line 977
    move-result-object v1

    .line 978
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 979
    .line 980
    .line 981
    throw v0

    .line 982
    :pswitch_7
    check-cast v0, Lz8;

    .line 983
    .line 984
    invoke-virtual {v0}, Lz8;->o()I

    .line 985
    .line 986
    .line 987
    move-result v1

    .line 988
    sget-object v2, Lua;->c:Lk8;

    .line 989
    .line 990
    iget-object v0, v0, Lz8;->c:Ljava/lang/String;

    .line 991
    .line 992
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 993
    .line 994
    .line 995
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 996
    .line 997
    .line 998
    move-result-object v2

    .line 999
    iget-object v2, v2, Lk7;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1000
    .line 1001
    invoke-virtual {v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1002
    .line 1003
    .line 1004
    move-result-object v2

    .line 1005
    check-cast v2, Lt9;

    .line 1006
    .line 1007
    new-instance v7, Ljava/util/ArrayList;

    .line 1008
    .line 1009
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 1010
    .line 1011
    .line 1012
    sget-object v10, Lk8;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1013
    .line 1014
    invoke-virtual {v10}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 1015
    .line 1016
    .line 1017
    move-result-object v10

    .line 1018
    invoke-interface {v10}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 1019
    .line 1020
    .line 1021
    move-result-object v10

    .line 1022
    :cond_11
    :goto_9
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    .line 1023
    .line 1024
    .line 1025
    move-result v11

    .line 1026
    if-eqz v11, :cond_17

    .line 1027
    .line 1028
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1029
    .line 1030
    .line 1031
    move-result-object v11

    .line 1032
    check-cast v11, Li8;

    .line 1033
    .line 1034
    iget v12, v11, Li8;->a:I

    .line 1035
    .line 1036
    div-int/2addr v12, v9

    .line 1037
    if-eq v12, v1, :cond_12

    .line 1038
    .line 1039
    goto :goto_9

    .line 1040
    :cond_12
    iget-object v12, v11, Li8;->d:Landroid/os/IBinder;

    .line 1041
    .line 1042
    invoke-interface {v12}, Landroid/os/IBinder;->isBinderAlive()Z

    .line 1043
    .line 1044
    .line 1045
    move-result v12

    .line 1046
    if-eqz v12, :cond_11

    .line 1047
    .line 1048
    iget-object v12, v11, Li8;->g:Lz7;

    .line 1049
    .line 1050
    if-eqz v12, :cond_11

    .line 1051
    .line 1052
    iget-object v11, v11, Li8;->f:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1053
    .line 1054
    invoke-virtual {v11, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1055
    .line 1056
    .line 1057
    move-result-object v11

    .line 1058
    check-cast v11, Lj8;

    .line 1059
    .line 1060
    if-eqz v11, :cond_11

    .line 1061
    .line 1062
    monitor-enter v11

    .line 1063
    :try_start_8
    iput-boolean v4, v11, Lj8;->i:Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 1064
    .line 1065
    monitor-exit v11

    .line 1066
    sget-object v12, Lk8;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1067
    .line 1068
    iget-wide v13, v11, Lj8;->c:J

    .line 1069
    .line 1070
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1071
    .line 1072
    .line 1073
    move-result-object v13

    .line 1074
    invoke-virtual {v12, v13, v11}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1075
    .line 1076
    .line 1077
    new-instance v12, Lw7;

    .line 1078
    .line 1079
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 1080
    .line 1081
    .line 1082
    const-wide/16 v13, 0x0

    .line 1083
    .line 1084
    iput-wide v13, v12, Lw7;->a:J

    .line 1085
    .line 1086
    iput v8, v12, Lw7;->b:I

    .line 1087
    .line 1088
    iput v8, v12, Lw7;->c:I

    .line 1089
    .line 1090
    iput v8, v12, Lw7;->e:I

    .line 1091
    .line 1092
    iput-wide v13, v12, Lw7;->f:J

    .line 1093
    .line 1094
    iget-wide v13, v11, Lj8;->c:J

    .line 1095
    .line 1096
    iput-wide v13, v12, Lw7;->a:J

    .line 1097
    .line 1098
    iget-object v13, v11, Lj8;->a:Li8;

    .line 1099
    .line 1100
    iget v14, v13, Li8;->a:I

    .line 1101
    .line 1102
    iput v14, v12, Lw7;->b:I

    .line 1103
    .line 1104
    iget v14, v13, Li8;->b:I

    .line 1105
    .line 1106
    iput v14, v12, Lw7;->c:I

    .line 1107
    .line 1108
    iget-object v13, v13, Li8;->c:Ljava/lang/String;

    .line 1109
    .line 1110
    iput-object v13, v12, Lw7;->d:Ljava/lang/String;

    .line 1111
    .line 1112
    monitor-enter v11

    .line 1113
    :try_start_9
    iget-object v13, v11, Lj8;->f:Ly7;

    .line 1114
    .line 1115
    if-eqz v13, :cond_13

    .line 1116
    .line 1117
    move v13, v5

    .line 1118
    goto :goto_b

    .line 1119
    :cond_13
    iget-boolean v13, v11, Lj8;->j:Z

    .line 1120
    .line 1121
    if-eqz v13, :cond_14

    .line 1122
    .line 1123
    move v13, v6

    .line 1124
    goto :goto_b

    .line 1125
    :cond_14
    if-eqz v2, :cond_16

    .line 1126
    .line 1127
    iget-object v13, v11, Lj8;->d:Lt9;

    .line 1128
    .line 1129
    iget-object v13, v13, Lt9;->d:Ljava/lang/String;

    .line 1130
    .line 1131
    iget-object v14, v2, Lt9;->d:Ljava/lang/String;

    .line 1132
    .line 1133
    invoke-static {v13, v14}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1134
    .line 1135
    .line 1136
    move-result v13

    .line 1137
    if-nez v13, :cond_15

    .line 1138
    .line 1139
    goto :goto_a

    .line 1140
    :cond_15
    move v13, v8

    .line 1141
    goto :goto_b

    .line 1142
    :cond_16
    :goto_a
    move v13, v4

    .line 1143
    :goto_b
    iput v13, v12, Lw7;->e:I

    .line 1144
    .line 1145
    iget-object v13, v11, Lj8;->d:Lt9;

    .line 1146
    .line 1147
    iget-wide v13, v13, Lt9;->c:J

    .line 1148
    .line 1149
    iput-wide v13, v12, Lw7;->f:J

    .line 1150
    .line 1151
    monitor-exit v11
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 1152
    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1153
    .line 1154
    .line 1155
    goto/16 :goto_9

    .line 1156
    .line 1157
    :catchall_3
    move-exception v0

    .line 1158
    :try_start_a
    monitor-exit v11
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 1159
    throw v0

    .line 1160
    :catchall_4
    move-exception v0

    .line 1161
    :try_start_b
    monitor-exit v11
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 1162
    throw v0

    .line 1163
    :cond_17
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1164
    .line 1165
    .line 1166
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 1167
    .line 1168
    .line 1169
    move-result v0

    .line 1170
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1171
    .line 1172
    .line 1173
    move v1, v8

    .line 1174
    :goto_c
    if-ge v1, v0, :cond_2b

    .line 1175
    .line 1176
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1177
    .line 1178
    .line 1179
    move-result-object v2

    .line 1180
    check-cast v2, Landroid/os/Parcelable;

    .line 1181
    .line 1182
    if-eqz v2, :cond_18

    .line 1183
    .line 1184
    invoke-virtual {v3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1185
    .line 1186
    .line 1187
    invoke-interface {v2, v3, v4}, Landroid/os/Parcelable;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1188
    .line 1189
    .line 1190
    goto :goto_d

    .line 1191
    :cond_18
    invoke-virtual {v3, v8}, Landroid/os/Parcel;->writeInt(I)V

    .line 1192
    .line 1193
    .line 1194
    :goto_d
    add-int/lit8 v1, v1, 0x1

    .line 1195
    .line 1196
    goto :goto_c

    .line 1197
    :pswitch_8
    invoke-virtual {v2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    .line 1198
    .line 1199
    .line 1200
    move-result-object v11

    .line 1201
    check-cast v0, Lz8;

    .line 1202
    .line 1203
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 1204
    .line 1205
    const-wide v5, -0x882bfffffc05L

    .line 1206
    .line 1207
    .line 1208
    .line 1209
    .line 1210
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1211
    .line 1212
    .line 1213
    move-result-object v2

    .line 1214
    invoke-static {v11, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1215
    .line 1216
    .line 1217
    invoke-virtual {v0}, Lz8;->o()I

    .line 1218
    .line 1219
    .line 1220
    move-result v13

    .line 1221
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 1222
    .line 1223
    .line 1224
    move-result-object v10

    .line 1225
    iget-object v12, v0, Lz8;->c:Ljava/lang/String;

    .line 1226
    .line 1227
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1228
    .line 1229
    .line 1230
    const-wide v5, -0x1cb9fffffc05L

    .line 1231
    .line 1232
    .line 1233
    .line 1234
    .line 1235
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1236
    .line 1237
    .line 1238
    move-result-object v0

    .line 1239
    invoke-interface {v11, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 1240
    .line 1241
    .line 1242
    move-result v0

    .line 1243
    if-eqz v0, :cond_1a

    .line 1244
    .line 1245
    if-nez v13, :cond_19

    .line 1246
    .line 1247
    goto :goto_e

    .line 1248
    :cond_19
    new-instance v0, Landroid/os/RemoteException;

    .line 1249
    .line 1250
    const-wide v2, -0x8843fffffc05L

    .line 1251
    .line 1252
    .line 1253
    .line 1254
    .line 1255
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1256
    .line 1257
    .line 1258
    move-result-object v1

    .line 1259
    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 1260
    .line 1261
    .line 1262
    throw v0

    .line 1263
    :cond_1a
    :goto_e
    new-instance v9, Ls6;

    .line 1264
    .line 1265
    const/4 v14, 0x1

    .line 1266
    invoke-direct/range {v9 .. v14}, Ls6;-><init>(Lk7;Ljava/util/ArrayList;Ljava/lang/String;IB)V

    .line 1267
    .line 1268
    .line 1269
    invoke-virtual {v10, v9}, Lk7;->q(Ljava/lang/Runnable;)V

    .line 1270
    .line 1271
    .line 1272
    invoke-virtual {v10, v8}, Lk7;->I(Z)V

    .line 1273
    .line 1274
    .line 1275
    invoke-static {v12}, Lv8;->p(Ljava/lang/String;)V

    .line 1276
    .line 1277
    .line 1278
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1279
    .line 1280
    .line 1281
    goto/16 :goto_18

    .line 1282
    .line 1283
    :pswitch_9
    invoke-virtual {v2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    .line 1284
    .line 1285
    .line 1286
    move-result-object v1

    .line 1287
    invoke-virtual {v2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 1288
    .line 1289
    .line 1290
    move-result-object v2

    .line 1291
    invoke-static {v2}, Lf8;->b(Landroid/os/IBinder;)Lg8;

    .line 1292
    .line 1293
    .line 1294
    move-result-object v2

    .line 1295
    check-cast v0, Lz8;

    .line 1296
    .line 1297
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 1298
    .line 1299
    const-wide v5, -0x87ebfffffc05L

    .line 1300
    .line 1301
    .line 1302
    .line 1303
    .line 1304
    invoke-static {v5, v6, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1305
    .line 1306
    .line 1307
    move-result-object v5

    .line 1308
    invoke-static {v1, v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1309
    .line 1310
    .line 1311
    const-wide v5, -0x8803fffffc05L

    .line 1312
    .line 1313
    .line 1314
    .line 1315
    .line 1316
    invoke-static {v5, v6, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1317
    .line 1318
    .line 1319
    move-result-object v5

    .line 1320
    invoke-static {v2, v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1321
    .line 1322
    .line 1323
    invoke-virtual {v0}, Lz8;->o()I

    .line 1324
    .line 1325
    .line 1326
    move-result v5

    .line 1327
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 1328
    .line 1329
    .line 1330
    move-result-object v6

    .line 1331
    iget-object v7, v0, Lz8;->c:Ljava/lang/String;

    .line 1332
    .line 1333
    iget-object v11, v6, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 1334
    .line 1335
    const-wide v12, -0x1fd2fffffc05L

    .line 1336
    .line 1337
    .line 1338
    .line 1339
    .line 1340
    invoke-static {v12, v13, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1341
    .line 1342
    .line 1343
    move-result-object v12

    .line 1344
    const-wide v13, -0x1fe0fffffc05L

    .line 1345
    .line 1346
    .line 1347
    .line 1348
    .line 1349
    invoke-static {v13, v14, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1350
    .line 1351
    .line 1352
    move-result-object v6

    .line 1353
    filled-new-array {v6}, [Ljava/lang/String;

    .line 1354
    .line 1355
    .line 1356
    move-result-object v13

    .line 1357
    const-wide v14, -0x1ff6fffffc05L

    .line 1358
    .line 1359
    .line 1360
    .line 1361
    .line 1362
    invoke-static {v14, v15, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1363
    .line 1364
    .line 1365
    move-result-object v14

    .line 1366
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 1367
    .line 1368
    .line 1369
    move-result-object v6

    .line 1370
    filled-new-array {v7, v6}, [Ljava/lang/String;

    .line 1371
    .line 1372
    .line 1373
    move-result-object v15

    .line 1374
    const/16 v17, 0x0

    .line 1375
    .line 1376
    const/16 v18, 0x0

    .line 1377
    .line 1378
    const/16 v16, 0x0

    .line 1379
    .line 1380
    invoke-virtual/range {v11 .. v18}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 1381
    .line 1382
    .line 1383
    move-result-object v6

    .line 1384
    :try_start_c
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    .line 1385
    .line 1386
    .line 1387
    move-result v7

    .line 1388
    if-eqz v7, :cond_1b

    .line 1389
    .line 1390
    const-wide v11, -0x201afffffc05L

    .line 1391
    .line 1392
    .line 1393
    .line 1394
    .line 1395
    invoke-static {v11, v12, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1396
    .line 1397
    .line 1398
    move-result-object v7

    .line 1399
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 1400
    .line 1401
    .line 1402
    move-result v7

    .line 1403
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getInt(I)I

    .line 1404
    .line 1405
    .line 1406
    move-result v7
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 1407
    if-eqz v7, :cond_1b

    .line 1408
    .line 1409
    move v8, v4

    .line 1410
    :cond_1b
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 1411
    .line 1412
    .line 1413
    goto :goto_f

    .line 1414
    :catchall_5
    move-exception v0

    .line 1415
    move-object v1, v0

    .line 1416
    goto/16 :goto_15

    .line 1417
    .line 1418
    :goto_f
    if-eqz v8, :cond_1c

    .line 1419
    .line 1420
    const-wide v0, -0x881bfffffc05L

    .line 1421
    .line 1422
    .line 1423
    .line 1424
    .line 1425
    invoke-static {v0, v1, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1426
    .line 1427
    .line 1428
    move-result-object v0

    .line 1429
    check-cast v2, Le8;

    .line 1430
    .line 1431
    invoke-virtual {v2, v0}, Le8;->c(Ljava/lang/String;)V

    .line 1432
    .line 1433
    .line 1434
    goto/16 :goto_18

    .line 1435
    .line 1436
    :cond_1c
    iget-object v9, v0, Lz8;->c:Ljava/lang/String;

    .line 1437
    .line 1438
    sget-object v0, Lb9;->a:Ljava/lang/String;

    .line 1439
    .line 1440
    :try_start_d
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 1441
    .line 1442
    .line 1443
    move-result v0

    .line 1444
    if-eqz v0, :cond_1d

    .line 1445
    .line 1446
    const-wide v0, -0x6e89fffffc05L

    .line 1447
    .line 1448
    .line 1449
    .line 1450
    .line 1451
    invoke-static {v0, v1, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1452
    .line 1453
    .line 1454
    move-result-object v0

    .line 1455
    move-object v1, v2

    .line 1456
    check-cast v1, Le8;

    .line 1457
    .line 1458
    invoke-virtual {v1, v0}, Le8;->c(Ljava/lang/String;)V

    .line 1459
    .line 1460
    .line 1461
    goto/16 :goto_18

    .line 1462
    .line 1463
    :catchall_6
    move-exception v0

    .line 1464
    goto/16 :goto_13

    .line 1465
    .line 1466
    :cond_1d
    const-wide v6, -0x6e99fffffc05L

    .line 1467
    .line 1468
    .line 1469
    .line 1470
    .line 1471
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1472
    .line 1473
    .line 1474
    move-result-object v0

    .line 1475
    invoke-static {v5, v0, v9}, Lb9;->j(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1476
    .line 1477
    .line 1478
    move-result-object v0

    .line 1479
    new-instance v6, La9;

    .line 1480
    .line 1481
    move-object v7, v2

    .line 1482
    check-cast v7, Le8;

    .line 1483
    .line 1484
    iget-object v7, v7, Le8;->a:Landroid/os/IBinder;

    .line 1485
    .line 1486
    invoke-direct {v6, v7}, La9;-><init>(Landroid/os/IBinder;)V

    .line 1487
    .line 1488
    .line 1489
    sget-object v7, Lb9;->d:Ljava/lang/Object;

    .line 1490
    .line 1491
    monitor-enter v7
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 1492
    :try_start_e
    sget-object v8, Lb9;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1493
    .line 1494
    invoke-virtual {v8, v0, v6}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1495
    .line 1496
    .line 1497
    move-result-object v8

    .line 1498
    check-cast v8, La9;

    .line 1499
    .line 1500
    monitor-exit v7
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    .line 1501
    if-eqz v8, :cond_1e

    .line 1502
    .line 1503
    :try_start_f
    iget-object v7, v8, La9;->a:Landroid/os/IBinder;

    .line 1504
    .line 1505
    invoke-static {v7}, Lf8;->b(Landroid/os/IBinder;)Lg8;

    .line 1506
    .line 1507
    .line 1508
    move-result-object v7

    .line 1509
    const-wide v11, -0x6eaefffffc05L

    .line 1510
    .line 1511
    .line 1512
    .line 1513
    .line 1514
    invoke-static {v11, v12, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1515
    .line 1516
    .line 1517
    move-result-object v3

    .line 1518
    check-cast v7, Le8;

    .line 1519
    .line 1520
    invoke-virtual {v7, v3}, Le8;->c(Ljava/lang/String;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_f} :catch_4
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 1521
    .line 1522
    .line 1523
    :catch_4
    :cond_1e
    :try_start_10
    new-instance v3, Ls7;

    .line 1524
    .line 1525
    invoke-direct {v3}, Ls7;-><init>()V

    .line 1526
    .line 1527
    .line 1528
    new-instance v7, Ljava/lang/StringBuilder;

    .line 1529
    .line 1530
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    .line 1531
    .line 1532
    .line 1533
    :try_start_11
    invoke-static {}, Lm7;->d()Landroid/os/IUserManager;

    .line 1534
    .line 1535
    .line 1536
    move-result-object v8

    .line 1537
    if-nez v8, :cond_1f

    .line 1538
    .line 1539
    goto :goto_10

    .line 1540
    :cond_1f
    invoke-interface {v8, v5}, Landroid/os/IUserManager;->getUserInfo(I)Landroid/content/pm/UserInfo;

    .line 1541
    .line 1542
    .line 1543
    move-result-object v10

    .line 1544
    :goto_10
    if-eqz v10, :cond_20

    .line 1545
    .line 1546
    iget-object v8, v10, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_11} :catch_5
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    .line 1547
    .line 1548
    goto :goto_11

    .line 1549
    :catch_5
    :cond_20
    :try_start_12
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 1550
    .line 1551
    .line 1552
    move-result-object v8

    .line 1553
    :goto_11
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1554
    .line 1555
    .line 1556
    sget-object v8, Lab;->a:[Ljava/lang/String;

    .line 1557
    .line 1558
    const-wide v10, -0x6ed2fffffc05L

    .line 1559
    .line 1560
    .line 1561
    .line 1562
    .line 1563
    invoke-static {v10, v11, v8}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1564
    .line 1565
    .line 1566
    move-result-object v10

    .line 1567
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1568
    .line 1569
    .line 1570
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1571
    .line 1572
    .line 1573
    const-wide v10, -0x6ed5fffffc05L

    .line 1574
    .line 1575
    .line 1576
    .line 1577
    .line 1578
    invoke-static {v10, v11, v8}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1579
    .line 1580
    .line 1581
    move-result-object v10

    .line 1582
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1583
    .line 1584
    .line 1585
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1586
    .line 1587
    .line 1588
    move-result-object v7

    .line 1589
    const v10, 0x7f030019

    .line 1590
    .line 1591
    .line 1592
    invoke-virtual {v3, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1593
    .line 1594
    .line 1595
    move-result-object v10

    .line 1596
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 1597
    .line 1598
    .line 1599
    move-result-object v11

    .line 1600
    filled-new-array {v9, v7, v11}, [Ljava/lang/Object;

    .line 1601
    .line 1602
    .line 1603
    move-result-object v7

    .line 1604
    const v11, 0x7f030017

    .line 1605
    .line 1606
    .line 1607
    invoke-virtual {v3, v11, v7}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 1608
    .line 1609
    .line 1610
    move-result-object v7

    .line 1611
    new-instance v11, Lw9;

    .line 1612
    .line 1613
    const-wide v12, -0x6ed7fffffc05L

    .line 1614
    .line 1615
    .line 1616
    .line 1617
    .line 1618
    invoke-static {v12, v13, v8}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1619
    .line 1620
    .line 1621
    move-result-object v12

    .line 1622
    invoke-direct {v11, v12}, Lw9;-><init>(Ljava/lang/String;)V

    .line 1623
    .line 1624
    .line 1625
    iput-object v10, v11, Lw9;->b:Ljava/lang/CharSequence;

    .line 1626
    .line 1627
    iput-object v7, v11, Lw9;->c:Ljava/lang/CharSequence;

    .line 1628
    .line 1629
    invoke-static {}, Lb9;->i()Landroid/graphics/drawable/Icon;

    .line 1630
    .line 1631
    .line 1632
    move-result-object v10

    .line 1633
    iput-object v10, v11, Lw9;->d:Landroid/graphics/drawable/Icon;

    .line 1634
    .line 1635
    const/4 v10, -0x1

    .line 1636
    iput v10, v11, Lw9;->f:I

    .line 1637
    .line 1638
    const v10, -0xb704f

    .line 1639
    .line 1640
    .line 1641
    iput v10, v11, Lw9;->g:I

    .line 1642
    .line 1643
    iput-boolean v4, v11, Lw9;->h:Z

    .line 1644
    .line 1645
    const-wide/32 v12, 0x36ee80

    .line 1646
    .line 1647
    .line 1648
    iput-wide v12, v11, Lw9;->n:J

    .line 1649
    .line 1650
    iput-object v7, v11, Lw9;->l:Ljava/lang/CharSequence;

    .line 1651
    .line 1652
    const-wide v12, -0x6eecfffffc05L

    .line 1653
    .line 1654
    .line 1655
    .line 1656
    .line 1657
    invoke-static {v12, v13, v8}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1658
    .line 1659
    .line 1660
    move-result-object v7

    .line 1661
    invoke-static {v9, v5, v1, v7, v2}, Lb9;->g(Ljava/lang/String;ILjava/util/ArrayList;Ljava/lang/String;Lg8;)Landroid/app/PendingIntent;

    .line 1662
    .line 1663
    .line 1664
    move-result-object v7

    .line 1665
    iput-object v7, v11, Lw9;->m:Landroid/app/PendingIntent;

    .line 1666
    .line 1667
    new-instance v7, Landroid/app/Notification$Action$Builder;

    .line 1668
    .line 1669
    const v10, 0x7f010001

    .line 1670
    .line 1671
    .line 1672
    invoke-static {v3, v10}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 1673
    .line 1674
    .line 1675
    move-result-object v10

    .line 1676
    const v12, 0x7f030011

    .line 1677
    .line 1678
    .line 1679
    invoke-virtual {v3, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1680
    .line 1681
    .line 1682
    move-result-object v12

    .line 1683
    const-wide v13, -0x6ef3fffffc05L

    .line 1684
    .line 1685
    .line 1686
    .line 1687
    .line 1688
    invoke-static {v13, v14, v8}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1689
    .line 1690
    .line 1691
    move-result-object v13

    .line 1692
    invoke-static {v9, v5, v1, v13, v2}, Lb9;->g(Ljava/lang/String;ILjava/util/ArrayList;Ljava/lang/String;Lg8;)Landroid/app/PendingIntent;

    .line 1693
    .line 1694
    .line 1695
    move-result-object v13

    .line 1696
    invoke-direct {v7, v10, v12, v13}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 1697
    .line 1698
    .line 1699
    invoke-virtual {v7}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 1700
    .line 1701
    .line 1702
    move-result-object v7

    .line 1703
    new-instance v10, Landroid/app/Notification$Action$Builder;

    .line 1704
    .line 1705
    const v12, 0x7f010002

    .line 1706
    .line 1707
    .line 1708
    invoke-static {v3, v12}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 1709
    .line 1710
    .line 1711
    move-result-object v12

    .line 1712
    const v13, 0x7f030013

    .line 1713
    .line 1714
    .line 1715
    invoke-virtual {v3, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1716
    .line 1717
    .line 1718
    move-result-object v13

    .line 1719
    const-wide v14, -0x6efbfffffc05L

    .line 1720
    .line 1721
    .line 1722
    .line 1723
    .line 1724
    invoke-static {v14, v15, v8}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1725
    .line 1726
    .line 1727
    move-result-object v14

    .line 1728
    invoke-static {v9, v5, v1, v14, v2}, Lb9;->g(Ljava/lang/String;ILjava/util/ArrayList;Ljava/lang/String;Lg8;)Landroid/app/PendingIntent;

    .line 1729
    .line 1730
    .line 1731
    move-result-object v14

    .line 1732
    invoke-direct {v10, v12, v13, v14}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 1733
    .line 1734
    .line 1735
    invoke-virtual {v10}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 1736
    .line 1737
    .line 1738
    move-result-object v10

    .line 1739
    new-instance v12, Landroid/app/Notification$Action$Builder;

    .line 1740
    .line 1741
    const/high16 v13, 0x7f010000

    .line 1742
    .line 1743
    invoke-static {v3, v13}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 1744
    .line 1745
    .line 1746
    move-result-object v13

    .line 1747
    const v14, 0x7f03000b

    .line 1748
    .line 1749
    .line 1750
    invoke-virtual {v3, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1751
    .line 1752
    .line 1753
    move-result-object v3

    .line 1754
    const-wide v14, -0x6f00fffffc05L

    .line 1755
    .line 1756
    .line 1757
    .line 1758
    .line 1759
    invoke-static {v14, v15, v8}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1760
    .line 1761
    .line 1762
    move-result-object v14

    .line 1763
    invoke-static {v9, v5, v1, v14, v2}, Lb9;->g(Ljava/lang/String;ILjava/util/ArrayList;Ljava/lang/String;Lg8;)Landroid/app/PendingIntent;

    .line 1764
    .line 1765
    .line 1766
    move-result-object v1

    .line 1767
    invoke-direct {v12, v13, v3, v1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 1768
    .line 1769
    .line 1770
    invoke-virtual {v12}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 1771
    .line 1772
    .line 1773
    move-result-object v1

    .line 1774
    filled-new-array {v7, v10, v1}, [Landroid/app/Notification$Action;

    .line 1775
    .line 1776
    .line 1777
    move-result-object v1

    .line 1778
    iput-object v1, v11, Lw9;->k:[Landroid/app/Notification$Action;

    .line 1779
    .line 1780
    iget-object v1, v11, Lw9;->j:Landroid/os/Bundle;

    .line 1781
    .line 1782
    const-wide v12, -0x6f06fffffc05L

    .line 1783
    .line 1784
    .line 1785
    .line 1786
    .line 1787
    invoke-static {v12, v13, v8}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1788
    .line 1789
    .line 1790
    move-result-object v3

    .line 1791
    const-wide v12, -0x6f18fffffc05L

    .line 1792
    .line 1793
    .line 1794
    .line 1795
    .line 1796
    invoke-static {v12, v13, v8}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1797
    .line 1798
    .line 1799
    move-result-object v7

    .line 1800
    invoke-virtual {v1, v3, v7}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1801
    .line 1802
    .line 1803
    sget-object v1, Lb9;->d:Ljava/lang/Object;

    .line 1804
    .line 1805
    monitor-enter v1
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_6

    .line 1806
    :try_start_13
    sget-object v3, Lb9;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1807
    .line 1808
    invoke-virtual {v3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1809
    .line 1810
    .line 1811
    move-result-object v0

    .line 1812
    if-eq v0, v6, :cond_21

    .line 1813
    .line 1814
    monitor-exit v1

    .line 1815
    goto/16 :goto_18

    .line 1816
    .line 1817
    :catchall_7
    move-exception v0

    .line 1818
    goto :goto_12

    .line 1819
    :cond_21
    sget-object v6, Lua;->g:Lc8;

    .line 1820
    .line 1821
    const-wide v12, -0x6f20fffffc05L

    .line 1822
    .line 1823
    .line 1824
    .line 1825
    .line 1826
    invoke-static {v12, v13, v8}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1827
    .line 1828
    .line 1829
    move-result-object v7

    .line 1830
    sget-object v0, Lb9;->a:Ljava/lang/String;

    .line 1831
    .line 1832
    const-wide v12, -0x6f28fffffc05L

    .line 1833
    .line 1834
    .line 1835
    .line 1836
    .line 1837
    invoke-static {v12, v13, v8}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1838
    .line 1839
    .line 1840
    move-result-object v3

    .line 1841
    invoke-static {v5, v3, v9}, Lb9;->p(ILjava/lang/String;Ljava/lang/String;)I

    .line 1842
    .line 1843
    .line 1844
    move-result v10

    .line 1845
    move-object v8, v0

    .line 1846
    invoke-virtual/range {v6 .. v11}, Lc8;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILw9;)V

    .line 1847
    .line 1848
    .line 1849
    monitor-exit v1

    .line 1850
    goto/16 :goto_18

    .line 1851
    .line 1852
    :goto_12
    monitor-exit v1
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_7

    .line 1853
    :try_start_14
    throw v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    .line 1854
    :catchall_8
    move-exception v0

    .line 1855
    :try_start_15
    monitor-exit v7
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_8

    .line 1856
    :try_start_16
    throw v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_6

    .line 1857
    :goto_13
    move-object v1, v2

    .line 1858
    check-cast v1, Le8;

    .line 1859
    .line 1860
    iget-object v1, v1, Le8;->a:Landroid/os/IBinder;

    .line 1861
    .line 1862
    invoke-static {v9, v5, v1}, Lb9;->q(Ljava/lang/String;ILandroid/os/IBinder;)Z

    .line 1863
    .line 1864
    .line 1865
    move-result v1

    .line 1866
    if-eqz v1, :cond_23

    .line 1867
    .line 1868
    :try_start_17
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 1869
    .line 1870
    .line 1871
    move-result-object v1

    .line 1872
    if-eqz v1, :cond_22

    .line 1873
    .line 1874
    goto :goto_14

    .line 1875
    :cond_22
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1876
    .line 1877
    .line 1878
    move-result-object v1

    .line 1879
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 1880
    .line 1881
    .line 1882
    move-result-object v1

    .line 1883
    :goto_14
    check-cast v2, Le8;

    .line 1884
    .line 1885
    invoke-virtual {v2, v1}, Le8;->c(Ljava/lang/String;)V
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_17} :catch_6

    .line 1886
    .line 1887
    .line 1888
    :catch_6
    :cond_23
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 1889
    .line 1890
    const-wide v2, -0x6f3dfffffc05L

    .line 1891
    .line 1892
    .line 1893
    .line 1894
    .line 1895
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1896
    .line 1897
    .line 1898
    move-result-object v2

    .line 1899
    const-wide v5, -0x6f4cfffffc05L

    .line 1900
    .line 1901
    .line 1902
    .line 1903
    .line 1904
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1905
    .line 1906
    .line 1907
    move-result-object v1

    .line 1908
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1909
    .line 1910
    .line 1911
    goto/16 :goto_18

    .line 1912
    .line 1913
    :goto_15
    if-eqz v6, :cond_24

    .line 1914
    .line 1915
    :try_start_18
    invoke-interface {v6}, Landroid/database/Cursor;->close()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_9

    .line 1916
    .line 1917
    .line 1918
    goto :goto_16

    .line 1919
    :catchall_9
    move-exception v0

    .line 1920
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 1921
    .line 1922
    .line 1923
    :cond_24
    :goto_16
    throw v1

    .line 1924
    :pswitch_a
    check-cast v0, Lz8;

    .line 1925
    .line 1926
    invoke-virtual {v0}, Lz8;->o()I

    .line 1927
    .line 1928
    .line 1929
    move-result v1

    .line 1930
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 1931
    .line 1932
    .line 1933
    move-result-object v2

    .line 1934
    iget-object v0, v0, Lz8;->c:Ljava/lang/String;

    .line 1935
    .line 1936
    invoke-virtual {v2, v0, v1}, Lk7;->x(Ljava/lang/String;I)Ljava/util/LinkedList;

    .line 1937
    .line 1938
    .line 1939
    move-result-object v0

    .line 1940
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1941
    .line 1942
    .line 1943
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 1944
    .line 1945
    .line 1946
    goto :goto_18

    .line 1947
    :cond_25
    check-cast v0, Lz8;

    .line 1948
    .line 1949
    invoke-virtual {v0}, Lz8;->o()I

    .line 1950
    .line 1951
    .line 1952
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 1953
    .line 1954
    .line 1955
    move-result-object v0

    .line 1956
    invoke-virtual {v0}, Lk7;->e()Z

    .line 1957
    .line 1958
    .line 1959
    move-result v0

    .line 1960
    if-eqz v0, :cond_26

    .line 1961
    .line 1962
    const-wide/16 v0, 0x7

    .line 1963
    .line 1964
    goto :goto_17

    .line 1965
    :cond_26
    const-wide/16 v0, 0x3

    .line 1966
    .line 1967
    :goto_17
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1968
    .line 1969
    .line 1970
    invoke-virtual {v3, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1971
    .line 1972
    .line 1973
    goto :goto_18

    .line 1974
    :cond_27
    check-cast v0, Lz8;

    .line 1975
    .line 1976
    invoke-virtual {v0}, Lz8;->o()I

    .line 1977
    .line 1978
    .line 1979
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1980
    .line 1981
    .line 1982
    const-wide/16 v0, 0x1f12

    .line 1983
    .line 1984
    invoke-virtual {v3, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1985
    .line 1986
    .line 1987
    goto :goto_18

    .line 1988
    :cond_28
    check-cast v0, Lz8;

    .line 1989
    .line 1990
    invoke-virtual {v0}, Lz8;->o()I

    .line 1991
    .line 1992
    .line 1993
    const-wide v0, -0x87e5fffffc05L

    .line 1994
    .line 1995
    .line 1996
    .line 1997
    .line 1998
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 1999
    .line 2000
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2001
    .line 2002
    .line 2003
    move-result-object v0

    .line 2004
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2005
    .line 2006
    .line 2007
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2008
    .line 2009
    .line 2010
    goto :goto_18

    .line 2011
    :cond_29
    check-cast v0, Lz8;

    .line 2012
    .line 2013
    invoke-virtual {v0}, Lz8;->o()I

    .line 2014
    .line 2015
    .line 2016
    const-wide v0, -0x87ddfffffc05L

    .line 2017
    .line 2018
    .line 2019
    .line 2020
    .line 2021
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 2022
    .line 2023
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 2024
    .line 2025
    .line 2026
    move-result-object v0

    .line 2027
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2028
    .line 2029
    .line 2030
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2031
    .line 2032
    .line 2033
    goto :goto_18

    .line 2034
    :cond_2a
    check-cast v0, Lz8;

    .line 2035
    .line 2036
    invoke-virtual {v0}, Lz8;->o()I

    .line 2037
    .line 2038
    .line 2039
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 2040
    .line 2041
    .line 2042
    const/16 v0, 0x66

    .line 2043
    .line 2044
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2045
    .line 2046
    .line 2047
    :cond_2b
    :goto_18
    return v4

    .line 2048
    :pswitch_b
    invoke-direct/range {p0 .. p4}, Lb8;->h(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2049
    .line 2050
    .line 2051
    move-result v0

    .line 2052
    return v0

    .line 2053
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
    .end packed-switch

    .line 2054
    .line 2055
    .line 2056
    .line 2057
    .line 2058
    .line 2059
    :pswitch_data_1
    .packed-switch 0xb
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    .line 2060
    .line 2061
    .line 2062
    .line 2063
    .line 2064
    .line 2065
    .line 2066
    .line 2067
    .line 2068
    .line 2069
    .line 2070
    .line 2071
    .line 2072
    .line 2073
    :pswitch_data_2
    .packed-switch 0x15
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    .line 2074
    .line 2075
    .line 2076
    .line 2077
    .line 2078
    .line 2079
    .line 2080
    .line 2081
    .line 2082
    .line 2083
    :pswitch_data_3
    .packed-switch 0x1f
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
