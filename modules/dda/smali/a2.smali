.class public abstract La2;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static final a:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    const-wide v0, -0x99bfffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 7
    .line 8
    .line 9
    const-wide v0, -0x9b5fffffc05L

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 15
    .line 16
    .line 17
    const-wide v0, -0x9c6fffffc05L

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 23
    .line 24
    .line 25
    const-wide v0, -0x9c9fffffc05L

    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 31
    .line 32
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    const-wide v3, -0x9e9fffffc05L

    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    sput-object v0, La2;->a:[Ljava/lang/String;

    .line 50
    .line 51
    return-void
.end method

.method public static a(IIZ)Lv1;
    .locals 13

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-wide v1, -0x5effffffc05L

    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    const-wide v1, -0x5f6fffffc05L

    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    const/4 v2, 0x0

    .line 40
    :try_start_0
    invoke-static {v1}, Landroid/system/Os;->stat(Ljava/lang/String;)Landroid/system/StructStat;

    .line 41
    .line 42
    .line 43
    move-result-object v0
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_5

    .line 44
    :try_start_1
    invoke-static {v1}, Landroid/system/Os;->readlink(Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v4
    :try_end_1
    .catch Landroid/system/ErrnoException; {:try_start_1 .. :try_end_1} :catch_4

    .line 48
    iget v0, v0, Landroid/system/StructStat;->st_mode:I

    .line 49
    .line 50
    sget v5, Landroid/system/OsConstants;->S_IFCHR:I

    .line 51
    .line 52
    and-int/2addr v5, v0

    .line 53
    if-eqz v5, :cond_6

    .line 54
    .line 55
    const-wide v5, -0x64ffffffc05L

    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    invoke-static {v5, v6, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    invoke-virtual {v4, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 65
    .line 66
    .line 67
    move-result v0

    .line 68
    const/4 v5, 0x0

    .line 69
    const/4 v6, -0x1

    .line 70
    if-eqz v0, :cond_3

    .line 71
    .line 72
    if-eqz p2, :cond_3

    .line 73
    .line 74
    const-wide v7, -0x655fffffc05L

    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    invoke-static {v7, v8, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    const-wide v7, -0x66ffffffc05L

    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    invoke-static {v7, v8, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    const-wide v7, -0x684fffffc05L

    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    invoke-static {v7, v8, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    :try_start_2
    new-instance p2, Ljava/lang/StringBuilder;

    .line 99
    .line 100
    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 101
    .line 102
    .line 103
    const-wide v7, -0x689fffffc05L

    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    invoke-static {v7, v8, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    const-wide v7, -0x690fffffc05L

    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    invoke-static {v7, v8, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    sget-object p1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 138
    .line 139
    new-instance p2, Ljava/io/File;

    .line 140
    .line 141
    invoke-direct {p2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    invoke-static {p2, p1}, Lc5;->n(Ljava/io/File;Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 148
    const-wide p1, -0x6d1fffffc05L

    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    invoke-static {p1, p2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    const-wide p1, -0x6ebfffffc05L

    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    invoke-static {p1, p2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object p1

    .line 165
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    const-wide p1, -0x6f4fffffc05L

    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    invoke-static {p1, p2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object p1

    .line 177
    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object p0

    .line 181
    array-length p1, p0

    .line 182
    move p2, v5

    .line 183
    :goto_0
    if-ge p2, p1, :cond_1

    .line 184
    .line 185
    aget-object v0, p0, p2

    .line 186
    .line 187
    const-wide v7, -0x6f7fffffc05L

    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    invoke-static {v7, v8, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v7

    .line 196
    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 197
    .line 198
    .line 199
    move-result v7

    .line 200
    if-eqz v7, :cond_0

    .line 201
    .line 202
    const/16 p0, 0xb

    .line 203
    .line 204
    :try_start_3
    invoke-virtual {v0, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object p0

    .line 208
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 209
    .line 210
    .line 211
    move-result p0
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_0

    .line 212
    move v11, p0

    .line 213
    goto :goto_1

    .line 214
    :catch_0
    move-exception v0

    .line 215
    move-object p0, v0

    .line 216
    const-wide p1, -0x703fffffc05L

    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    invoke-static {p1, p2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 222
    .line 223
    .line 224
    move-result-object p1

    .line 225
    const-wide v4, -0x71dfffffc05L

    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object p2

    .line 234
    invoke-virtual {p2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 235
    .line 236
    .line 237
    move-result-object p2

    .line 238
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 239
    .line 240
    .line 241
    return-object v2

    .line 242
    :cond_0
    add-int/lit8 p2, p2, 0x1

    .line 243
    .line 244
    goto :goto_0

    .line 245
    :cond_1
    move v11, v6

    .line 246
    :goto_1
    if-ne v11, v6, :cond_2

    .line 247
    .line 248
    goto/16 :goto_3

    .line 249
    .line 250
    :cond_2
    new-instance v7, Lv1;

    .line 251
    .line 252
    sget-object v8, Lw1;->b:Lw1;

    .line 253
    .line 254
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 255
    .line 256
    .line 257
    move-result p0

    .line 258
    add-int/lit8 p0, p0, -0x5

    .line 259
    .line 260
    invoke-virtual {v4, v5, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 261
    .line 262
    .line 263
    move-result-object v12

    .line 264
    const-wide/16 v9, 0x0

    .line 265
    .line 266
    invoke-direct/range {v7 .. v12}, Lv1;-><init>(Lw1;JILjava/lang/String;)V

    .line 267
    .line 268
    .line 269
    return-object v7

    .line 270
    :catch_1
    move-exception v0

    .line 271
    move-object p0, v0

    .line 272
    const-wide p1, -0x699fffffc05L

    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    invoke-static {p1, p2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 278
    .line 279
    .line 280
    move-result-object p1

    .line 281
    const-wide v4, -0x6b3fffffc05L

    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 287
    .line 288
    .line 289
    move-result-object p2

    .line 290
    invoke-virtual {p2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 291
    .line 292
    .line 293
    move-result-object p2

    .line 294
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 295
    .line 296
    .line 297
    return-object v2

    .line 298
    :cond_3
    if-nez p2, :cond_7

    .line 299
    .line 300
    const/16 p0, 0x2f

    .line 301
    .line 302
    invoke-virtual {v4, p0}, Ljava/lang/String;->lastIndexOf(I)I

    .line 303
    .line 304
    .line 305
    move-result p0

    .line 306
    if-ltz p0, :cond_4

    .line 307
    .line 308
    add-int/lit8 p1, p0, 0x1

    .line 309
    .line 310
    invoke-virtual {v4, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 311
    .line 312
    .line 313
    move-result-object p1

    .line 314
    :try_start_4
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 315
    .line 316
    .line 317
    move-result p1
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_2

    .line 318
    move v11, p1

    .line 319
    goto :goto_2

    .line 320
    :catch_2
    return-object v2

    .line 321
    :cond_4
    move v11, v6

    .line 322
    :goto_2
    if-ne v11, v6, :cond_5

    .line 323
    .line 324
    goto/16 :goto_3

    .line 325
    .line 326
    :cond_5
    new-instance v7, Lv1;

    .line 327
    .line 328
    sget-object v8, Lw1;->a:Lw1;

    .line 329
    .line 330
    const-wide/16 v9, 0x0

    .line 331
    .line 332
    invoke-virtual {v4, v5, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 333
    .line 334
    .line 335
    move-result-object v12

    .line 336
    invoke-direct/range {v7 .. v12}, Lv1;-><init>(Lw1;JILjava/lang/String;)V

    .line 337
    .line 338
    .line 339
    return-object v7

    .line 340
    :cond_6
    sget p0, Landroid/system/OsConstants;->S_IFSOCK:I

    .line 341
    .line 342
    and-int/2addr p0, v0

    .line 343
    if-eqz p0, :cond_7

    .line 344
    .line 345
    if-nez p2, :cond_7

    .line 346
    .line 347
    const-wide p0, -0x741fffffc05L

    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    invoke-static {p0, p1, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 353
    .line 354
    .line 355
    move-result-object p0

    .line 356
    invoke-virtual {v4, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 357
    .line 358
    .line 359
    move-result p0

    .line 360
    if-eqz p0, :cond_7

    .line 361
    .line 362
    const-wide p0, -0x74afffffc05L

    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    invoke-static {p0, p1, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 368
    .line 369
    .line 370
    move-result-object p0

    .line 371
    invoke-virtual {v4, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 372
    .line 373
    .line 374
    move-result p0

    .line 375
    if-eqz p0, :cond_7

    .line 376
    .line 377
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 378
    .line 379
    .line 380
    move-result p0

    .line 381
    add-int/lit8 p0, p0, -0x1

    .line 382
    .line 383
    const/16 p1, 0x8

    .line 384
    .line 385
    invoke-virtual {v4, p1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 386
    .line 387
    .line 388
    move-result-object p0

    .line 389
    :try_start_5
    invoke-static {p0}, Ljava/lang/Long;->parseUnsignedLong(Ljava/lang/String;)J

    .line 390
    .line 391
    .line 392
    move-result-wide v7
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_3

    .line 393
    new-instance v5, Lv1;

    .line 394
    .line 395
    sget-object v6, Lw1;->c:Lw1;

    .line 396
    .line 397
    const/4 v9, 0x0

    .line 398
    const/4 v10, 0x0

    .line 399
    invoke-direct/range {v5 .. v10}, Lv1;-><init>(Lw1;JILjava/lang/String;)V

    .line 400
    .line 401
    .line 402
    return-object v5

    .line 403
    :catch_3
    move-exception v0

    .line 404
    move-object p0, v0

    .line 405
    const-wide p1, -0x74cfffffc05L

    .line 406
    .line 407
    .line 408
    .line 409
    .line 410
    invoke-static {p1, p2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 411
    .line 412
    .line 413
    move-result-object p1

    .line 414
    new-instance p2, Ljava/lang/StringBuilder;

    .line 415
    .line 416
    const-wide v5, -0x766fffffc05L

    .line 417
    .line 418
    .line 419
    .line 420
    .line 421
    invoke-static {v5, v6, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 422
    .line 423
    .line 424
    move-result-object v0

    .line 425
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 426
    .line 427
    .line 428
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 429
    .line 430
    .line 431
    const-wide v0, -0x789fffffc05L

    .line 432
    .line 433
    .line 434
    .line 435
    .line 436
    invoke-static {v0, v1, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 437
    .line 438
    .line 439
    move-result-object v0

    .line 440
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 441
    .line 442
    .line 443
    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 444
    .line 445
    .line 446
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 447
    .line 448
    .line 449
    move-result-object p2

    .line 450
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 451
    .line 452
    .line 453
    :cond_7
    :goto_3
    return-object v2

    .line 454
    :catch_4
    move-exception v0

    .line 455
    move-object p0, v0

    .line 456
    const-wide p1, -0x623fffffc05L

    .line 457
    .line 458
    .line 459
    .line 460
    .line 461
    invoke-static {p1, p2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 462
    .line 463
    .line 464
    move-result-object p1

    .line 465
    const-wide v4, -0x63dfffffc05L

    .line 466
    .line 467
    .line 468
    .line 469
    .line 470
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 471
    .line 472
    .line 473
    move-result-object p2

    .line 474
    invoke-virtual {p2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 475
    .line 476
    .line 477
    move-result-object p2

    .line 478
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 479
    .line 480
    .line 481
    return-object v2

    .line 482
    :catch_5
    move-exception v0

    .line 483
    move-object p0, v0

    .line 484
    const-wide p1, -0x5fbfffffc05L

    .line 485
    .line 486
    .line 487
    .line 488
    .line 489
    invoke-static {p1, p2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 490
    .line 491
    .line 492
    move-result-object p1

    .line 493
    const-wide v4, -0x615fffffc05L

    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 499
    .line 500
    .line 501
    move-result-object p2

    .line 502
    invoke-virtual {p2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 503
    .line 504
    .line 505
    move-result-object p2

    .line 506
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 507
    .line 508
    .line 509
    return-object v2
.end method

.method public static b(I)Z
    .locals 21

    .line 1
    move/from16 v1, p0

    .line 2
    .line 3
    const/4 v2, 0x0

    .line 4
    if-gtz v1, :cond_0

    .line 5
    .line 6
    goto/16 :goto_23

    .line 7
    .line 8
    :cond_0
    const-wide v3, -0x3bcfffffc05L

    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    sget-object v5, Lab;->a:[Ljava/lang/String;

    .line 14
    .line 15
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const-wide v3, -0x3cafffffc05L

    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-nez v0, :cond_1

    .line 37
    .line 38
    goto/16 :goto_23

    .line 39
    .line 40
    :cond_1
    const-wide v3, -0x449fffffc05L

    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    const/4 v6, 0x3

    .line 46
    const/16 v7, 0x8

    .line 47
    .line 48
    const/4 v10, 0x1

    .line 49
    :try_start_0
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 54
    .line 55
    new-instance v4, Ljava/io/File;

    .line 56
    .line 57
    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    invoke-static {v4, v3}, Lc5;->n(Ljava/io/File;Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    const-wide v3, -0x458fffffc05L

    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    array-length v3, v0

    .line 78
    move v4, v2

    .line 79
    const-wide/16 v13, -0x1

    .line 80
    .line 81
    :goto_0
    if-ge v4, v3, :cond_8

    .line 82
    .line 83
    aget-object v15, v0, v4

    .line 84
    .line 85
    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v15
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_2

    .line 89
    const-wide/16 v16, 0x0

    .line 90
    .line 91
    const-wide v8, -0x45bfffffc05L

    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    :try_start_1
    invoke-static {v8, v9, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v8

    .line 100
    invoke-virtual {v15, v8, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v8

    .line 104
    array-length v9, v8

    .line 105
    if-lt v9, v7, :cond_7

    .line 106
    .line 107
    const-wide v11, -0x45ffffffc05L

    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    invoke-static {v11, v12, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v9

    .line 116
    const/4 v11, 0x7

    .line 117
    aget-object v11, v8, v11

    .line 118
    .line 119
    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 120
    .line 121
    .line 122
    move-result v9

    .line 123
    if-nez v9, :cond_2

    .line 124
    .line 125
    goto :goto_2

    .line 126
    :cond_2
    aget-object v9, v8, v6

    .line 127
    .line 128
    const/16 v11, 0x10

    .line 129
    .line 130
    invoke-static {v9, v11}, Ljava/lang/Integer;->parseUnsignedInt(Ljava/lang/String;I)I

    .line 131
    .line 132
    .line 133
    move-result v9

    .line 134
    const/4 v12, 0x4

    .line 135
    aget-object v12, v8, v12

    .line 136
    .line 137
    invoke-static {v12, v11}, Ljava/lang/Integer;->parseUnsignedInt(Ljava/lang/String;I)I

    .line 138
    .line 139
    .line 140
    move-result v12

    .line 141
    const/4 v15, 0x5

    .line 142
    aget-object v7, v8, v15

    .line 143
    .line 144
    invoke-static {v7, v11}, Ljava/lang/Integer;->parseUnsignedInt(Ljava/lang/String;I)I

    .line 145
    .line 146
    .line 147
    move-result v7

    .line 148
    const/high16 v11, 0x10000

    .line 149
    .line 150
    and-int/2addr v9, v11

    .line 151
    if-eqz v9, :cond_7

    .line 152
    .line 153
    if-eq v12, v10, :cond_3

    .line 154
    .line 155
    if-ne v12, v15, :cond_7

    .line 156
    .line 157
    :cond_3
    if-eq v7, v10, :cond_4

    .line 158
    .line 159
    goto :goto_2

    .line 160
    :cond_4
    const/4 v7, 0x6

    .line 161
    aget-object v7, v8, v7

    .line 162
    .line 163
    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 164
    .line 165
    .line 166
    move-result-wide v7
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 167
    cmp-long v9, v7, v16

    .line 168
    .line 169
    if-lez v9, :cond_6

    .line 170
    .line 171
    cmp-long v9, v13, v16

    .line 172
    .line 173
    if-lez v9, :cond_5

    .line 174
    .line 175
    goto :goto_1

    .line 176
    :cond_5
    move-wide v13, v7

    .line 177
    goto :goto_2

    .line 178
    :cond_6
    :goto_1
    const-wide/16 v11, -0x1

    .line 179
    .line 180
    goto :goto_5

    .line 181
    :catch_0
    move-exception v0

    .line 182
    goto :goto_4

    .line 183
    :catch_1
    move-exception v0

    .line 184
    goto :goto_4

    .line 185
    :cond_7
    :goto_2
    add-int/lit8 v4, v4, 0x1

    .line 186
    .line 187
    const/16 v7, 0x8

    .line 188
    .line 189
    goto :goto_0

    .line 190
    :catch_2
    move-exception v0

    .line 191
    :goto_3
    const-wide/16 v16, 0x0

    .line 192
    .line 193
    goto :goto_4

    .line 194
    :catch_3
    move-exception v0

    .line 195
    goto :goto_3

    .line 196
    :cond_8
    const-wide/16 v16, 0x0

    .line 197
    .line 198
    move-wide v11, v13

    .line 199
    goto :goto_5

    .line 200
    :goto_4
    const-wide v3, -0x470fffffc05L

    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v3

    .line 209
    const-wide v7, -0x48afffffc05L

    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v4

    .line 218
    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 219
    .line 220
    .line 221
    goto :goto_1

    .line 222
    :goto_5
    cmp-long v0, v11, v16

    .line 223
    .line 224
    if-gtz v0, :cond_9

    .line 225
    .line 226
    goto/16 :goto_23

    .line 227
    .line 228
    :cond_9
    new-instance v0, Ljava/io/File;

    .line 229
    .line 230
    const-wide v3, -0x5ccfffffc05L

    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v3

    .line 239
    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 240
    .line 241
    .line 242
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    .line 243
    .line 244
    .line 245
    move-result v0

    .line 246
    if-nez v0, :cond_b

    .line 247
    .line 248
    new-instance v0, Ljava/io/File;

    .line 249
    .line 250
    const-wide v7, -0x5e2fffffc05L

    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object v4

    .line 259
    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 260
    .line 261
    .line 262
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    .line 263
    .line 264
    .line 265
    move-result v0

    .line 266
    if-eqz v0, :cond_a

    .line 267
    .line 268
    goto :goto_6

    .line 269
    :cond_a
    move v0, v1

    .line 270
    move-wide/from16 v19, v11

    .line 271
    .line 272
    goto/16 :goto_18

    .line 273
    .line 274
    :cond_b
    :goto_6
    invoke-static {v1, v2}, La2;->g(IZ)Ly1;

    .line 275
    .line 276
    .line 277
    move-result-object v4

    .line 278
    if-nez v4, :cond_c

    .line 279
    .line 280
    const-wide v6, -0x840fffffc05L

    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 286
    .line 287
    .line 288
    move-result-object v0

    .line 289
    new-instance v4, Ljava/lang/StringBuilder;

    .line 290
    .line 291
    const-wide v6, -0x85afffffc05L

    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v6

    .line 300
    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 301
    .line 302
    .line 303
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 304
    .line 305
    .line 306
    const-wide v6, -0x867fffffc05L

    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object v1

    .line 315
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    .line 317
    .line 318
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 319
    .line 320
    .line 321
    move-result-object v1

    .line 322
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    .line 324
    .line 325
    move-wide/from16 v19, v11

    .line 326
    .line 327
    :goto_7
    const/4 v8, 0x0

    .line 328
    goto/16 :goto_17

    .line 329
    .line 330
    :cond_c
    const-wide v7, -0x796fffffc05L

    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    :try_start_2
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 336
    .line 337
    .line 338
    move-result-object v0

    .line 339
    invoke-static {v0}, Landroid/system/Os;->stat(Ljava/lang/String;)Landroid/system/StructStat;

    .line 340
    .line 341
    .line 342
    move-result-object v0
    :try_end_2
    .catch Landroid/system/ErrnoException; {:try_start_2 .. :try_end_2} :catch_4

    .line 343
    goto :goto_9

    .line 344
    :catch_4
    move-exception v0

    .line 345
    iget v7, v0, Landroid/system/ErrnoException;->errno:I

    .line 346
    .line 347
    sget v8, Landroid/system/OsConstants;->ENOENT:I

    .line 348
    .line 349
    if-ne v7, v8, :cond_d

    .line 350
    .line 351
    const-wide v7, -0x7a8fffffc05L

    .line 352
    .line 353
    .line 354
    .line 355
    .line 356
    :try_start_3
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 357
    .line 358
    .line 359
    move-result-object v0

    .line 360
    invoke-static {v0}, Landroid/system/Os;->stat(Ljava/lang/String;)Landroid/system/StructStat;

    .line 361
    .line 362
    .line 363
    move-result-object v0
    :try_end_3
    .catch Landroid/system/ErrnoException; {:try_start_3 .. :try_end_3} :catch_5

    .line 364
    goto :goto_9

    .line 365
    :catch_5
    move-exception v0

    .line 366
    const-wide v7, -0x7b1fffffc05L

    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 372
    .line 373
    .line 374
    move-result-object v7

    .line 375
    const-wide v8, -0x7cbfffffc05L

    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    invoke-static {v8, v9, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 381
    .line 382
    .line 383
    move-result-object v8

    .line 384
    invoke-static {v7, v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 385
    .line 386
    .line 387
    goto :goto_8

    .line 388
    :cond_d
    const-wide v7, -0x7e3fffffc05L

    .line 389
    .line 390
    .line 391
    .line 392
    .line 393
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 394
    .line 395
    .line 396
    move-result-object v7

    .line 397
    const-wide v8, -0x7fdfffffc05L

    .line 398
    .line 399
    .line 400
    .line 401
    .line 402
    invoke-static {v8, v9, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 403
    .line 404
    .line 405
    move-result-object v8

    .line 406
    invoke-static {v7, v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 407
    .line 408
    .line 409
    :goto_8
    const/4 v0, 0x0

    .line 410
    :goto_9
    if-nez v0, :cond_e

    .line 411
    .line 412
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 413
    .line 414
    :goto_a
    move-object/from16 v17, v4

    .line 415
    .line 416
    move-wide/from16 v19, v11

    .line 417
    .line 418
    goto/16 :goto_11

    .line 419
    .line 420
    :cond_e
    new-instance v7, Ljava/io/File;

    .line 421
    .line 422
    const-wide v8, -0x81efffffc05L

    .line 423
    .line 424
    .line 425
    .line 426
    .line 427
    invoke-static {v8, v9, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 428
    .line 429
    .line 430
    move-result-object v8

    .line 431
    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 432
    .line 433
    .line 434
    invoke-virtual {v7}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 435
    .line 436
    .line 437
    move-result-object v7

    .line 438
    if-nez v7, :cond_f

    .line 439
    .line 440
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 441
    .line 442
    goto :goto_a

    .line 443
    :cond_f
    new-instance v8, Ljava/util/LinkedList;

    .line 444
    .line 445
    invoke-direct {v8}, Ljava/util/LinkedList;-><init>()V

    .line 446
    .line 447
    .line 448
    array-length v9, v7

    .line 449
    move v13, v2

    .line 450
    :goto_b
    if-ge v13, v9, :cond_17

    .line 451
    .line 452
    aget-object v14, v7, v13

    .line 453
    .line 454
    :try_start_4
    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 455
    .line 456
    .line 457
    move-result-object v14

    .line 458
    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 459
    .line 460
    .line 461
    move-result v14
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_7

    .line 462
    new-instance v15, Ljava/lang/StringBuilder;

    .line 463
    .line 464
    move-object/from16 v17, v4

    .line 465
    .line 466
    const-wide v3, -0x824fffffc05L

    .line 467
    .line 468
    .line 469
    .line 470
    .line 471
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 472
    .line 473
    .line 474
    move-result-object v3

    .line 475
    invoke-direct {v15, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 476
    .line 477
    .line 478
    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 479
    .line 480
    .line 481
    const-wide v3, -0x82bfffffc05L

    .line 482
    .line 483
    .line 484
    .line 485
    .line 486
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 487
    .line 488
    .line 489
    move-result-object v3

    .line 490
    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 491
    .line 492
    .line 493
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 494
    .line 495
    .line 496
    move-result-object v3

    .line 497
    :try_start_5
    invoke-static {v3}, Landroid/system/Os;->stat(Ljava/lang/String;)Landroid/system/StructStat;

    .line 498
    .line 499
    .line 500
    move-result-object v3
    :try_end_5
    .catch Landroid/system/ErrnoException; {:try_start_5 .. :try_end_5} :catch_6

    .line 501
    move-object v15, v7

    .line 502
    iget-wide v6, v3, Landroid/system/StructStat;->st_dev:J

    .line 503
    .line 504
    move-wide/from16 v19, v11

    .line 505
    .line 506
    iget-wide v10, v0, Landroid/system/StructStat;->st_dev:J

    .line 507
    .line 508
    cmp-long v6, v6, v10

    .line 509
    .line 510
    if-nez v6, :cond_16

    .line 511
    .line 512
    iget-wide v6, v3, Landroid/system/StructStat;->st_ino:J

    .line 513
    .line 514
    iget-wide v10, v0, Landroid/system/StructStat;->st_ino:J

    .line 515
    .line 516
    cmp-long v3, v6, v10

    .line 517
    .line 518
    if-eqz v3, :cond_10

    .line 519
    .line 520
    goto/16 :goto_10

    .line 521
    .line 522
    :cond_10
    :try_start_6
    new-instance v3, Ljava/lang/StringBuilder;

    .line 523
    .line 524
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 525
    .line 526
    .line 527
    const-wide v6, -0x830fffffc05L

    .line 528
    .line 529
    .line 530
    .line 531
    .line 532
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 533
    .line 534
    .line 535
    move-result-object v6

    .line 536
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 537
    .line 538
    .line 539
    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 540
    .line 541
    .line 542
    const-wide v6, -0x837fffffc05L

    .line 543
    .line 544
    .line 545
    .line 546
    .line 547
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 548
    .line 549
    .line 550
    move-result-object v6

    .line 551
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 552
    .line 553
    .line 554
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 555
    .line 556
    .line 557
    move-result-object v3

    .line 558
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 559
    .line 560
    new-instance v7, Ljava/io/File;

    .line 561
    .line 562
    invoke-direct {v7, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 563
    .line 564
    .line 565
    invoke-static {v7, v6}, Lc5;->n(Ljava/io/File;Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 566
    .line 567
    .line 568
    move-result-object v3
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_8

    .line 569
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 570
    .line 571
    .line 572
    move-result v6

    .line 573
    move v7, v2

    .line 574
    :goto_c
    if-ge v7, v6, :cond_12

    .line 575
    .line 576
    invoke-virtual {v3, v7}, Ljava/lang/String;->codePointAt(I)I

    .line 577
    .line 578
    .line 579
    move-result v10

    .line 580
    invoke-static {v10}, Ljava/lang/Character;->isWhitespace(I)Z

    .line 581
    .line 582
    .line 583
    move-result v11

    .line 584
    if-nez v11, :cond_11

    .line 585
    .line 586
    goto :goto_d

    .line 587
    :cond_11
    invoke-static {v10}, Ljava/lang/Character;->charCount(I)I

    .line 588
    .line 589
    .line 590
    move-result v10

    .line 591
    add-int/2addr v7, v10

    .line 592
    goto :goto_c

    .line 593
    :cond_12
    :goto_d
    if-le v6, v7, :cond_14

    .line 594
    .line 595
    invoke-static {v3, v6}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    .line 596
    .line 597
    .line 598
    move-result v10

    .line 599
    invoke-static {v10}, Ljava/lang/Character;->isWhitespace(I)Z

    .line 600
    .line 601
    .line 602
    move-result v11

    .line 603
    if-nez v11, :cond_13

    .line 604
    .line 605
    goto :goto_e

    .line 606
    :cond_13
    invoke-static {v10}, Ljava/lang/Character;->charCount(I)I

    .line 607
    .line 608
    .line 609
    move-result v10

    .line 610
    sub-int/2addr v6, v10

    .line 611
    goto :goto_d

    .line 612
    :cond_14
    :goto_e
    invoke-virtual {v3, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 613
    .line 614
    .line 615
    move-result-object v3

    .line 616
    const-wide v6, -0x83dfffffc05L

    .line 617
    .line 618
    .line 619
    .line 620
    .line 621
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 622
    .line 623
    .line 624
    move-result-object v6

    .line 625
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 626
    .line 627
    .line 628
    move-result v3

    .line 629
    if-nez v3, :cond_15

    .line 630
    .line 631
    goto :goto_10

    .line 632
    :cond_15
    const/4 v3, 0x1

    .line 633
    invoke-static {v14, v3}, La2;->g(IZ)Ly1;

    .line 634
    .line 635
    .line 636
    move-result-object v6

    .line 637
    if-eqz v6, :cond_16

    .line 638
    .line 639
    invoke-virtual {v8, v6}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 640
    .line 641
    .line 642
    goto :goto_10

    .line 643
    :catch_6
    :goto_f
    move-object v15, v7

    .line 644
    move-wide/from16 v19, v11

    .line 645
    .line 646
    goto :goto_10

    .line 647
    :catch_7
    move-object/from16 v17, v4

    .line 648
    .line 649
    goto :goto_f

    .line 650
    :catch_8
    :cond_16
    :goto_10
    add-int/lit8 v13, v13, 0x1

    .line 651
    .line 652
    move-object v7, v15

    .line 653
    move-object/from16 v4, v17

    .line 654
    .line 655
    move-wide/from16 v11, v19

    .line 656
    .line 657
    const/4 v6, 0x3

    .line 658
    const/4 v10, 0x1

    .line 659
    goto/16 :goto_b

    .line 660
    .line 661
    :cond_17
    move-object/from16 v17, v4

    .line 662
    .line 663
    move-wide/from16 v19, v11

    .line 664
    .line 665
    move-object v0, v8

    .line 666
    :goto_11
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 667
    .line 668
    .line 669
    move-result v3

    .line 670
    if-eqz v3, :cond_18

    .line 671
    .line 672
    const-wide v0, -0x86ffffffc05L

    .line 673
    .line 674
    .line 675
    .line 676
    .line 677
    invoke-static {v0, v1, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 678
    .line 679
    .line 680
    move-result-object v0

    .line 681
    const-wide v3, -0x889fffffc05L

    .line 682
    .line 683
    .line 684
    .line 685
    .line 686
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 687
    .line 688
    .line 689
    move-result-object v1

    .line 690
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 691
    .line 692
    .line 693
    goto/16 :goto_7

    .line 694
    .line 695
    :cond_18
    move-object/from16 v3, v17

    .line 696
    .line 697
    :goto_12
    if-eqz v3, :cond_22

    .line 698
    .line 699
    iget-object v6, v3, Ly1;->c:Lx1;

    .line 700
    .line 701
    iget v6, v6, Lx1;->b:I

    .line 702
    .line 703
    if-eqz v6, :cond_22

    .line 704
    .line 705
    const-wide v7, -0x89dfffffc05L

    .line 706
    .line 707
    .line 708
    .line 709
    .line 710
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 711
    .line 712
    .line 713
    const-wide v7, -0x8b7fffffc05L

    .line 714
    .line 715
    .line 716
    .line 717
    .line 718
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 719
    .line 720
    .line 721
    invoke-virtual {v3}, Ly1;->toString()Ljava/lang/String;

    .line 722
    .line 723
    .line 724
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 725
    .line 726
    .line 727
    move-result-object v7

    .line 728
    :cond_19
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 729
    .line 730
    .line 731
    move-result v8

    .line 732
    if-eqz v8, :cond_21

    .line 733
    .line 734
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 735
    .line 736
    .line 737
    move-result-object v8

    .line 738
    check-cast v8, Ly1;

    .line 739
    .line 740
    move v4, v2

    .line 741
    move v9, v4

    .line 742
    :goto_13
    const/4 v10, 0x3

    .line 743
    if-ge v4, v10, :cond_20

    .line 744
    .line 745
    iget-object v9, v3, Ly1;->a:Ljava/util/ArrayList;

    .line 746
    .line 747
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 748
    .line 749
    .line 750
    move-result-object v9

    .line 751
    check-cast v9, Lv1;

    .line 752
    .line 753
    iget-object v11, v8, Ly1;->a:Ljava/util/ArrayList;

    .line 754
    .line 755
    iget-object v12, v8, Ly1;->b:Lv1;

    .line 756
    .line 757
    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 758
    .line 759
    .line 760
    move-result-object v11

    .line 761
    check-cast v11, Lv1;

    .line 762
    .line 763
    if-eqz v9, :cond_1f

    .line 764
    .line 765
    iget-object v13, v9, Lv1;->a:Lw1;

    .line 766
    .line 767
    if-nez v11, :cond_1a

    .line 768
    .line 769
    goto :goto_15

    .line 770
    :cond_1a
    iget-object v14, v11, Lv1;->a:Lw1;

    .line 771
    .line 772
    sget-object v15, Lw1;->a:Lw1;

    .line 773
    .line 774
    if-ne v13, v15, :cond_1b

    .line 775
    .line 776
    if-ne v14, v15, :cond_1b

    .line 777
    .line 778
    if-eqz v12, :cond_1b

    .line 779
    .line 780
    iget-object v15, v9, Lv1;->d:Ljava/lang/String;

    .line 781
    .line 782
    iget-object v10, v12, Lv1;->d:Ljava/lang/String;

    .line 783
    .line 784
    invoke-virtual {v15, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 785
    .line 786
    .line 787
    move-result v10

    .line 788
    if-eqz v10, :cond_1b

    .line 789
    .line 790
    iget v10, v9, Lv1;->c:I

    .line 791
    .line 792
    iget v12, v12, Lv1;->c:I

    .line 793
    .line 794
    if-eq v10, v12, :cond_1c

    .line 795
    .line 796
    :cond_1b
    sget-object v10, Lw1;->c:Lw1;

    .line 797
    .line 798
    if-ne v13, v10, :cond_1d

    .line 799
    .line 800
    if-ne v14, v10, :cond_1d

    .line 801
    .line 802
    iget-wide v9, v9, Lv1;->b:J

    .line 803
    .line 804
    iget-wide v11, v11, Lv1;->b:J

    .line 805
    .line 806
    cmp-long v9, v9, v11

    .line 807
    .line 808
    if-nez v9, :cond_1d

    .line 809
    .line 810
    :cond_1c
    const/4 v9, 0x1

    .line 811
    goto :goto_14

    .line 812
    :cond_1d
    move v9, v2

    .line 813
    :goto_14
    if-nez v9, :cond_1e

    .line 814
    .line 815
    const-wide v10, -0x8e4fffffc05L

    .line 816
    .line 817
    .line 818
    .line 819
    .line 820
    invoke-static {v10, v11, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 821
    .line 822
    .line 823
    move-result-object v4

    .line 824
    new-instance v10, Ljava/lang/StringBuilder;

    .line 825
    .line 826
    const-wide v11, -0x8fefffffc05L

    .line 827
    .line 828
    .line 829
    .line 830
    .line 831
    invoke-static {v11, v12, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 832
    .line 833
    .line 834
    move-result-object v11

    .line 835
    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 836
    .line 837
    .line 838
    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 839
    .line 840
    .line 841
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 842
    .line 843
    .line 844
    move-result-object v10

    .line 845
    invoke-static {v4, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 846
    .line 847
    .line 848
    goto :goto_16

    .line 849
    :cond_1e
    add-int/lit8 v4, v4, 0x1

    .line 850
    .line 851
    goto :goto_13

    .line 852
    :cond_1f
    :goto_15
    const-wide v9, -0x8bcfffffc05L

    .line 853
    .line 854
    .line 855
    .line 856
    .line 857
    invoke-static {v9, v10, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 858
    .line 859
    .line 860
    move-result-object v4

    .line 861
    new-instance v9, Ljava/lang/StringBuilder;

    .line 862
    .line 863
    const-wide v10, -0x8d6fffffc05L

    .line 864
    .line 865
    .line 866
    .line 867
    .line 868
    invoke-static {v10, v11, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 869
    .line 870
    .line 871
    move-result-object v10

    .line 872
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 873
    .line 874
    .line 875
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 876
    .line 877
    .line 878
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 879
    .line 880
    .line 881
    move-result-object v9

    .line 882
    invoke-static {v4, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 883
    .line 884
    .line 885
    move v9, v2

    .line 886
    :cond_20
    :goto_16
    if-eqz v9, :cond_19

    .line 887
    .line 888
    const-wide v0, -0x90cfffffc05L

    .line 889
    .line 890
    .line 891
    .line 892
    .line 893
    invoke-static {v0, v1, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 894
    .line 895
    .line 896
    const-wide v0, -0x926fffffc05L

    .line 897
    .line 898
    .line 899
    .line 900
    .line 901
    invoke-static {v0, v1, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 902
    .line 903
    .line 904
    const-wide v0, -0x933fffffc05L

    .line 905
    .line 906
    .line 907
    .line 908
    .line 909
    invoke-static {v0, v1, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 910
    .line 911
    .line 912
    invoke-virtual {v3}, Ly1;->toString()Ljava/lang/String;

    .line 913
    .line 914
    .line 915
    const-wide v0, -0x949fffffc05L

    .line 916
    .line 917
    .line 918
    .line 919
    .line 920
    invoke-static {v0, v1, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 921
    .line 922
    .line 923
    invoke-static {v8}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 924
    .line 925
    .line 926
    goto :goto_17

    .line 927
    :cond_21
    invoke-static {v6, v2}, La2;->g(IZ)Ly1;

    .line 928
    .line 929
    .line 930
    move-result-object v3

    .line 931
    goto/16 :goto_12

    .line 932
    .line 933
    :cond_22
    const-wide v3, -0x956fffffc05L

    .line 934
    .line 935
    .line 936
    .line 937
    .line 938
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 939
    .line 940
    .line 941
    move-result-object v3

    .line 942
    new-instance v4, Ljava/lang/StringBuilder;

    .line 943
    .line 944
    const-wide v6, -0x970fffffc05L

    .line 945
    .line 946
    .line 947
    .line 948
    .line 949
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 950
    .line 951
    .line 952
    move-result-object v6

    .line 953
    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 954
    .line 955
    .line 956
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 957
    .line 958
    .line 959
    const-wide v6, -0x988fffffc05L

    .line 960
    .line 961
    .line 962
    .line 963
    .line 964
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 965
    .line 966
    .line 967
    move-result-object v1

    .line 968
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 969
    .line 970
    .line 971
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 972
    .line 973
    .line 974
    move-result v0

    .line 975
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 976
    .line 977
    .line 978
    const-wide v0, -0x98dfffffc05L

    .line 979
    .line 980
    .line 981
    .line 982
    .line 983
    invoke-static {v0, v1, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 984
    .line 985
    .line 986
    move-result-object v0

    .line 987
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 988
    .line 989
    .line 990
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 991
    .line 992
    .line 993
    move-result-object v0

    .line 994
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 995
    .line 996
    .line 997
    goto/16 :goto_7

    .line 998
    .line 999
    :goto_17
    if-nez v8, :cond_23

    .line 1000
    .line 1001
    const-wide v0, -0x3d2fffffc05L

    .line 1002
    .line 1003
    .line 1004
    .line 1005
    .line 1006
    invoke-static {v0, v1, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1007
    .line 1008
    .line 1009
    const-wide v0, -0x3ecfffffc05L

    .line 1010
    .line 1011
    .line 1012
    .line 1013
    .line 1014
    invoke-static {v0, v1, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1015
    .line 1016
    .line 1017
    return v2

    .line 1018
    :cond_23
    iget-object v0, v8, Ly1;->c:Lx1;

    .line 1019
    .line 1020
    iget v0, v0, Lx1;->a:I

    .line 1021
    .line 1022
    :goto_18
    const/4 v3, 0x0

    .line 1023
    :goto_19
    if-lez v0, :cond_32

    .line 1024
    .line 1025
    invoke-static {v0}, La2;->e(I)Lx1;

    .line 1026
    .line 1027
    .line 1028
    move-result-object v0

    .line 1029
    if-nez v0, :cond_24

    .line 1030
    .line 1031
    goto/16 :goto_23

    .line 1032
    .line 1033
    :cond_24
    iget v1, v0, Lx1;->b:I

    .line 1034
    .line 1035
    if-nez v1, :cond_31

    .line 1036
    .line 1037
    iget v0, v0, Lx1;->a:I

    .line 1038
    .line 1039
    const/4 v1, 0x1

    .line 1040
    if-ne v0, v1, :cond_30

    .line 1041
    .line 1042
    if-eqz v3, :cond_30

    .line 1043
    .line 1044
    iget v1, v3, Lx1;->a:I

    .line 1045
    .line 1046
    :try_start_7
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1047
    .line 1048
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1049
    .line 1050
    .line 1051
    const-wide v3, -0x400fffffc05L

    .line 1052
    .line 1053
    .line 1054
    .line 1055
    .line 1056
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1057
    .line 1058
    .line 1059
    move-result-object v3

    .line 1060
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1061
    .line 1062
    .line 1063
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1064
    .line 1065
    .line 1066
    const-wide v3, -0x407fffffc05L

    .line 1067
    .line 1068
    .line 1069
    .line 1070
    .line 1071
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1072
    .line 1073
    .line 1074
    move-result-object v3

    .line 1075
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1076
    .line 1077
    .line 1078
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1079
    .line 1080
    .line 1081
    move-result-object v0

    .line 1082
    invoke-static {v0}, Landroid/system/Os;->stat(Ljava/lang/String;)Landroid/system/StructStat;

    .line 1083
    .line 1084
    .line 1085
    move-result-object v0

    .line 1086
    sget-object v3, La2;->a:[Ljava/lang/String;

    .line 1087
    .line 1088
    array-length v4, v3

    .line 1089
    move v6, v2

    .line 1090
    :goto_1a
    if-ge v6, v4, :cond_30

    .line 1091
    .line 1092
    aget-object v7, v3, v6
    :try_end_7
    .catch Landroid/system/ErrnoException; {:try_start_7 .. :try_end_7} :catch_c

    .line 1093
    .line 1094
    :try_start_8
    invoke-static {v7}, Landroid/system/Os;->stat(Ljava/lang/String;)Landroid/system/StructStat;

    .line 1095
    .line 1096
    .line 1097
    move-result-object v7

    .line 1098
    iget-wide v8, v0, Landroid/system/StructStat;->st_dev:J

    .line 1099
    .line 1100
    iget-wide v10, v7, Landroid/system/StructStat;->st_dev:J

    .line 1101
    .line 1102
    cmp-long v8, v8, v10

    .line 1103
    .line 1104
    if-nez v8, :cond_2f

    .line 1105
    .line 1106
    iget-wide v8, v0, Landroid/system/StructStat;->st_ino:J

    .line 1107
    .line 1108
    iget-wide v10, v7, Landroid/system/StructStat;->st_ino:J
    :try_end_8
    .catch Landroid/system/ErrnoException; {:try_start_8 .. :try_end_8} :catch_b

    .line 1109
    .line 1110
    cmp-long v7, v8, v10

    .line 1111
    .line 1112
    if-nez v7, :cond_2f

    .line 1113
    .line 1114
    new-instance v0, Ljava/util/HashSet;

    .line 1115
    .line 1116
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1117
    .line 1118
    .line 1119
    new-instance v3, Ljava/io/File;

    .line 1120
    .line 1121
    new-instance v4, Ljava/lang/StringBuilder;

    .line 1122
    .line 1123
    const-wide v6, -0x4aefffffc05L

    .line 1124
    .line 1125
    .line 1126
    .line 1127
    .line 1128
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1129
    .line 1130
    .line 1131
    move-result-object v6

    .line 1132
    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1133
    .line 1134
    .line 1135
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1136
    .line 1137
    .line 1138
    const-wide v6, -0x4b5fffffc05L

    .line 1139
    .line 1140
    .line 1141
    .line 1142
    .line 1143
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1144
    .line 1145
    .line 1146
    move-result-object v6

    .line 1147
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1148
    .line 1149
    .line 1150
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1151
    .line 1152
    .line 1153
    move-result-object v4

    .line 1154
    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1155
    .line 1156
    .line 1157
    invoke-virtual {v3}, Ljava/io/File;->list()[Ljava/lang/String;

    .line 1158
    .line 1159
    .line 1160
    move-result-object v4

    .line 1161
    if-nez v4, :cond_25

    .line 1162
    .line 1163
    goto :goto_1d

    .line 1164
    :cond_25
    array-length v6, v4

    .line 1165
    move v7, v2

    .line 1166
    :goto_1b
    if-ge v7, v6, :cond_28

    .line 1167
    .line 1168
    aget-object v8, v4, v7

    .line 1169
    .line 1170
    :try_start_9
    new-instance v9, Ljava/io/File;

    .line 1171
    .line 1172
    invoke-direct {v9, v3, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1173
    .line 1174
    .line 1175
    invoke-virtual {v9}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 1176
    .line 1177
    .line 1178
    move-result-object v8

    .line 1179
    invoke-static {v8}, Landroid/system/Os;->readlink(Ljava/lang/String;)Ljava/lang/String;

    .line 1180
    .line 1181
    .line 1182
    move-result-object v8

    .line 1183
    const-wide v9, -0x4b9fffffc05L

    .line 1184
    .line 1185
    .line 1186
    .line 1187
    .line 1188
    invoke-static {v9, v10, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1189
    .line 1190
    .line 1191
    move-result-object v9

    .line 1192
    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 1193
    .line 1194
    .line 1195
    move-result v9

    .line 1196
    if-eqz v9, :cond_26

    .line 1197
    .line 1198
    const-wide v9, -0x4c2fffffc05L

    .line 1199
    .line 1200
    .line 1201
    .line 1202
    .line 1203
    invoke-static {v9, v10, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1204
    .line 1205
    .line 1206
    move-result-object v9

    .line 1207
    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 1208
    .line 1209
    .line 1210
    move-result v9

    .line 1211
    if-nez v9, :cond_27

    .line 1212
    .line 1213
    :catch_9
    :cond_26
    const/16 v10, 0x8

    .line 1214
    .line 1215
    goto :goto_1c

    .line 1216
    :cond_27
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    .line 1217
    .line 1218
    .line 1219
    move-result v9
    :try_end_9
    .catch Landroid/system/ErrnoException; {:try_start_9 .. :try_end_9} :catch_9
    .catch Ljava/lang/NumberFormatException; {:try_start_9 .. :try_end_9} :catch_9

    .line 1220
    const/16 v18, 0x1

    .line 1221
    .line 1222
    add-int/lit8 v9, v9, -0x1

    .line 1223
    .line 1224
    const/16 v10, 0x8

    .line 1225
    .line 1226
    :try_start_a
    invoke-virtual {v8, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 1227
    .line 1228
    .line 1229
    move-result-object v8

    .line 1230
    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 1231
    .line 1232
    .line 1233
    move-result-wide v8

    .line 1234
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1235
    .line 1236
    .line 1237
    move-result-object v8

    .line 1238
    invoke-virtual {v0, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_a
    .catch Landroid/system/ErrnoException; {:try_start_a .. :try_end_a} :catch_a
    .catch Ljava/lang/NumberFormatException; {:try_start_a .. :try_end_a} :catch_a

    .line 1239
    .line 1240
    .line 1241
    :catch_a
    :goto_1c
    add-int/lit8 v7, v7, 0x1

    .line 1242
    .line 1243
    goto :goto_1b

    .line 1244
    :cond_28
    :goto_1d
    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1245
    .line 1246
    .line 1247
    move-result-object v3

    .line 1248
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 1249
    .line 1250
    .line 1251
    move-result v3

    .line 1252
    if-eqz v3, :cond_30

    .line 1253
    .line 1254
    new-instance v3, Ljava/io/File;

    .line 1255
    .line 1256
    const-wide v6, -0x4c4fffffc05L

    .line 1257
    .line 1258
    .line 1259
    .line 1260
    .line 1261
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1262
    .line 1263
    .line 1264
    move-result-object v4

    .line 1265
    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1266
    .line 1267
    .line 1268
    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 1269
    .line 1270
    .line 1271
    move-result-object v3

    .line 1272
    if-eqz v3, :cond_2a

    .line 1273
    .line 1274
    array-length v4, v3

    .line 1275
    move v6, v2

    .line 1276
    :goto_1e
    if-ge v6, v4, :cond_2a

    .line 1277
    .line 1278
    aget-object v7, v3, v6

    .line 1279
    .line 1280
    new-instance v8, Ljava/io/File;

    .line 1281
    .line 1282
    const-wide v9, -0x4d3fffffc05L

    .line 1283
    .line 1284
    .line 1285
    .line 1286
    .line 1287
    invoke-static {v9, v10, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1288
    .line 1289
    .line 1290
    move-result-object v9

    .line 1291
    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1292
    .line 1293
    .line 1294
    invoke-static {v8}, La2;->c(Ljava/io/File;)Z

    .line 1295
    .line 1296
    .line 1297
    move-result v7

    .line 1298
    if-eqz v7, :cond_29

    .line 1299
    .line 1300
    const/4 v3, 0x1

    .line 1301
    goto :goto_1f

    .line 1302
    :cond_29
    add-int/lit8 v6, v6, 0x1

    .line 1303
    .line 1304
    goto :goto_1e

    .line 1305
    :cond_2a
    new-instance v3, Ljava/io/File;

    .line 1306
    .line 1307
    const-wide v6, -0x4d9fffffc05L

    .line 1308
    .line 1309
    .line 1310
    .line 1311
    .line 1312
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1313
    .line 1314
    .line 1315
    move-result-object v4

    .line 1316
    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1317
    .line 1318
    .line 1319
    invoke-static {v3}, La2;->c(Ljava/io/File;)Z

    .line 1320
    .line 1321
    .line 1322
    move-result v3

    .line 1323
    :goto_1f
    if-nez v3, :cond_2e

    .line 1324
    .line 1325
    new-instance v3, Ljava/util/ArrayList;

    .line 1326
    .line 1327
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1328
    .line 1329
    .line 1330
    new-instance v4, Ljava/io/File;

    .line 1331
    .line 1332
    new-instance v6, Ljava/lang/StringBuilder;

    .line 1333
    .line 1334
    const-wide v7, -0x514fffffc05L

    .line 1335
    .line 1336
    .line 1337
    .line 1338
    .line 1339
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1340
    .line 1341
    .line 1342
    move-result-object v7

    .line 1343
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1344
    .line 1345
    .line 1346
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1347
    .line 1348
    .line 1349
    const-wide v7, -0x51bfffffc05L

    .line 1350
    .line 1351
    .line 1352
    .line 1353
    .line 1354
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1355
    .line 1356
    .line 1357
    move-result-object v7

    .line 1358
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1359
    .line 1360
    .line 1361
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1362
    .line 1363
    .line 1364
    move-result-object v6

    .line 1365
    invoke-direct {v4, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1366
    .line 1367
    .line 1368
    invoke-static {v4, v2, v3}, La2;->f(Ljava/io/File;ZLjava/util/ArrayList;)V

    .line 1369
    .line 1370
    .line 1371
    new-instance v4, Ljava/io/File;

    .line 1372
    .line 1373
    new-instance v6, Ljava/lang/StringBuilder;

    .line 1374
    .line 1375
    const-wide v7, -0x524fffffc05L

    .line 1376
    .line 1377
    .line 1378
    .line 1379
    .line 1380
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1381
    .line 1382
    .line 1383
    move-result-object v7

    .line 1384
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1385
    .line 1386
    .line 1387
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1388
    .line 1389
    .line 1390
    const-wide v7, -0x52bfffffc05L

    .line 1391
    .line 1392
    .line 1393
    .line 1394
    .line 1395
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1396
    .line 1397
    .line 1398
    move-result-object v5

    .line 1399
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1400
    .line 1401
    .line 1402
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1403
    .line 1404
    .line 1405
    move-result-object v5

    .line 1406
    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1407
    .line 1408
    .line 1409
    const/4 v7, 0x1

    .line 1410
    invoke-static {v4, v7, v3}, La2;->f(Ljava/io/File;ZLjava/util/ArrayList;)V

    .line 1411
    .line 1412
    .line 1413
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 1414
    .line 1415
    .line 1416
    move-result v4

    .line 1417
    move v5, v2

    .line 1418
    :cond_2b
    :goto_20
    if-ge v5, v4, :cond_2d

    .line 1419
    .line 1420
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1421
    .line 1422
    .line 1423
    move-result-object v6

    .line 1424
    add-int/lit8 v5, v5, 0x1

    .line 1425
    .line 1426
    check-cast v6, Lz1;

    .line 1427
    .line 1428
    iget-wide v8, v6, Lz1;->c:J

    .line 1429
    .line 1430
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1431
    .line 1432
    .line 1433
    move-result-object v8

    .line 1434
    invoke-virtual {v0, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 1435
    .line 1436
    .line 1437
    move-result v8

    .line 1438
    if-eqz v8, :cond_2b

    .line 1439
    .line 1440
    iget-object v8, v6, Lz1;->b:Ljava/net/InetSocketAddress;

    .line 1441
    .line 1442
    invoke-virtual {v8}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    .line 1443
    .line 1444
    .line 1445
    move-result-object v8

    .line 1446
    invoke-virtual {v8}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    .line 1447
    .line 1448
    .line 1449
    move-result v8

    .line 1450
    if-eqz v8, :cond_2c

    .line 1451
    .line 1452
    goto :goto_20

    .line 1453
    :cond_2c
    invoke-interface {v3}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 1454
    .line 1455
    .line 1456
    move-result-object v8

    .line 1457
    new-instance v9, Lu1;

    .line 1458
    .line 1459
    invoke-direct {v9, v6, v2}, Lu1;-><init>(Ljava/lang/Object;B)V

    .line 1460
    .line 1461
    .line 1462
    invoke-interface {v8, v9}, Ljava/util/stream/Stream;->noneMatch(Ljava/util/function/Predicate;)Z

    .line 1463
    .line 1464
    .line 1465
    move-result v6

    .line 1466
    if-eqz v6, :cond_2b

    .line 1467
    .line 1468
    goto :goto_21

    .line 1469
    :cond_2d
    invoke-static {v1}, La/hv;->a(I)Z

    .line 1470
    .line 1471
    .line 1472
    move-result v0

    .line 1473
    if-eqz v0, :cond_30

    .line 1474
    .line 1475
    goto :goto_21

    .line 1476
    :cond_2e
    const/4 v7, 0x1

    .line 1477
    :goto_21
    move v2, v7

    .line 1478
    goto :goto_22

    .line 1479
    :catch_b
    :cond_2f
    const/4 v7, 0x1

    .line 1480
    const/16 v10, 0x8

    .line 1481
    .line 1482
    add-int/lit8 v6, v6, 0x1

    .line 1483
    .line 1484
    goto/16 :goto_1a

    .line 1485
    .line 1486
    :catch_c
    move-exception v0

    .line 1487
    const-wide v3, -0x40cfffffc05L

    .line 1488
    .line 1489
    .line 1490
    .line 1491
    .line 1492
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1493
    .line 1494
    .line 1495
    move-result-object v3

    .line 1496
    new-instance v4, Ljava/lang/StringBuilder;

    .line 1497
    .line 1498
    const-wide v6, -0x426fffffc05L

    .line 1499
    .line 1500
    .line 1501
    .line 1502
    .line 1503
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1504
    .line 1505
    .line 1506
    move-result-object v5

    .line 1507
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1508
    .line 1509
    .line 1510
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1511
    .line 1512
    .line 1513
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1514
    .line 1515
    .line 1516
    move-result-object v1

    .line 1517
    invoke-static {v3, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1518
    .line 1519
    .line 1520
    :cond_30
    :goto_22
    return v2

    .line 1521
    :cond_31
    move-object v3, v0

    .line 1522
    move v0, v1

    .line 1523
    goto/16 :goto_19

    .line 1524
    .line 1525
    :cond_32
    :goto_23
    return v2
.end method

.method public static c(Ljava/io/File;)Z
    .locals 3

    .line 1
    :try_start_0
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 2
    .line 3
    invoke-static {p0, v0}, Lc5;->n(Ljava/io/File;Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 12
    .line 13
    const-wide v1, -0x4fffffffc05L

    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-nez v1, :cond_0

    .line 27
    .line 28
    const-wide v1, -0x50afffffc05L

    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 38
    .line 39
    .line 40
    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    if-eqz p0, :cond_1

    .line 42
    .line 43
    :cond_0
    const/4 p0, 0x1

    .line 44
    return p0

    .line 45
    :catch_0
    :cond_1
    const/4 p0, 0x0

    .line 46
    return p0
.end method

.method public static d(Ljava/lang/String;Z)Ljava/net/InetSocketAddress;
    .locals 12

    .line 1
    const/16 v0, 0x3a

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    const/16 v1, 0x20

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/16 v1, 0x8

    .line 13
    .line 14
    :goto_0
    if-ne v0, v1, :cond_5

    .line 15
    .line 16
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    add-int/lit8 v1, v1, 0x5

    .line 21
    .line 22
    if-eq v2, v1, :cond_1

    .line 23
    .line 24
    goto :goto_4

    .line 25
    :cond_1
    const/4 v1, 0x4

    .line 26
    const/16 v2, 0x10

    .line 27
    .line 28
    if-eqz p1, :cond_2

    .line 29
    .line 30
    move p1, v2

    .line 31
    goto :goto_1

    .line 32
    :cond_2
    move p1, v1

    .line 33
    :goto_1
    :try_start_0
    new-array v3, p1, [B

    .line 34
    .line 35
    const/4 v4, 0x0

    .line 36
    move v5, v4

    .line 37
    :goto_2
    if-ge v5, p1, :cond_4

    .line 38
    .line 39
    mul-int/lit8 v6, v5, 0x2

    .line 40
    .line 41
    add-int/lit8 v7, v6, 0x8

    .line 42
    .line 43
    invoke-virtual {p0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v6

    .line 47
    invoke-static {v6, v2}, Ljava/lang/Long;->parseUnsignedLong(Ljava/lang/String;I)J

    .line 48
    .line 49
    .line 50
    move-result-wide v6

    .line 51
    move v8, v4

    .line 52
    :goto_3
    if-ge v8, v1, :cond_3

    .line 53
    .line 54
    add-int v9, v5, v8

    .line 55
    .line 56
    mul-int/lit8 v10, v8, 0x8

    .line 57
    .line 58
    ushr-long v10, v6, v10

    .line 59
    .line 60
    long-to-int v10, v10

    .line 61
    int-to-byte v10, v10

    .line 62
    aput-byte v10, v3, v9

    .line 63
    .line 64
    add-int/lit8 v8, v8, 0x1

    .line 65
    .line 66
    goto :goto_3

    .line 67
    :cond_3
    add-int/lit8 v5, v5, 0x4

    .line 68
    .line 69
    goto :goto_2

    .line 70
    :cond_4
    add-int/lit8 v0, v0, 0x1

    .line 71
    .line 72
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    invoke-static {p0, v2}, Ljava/lang/Integer;->parseUnsignedInt(Ljava/lang/String;I)I

    .line 77
    .line 78
    .line 79
    move-result p0

    .line 80
    new-instance p1, Ljava/net/InetSocketAddress;

    .line 81
    .line 82
    invoke-static {v3}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    invoke-direct {p1, v0, p0}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    .line 87
    .line 88
    .line 89
    return-object p1

    .line 90
    :catch_0
    :cond_5
    :goto_4
    const/4 p0, 0x0

    .line 91
    return-object p0
.end method

.method public static e(I)Lx1;
    .locals 7

    .line 1
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    :try_start_0
    new-instance v2, Ljava/io/File;

    .line 5
    .line 6
    const-wide v3, -0x57efffffc05L

    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v4

    .line 19
    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    new-instance v3, Ljava/io/File;

    .line 23
    .line 24
    const-wide v4, -0x584fffffc05L

    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 37
    .line 38
    invoke-static {v3, v2}, Lc5;->n(Ljava/io/File;Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    const/16 v3, 0x29

    .line 43
    .line 44
    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(I)I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    if-ltz v3, :cond_2

    .line 49
    .line 50
    const/4 v4, 0x2

    .line 51
    add-int/2addr v3, v4

    .line 52
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 53
    .line 54
    .line 55
    move-result v5

    .line 56
    if-lt v3, v5, :cond_0

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_0
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    const-wide v5, -0x589fffffc05L

    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v3

    .line 76
    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    array-length v3, v2

    .line 81
    if-ge v3, v4, :cond_1

    .line 82
    .line 83
    goto :goto_0

    .line 84
    :cond_1
    const/4 v3, 0x1

    .line 85
    aget-object v2, v2, v3

    .line 86
    .line 87
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    new-instance v3, Lx1;

    .line 92
    .line 93
    invoke-direct {v3, p0, v2}, Lx1;-><init>(II)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 94
    .line 95
    .line 96
    return-object v3

    .line 97
    :catch_0
    move-exception v2

    .line 98
    goto :goto_1

    .line 99
    :catch_1
    move-exception v2

    .line 100
    goto :goto_1

    .line 101
    :cond_2
    :goto_0
    return-object v1

    .line 102
    :goto_1
    const-wide v3, -0x58dfffffc05L

    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v3

    .line 111
    new-instance v4, Ljava/lang/StringBuilder;

    .line 112
    .line 113
    const-wide v5, -0x5a7fffffc05L

    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    invoke-static {v3, p0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 133
    .line 134
    .line 135
    return-object v1
.end method

.method public static f(Ljava/io/File;ZLjava/util/ArrayList;)V
    .locals 11

    .line 1
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    goto/16 :goto_2

    .line 10
    .line 11
    :cond_0
    :try_start_0
    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 12
    .line 13
    invoke-static {p0, v1}, Lc5;->n(Ljava/io/File;Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    const-wide v2, -0x535fffffc05L

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    array-length v2, v1

    .line 31
    const/4 v3, 0x0

    .line 32
    :goto_0
    if-ge v3, v2, :cond_3

    .line 33
    .line 34
    aget-object v4, v1, v3

    .line 35
    .line 36
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    const-wide v5, -0x538fffffc05L

    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v5

    .line 49
    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    array-length v5, v4

    .line 54
    const/16 v6, 0xa

    .line 55
    .line 56
    if-lt v5, v6, :cond_2

    .line 57
    .line 58
    const-wide v5, -0x53cfffffc05L

    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v5

    .line 67
    const/4 v6, 0x3

    .line 68
    aget-object v6, v4, v6

    .line 69
    .line 70
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    move-result v5

    .line 74
    if-nez v5, :cond_1

    .line 75
    .line 76
    goto :goto_1

    .line 77
    :cond_1
    const/4 v5, 0x1

    .line 78
    aget-object v5, v4, v5

    .line 79
    .line 80
    invoke-static {v5, p1}, La2;->d(Ljava/lang/String;Z)Ljava/net/InetSocketAddress;

    .line 81
    .line 82
    .line 83
    move-result-object v5

    .line 84
    const/4 v6, 0x2

    .line 85
    aget-object v6, v4, v6

    .line 86
    .line 87
    invoke-static {v6, p1}, La2;->d(Ljava/lang/String;Z)Ljava/net/InetSocketAddress;

    .line 88
    .line 89
    .line 90
    move-result-object v6

    .line 91
    const/16 v7, 0x9

    .line 92
    .line 93
    aget-object v4, v4, v7

    .line 94
    .line 95
    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 96
    .line 97
    .line 98
    move-result-wide v7

    .line 99
    if-eqz v5, :cond_2

    .line 100
    .line 101
    if-eqz v6, :cond_2

    .line 102
    .line 103
    const-wide/16 v9, 0x0

    .line 104
    .line 105
    cmp-long v4, v7, v9

    .line 106
    .line 107
    if-lez v4, :cond_2

    .line 108
    .line 109
    new-instance v4, Lz1;

    .line 110
    .line 111
    invoke-direct {v4, v5, v6, v7, v8}, Lz1;-><init>(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;J)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 115
    .line 116
    .line 117
    goto :goto_1

    .line 118
    :catch_0
    move-exception p1

    .line 119
    goto :goto_3

    .line 120
    :catch_1
    move-exception p1

    .line 121
    goto :goto_3

    .line 122
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    .line 123
    .line 124
    goto :goto_0

    .line 125
    :cond_3
    :goto_2
    return-void

    .line 126
    :goto_3
    const-wide v1, -0x53ffffffc05L

    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object p2

    .line 135
    new-instance v1, Ljava/lang/StringBuilder;

    .line 136
    .line 137
    const-wide v2, -0x559fffffc05L

    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v0

    .line 146
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    invoke-static {p2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 157
    .line 158
    .line 159
    return-void
.end method

.method public static g(IZ)Ly1;
    .locals 8

    .line 1
    invoke-static {p0}, La2;->e(I)Lx1;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    goto :goto_1

    .line 9
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    .line 10
    .line 11
    const/4 v3, 0x3

    .line 12
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 13
    .line 14
    .line 15
    const/4 v4, 0x0

    .line 16
    move v5, v4

    .line 17
    :goto_0
    if-ge v5, v3, :cond_1

    .line 18
    .line 19
    invoke-static {p0, v5, v4}, La2;->a(IIZ)Lv1;

    .line 20
    .line 21
    .line 22
    move-result-object v6

    .line 23
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    add-int/lit8 v5, v5, 0x1

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    if-eqz p1, :cond_4

    .line 30
    .line 31
    new-instance p1, Ljava/io/File;

    .line 32
    .line 33
    new-instance v3, Ljava/lang/StringBuilder;

    .line 34
    .line 35
    const-wide v5, -0x78bfffffc05L

    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    sget-object v7, Lab;->a:[Ljava/lang/String;

    .line 41
    .line 42
    invoke-static {v5, v6, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v5

    .line 46
    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    const-wide v5, -0x792fffffc05L

    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    invoke-static {v5, v6, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v5

    .line 61
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    invoke-direct {p1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    if-nez p1, :cond_2

    .line 76
    .line 77
    :goto_1
    return-object v1

    .line 78
    :cond_2
    array-length v3, p1

    .line 79
    :goto_2
    if-ge v4, v3, :cond_4

    .line 80
    .line 81
    aget-object v5, p1, v4

    .line 82
    .line 83
    :try_start_0
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v5

    .line 87
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 88
    .line 89
    .line 90
    move-result v5
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 91
    const/4 v6, 0x1

    .line 92
    invoke-static {p0, v5, v6}, La2;->a(IIZ)Lv1;

    .line 93
    .line 94
    .line 95
    move-result-object v5

    .line 96
    if-eqz v5, :cond_3

    .line 97
    .line 98
    move-object v1, v5

    .line 99
    goto :goto_3

    .line 100
    :catch_0
    :cond_3
    add-int/lit8 v4, v4, 0x1

    .line 101
    .line 102
    goto :goto_2

    .line 103
    :cond_4
    :goto_3
    new-instance p0, Ly1;

    .line 104
    .line 105
    invoke-direct {p0, v2, v1, v0}, Ly1;-><init>(Ljava/util/ArrayList;Lv1;Lx1;)V

    .line 106
    .line 107
    .line 108
    return-object p0
.end method
