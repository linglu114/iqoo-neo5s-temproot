.class public final Lq0;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# instance fields
.field public final synthetic a:B


# direct methods
.method public synthetic constructor <init>(B)V
    .locals 0

    .line 1
    iput-byte p1, p0, Lq0;->a:B

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 9

    .line 1
    iget-byte p0, p0, Lq0;->a:B

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    const/4 v1, 0x0

    .line 5
    const/4 v2, 0x4

    .line 6
    const v3, 0x7fffffff

    .line 7
    .line 8
    .line 9
    packed-switch p0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    new-instance p0, Lna;

    .line 13
    .line 14
    invoke-direct {p0}, Lna;-><init>()V

    .line 15
    .line 16
    .line 17
    sget-object v4, Ln1;->f:[Ljava/lang/String;

    .line 18
    .line 19
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 24
    .line 25
    .line 26
    move-result v6

    .line 27
    if-lt v6, v2, :cond_f

    .line 28
    .line 29
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 30
    .line 31
    .line 32
    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    sub-int/2addr v2, v5

    .line 34
    if-lt v2, v6, :cond_1

    .line 35
    .line 36
    sub-int/2addr v3, v6

    .line 37
    if-gt v5, v3, :cond_0

    .line 38
    .line 39
    :goto_0
    add-int/2addr v5, v6

    .line 40
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 41
    .line 42
    .line 43
    goto/16 :goto_3

    .line 44
    .line 45
    :cond_0
    new-instance p0, Landroid/os/BadParcelableException;

    .line 46
    .line 47
    const-wide v0, -0x318fffffc05L

    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    throw p0

    .line 60
    :cond_1
    :try_start_1
    sget-object v2, Landroid/os/SharedMemory;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 61
    .line 62
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 63
    .line 64
    .line 65
    move-result-object v2

    .line 66
    iput-object v2, p0, Lna;->a:Ljava/util/ArrayList;

    .line 67
    .line 68
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 69
    .line 70
    .line 71
    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 72
    sub-int/2addr v2, v5

    .line 73
    if-lt v2, v6, :cond_3

    .line 74
    .line 75
    sub-int/2addr v3, v6

    .line 76
    if-gt v5, v3, :cond_2

    .line 77
    .line 78
    goto :goto_0

    .line 79
    :cond_2
    new-instance p0, Landroid/os/BadParcelableException;

    .line 80
    .line 81
    const-wide v0, -0x33bfffffc05L

    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    throw p0

    .line 94
    :cond_3
    :try_start_2
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    .line 95
    .line 96
    .line 97
    move-result-object v2

    .line 98
    iput-object v2, p0, Lna;->b:Ljava/util/ArrayList;

    .line 99
    .line 100
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 101
    .line 102
    .line 103
    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 104
    sub-int/2addr v2, v5

    .line 105
    if-lt v2, v6, :cond_5

    .line 106
    .line 107
    sub-int/2addr v3, v6

    .line 108
    if-gt v5, v3, :cond_4

    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_4
    new-instance p0, Landroid/os/BadParcelableException;

    .line 112
    .line 113
    const-wide v0, -0x35efffffc05L

    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object p1

    .line 122
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    throw p0

    .line 126
    :cond_5
    :try_start_3
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    .line 127
    .line 128
    .line 129
    move-result-object v2

    .line 130
    iput-object v2, p0, Lna;->c:Ljava/util/ArrayList;

    .line 131
    .line 132
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 133
    .line 134
    .line 135
    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 136
    sub-int/2addr v2, v5

    .line 137
    if-lt v2, v6, :cond_7

    .line 138
    .line 139
    sub-int/2addr v3, v6

    .line 140
    if-gt v5, v3, :cond_6

    .line 141
    .line 142
    goto :goto_0

    .line 143
    :cond_6
    new-instance p0, Landroid/os/BadParcelableException;

    .line 144
    .line 145
    const-wide v0, -0x381fffffc05L

    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object p1

    .line 154
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 155
    .line 156
    .line 157
    throw p0

    .line 158
    :cond_7
    :try_start_4
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 159
    .line 160
    .line 161
    move-result v2

    .line 162
    iput v2, p0, Lna;->d:I

    .line 163
    .line 164
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 165
    .line 166
    .line 167
    move-result v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 168
    sub-int/2addr v2, v5

    .line 169
    if-lt v2, v6, :cond_9

    .line 170
    .line 171
    sub-int/2addr v3, v6

    .line 172
    if-gt v5, v3, :cond_8

    .line 173
    .line 174
    goto/16 :goto_0

    .line 175
    .line 176
    :cond_8
    new-instance p0, Landroid/os/BadParcelableException;

    .line 177
    .line 178
    const-wide v0, -0x3a4fffffc05L

    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    move-result-object p1

    .line 187
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 188
    .line 189
    .line 190
    throw p0

    .line 191
    :cond_9
    :try_start_5
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 192
    .line 193
    .line 194
    move-result v2

    .line 195
    if-eqz v2, :cond_a

    .line 196
    .line 197
    move v2, v0

    .line 198
    goto :goto_1

    .line 199
    :cond_a
    move v2, v1

    .line 200
    :goto_1
    iput-boolean v2, p0, Lna;->e:Z

    .line 201
    .line 202
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 203
    .line 204
    .line 205
    move-result v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 206
    sub-int/2addr v2, v5

    .line 207
    if-lt v2, v6, :cond_c

    .line 208
    .line 209
    sub-int/2addr v3, v6

    .line 210
    if-gt v5, v3, :cond_b

    .line 211
    .line 212
    goto/16 :goto_0

    .line 213
    .line 214
    :cond_b
    new-instance p0, Landroid/os/BadParcelableException;

    .line 215
    .line 216
    const-wide v0, -0x3c7fffffc05L

    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 222
    .line 223
    .line 224
    move-result-object p1

    .line 225
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 226
    .line 227
    .line 228
    throw p0

    .line 229
    :cond_c
    :try_start_6
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 230
    .line 231
    .line 232
    move-result v2

    .line 233
    if-eqz v2, :cond_d

    .line 234
    .line 235
    goto :goto_2

    .line 236
    :cond_d
    move v0, v1

    .line 237
    :goto_2
    iput-boolean v0, p0, Lna;->f:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 238
    .line 239
    sub-int/2addr v3, v6

    .line 240
    if-gt v5, v3, :cond_e

    .line 241
    .line 242
    goto/16 :goto_0

    .line 243
    .line 244
    :goto_3
    return-object p0

    .line 245
    :cond_e
    new-instance p0, Landroid/os/BadParcelableException;

    .line 246
    .line 247
    const-wide v0, -0x3eafffffc05L

    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 253
    .line 254
    .line 255
    move-result-object p1

    .line 256
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 257
    .line 258
    .line 259
    throw p0

    .line 260
    :catchall_0
    move-exception p0

    .line 261
    goto :goto_4

    .line 262
    :cond_f
    :try_start_7
    new-instance p0, Landroid/os/BadParcelableException;

    .line 263
    .line 264
    const-wide v0, -0x303fffffc05L

    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object v0

    .line 273
    invoke-direct {p0, v0}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 274
    .line 275
    .line 276
    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 277
    :goto_4
    sub-int/2addr v3, v6

    .line 278
    if-le v5, v3, :cond_10

    .line 279
    .line 280
    new-instance p0, Landroid/os/BadParcelableException;

    .line 281
    .line 282
    const-wide v0, -0x40dfffffc05L

    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 288
    .line 289
    .line 290
    move-result-object p1

    .line 291
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    throw p0

    .line 295
    :cond_10
    add-int/2addr v5, v6

    .line 296
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 297
    .line 298
    .line 299
    throw p0

    .line 300
    :pswitch_0
    new-instance p0, Lp7;

    .line 301
    .line 302
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 303
    .line 304
    .line 305
    const-wide/16 v4, 0x0

    .line 306
    .line 307
    iput-wide v4, p0, Lp7;->a:J

    .line 308
    .line 309
    iput v1, p0, Lp7;->b:I

    .line 310
    .line 311
    iput v1, p0, Lp7;->c:I

    .line 312
    .line 313
    iput-boolean v1, p0, Lp7;->d:Z

    .line 314
    .line 315
    sget-object v4, Ln1;->f:[Ljava/lang/String;

    .line 316
    .line 317
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 318
    .line 319
    .line 320
    move-result v5

    .line 321
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 322
    .line 323
    .line 324
    move-result v6

    .line 325
    if-lt v6, v2, :cond_1b

    .line 326
    .line 327
    :try_start_8
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 328
    .line 329
    .line 330
    move-result v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 331
    sub-int/2addr v2, v5

    .line 332
    if-lt v2, v6, :cond_12

    .line 333
    .line 334
    sub-int/2addr v3, v6

    .line 335
    if-gt v5, v3, :cond_11

    .line 336
    .line 337
    :goto_5
    add-int/2addr v5, v6

    .line 338
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 339
    .line 340
    .line 341
    goto/16 :goto_7

    .line 342
    .line 343
    :cond_11
    new-instance p0, Landroid/os/BadParcelableException;

    .line 344
    .line 345
    const-wide v0, -0x445fffffc05L

    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 351
    .line 352
    .line 353
    move-result-object p1

    .line 354
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 355
    .line 356
    .line 357
    throw p0

    .line 358
    :cond_12
    :try_start_9
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    .line 359
    .line 360
    .line 361
    move-result-wide v7

    .line 362
    iput-wide v7, p0, Lp7;->a:J

    .line 363
    .line 364
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 365
    .line 366
    .line 367
    move-result v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 368
    sub-int/2addr v2, v5

    .line 369
    if-lt v2, v6, :cond_14

    .line 370
    .line 371
    sub-int/2addr v3, v6

    .line 372
    if-gt v5, v3, :cond_13

    .line 373
    .line 374
    goto :goto_5

    .line 375
    :cond_13
    new-instance p0, Landroid/os/BadParcelableException;

    .line 376
    .line 377
    const-wide v0, -0x468fffffc05L

    .line 378
    .line 379
    .line 380
    .line 381
    .line 382
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 383
    .line 384
    .line 385
    move-result-object p1

    .line 386
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 387
    .line 388
    .line 389
    throw p0

    .line 390
    :cond_14
    :try_start_a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 391
    .line 392
    .line 393
    move-result v2

    .line 394
    iput v2, p0, Lp7;->b:I

    .line 395
    .line 396
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 397
    .line 398
    .line 399
    move-result v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 400
    sub-int/2addr v2, v5

    .line 401
    if-lt v2, v6, :cond_16

    .line 402
    .line 403
    sub-int/2addr v3, v6

    .line 404
    if-gt v5, v3, :cond_15

    .line 405
    .line 406
    goto :goto_5

    .line 407
    :cond_15
    new-instance p0, Landroid/os/BadParcelableException;

    .line 408
    .line 409
    const-wide v0, -0x48bfffffc05L

    .line 410
    .line 411
    .line 412
    .line 413
    .line 414
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 415
    .line 416
    .line 417
    move-result-object p1

    .line 418
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 419
    .line 420
    .line 421
    throw p0

    .line 422
    :cond_16
    :try_start_b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 423
    .line 424
    .line 425
    move-result v2

    .line 426
    iput v2, p0, Lp7;->c:I

    .line 427
    .line 428
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 429
    .line 430
    .line 431
    move-result v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 432
    sub-int/2addr v2, v5

    .line 433
    if-lt v2, v6, :cond_18

    .line 434
    .line 435
    sub-int/2addr v3, v6

    .line 436
    if-gt v5, v3, :cond_17

    .line 437
    .line 438
    goto :goto_5

    .line 439
    :cond_17
    new-instance p0, Landroid/os/BadParcelableException;

    .line 440
    .line 441
    const-wide v0, -0x4aefffffc05L

    .line 442
    .line 443
    .line 444
    .line 445
    .line 446
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 447
    .line 448
    .line 449
    move-result-object p1

    .line 450
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 451
    .line 452
    .line 453
    throw p0

    .line 454
    :cond_18
    :try_start_c
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 455
    .line 456
    .line 457
    move-result v2

    .line 458
    if-eqz v2, :cond_19

    .line 459
    .line 460
    goto :goto_6

    .line 461
    :cond_19
    move v0, v1

    .line 462
    :goto_6
    iput-boolean v0, p0, Lp7;->d:Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 463
    .line 464
    sub-int/2addr v3, v6

    .line 465
    if-gt v5, v3, :cond_1a

    .line 466
    .line 467
    goto/16 :goto_5

    .line 468
    .line 469
    :goto_7
    return-object p0

    .line 470
    :cond_1a
    new-instance p0, Landroid/os/BadParcelableException;

    .line 471
    .line 472
    const-wide v0, -0x4d1fffffc05L

    .line 473
    .line 474
    .line 475
    .line 476
    .line 477
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 478
    .line 479
    .line 480
    move-result-object p1

    .line 481
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 482
    .line 483
    .line 484
    throw p0

    .line 485
    :catchall_1
    move-exception p0

    .line 486
    goto :goto_8

    .line 487
    :cond_1b
    :try_start_d
    new-instance p0, Landroid/os/BadParcelableException;

    .line 488
    .line 489
    const-wide v0, -0x430fffffc05L

    .line 490
    .line 491
    .line 492
    .line 493
    .line 494
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 495
    .line 496
    .line 497
    move-result-object v0

    .line 498
    invoke-direct {p0, v0}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 499
    .line 500
    .line 501
    throw p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    .line 502
    :goto_8
    sub-int/2addr v3, v6

    .line 503
    if-le v5, v3, :cond_1c

    .line 504
    .line 505
    new-instance p0, Landroid/os/BadParcelableException;

    .line 506
    .line 507
    const-wide v0, -0x4f4fffffc05L

    .line 508
    .line 509
    .line 510
    .line 511
    .line 512
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 513
    .line 514
    .line 515
    move-result-object p1

    .line 516
    invoke-direct {p0, p1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 517
    .line 518
    .line 519
    throw p0

    .line 520
    :cond_1c
    add-int/2addr v5, v6

    .line 521
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 522
    .line 523
    .line 524
    throw p0

    .line 525
    :pswitch_1
    new-instance p0, Lr0;

    .line 526
    .line 527
    invoke-direct {p0}, Lr0;-><init>()V

    .line 528
    .line 529
    .line 530
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 531
    .line 532
    .line 533
    move-result v0

    .line 534
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 535
    .line 536
    .line 537
    move-result v1

    .line 538
    const-string v4, "Overflow in the size of parcelable"

    .line 539
    .line 540
    if-lt v1, v2, :cond_22

    .line 541
    .line 542
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 543
    .line 544
    .line 545
    move-result v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    .line 546
    sub-int/2addr v2, v0

    .line 547
    if-lt v2, v1, :cond_1e

    .line 548
    .line 549
    sub-int/2addr v3, v1

    .line 550
    if-gt v0, v3, :cond_1d

    .line 551
    .line 552
    :goto_9
    add-int/2addr v0, v1

    .line 553
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 554
    .line 555
    .line 556
    goto :goto_a

    .line 557
    :cond_1d
    new-instance p0, Landroid/os/BadParcelableException;

    .line 558
    .line 559
    invoke-direct {p0, v4}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 560
    .line 561
    .line 562
    throw p0

    .line 563
    :cond_1e
    :try_start_f
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 564
    .line 565
    .line 566
    move-result-object v2

    .line 567
    iput-object v2, p0, Lr0;->a:Ljava/lang/String;

    .line 568
    .line 569
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 570
    .line 571
    .line 572
    move-result v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 573
    sub-int/2addr v2, v0

    .line 574
    if-lt v2, v1, :cond_20

    .line 575
    .line 576
    sub-int/2addr v3, v1

    .line 577
    if-gt v0, v3, :cond_1f

    .line 578
    .line 579
    goto :goto_9

    .line 580
    :cond_1f
    new-instance p0, Landroid/os/BadParcelableException;

    .line 581
    .line 582
    invoke-direct {p0, v4}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 583
    .line 584
    .line 585
    throw p0

    .line 586
    :cond_20
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 587
    .line 588
    .line 589
    move-result v2

    .line 590
    iput v2, p0, Lr0;->b:I
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    .line 591
    .line 592
    sub-int/2addr v3, v1

    .line 593
    if-gt v0, v3, :cond_21

    .line 594
    .line 595
    goto :goto_9

    .line 596
    :goto_a
    return-object p0

    .line 597
    :cond_21
    new-instance p0, Landroid/os/BadParcelableException;

    .line 598
    .line 599
    invoke-direct {p0, v4}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 600
    .line 601
    .line 602
    throw p0

    .line 603
    :catchall_2
    move-exception p0

    .line 604
    goto :goto_b

    .line 605
    :cond_22
    :try_start_11
    new-instance p0, Landroid/os/BadParcelableException;

    .line 606
    .line 607
    const-string v2, "Parcelable too small"

    .line 608
    .line 609
    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 610
    .line 611
    .line 612
    throw p0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    .line 613
    :goto_b
    sub-int/2addr v3, v1

    .line 614
    if-le v0, v3, :cond_23

    .line 615
    .line 616
    new-instance p0, Landroid/os/BadParcelableException;

    .line 617
    .line 618
    invoke-direct {p0, v4}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .line 619
    .line 620
    .line 621
    throw p0

    .line 622
    :cond_23
    add-int/2addr v0, v1

    .line 623
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 624
    .line 625
    .line 626
    throw p0

    .line 627
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    iget-byte p0, p0, Lq0;->a:B

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-array p0, p1, [Lna;

    .line 7
    .line 8
    return-object p0

    .line 9
    :pswitch_0
    new-array p0, p1, [Lp7;

    .line 10
    .line 11
    return-object p0

    .line 12
    :pswitch_1
    new-array p0, p1, [Lr0;

    .line 13
    .line 14
    return-object p0

    .line 15
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
