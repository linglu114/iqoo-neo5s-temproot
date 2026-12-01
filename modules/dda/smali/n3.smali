.class public final Ln3;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final a:Ljava/util/HashMap;

.field public b:Z

.field public c:I

.field public d:I

.field public e:Z

.field public f:Lk5;

.field public final synthetic g:Lz5;


# direct methods
.method public constructor <init>(Lz5;)V
    .locals 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ln3;->g:Lz5;

    .line 5
    .line 6
    new-instance p1, Ljava/util/HashMap;

    .line 7
    .line 8
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Ln3;->a:Ljava/util/HashMap;

    .line 12
    .line 13
    new-instance v0, Lf2;

    .line 14
    .line 15
    const/16 v1, 0x16

    .line 16
    .line 17
    invoke-direct {v0, v1}, Lf2;-><init>(B)V

    .line 18
    .line 19
    .line 20
    const-class v2, Ljava/lang/Object;

    .line 21
    .line 22
    invoke-virtual {p1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    new-instance v0, Lf2;

    .line 26
    .line 27
    invoke-direct {v0, v1}, Lf2;-><init>(B)V

    .line 28
    .line 29
    .line 30
    const-class v1, Ljava/lang/String;

    .line 31
    .line 32
    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    new-instance v0, Lf2;

    .line 36
    .line 37
    const/16 v2, 0x15

    .line 38
    .line 39
    invoke-direct {v0, v2}, Lf2;-><init>(B)V

    .line 40
    .line 41
    .line 42
    const-class v2, Ljava/lang/StringBuilder;

    .line 43
    .line 44
    invoke-virtual {p1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    new-instance v0, Lf2;

    .line 48
    .line 49
    const/4 v2, 0x5

    .line 50
    invoke-direct {v0, v2}, Lf2;-><init>(B)V

    .line 51
    .line 52
    .line 53
    const-class v2, [C

    .line 54
    .line 55
    invoke-virtual {p1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    new-instance v0, Lf2;

    .line 59
    .line 60
    const/4 v2, 0x6

    .line 61
    invoke-direct {v0, v2}, Lf2;-><init>(B)V

    .line 62
    .line 63
    .line 64
    const-class v2, Ljava/lang/CharSequence;

    .line 65
    .line 66
    invoke-virtual {p1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    new-instance v0, Lf2;

    .line 70
    .line 71
    const/4 v3, 0x3

    .line 72
    invoke-direct {v0, v3}, Lf2;-><init>(B)V

    .line 73
    .line 74
    .line 75
    const-class v4, Ljava/lang/Byte;

    .line 76
    .line 77
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    new-instance v0, Lf2;

    .line 81
    .line 82
    invoke-direct {v0, v3}, Lf2;-><init>(B)V

    .line 83
    .line 84
    .line 85
    sget-object v3, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 86
    .line 87
    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    new-instance v0, Lf2;

    .line 91
    .line 92
    const/4 v3, 0x2

    .line 93
    invoke-direct {v0, v3}, Lf2;-><init>(B)V

    .line 94
    .line 95
    .line 96
    const-class v4, Ljava/lang/Boolean;

    .line 97
    .line 98
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    new-instance v0, Lf2;

    .line 102
    .line 103
    invoke-direct {v0, v3}, Lf2;-><init>(B)V

    .line 104
    .line 105
    .line 106
    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 107
    .line 108
    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    new-instance v0, Lf2;

    .line 112
    .line 113
    const/4 v3, 0x7

    .line 114
    invoke-direct {v0, v3}, Lf2;-><init>(B)V

    .line 115
    .line 116
    .line 117
    const-class v4, Ljava/lang/Character;

    .line 118
    .line 119
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    new-instance v0, Lf2;

    .line 123
    .line 124
    invoke-direct {v0, v3}, Lf2;-><init>(B)V

    .line 125
    .line 126
    .line 127
    sget-object v3, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    .line 128
    .line 129
    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    new-instance v0, Lf2;

    .line 133
    .line 134
    const/16 v3, 0x14

    .line 135
    .line 136
    invoke-direct {v0, v3}, Lf2;-><init>(B)V

    .line 137
    .line 138
    .line 139
    const-class v4, Ljava/lang/Short;

    .line 140
    .line 141
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    new-instance v0, Lf2;

    .line 145
    .line 146
    invoke-direct {v0, v3}, Lf2;-><init>(B)V

    .line 147
    .line 148
    .line 149
    sget-object v3, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    .line 150
    .line 151
    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    new-instance v0, Lf2;

    .line 155
    .line 156
    const/16 v3, 0x10

    .line 157
    .line 158
    invoke-direct {v0, v3}, Lf2;-><init>(B)V

    .line 159
    .line 160
    .line 161
    const-class v3, Ljava/lang/Integer;

    .line 162
    .line 163
    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    new-instance v0, Lf2;

    .line 167
    .line 168
    const/16 v3, 0x10

    .line 169
    .line 170
    invoke-direct {v0, v3}, Lf2;-><init>(B)V

    .line 171
    .line 172
    .line 173
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 174
    .line 175
    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    .line 177
    .line 178
    new-instance v0, Lf2;

    .line 179
    .line 180
    const/16 v3, 0x11

    .line 181
    .line 182
    invoke-direct {v0, v3}, Lf2;-><init>(B)V

    .line 183
    .line 184
    .line 185
    const-class v3, Ljava/lang/Long;

    .line 186
    .line 187
    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    new-instance v0, Lf2;

    .line 191
    .line 192
    const/16 v3, 0x11

    .line 193
    .line 194
    invoke-direct {v0, v3}, Lf2;-><init>(B)V

    .line 195
    .line 196
    .line 197
    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 198
    .line 199
    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    new-instance v0, Lf2;

    .line 203
    .line 204
    const/16 v4, 0xd

    .line 205
    .line 206
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 207
    .line 208
    .line 209
    const-class v4, Ljava/lang/Float;

    .line 210
    .line 211
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    new-instance v0, Lf2;

    .line 215
    .line 216
    const/16 v4, 0xd

    .line 217
    .line 218
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 219
    .line 220
    .line 221
    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 222
    .line 223
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    .line 225
    .line 226
    new-instance v0, Lf2;

    .line 227
    .line 228
    const/16 v4, 0xb

    .line 229
    .line 230
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 231
    .line 232
    .line 233
    const-class v4, Ljava/lang/Double;

    .line 234
    .line 235
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 236
    .line 237
    .line 238
    new-instance v0, Lf2;

    .line 239
    .line 240
    const/16 v4, 0xb

    .line 241
    .line 242
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 243
    .line 244
    .line 245
    sget-object v4, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    .line 246
    .line 247
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    .line 249
    .line 250
    new-instance v0, Lf2;

    .line 251
    .line 252
    const/16 v4, 0xc

    .line 253
    .line 254
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 255
    .line 256
    .line 257
    const-class v4, Ljava/io/File;

    .line 258
    .line 259
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 260
    .line 261
    .line 262
    new-instance v0, Lf2;

    .line 263
    .line 264
    const/16 v4, 0x18

    .line 265
    .line 266
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 267
    .line 268
    .line 269
    const-class v4, Ljava/net/URI;

    .line 270
    .line 271
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    new-instance v0, Lf2;

    .line 275
    .line 276
    const/16 v4, 0x19

    .line 277
    .line 278
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 279
    .line 280
    .line 281
    const-class v4, Ljava/net/URL;

    .line 282
    .line 283
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    .line 285
    .line 286
    new-instance v0, Lf2;

    .line 287
    .line 288
    const/16 v4, 0xe

    .line 289
    .line 290
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 291
    .line 292
    .line 293
    const-class v4, Ljava/util/Date;

    .line 294
    .line 295
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    .line 297
    .line 298
    new-instance v0, Lf2;

    .line 299
    .line 300
    const/4 v4, 0x0

    .line 301
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 302
    .line 303
    .line 304
    const-class v4, Ljava/math/BigDecimal;

    .line 305
    .line 306
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    .line 308
    .line 309
    new-instance v0, Lf2;

    .line 310
    .line 311
    const/4 v4, 0x1

    .line 312
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 313
    .line 314
    .line 315
    const-class v4, Ljava/math/BigInteger;

    .line 316
    .line 317
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 318
    .line 319
    .line 320
    new-instance v0, Lf2;

    .line 321
    .line 322
    const/16 v4, 0x8

    .line 323
    .line 324
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 325
    .line 326
    .line 327
    const-class v4, Ljava/nio/charset/Charset;

    .line 328
    .line 329
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    .line 331
    .line 332
    new-instance v0, Lf2;

    .line 333
    .line 334
    const/16 v4, 0xf

    .line 335
    .line 336
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 337
    .line 338
    .line 339
    const-class v4, Ljava/net/InetAddress;

    .line 340
    .line 341
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    .line 343
    .line 344
    new-instance v0, Lf2;

    .line 345
    .line 346
    const/16 v4, 0x13

    .line 347
    .line 348
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 349
    .line 350
    .line 351
    const-class v4, Ljava/util/regex/Pattern;

    .line 352
    .line 353
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 354
    .line 355
    .line 356
    new-instance v0, Lf2;

    .line 357
    .line 358
    const/16 v4, 0x1a

    .line 359
    .line 360
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 361
    .line 362
    .line 363
    const-class v4, Ljava/util/UUID;

    .line 364
    .line 365
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    .line 367
    .line 368
    new-instance v0, Lf2;

    .line 369
    .line 370
    const/16 v4, 0xa

    .line 371
    .line 372
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 373
    .line 374
    .line 375
    const-class v4, Ljava/util/Currency;

    .line 376
    .line 377
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    .line 379
    .line 380
    new-instance v0, Lf2;

    .line 381
    .line 382
    const/16 v4, 0x17

    .line 383
    .line 384
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 385
    .line 386
    .line 387
    const-class v4, Ljava/util/TimeZone;

    .line 388
    .line 389
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 390
    .line 391
    .line 392
    new-instance v0, Lf2;

    .line 393
    .line 394
    const/4 v4, 0x4

    .line 395
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 396
    .line 397
    .line 398
    const-class v4, Ljava/nio/ByteOrder;

    .line 399
    .line 400
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 401
    .line 402
    .line 403
    new-instance v0, Lf2;

    .line 404
    .line 405
    const/16 v4, 0x9

    .line 406
    .line 407
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 408
    .line 409
    .line 410
    const-class v4, Ljava/lang/Class;

    .line 411
    .line 412
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 413
    .line 414
    .line 415
    new-instance v0, Lf2;

    .line 416
    .line 417
    const/16 v4, 0x12

    .line 418
    .line 419
    invoke-direct {v0, v4}, Lf2;-><init>(B)V

    .line 420
    .line 421
    .line 422
    const-class v4, Ljava/net/NetworkInterface;

    .line 423
    .line 424
    invoke-virtual {p1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 425
    .line 426
    .line 427
    const-string v0, "java.sql.Time"

    .line 428
    .line 429
    invoke-static {v0}, Li2;->a(Ljava/lang/String;)Z

    .line 430
    .line 431
    .line 432
    move-result v4

    .line 433
    if-nez v4, :cond_0

    .line 434
    .line 435
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 436
    .line 437
    .line 438
    move-result-object v4

    .line 439
    new-instance v5, Lg2;

    .line 440
    .line 441
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 442
    .line 443
    .line 444
    move-result-object v6

    .line 445
    filled-new-array {v3}, [Ljava/lang/Class;

    .line 446
    .line 447
    .line 448
    move-result-object v3

    .line 449
    invoke-virtual {v6, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 450
    .line 451
    .line 452
    move-result-object v3

    .line 453
    invoke-direct {v5, v3}, Lg2;-><init>(Ljava/lang/reflect/Constructor;)V

    .line 454
    .line 455
    .line 456
    invoke-virtual {p1, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 457
    .line 458
    .line 459
    goto :goto_0

    .line 460
    :catch_0
    move-exception p1

    .line 461
    invoke-static {p1, v0}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 462
    .line 463
    .line 464
    :cond_0
    :goto_0
    const-string p1, "java.sql.Connection"

    .line 465
    .line 466
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 467
    .line 468
    .line 469
    move-result v0

    .line 470
    const-string v3, "java.sql.DriverManager"

    .line 471
    .line 472
    if-nez v0, :cond_1

    .line 473
    .line 474
    :try_start_1
    const-class v0, Ljava/sql/Connection;

    .line 475
    .line 476
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 477
    .line 478
    .line 479
    move-result-object v4

    .line 480
    const-string v5, "getConnection"

    .line 481
    .line 482
    filled-new-array {v1}, [Ljava/lang/Class;

    .line 483
    .line 484
    .line 485
    move-result-object v6

    .line 486
    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 487
    .line 488
    .line 489
    move-result-object v4

    .line 490
    filled-new-array {v1}, [Ljava/lang/Class;

    .line 491
    .line 492
    .line 493
    move-result-object v5

    .line 494
    invoke-virtual {p0, v0, v4, v5}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 495
    .line 496
    .line 497
    goto :goto_1

    .line 498
    :catch_1
    move-exception v0

    .line 499
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 500
    .line 501
    .line 502
    :cond_1
    :goto_1
    const-string p1, "java.sql.Driver"

    .line 503
    .line 504
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 505
    .line 506
    .line 507
    move-result p1

    .line 508
    if-nez p1, :cond_2

    .line 509
    .line 510
    :try_start_2
    const-class p1, Ljava/sql/Driver;

    .line 511
    .line 512
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 513
    .line 514
    .line 515
    move-result-object v0

    .line 516
    const-string v4, "getDriver"

    .line 517
    .line 518
    filled-new-array {v1}, [Ljava/lang/Class;

    .line 519
    .line 520
    .line 521
    move-result-object v5

    .line 522
    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 523
    .line 524
    .line 525
    move-result-object v0

    .line 526
    filled-new-array {v1}, [Ljava/lang/Class;

    .line 527
    .line 528
    .line 529
    move-result-object v4

    .line 530
    invoke-virtual {p0, p1, v0, v4}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 531
    .line 532
    .line 533
    goto :goto_2

    .line 534
    :catch_2
    move-exception p1

    .line 535
    invoke-static {p1, v3}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 536
    .line 537
    .line 538
    :cond_2
    :goto_2
    const-string p1, "java.sql.Timestamp"

    .line 539
    .line 540
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 541
    .line 542
    .line 543
    move-result v0

    .line 544
    if-nez v0, :cond_3

    .line 545
    .line 546
    :try_start_3
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 547
    .line 548
    .line 549
    move-result-object v0

    .line 550
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 551
    .line 552
    .line 553
    move-result-object v3

    .line 554
    const-string v4, "valueOf"

    .line 555
    .line 556
    filled-new-array {v1}, [Ljava/lang/Class;

    .line 557
    .line 558
    .line 559
    move-result-object v5

    .line 560
    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 561
    .line 562
    .line 563
    move-result-object v3

    .line 564
    filled-new-array {v1}, [Ljava/lang/Class;

    .line 565
    .line 566
    .line 567
    move-result-object v4

    .line 568
    invoke-virtual {p0, v0, v3, v4}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 569
    .line 570
    .line 571
    goto :goto_3

    .line 572
    :catch_3
    move-exception v0

    .line 573
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 574
    .line 575
    .line 576
    :cond_3
    :goto_3
    const-string p1, "java.time.Duration"

    .line 577
    .line 578
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 579
    .line 580
    .line 581
    move-result v0

    .line 582
    const-string v3, "parse"

    .line 583
    .line 584
    if-nez v0, :cond_4

    .line 585
    .line 586
    :try_start_4
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 587
    .line 588
    .line 589
    move-result-object v0

    .line 590
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 591
    .line 592
    .line 593
    move-result-object v4

    .line 594
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 595
    .line 596
    .line 597
    move-result-object v5

    .line 598
    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 599
    .line 600
    .line 601
    move-result-object v4

    .line 602
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 603
    .line 604
    .line 605
    move-result-object v5

    .line 606
    invoke-virtual {p0, v0, v4, v5}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    .line 607
    .line 608
    .line 609
    goto :goto_4

    .line 610
    :catch_4
    move-exception v0

    .line 611
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 612
    .line 613
    .line 614
    :cond_4
    :goto_4
    const-string p1, "java.time.Instant"

    .line 615
    .line 616
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 617
    .line 618
    .line 619
    move-result v0

    .line 620
    if-nez v0, :cond_5

    .line 621
    .line 622
    :try_start_5
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 623
    .line 624
    .line 625
    move-result-object v0

    .line 626
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 627
    .line 628
    .line 629
    move-result-object v4

    .line 630
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 631
    .line 632
    .line 633
    move-result-object v5

    .line 634
    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 635
    .line 636
    .line 637
    move-result-object v4

    .line 638
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 639
    .line 640
    .line 641
    move-result-object v5

    .line 642
    invoke-virtual {p0, v0, v4, v5}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    .line 643
    .line 644
    .line 645
    goto :goto_5

    .line 646
    :catch_5
    move-exception v0

    .line 647
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 648
    .line 649
    .line 650
    :cond_5
    :goto_5
    const-string p1, "java.time.LocalDate"

    .line 651
    .line 652
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 653
    .line 654
    .line 655
    move-result v0

    .line 656
    if-nez v0, :cond_6

    .line 657
    .line 658
    :try_start_6
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 659
    .line 660
    .line 661
    move-result-object v0

    .line 662
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 663
    .line 664
    .line 665
    move-result-object v4

    .line 666
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 667
    .line 668
    .line 669
    move-result-object v5

    .line 670
    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 671
    .line 672
    .line 673
    move-result-object v4

    .line 674
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 675
    .line 676
    .line 677
    move-result-object v5

    .line 678
    invoke-virtual {p0, v0, v4, v5}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6

    .line 679
    .line 680
    .line 681
    goto :goto_6

    .line 682
    :catch_6
    move-exception v0

    .line 683
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 684
    .line 685
    .line 686
    :cond_6
    :goto_6
    const-string p1, "java.time.LocalDateTime"

    .line 687
    .line 688
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 689
    .line 690
    .line 691
    move-result v0

    .line 692
    if-nez v0, :cond_7

    .line 693
    .line 694
    :try_start_7
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 695
    .line 696
    .line 697
    move-result-object v0

    .line 698
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 699
    .line 700
    .line 701
    move-result-object v4

    .line 702
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 703
    .line 704
    .line 705
    move-result-object v5

    .line 706
    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 707
    .line 708
    .line 709
    move-result-object v4

    .line 710
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 711
    .line 712
    .line 713
    move-result-object v5

    .line 714
    invoke-virtual {p0, v0, v4, v5}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    .line 715
    .line 716
    .line 717
    goto :goto_7

    .line 718
    :catch_7
    move-exception v0

    .line 719
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 720
    .line 721
    .line 722
    :cond_7
    :goto_7
    const-string p1, "java.time.LocalTime"

    .line 723
    .line 724
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 725
    .line 726
    .line 727
    move-result v0

    .line 728
    if-nez v0, :cond_8

    .line 729
    .line 730
    :try_start_8
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 731
    .line 732
    .line 733
    move-result-object v0

    .line 734
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 735
    .line 736
    .line 737
    move-result-object v4

    .line 738
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 739
    .line 740
    .line 741
    move-result-object v5

    .line 742
    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 743
    .line 744
    .line 745
    move-result-object v4

    .line 746
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 747
    .line 748
    .line 749
    move-result-object v5

    .line 750
    invoke-virtual {p0, v0, v4, v5}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_8

    .line 751
    .line 752
    .line 753
    goto :goto_8

    .line 754
    :catch_8
    move-exception v0

    .line 755
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 756
    .line 757
    .line 758
    :cond_8
    :goto_8
    const-string p1, "java.time.MonthDay"

    .line 759
    .line 760
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 761
    .line 762
    .line 763
    move-result v0

    .line 764
    if-nez v0, :cond_9

    .line 765
    .line 766
    :try_start_9
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 767
    .line 768
    .line 769
    move-result-object v0

    .line 770
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 771
    .line 772
    .line 773
    move-result-object v4

    .line 774
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 775
    .line 776
    .line 777
    move-result-object v5

    .line 778
    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 779
    .line 780
    .line 781
    move-result-object v4

    .line 782
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 783
    .line 784
    .line 785
    move-result-object v5

    .line 786
    invoke-virtual {p0, v0, v4, v5}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_9

    .line 787
    .line 788
    .line 789
    goto :goto_9

    .line 790
    :catch_9
    move-exception v0

    .line 791
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 792
    .line 793
    .line 794
    :cond_9
    :goto_9
    const-string p1, "java.time.OffsetDateTime"

    .line 795
    .line 796
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 797
    .line 798
    .line 799
    move-result v0

    .line 800
    if-nez v0, :cond_a

    .line 801
    .line 802
    :try_start_a
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 803
    .line 804
    .line 805
    move-result-object v0

    .line 806
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 807
    .line 808
    .line 809
    move-result-object v4

    .line 810
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 811
    .line 812
    .line 813
    move-result-object v5

    .line 814
    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 815
    .line 816
    .line 817
    move-result-object v4

    .line 818
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 819
    .line 820
    .line 821
    move-result-object v5

    .line 822
    invoke-virtual {p0, v0, v4, v5}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_a

    .line 823
    .line 824
    .line 825
    goto :goto_a

    .line 826
    :catch_a
    move-exception v0

    .line 827
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 828
    .line 829
    .line 830
    :cond_a
    :goto_a
    const-string p1, "java.time.OffsetTime"

    .line 831
    .line 832
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 833
    .line 834
    .line 835
    move-result v0

    .line 836
    if-nez v0, :cond_b

    .line 837
    .line 838
    :try_start_b
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 839
    .line 840
    .line 841
    move-result-object v0

    .line 842
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 843
    .line 844
    .line 845
    move-result-object v4

    .line 846
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 847
    .line 848
    .line 849
    move-result-object v5

    .line 850
    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 851
    .line 852
    .line 853
    move-result-object v4

    .line 854
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 855
    .line 856
    .line 857
    move-result-object v5

    .line 858
    invoke-virtual {p0, v0, v4, v5}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_b

    .line 859
    .line 860
    .line 861
    goto :goto_b

    .line 862
    :catch_b
    move-exception v0

    .line 863
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 864
    .line 865
    .line 866
    :cond_b
    :goto_b
    const-string p1, "java.time.Period"

    .line 867
    .line 868
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 869
    .line 870
    .line 871
    move-result v0

    .line 872
    if-nez v0, :cond_c

    .line 873
    .line 874
    :try_start_c
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 875
    .line 876
    .line 877
    move-result-object v0

    .line 878
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 879
    .line 880
    .line 881
    move-result-object v4

    .line 882
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 883
    .line 884
    .line 885
    move-result-object v5

    .line 886
    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 887
    .line 888
    .line 889
    move-result-object v4

    .line 890
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 891
    .line 892
    .line 893
    move-result-object v5

    .line 894
    invoke-virtual {p0, v0, v4, v5}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_c

    .line 895
    .line 896
    .line 897
    goto :goto_c

    .line 898
    :catch_c
    move-exception v0

    .line 899
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 900
    .line 901
    .line 902
    :cond_c
    :goto_c
    const-string p1, "java.time.Year"

    .line 903
    .line 904
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 905
    .line 906
    .line 907
    move-result v0

    .line 908
    if-nez v0, :cond_d

    .line 909
    .line 910
    :try_start_d
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 911
    .line 912
    .line 913
    move-result-object v0

    .line 914
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 915
    .line 916
    .line 917
    move-result-object v4

    .line 918
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 919
    .line 920
    .line 921
    move-result-object v5

    .line 922
    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 923
    .line 924
    .line 925
    move-result-object v4

    .line 926
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 927
    .line 928
    .line 929
    move-result-object v5

    .line 930
    invoke-virtual {p0, v0, v4, v5}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_d

    .line 931
    .line 932
    .line 933
    goto :goto_d

    .line 934
    :catch_d
    move-exception v0

    .line 935
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 936
    .line 937
    .line 938
    :cond_d
    :goto_d
    const-string p1, "java.time.YearMonth"

    .line 939
    .line 940
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 941
    .line 942
    .line 943
    move-result v0

    .line 944
    if-nez v0, :cond_e

    .line 945
    .line 946
    :try_start_e
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 947
    .line 948
    .line 949
    move-result-object v0

    .line 950
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 951
    .line 952
    .line 953
    move-result-object v4

    .line 954
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 955
    .line 956
    .line 957
    move-result-object v5

    .line 958
    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 959
    .line 960
    .line 961
    move-result-object v4

    .line 962
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 963
    .line 964
    .line 965
    move-result-object v5

    .line 966
    invoke-virtual {p0, v0, v4, v5}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_e

    .line 967
    .line 968
    .line 969
    goto :goto_e

    .line 970
    :catch_e
    move-exception v0

    .line 971
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 972
    .line 973
    .line 974
    :cond_e
    :goto_e
    const-string p1, "java.time.ZonedDateTime"

    .line 975
    .line 976
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 977
    .line 978
    .line 979
    move-result v0

    .line 980
    if-nez v0, :cond_f

    .line 981
    .line 982
    :try_start_f
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 983
    .line 984
    .line 985
    move-result-object v0

    .line 986
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 987
    .line 988
    .line 989
    move-result-object v4

    .line 990
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 991
    .line 992
    .line 993
    move-result-object v5

    .line 994
    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 995
    .line 996
    .line 997
    move-result-object v3

    .line 998
    filled-new-array {v2}, [Ljava/lang/Class;

    .line 999
    .line 1000
    .line 1001
    move-result-object v2

    .line 1002
    invoke-virtual {p0, v0, v3, v2}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_f

    .line 1003
    .line 1004
    .line 1005
    goto :goto_f

    .line 1006
    :catch_f
    move-exception v0

    .line 1007
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 1008
    .line 1009
    .line 1010
    :cond_f
    :goto_f
    const-string p1, "java.time.ZoneId"

    .line 1011
    .line 1012
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 1013
    .line 1014
    .line 1015
    move-result v0

    .line 1016
    const-string v2, "of"

    .line 1017
    .line 1018
    if-nez v0, :cond_10

    .line 1019
    .line 1020
    :try_start_10
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 1021
    .line 1022
    .line 1023
    move-result-object v0

    .line 1024
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 1025
    .line 1026
    .line 1027
    move-result-object v3

    .line 1028
    filled-new-array {v1}, [Ljava/lang/Class;

    .line 1029
    .line 1030
    .line 1031
    move-result-object v4

    .line 1032
    invoke-virtual {v3, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 1033
    .line 1034
    .line 1035
    move-result-object v3

    .line 1036
    filled-new-array {v1}, [Ljava/lang/Class;

    .line 1037
    .line 1038
    .line 1039
    move-result-object v4

    .line 1040
    invoke-virtual {p0, v0, v3, v4}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_10

    .line 1041
    .line 1042
    .line 1043
    goto :goto_10

    .line 1044
    :catch_10
    move-exception v0

    .line 1045
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 1046
    .line 1047
    .line 1048
    :cond_10
    :goto_10
    const-string p1, "java.time.ZoneOffset"

    .line 1049
    .line 1050
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 1051
    .line 1052
    .line 1053
    move-result v0

    .line 1054
    if-nez v0, :cond_11

    .line 1055
    .line 1056
    :try_start_11
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 1057
    .line 1058
    .line 1059
    move-result-object v0

    .line 1060
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 1061
    .line 1062
    .line 1063
    move-result-object v3

    .line 1064
    filled-new-array {v1}, [Ljava/lang/Class;

    .line 1065
    .line 1066
    .line 1067
    move-result-object v4

    .line 1068
    invoke-virtual {v3, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 1069
    .line 1070
    .line 1071
    move-result-object v2

    .line 1072
    filled-new-array {v1}, [Ljava/lang/Class;

    .line 1073
    .line 1074
    .line 1075
    move-result-object v3

    .line 1076
    invoke-virtual {p0, v0, v2, v3}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_11

    .line 1077
    .line 1078
    .line 1079
    goto :goto_11

    .line 1080
    :catch_11
    move-exception v0

    .line 1081
    invoke-static {v0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 1082
    .line 1083
    .line 1084
    :cond_11
    :goto_11
    const-string p1, "java.nio.file.Path"

    .line 1085
    .line 1086
    invoke-static {p1}, Li2;->a(Ljava/lang/String;)Z

    .line 1087
    .line 1088
    .line 1089
    move-result v0

    .line 1090
    if-nez v0, :cond_12

    .line 1091
    .line 1092
    :try_start_12
    const-class v0, Ljava/nio/file/Path;

    .line 1093
    .line 1094
    const-string v2, "java.nio.file.Paths"

    .line 1095
    .line 1096
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 1097
    .line 1098
    .line 1099
    move-result-object v2

    .line 1100
    const-string v3, "get"

    .line 1101
    .line 1102
    const-class v4, [Ljava/lang/String;

    .line 1103
    .line 1104
    filled-new-array {v1, v4}, [Ljava/lang/Class;

    .line 1105
    .line 1106
    .line 1107
    move-result-object v5

    .line 1108
    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 1109
    .line 1110
    .line 1111
    move-result-object v2

    .line 1112
    filled-new-array {v1, v4}, [Ljava/lang/Class;

    .line 1113
    .line 1114
    .line 1115
    move-result-object v1

    .line 1116
    invoke-virtual {p0, v0, v2, v1}, Ln3;->K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_12

    .line 1117
    .line 1118
    .line 1119
    goto :goto_12

    .line 1120
    :catch_12
    move-exception p0

    .line 1121
    invoke-static {p0, p1}, Li2;->c(Ljava/lang/Exception;Ljava/lang/String;)V

    .line 1122
    .line 1123
    .line 1124
    :cond_12
    :goto_12
    return-void
.end method

.method public static H(Ljava/lang/String;)[C
    .locals 5

    .line 1
    :try_start_0
    const-class v0, Ljava/lang/System;

    .line 2
    .line 3
    const-string v1, "console"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const-string v1, "java.io.Console"

    .line 15
    .line 16
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    const-string v2, "readPassword"

    .line 21
    .line 22
    const-class v3, Ljava/lang/String;

    .line 23
    .line 24
    const-class v4, [Ljava/lang/Object;

    .line 25
    .line 26
    filled-new-array {v3, v4}, [Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    const/4 v2, 0x0

    .line 35
    new-array v2, v2, [Ljava/lang/Object;

    .line 36
    .line 37
    filled-new-array {p0, v2}, [Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    check-cast v0, [C
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    .line 47
    return-object v0

    .line 48
    :catch_0
    invoke-static {p0}, Ln3;->J(Ljava/lang/String;)[C

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0
.end method

.method public static J(Ljava/lang/String;)[C
    .locals 1

    .line 1
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    new-instance p0, Ljava/io/InputStreamReader;

    .line 7
    .line 8
    sget-object v0, Ljava/lang/System;->in:Ljava/io/InputStream;

    .line 9
    .line 10
    invoke-direct {p0, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 11
    .line 12
    .line 13
    new-instance v0, Ljava/io/BufferedReader;

    .line 14
    .line 15
    invoke-direct {v0, p0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 16
    .line 17
    .line 18
    :try_start_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    if-nez p0, :cond_0

    .line 23
    .line 24
    const/4 p0, 0x0

    .line 25
    new-array p0, p0, [C

    .line 26
    .line 27
    return-object p0

    .line 28
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    .line 29
    .line 30
    .line 31
    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    return-object p0

    .line 33
    :catch_0
    move-exception p0

    .line 34
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 35
    .line 36
    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    .line 37
    .line 38
    .line 39
    throw v0
.end method

.method public static l(Lr3;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lr3;->l:Ljava/util/Set;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    check-cast v1, Lt3;

    .line 18
    .line 19
    invoke-static {v1}, Ln3;->m(Lt3;)V

    .line 20
    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    iget-object p0, p0, Lr3;->k:Ljava/util/List;

    .line 24
    .line 25
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-eqz v0, :cond_1

    .line 34
    .line 35
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    check-cast v0, Lr3;

    .line 40
    .line 41
    invoke-static {v0}, Ln3;->l(Lr3;)V

    .line 42
    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_1
    return-void
.end method

.method public static m(Lt3;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lt3;->L:Ljava/util/ArrayList;

    .line 10
    .line 11
    new-instance v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lt3;->M:Ljava/util/ArrayList;

    .line 17
    .line 18
    iget-object v0, p0, Lt3;->O:Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 21
    .line 22
    .line 23
    iget-object v0, p0, Lt3;->P:Ljava/util/TreeMap;

    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/util/TreeMap;->clear()V

    .line 26
    .line 27
    .line 28
    iget-boolean v0, p0, Lt3;->a:Z

    .line 29
    .line 30
    if-eqz v0, :cond_0

    .line 31
    .line 32
    invoke-static {}, Lz5;->s()Ln5;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    const/4 v1, -0x1

    .line 37
    invoke-static {p0, v1}, Lz5;->l(Lt3;I)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    const/4 v1, 0x4

    .line 46
    const-string v2, "Not applying initial value for inherited %s"

    .line 47
    .line 48
    invoke-static {v1, v0, v2, p0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :cond_0
    iget-object v0, p0, Lt3;->k:Lr3;

    .line 53
    .line 54
    if-nez v0, :cond_1

    .line 55
    .line 56
    invoke-virtual {p0}, Lt3;->a()V

    .line 57
    .line 58
    .line 59
    :cond_1
    return-void
.end method

.method public static t(Lt3;Ljava/util/Stack;ILr5;)Ljava/lang/String;
    .locals 2

    .line 1
    iget v0, p3, Lr5;->a:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-le v0, v1, :cond_0

    .line 5
    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 9
    .line 10
    .line 11
    add-int/2addr p2, v1

    .line 12
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    const-string p2, " (of "

    .line 16
    .line 17
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    iget p2, p3, Lr5;->a:I

    .line 21
    .line 22
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    const-string p2, " mandatory parameters) "

    .line 26
    .line 27
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p2

    .line 34
    goto :goto_0

    .line 35
    :cond_0
    const-string p2, ""

    .line 36
    .line 37
    :goto_0
    new-instance p3, Ljava/lang/StringBuilder;

    .line 38
    .line 39
    const-string v0, "Expected parameter "

    .line 40
    .line 41
    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    const-string p2, "for "

    .line 48
    .line 49
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    const/4 p2, -0x1

    .line 53
    invoke-static {p0, p2}, Lz5;->l(Lt3;I)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    const-string p0, " but found \'"

    .line 61
    .line 62
    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    invoke-virtual {p1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    check-cast p0, Ljava/lang/String;

    .line 70
    .line 71
    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    const-string p0, "\'"

    .line 75
    .line 76
    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    return-object p0
.end method

.method public static y(Lt3;Ljava/lang/String;Z)V
    .locals 1

    .line 1
    if-eqz p2, :cond_0

    .line 2
    .line 3
    invoke-static {}, Lz5;->s()Ln5;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    invoke-virtual {p2}, Ln5;->c()Z

    .line 8
    .line 9
    .line 10
    move-result p2

    .line 11
    if-eqz p2, :cond_0

    .line 12
    .line 13
    invoke-static {}, Lz5;->s()Ln5;

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    iget-object p0, p0, Lt3;->N:Ljava/lang/String;

    .line 18
    .line 19
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    const/4 p1, 0x3

    .line 24
    const-string v0, "%s has \'%s\' annotation: not validating required fields"

    .line 25
    .line 26
    invoke-static {p1, p2, v0, p0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    :cond_0
    return-void
.end method


# virtual methods
.method public final A(Lt3;Ljava/util/Stack;ILr5;)Z
    .locals 4

    .line 1
    invoke-virtual {p2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Ljava/lang/String;

    .line 6
    .line 7
    iget-object v1, p0, Ln3;->g:Lz5;

    .line 8
    .line 9
    iget-object v2, v1, Lz5;->a:Lw3;

    .line 10
    .line 11
    invoke-virtual {v2, v0}, Lw3;->w(Ljava/lang/String;)Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    const/4 v3, 0x0

    .line 16
    if-eqz v2, :cond_3

    .line 17
    .line 18
    invoke-virtual {p1}, Lt3;->q()Z

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-eqz v2, :cond_0

    .line 23
    .line 24
    iget-boolean v2, p0, Ln3;->e:Z

    .line 25
    .line 26
    if-nez v2, :cond_0

    .line 27
    .line 28
    iget-object v2, v1, Lz5;->a:Lw3;

    .line 29
    .line 30
    iget-object v2, v2, Lw3;->o:Lp4;

    .line 31
    .line 32
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0, p2}, Ln3;->x(Ljava/util/Stack;)V

    .line 36
    .line 37
    .line 38
    const/4 v3, 0x1

    .line 39
    :cond_0
    invoke-virtual {p1}, Lt3;->p()Z

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    if-eqz v2, :cond_2

    .line 44
    .line 45
    iget-object v2, v1, Lz5;->a:Lw3;

    .line 46
    .line 47
    iget-object v2, v2, Lw3;->o:Lp4;

    .line 48
    .line 49
    iget-boolean v2, v2, Lp4;->e:Z

    .line 50
    .line 51
    if-eqz v2, :cond_1

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    .line 55
    .line 56
    const-string v3, "Unknown option: \'"

    .line 57
    .line 58
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    const-string v0, "\'; "

    .line 65
    .line 66
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-static {p1, p2, p3, p4}, Ln3;->t(Lt3;Ljava/util/Stack;ILr5;)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    new-instance p2, Lo3;

    .line 81
    .line 82
    iget-object p3, v1, Lz5;->a:Lw3;

    .line 83
    .line 84
    iget-object p3, p3, Lw3;->t:Lz5;

    .line 85
    .line 86
    invoke-direct {p2, p3, p1}, Lh5;-><init>(Lz5;Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p0, p2}, Ln3;->C(Lp5;)V

    .line 90
    .line 91
    .line 92
    const/4 p0, 0x0

    .line 93
    throw p0

    .line 94
    :cond_2
    :goto_0
    invoke-static {}, Lz5;->s()Ln5;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    invoke-virtual {p0}, Ln5;->b()Z

    .line 99
    .line 100
    .line 101
    move-result p0

    .line 102
    if-eqz p0, :cond_3

    .line 103
    .line 104
    invoke-static {}, Lz5;->s()Ln5;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object p1

    .line 112
    const/4 p2, 0x4

    .line 113
    const-string p3, "Parser is configured to allow unmatched option \'%s\' as option or positional parameter."

    .line 114
    .line 115
    invoke-static {p2, p0, p3, p1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 116
    .line 117
    .line 118
    :cond_3
    return v3
.end method

.method public final B(Ljava/lang/String;)Z
    .locals 1

    .line 1
    iget-object p0, p0, Ln3;->g:Lz5;

    .line 2
    .line 3
    iget-object v0, p0, Lz5;->a:Lw3;

    .line 4
    .line 5
    iget-object v0, v0, Lw3;->b:Lv3;

    .line 6
    .line 7
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_1

    .line 16
    .line 17
    iget-object p0, p0, Lz5;->a:Lw3;

    .line 18
    .line 19
    iget-object p0, p0, Lw3;->c:Lv3;

    .line 20
    .line 21
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    if-eqz p0, :cond_0

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    const/4 p0, 0x0

    .line 33
    return p0

    .line 34
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 35
    return p0
.end method

.method public final C(Lp5;)V
    .locals 0

    .line 1
    iget-object p0, p0, Ln3;->g:Lz5;

    .line 2
    .line 3
    iget-object p0, p0, Lz5;->a:Lw3;

    .line 4
    .line 5
    iget-object p0, p0, Lw3;->o:Lp4;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    throw p1
.end method

.method public final D(Ljava/util/ArrayList;Ljava/util/Stack;[Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/AbstractCollection;Ljava/util/LinkedHashSet;)V
    .locals 17

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    const-string v8, ": "

    .line 4
    .line 5
    invoke-static {}, Lz5;->s()Ln5;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0}, Ln5;->b()Z

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    iget-object v9, v1, Ln3;->g:Lz5;

    .line 14
    .line 15
    if-eqz v2, :cond_0

    .line 16
    .line 17
    iget-object v2, v9, Lz5;->a:Lw3;

    .line 18
    .line 19
    invoke-virtual {v2}, Lw3;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v10

    .line 23
    new-instance v2, Ljava/util/HashSet;

    .line 24
    .line 25
    iget-object v3, v9, Lz5;->a:Lw3;

    .line 26
    .line 27
    iget-object v3, v3, Lw3;->b:Lv3;

    .line 28
    .line 29
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    .line 41
    .line 42
    .line 43
    move-result v2

    .line 44
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object v11

    .line 48
    iget-object v2, v9, Lz5;->a:Lw3;

    .line 49
    .line 50
    iget-object v2, v2, Lw3;->j:Ljava/util/ArrayList;

    .line 51
    .line 52
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 61
    .line 62
    .line 63
    move-result-object v12

    .line 64
    iget-object v2, v9, Lz5;->a:Lw3;

    .line 65
    .line 66
    iget-object v2, v2, Lw3;->g:Ljava/util/ArrayList;

    .line 67
    .line 68
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 69
    .line 70
    .line 71
    move-result-object v2

    .line 72
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 73
    .line 74
    .line 75
    move-result v2

    .line 76
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 77
    .line 78
    .line 79
    move-result-object v13

    .line 80
    iget-object v2, v9, Lz5;->a:Lw3;

    .line 81
    .line 82
    iget-object v2, v2, Lw3;->n:Ljava/util/ArrayList;

    .line 83
    .line 84
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 89
    .line 90
    .line 91
    move-result v2

    .line 92
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 93
    .line 94
    .line 95
    move-result-object v14

    .line 96
    iget-object v2, v9, Lz5;->a:Lw3;

    .line 97
    .line 98
    iget-object v2, v2, Lw3;->a:Lv3;

    .line 99
    .line 100
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    invoke-interface {v2}, Ljava/util/Map;->size()I

    .line 105
    .line 106
    .line 107
    move-result v2

    .line 108
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 109
    .line 110
    .line 111
    move-result-object v15

    .line 112
    filled-new-array/range {v10 .. v15}, [Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v2

    .line 116
    const/4 v3, 0x4

    .line 117
    const-string v4, "Initializing %s: %d options, %d positional parameters, %d required, %d groups, %d subcommands."

    .line 118
    .line 119
    invoke-static {v3, v0, v4, v2}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 120
    .line 121
    .line 122
    :cond_0
    iget-object v0, v9, Lz5;->a:Lw3;

    .line 123
    .line 124
    iget-object v0, v0, Lw3;->s:Lx3;

    .line 125
    .line 126
    invoke-virtual {v0}, Lx3;->a()Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    const/4 v0, 0x0

    .line 130
    iput v0, v1, Ln3;->c:I

    .line 131
    .line 132
    iput-boolean v0, v1, Ln3;->e:Z

    .line 133
    .line 134
    iput-boolean v0, v1, Ln3;->b:Z

    .line 135
    .line 136
    iget-object v2, v9, Lz5;->a:Lw3;

    .line 137
    .line 138
    new-instance v3, Lk5;

    .line 139
    .line 140
    invoke-direct {v3, v2}, Lk5;-><init>(Lw3;)V

    .line 141
    .line 142
    .line 143
    iput-object v3, v1, Ln3;->f:Lk5;

    .line 144
    .line 145
    iget-object v2, v9, Lz5;->a:Lw3;

    .line 146
    .line 147
    iget-object v2, v2, Lw3;->i:Ljava/util/ArrayList;

    .line 148
    .line 149
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 150
    .line 151
    .line 152
    move-result-object v2

    .line 153
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 154
    .line 155
    .line 156
    move-result-object v2

    .line 157
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 158
    .line 159
    .line 160
    move-result v3

    .line 161
    if-eqz v3, :cond_1

    .line 162
    .line 163
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    move-result-object v3

    .line 167
    check-cast v3, Lo4;

    .line 168
    .line 169
    invoke-static {v3}, Ln3;->m(Lt3;)V

    .line 170
    .line 171
    .line 172
    goto :goto_0

    .line 173
    :cond_1
    iget-object v2, v9, Lz5;->a:Lw3;

    .line 174
    .line 175
    iget-object v2, v2, Lw3;->j:Ljava/util/ArrayList;

    .line 176
    .line 177
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 178
    .line 179
    .line 180
    move-result-object v2

    .line 181
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 182
    .line 183
    .line 184
    move-result-object v2

    .line 185
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 186
    .line 187
    .line 188
    move-result v3

    .line 189
    if-eqz v3, :cond_2

    .line 190
    .line 191
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    move-result-object v3

    .line 195
    check-cast v3, Lt4;

    .line 196
    .line 197
    invoke-static {v3}, Ln3;->m(Lt3;)V

    .line 198
    .line 199
    .line 200
    goto :goto_1

    .line 201
    :cond_2
    iget-object v2, v9, Lz5;->a:Lw3;

    .line 202
    .line 203
    iget-object v2, v2, Lw3;->n:Ljava/util/ArrayList;

    .line 204
    .line 205
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 206
    .line 207
    .line 208
    move-result-object v2

    .line 209
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 210
    .line 211
    .line 212
    move-result-object v2

    .line 213
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 214
    .line 215
    .line 216
    move-result v3

    .line 217
    if-eqz v3, :cond_3

    .line 218
    .line 219
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 220
    .line 221
    .line 222
    move-result-object v3

    .line 223
    check-cast v3, Lr3;

    .line 224
    .line 225
    invoke-static {v3}, Ln3;->l(Lr3;)V

    .line 226
    .line 227
    .line 228
    goto :goto_2

    .line 229
    :cond_3
    iget-object v2, v9, Lz5;->a:Lw3;

    .line 230
    .line 231
    iget-object v2, v2, Lw3;->k:Ljava/util/ArrayList;

    .line 232
    .line 233
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 234
    .line 235
    .line 236
    move-result-object v2

    .line 237
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 238
    .line 239
    .line 240
    move-result-object v2

    .line 241
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 242
    .line 243
    .line 244
    move-result v3

    .line 245
    if-eqz v3, :cond_6

    .line 246
    .line 247
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 248
    .line 249
    .line 250
    move-result-object v3

    .line 251
    check-cast v3, Lw4;

    .line 252
    .line 253
    iget-object v4, v3, Lw4;->a:Lz3;

    .line 254
    .line 255
    iget-object v5, v3, Lw4;->b:Ld4;

    .line 256
    .line 257
    if-nez v5, :cond_5

    .line 258
    .line 259
    instance-of v5, v4, Ld4;

    .line 260
    .line 261
    if-eqz v5, :cond_4

    .line 262
    .line 263
    move-object v5, v4

    .line 264
    check-cast v5, Ld4;

    .line 265
    .line 266
    goto :goto_4

    .line 267
    :cond_4
    invoke-static {}, Lz5;->s()Ln5;

    .line 268
    .line 269
    .line 270
    move-result-object v3

    .line 271
    filled-new-array {v4}, [Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    move-result-object v4

    .line 275
    const/4 v5, 0x2

    .line 276
    const-string v6, "Unable to clear %s: it does not implement ISetter"

    .line 277
    .line 278
    invoke-static {v5, v3, v6, v4}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 279
    .line 280
    .line 281
    goto :goto_3

    .line 282
    :cond_5
    :goto_4
    :try_start_0
    iget-object v3, v3, Lw4;->c:Ljava/lang/Object;

    .line 283
    .line 284
    invoke-interface {v5, v3}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 285
    .line 286
    .line 287
    goto :goto_3

    .line 288
    :catch_0
    move-exception v0

    .line 289
    new-instance v1, Lp5;

    .line 290
    .line 291
    const-string v2, "Could not invoke setter (%s) with initial value: %s"

    .line 292
    .line 293
    filled-new-array {v5, v0}, [Ljava/lang/Object;

    .line 294
    .line 295
    .line 296
    move-result-object v3

    .line 297
    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 298
    .line 299
    .line 300
    move-result-object v2

    .line 301
    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 302
    .line 303
    .line 304
    throw v1

    .line 305
    :cond_6
    move-object/from16 v2, p1

    .line 306
    .line 307
    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 308
    .line 309
    .line 310
    new-instance v4, Ljava/util/ArrayList;

    .line 311
    .line 312
    iget-object v3, v9, Lz5;->a:Lw3;

    .line 313
    .line 314
    iget-object v3, v3, Lw3;->g:Ljava/util/ArrayList;

    .line 315
    .line 316
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 317
    .line 318
    .line 319
    move-result-object v3

    .line 320
    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 321
    .line 322
    .line 323
    invoke-interface/range {p5 .. p5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 324
    .line 325
    .line 326
    move-result-object v3

    .line 327
    :cond_7
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 328
    .line 329
    .line 330
    move-result v5

    .line 331
    const/4 v10, 0x0

    .line 332
    if-eqz v5, :cond_e

    .line 333
    .line 334
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 335
    .line 336
    .line 337
    move-result-object v5

    .line 338
    check-cast v5, Lt3;

    .line 339
    .line 340
    invoke-virtual {v5}, Lt3;->p()Z

    .line 341
    .line 342
    .line 343
    move-result v6

    .line 344
    if-eqz v6, :cond_c

    .line 345
    .line 346
    iget-object v6, v9, Lz5;->a:Lw3;

    .line 347
    .line 348
    move-object v7, v5

    .line 349
    check-cast v7, Lo4;

    .line 350
    .line 351
    invoke-virtual {v7}, Lo4;->w()Ljava/lang/String;

    .line 352
    .line 353
    .line 354
    move-result-object v7

    .line 355
    iget-object v6, v6, Lw3;->i:Ljava/util/ArrayList;

    .line 356
    .line 357
    invoke-static {v6}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 358
    .line 359
    .line 360
    move-result-object v6

    .line 361
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 362
    .line 363
    .line 364
    move-result-object v6

    .line 365
    :cond_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 366
    .line 367
    .line 368
    move-result v11

    .line 369
    if-eqz v11, :cond_b

    .line 370
    .line 371
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 372
    .line 373
    .line 374
    move-result-object v11

    .line 375
    check-cast v11, Lo4;

    .line 376
    .line 377
    invoke-virtual {v11}, Lo4;->x()[Ljava/lang/String;

    .line 378
    .line 379
    .line 380
    move-result-object v12

    .line 381
    array-length v13, v12

    .line 382
    move v14, v0

    .line 383
    :goto_6
    if-ge v14, v13, :cond_8

    .line 384
    .line 385
    aget-object v15, v12, v14

    .line 386
    .line 387
    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 388
    .line 389
    .line 390
    move-result v16

    .line 391
    if-nez v16, :cond_a

    .line 392
    .line 393
    invoke-static {v15}, Lw3;->y(Ljava/lang/String;)Ljava/lang/String;

    .line 394
    .line 395
    .line 396
    move-result-object v15

    .line 397
    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 398
    .line 399
    .line 400
    move-result v15

    .line 401
    if-eqz v15, :cond_9

    .line 402
    .line 403
    goto :goto_7

    .line 404
    :cond_9
    add-int/lit8 v14, v14, 0x1

    .line 405
    .line 406
    goto :goto_6

    .line 407
    :cond_a
    :goto_7
    move-object v10, v11

    .line 408
    :cond_b
    new-instance v6, Ljava/lang/StringBuilder;

    .line 409
    .line 410
    const-string v7, "inherited option "

    .line 411
    .line 412
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 413
    .line 414
    .line 415
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 416
    .line 417
    .line 418
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 419
    .line 420
    .line 421
    move-result-object v5

    .line 422
    invoke-static {v10, v5}, Lc5;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 423
    .line 424
    .line 425
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 426
    .line 427
    .line 428
    goto :goto_5

    .line 429
    :cond_c
    check-cast v5, Lt4;

    .line 430
    .line 431
    iget-object v6, v9, Lz5;->a:Lw3;

    .line 432
    .line 433
    iget-object v6, v6, Lw3;->j:Ljava/util/ArrayList;

    .line 434
    .line 435
    invoke-static {v6}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 436
    .line 437
    .line 438
    move-result-object v6

    .line 439
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 440
    .line 441
    .line 442
    move-result-object v6

    .line 443
    :cond_d
    :goto_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 444
    .line 445
    .line 446
    move-result v7

    .line 447
    if-eqz v7, :cond_7

    .line 448
    .line 449
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 450
    .line 451
    .line 452
    move-result-object v7

    .line 453
    check-cast v7, Lt4;

    .line 454
    .line 455
    iget-boolean v10, v7, Lt3;->a:Z

    .line 456
    .line 457
    if-eqz v10, :cond_d

    .line 458
    .line 459
    iget-object v10, v7, Lt4;->Q:Lr5;

    .line 460
    .line 461
    iget-object v11, v5, Lt4;->Q:Lr5;

    .line 462
    .line 463
    invoke-virtual {v10, v11}, Lr5;->equals(Ljava/lang/Object;)Z

    .line 464
    .line 465
    .line 466
    move-result v10

    .line 467
    if-eqz v10, :cond_d

    .line 468
    .line 469
    iget-object v10, v7, Lt3;->K:Lr5;

    .line 470
    .line 471
    iget-object v11, v5, Lt3;->K:Lr5;

    .line 472
    .line 473
    invoke-virtual {v10, v11}, Lr5;->equals(Ljava/lang/Object;)Z

    .line 474
    .line 475
    .line 476
    move-result v10

    .line 477
    if-eqz v10, :cond_d

    .line 478
    .line 479
    iget-object v10, v7, Lt3;->t:Lu4;

    .line 480
    .line 481
    iget-object v11, v5, Lt3;->t:Lu4;

    .line 482
    .line 483
    invoke-virtual {v10, v11}, Lu4;->equals(Ljava/lang/Object;)Z

    .line 484
    .line 485
    .line 486
    move-result v10

    .line 487
    if-eqz v10, :cond_d

    .line 488
    .line 489
    iget-object v10, v7, Lt3;->d:Ljava/lang/String;

    .line 490
    .line 491
    invoke-virtual {v7, v10}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 492
    .line 493
    .line 494
    move-result-object v10

    .line 495
    iget-object v11, v5, Lt3;->d:Ljava/lang/String;

    .line 496
    .line 497
    invoke-virtual {v5, v11}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 498
    .line 499
    .line 500
    move-result-object v11

    .line 501
    invoke-static {v10, v11}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 502
    .line 503
    .line 504
    move-result v10

    .line 505
    if-eqz v10, :cond_d

    .line 506
    .line 507
    iget-boolean v10, v7, Lt3;->e:Z

    .line 508
    .line 509
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 510
    .line 511
    .line 512
    move-result-object v10

    .line 513
    iget-boolean v11, v5, Lt3;->e:Z

    .line 514
    .line 515
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 516
    .line 517
    .line 518
    move-result-object v11

    .line 519
    invoke-virtual {v10, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 520
    .line 521
    .line 522
    move-result v10

    .line 523
    if-eqz v10, :cond_d

    .line 524
    .line 525
    invoke-virtual {v7}, Lt3;->r()Z

    .line 526
    .line 527
    .line 528
    move-result v10

    .line 529
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 530
    .line 531
    .line 532
    move-result-object v10

    .line 533
    invoke-virtual {v5}, Lt3;->r()Z

    .line 534
    .line 535
    .line 536
    move-result v11

    .line 537
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 538
    .line 539
    .line 540
    move-result-object v11

    .line 541
    invoke-virtual {v10, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 542
    .line 543
    .line 544
    move-result v10

    .line 545
    if-eqz v10, :cond_d

    .line 546
    .line 547
    iget-object v10, v7, Lt3;->r:Ljava/lang/String;

    .line 548
    .line 549
    invoke-virtual {v7, v10}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 550
    .line 551
    .line 552
    move-result-object v10

    .line 553
    iget-object v11, v5, Lt3;->r:Ljava/lang/String;

    .line 554
    .line 555
    invoke-virtual {v5, v11}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 556
    .line 557
    .line 558
    move-result-object v11

    .line 559
    invoke-static {v10, v11}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 560
    .line 561
    .line 562
    move-result v10

    .line 563
    if-eqz v10, :cond_d

    .line 564
    .line 565
    invoke-virtual {v7}, Lt3;->f()[Ljava/lang/String;

    .line 566
    .line 567
    .line 568
    move-result-object v10

    .line 569
    invoke-virtual {v5}, Lt3;->f()[Ljava/lang/String;

    .line 570
    .line 571
    .line 572
    move-result-object v11

    .line 573
    invoke-static {v10, v11}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    .line 574
    .line 575
    .line 576
    move-result v10

    .line 577
    if-eqz v10, :cond_d

    .line 578
    .line 579
    iget-object v10, v7, Lt3;->g:Ljava/lang/String;

    .line 580
    .line 581
    invoke-virtual {v7, v10}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 582
    .line 583
    .line 584
    move-result-object v10

    .line 585
    iget-object v11, v5, Lt3;->g:Ljava/lang/String;

    .line 586
    .line 587
    invoke-virtual {v5, v11}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 588
    .line 589
    .line 590
    move-result-object v11

    .line 591
    invoke-static {v10, v11}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 592
    .line 593
    .line 594
    move-result v10

    .line 595
    if-eqz v10, :cond_d

    .line 596
    .line 597
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 598
    .line 599
    .line 600
    goto/16 :goto_8

    .line 601
    .line 602
    :cond_e
    new-instance v3, Lq5;

    .line 603
    .line 604
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 605
    .line 606
    .line 607
    invoke-static {v4, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 608
    .line 609
    .line 610
    iget-object v3, v9, Lz5;->a:Lw3;

    .line 611
    .line 612
    iget-object v3, v3, Lw3;->o:Lp4;

    .line 613
    .line 614
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 615
    .line 616
    .line 617
    iget-object v3, v1, Ln3;->f:Lk5;

    .line 618
    .line 619
    iget-boolean v3, v3, Lk5;->n:Z

    .line 620
    .line 621
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 622
    .line 623
    .line 624
    move-result-object v3

    .line 625
    iget-object v5, v1, Ln3;->f:Lk5;

    .line 626
    .line 627
    iget-boolean v5, v5, Lk5;->m:Z

    .line 628
    .line 629
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 630
    .line 631
    .line 632
    move-result-object v5

    .line 633
    const-string v6, "usageHelpRequested"

    .line 634
    .line 635
    filled-new-array {v6, v5}, [Ljava/lang/Object;

    .line 636
    .line 637
    .line 638
    move-result-object v5

    .line 639
    const-string v6, "versionHelpRequested"

    .line 640
    .line 641
    invoke-static {v6, v3, v5}, Lz5;->k(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/util/LinkedHashMap;

    .line 642
    .line 643
    .line 644
    iget-object v3, v9, Lz5;->a:Lw3;

    .line 645
    .line 646
    iget-object v3, v3, Lw3;->L:Ld5;

    .line 647
    .line 648
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 649
    .line 650
    .line 651
    invoke-virtual/range {p2 .. p2}, Ljava/util/AbstractCollection;->size()I

    .line 652
    .line 653
    .line 654
    const/4 v11, 0x1

    .line 655
    move-object/from16 v3, p2

    .line 656
    .line 657
    move-object/from16 v6, p3

    .line 658
    .line 659
    move-object/from16 v7, p4

    .line 660
    .line 661
    move-object/from16 v5, p6

    .line 662
    .line 663
    :try_start_1
    invoke-virtual/range {v1 .. v7}, Ln3;->E(Ljava/util/ArrayList;Ljava/util/Stack;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;[Ljava/lang/String;Ljava/util/ArrayList;)V
    :try_end_1
    .catch Ll3; {:try_start_1 .. :try_end_1} :catch_5
    .catch Lh5; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_6

    .line 664
    .line 665
    .line 666
    :try_start_2
    invoke-virtual {v1, v4, v5}, Ln3;->d(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;)V
    :try_end_2
    .catch Ll3; {:try_start_2 .. :try_end_2} :catch_5
    .catch Lh5; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    .line 667
    .line 668
    .line 669
    invoke-virtual/range {p2 .. p2}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 670
    .line 671
    .line 672
    invoke-virtual {v1}, Ln3;->z()Z

    .line 673
    .line 674
    .line 675
    move-result v2

    .line 676
    move-object v3, v9

    .line 677
    :goto_9
    iget-object v3, v3, Lz5;->a:Lw3;

    .line 678
    .line 679
    iget-object v3, v3, Lw3;->u:Lw3;

    .line 680
    .line 681
    if-nez v3, :cond_f

    .line 682
    .line 683
    move-object v5, v10

    .line 684
    goto :goto_a

    .line 685
    :cond_f
    iget-object v5, v3, Lw3;->t:Lz5;

    .line 686
    .line 687
    :goto_a
    if-eqz v5, :cond_11

    .line 688
    .line 689
    if-nez v3, :cond_10

    .line 690
    .line 691
    move-object v3, v10

    .line 692
    goto :goto_b

    .line 693
    :cond_10
    iget-object v3, v3, Lw3;->t:Lz5;

    .line 694
    .line 695
    :goto_b
    iget-object v5, v3, Lz5;->b:Ln3;

    .line 696
    .line 697
    invoke-virtual {v5}, Ln3;->z()Z

    .line 698
    .line 699
    .line 700
    move-result v5

    .line 701
    or-int/2addr v2, v5

    .line 702
    goto :goto_9

    .line 703
    :cond_11
    if-nez v2, :cond_23

    .line 704
    .line 705
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 706
    .line 707
    .line 708
    move-result v2

    .line 709
    if-nez v2, :cond_15

    .line 710
    .line 711
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 712
    .line 713
    .line 714
    move-result v2

    .line 715
    move v3, v0

    .line 716
    :goto_c
    if-ge v3, v2, :cond_15

    .line 717
    .line 718
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 719
    .line 720
    .line 721
    move-result-object v5

    .line 722
    add-int/lit8 v3, v3, 0x1

    .line 723
    .line 724
    check-cast v5, Lt3;

    .line 725
    .line 726
    iget-object v6, v5, Lt3;->k:Lr3;

    .line 727
    .line 728
    if-nez v6, :cond_12

    .line 729
    .line 730
    move v6, v11

    .line 731
    goto :goto_d

    .line 732
    :cond_12
    move v6, v0

    .line 733
    :goto_d
    if-eqz v6, :cond_14

    .line 734
    .line 735
    invoke-virtual {v5}, Lt3;->p()Z

    .line 736
    .line 737
    .line 738
    move-result v6

    .line 739
    if-nez v6, :cond_13

    .line 740
    .line 741
    iget-object v6, v5, Lt3;->K:Lr5;

    .line 742
    .line 743
    move-object/from16 v7, p2

    .line 744
    .line 745
    invoke-virtual {v1, v5, v6, v7}, Ln3;->h(Lt3;Lr5;Ljava/util/Stack;)Z

    .line 746
    .line 747
    .line 748
    goto :goto_c

    .line 749
    :cond_13
    invoke-virtual {v1}, Ln3;->n()Lp4;

    .line 750
    .line 751
    .line 752
    move-result-object v0

    .line 753
    invoke-virtual {v0}, Lp4;->a()Ljava/lang/String;

    .line 754
    .line 755
    .line 756
    move-result-object v0

    .line 757
    invoke-static {v9, v4, v0}, Lo3;->a(Lz5;Ljava/util/ArrayList;Ljava/lang/String;)Lo3;

    .line 758
    .line 759
    .line 760
    move-result-object v0

    .line 761
    invoke-virtual {v1, v0}, Ln3;->C(Lp5;)V

    .line 762
    .line 763
    .line 764
    throw v10

    .line 765
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 766
    .line 767
    const-string v1, "Arguments in a group are not necessarily required for the command"

    .line 768
    .line 769
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 770
    .line 771
    .line 772
    throw v0

    .line 773
    :cond_15
    iget-object v2, v1, Ln3;->f:Lk5;

    .line 774
    .line 775
    iget-object v2, v2, Lk5;->g:Ljava/util/ArrayList;

    .line 776
    .line 777
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 778
    .line 779
    .line 780
    move-result v2

    .line 781
    if-nez v2, :cond_21

    .line 782
    .line 783
    iget-object v2, v1, Ln3;->f:Lk5;

    .line 784
    .line 785
    iget-object v2, v2, Lk5;->g:Ljava/util/ArrayList;

    .line 786
    .line 787
    new-array v3, v0, [Ljava/lang/String;

    .line 788
    .line 789
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 790
    .line 791
    .line 792
    move-result-object v2

    .line 793
    check-cast v2, [Ljava/lang/String;

    .line 794
    .line 795
    iget-object v3, v9, Lz5;->a:Lw3;

    .line 796
    .line 797
    iget-object v3, v3, Lw3;->k:Ljava/util/ArrayList;

    .line 798
    .line 799
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 800
    .line 801
    .line 802
    move-result-object v3

    .line 803
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 804
    .line 805
    .line 806
    move-result-object v3

    .line 807
    :goto_e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 808
    .line 809
    .line 810
    move-result v4

    .line 811
    if-eqz v4, :cond_18

    .line 812
    .line 813
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 814
    .line 815
    .line 816
    move-result-object v4

    .line 817
    check-cast v4, Lw4;

    .line 818
    .line 819
    invoke-virtual {v2}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    .line 820
    .line 821
    .line 822
    move-result-object v5

    .line 823
    check-cast v5, [Ljava/lang/String;

    .line 824
    .line 825
    iget-object v6, v4, Lw4;->a:Lz3;

    .line 826
    .line 827
    iget-object v4, v4, Lw4;->b:Ld4;

    .line 828
    .line 829
    if-eqz v4, :cond_16

    .line 830
    .line 831
    :try_start_3
    invoke-interface {v4, v5}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 832
    .line 833
    .line 834
    goto :goto_e

    .line 835
    :catch_1
    move-exception v0

    .line 836
    new-instance v1, Lp5;

    .line 837
    .line 838
    invoke-static {v5}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 839
    .line 840
    .line 841
    move-result-object v2

    .line 842
    filled-new-array {v4, v2, v0}, [Ljava/lang/Object;

    .line 843
    .line 844
    .line 845
    move-result-object v2

    .line 846
    const-string v3, "Could not invoke setter (%s) with unmatched argument array \'%s\': %s"

    .line 847
    .line 848
    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 849
    .line 850
    .line 851
    move-result-object v2

    .line 852
    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 853
    .line 854
    .line 855
    throw v1

    .line 856
    :cond_16
    :try_start_4
    invoke-interface {v6}, Lz3;->get()Ljava/lang/Object;

    .line 857
    .line 858
    .line 859
    move-result-object v4

    .line 860
    check-cast v4, Ljava/util/Collection;

    .line 861
    .line 862
    if-nez v4, :cond_17

    .line 863
    .line 864
    new-instance v4, Ljava/util/ArrayList;

    .line 865
    .line 866
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 867
    .line 868
    .line 869
    move-object v7, v6

    .line 870
    check-cast v7, Ld4;

    .line 871
    .line 872
    invoke-interface {v7, v4}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 873
    .line 874
    .line 875
    goto :goto_f

    .line 876
    :catch_2
    move-exception v0

    .line 877
    goto :goto_10

    .line 878
    :cond_17
    :goto_f
    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 879
    .line 880
    .line 881
    move-result-object v7

    .line 882
    invoke-interface {v4, v7}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 883
    .line 884
    .line 885
    goto :goto_e

    .line 886
    :goto_10
    new-instance v1, Lp5;

    .line 887
    .line 888
    invoke-static {v5}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 889
    .line 890
    .line 891
    move-result-object v2

    .line 892
    filled-new-array {v2, v6, v0}, [Ljava/lang/Object;

    .line 893
    .line 894
    .line 895
    move-result-object v2

    .line 896
    const-string v3, "Could not add unmatched argument array \'%s\' to collection returned by getter (%s): %s"

    .line 897
    .line 898
    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 899
    .line 900
    .line 901
    move-result-object v2

    .line 902
    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 903
    .line 904
    .line 905
    throw v1

    .line 906
    :cond_18
    iget-object v2, v9, Lz5;->a:Lw3;

    .line 907
    .line 908
    iget-object v2, v2, Lw3;->o:Lp4;

    .line 909
    .line 910
    iget-boolean v2, v2, Lp4;->d:Z

    .line 911
    .line 912
    if-nez v2, :cond_20

    .line 913
    .line 914
    new-instance v2, Lo3;

    .line 915
    .line 916
    iget-object v3, v1, Ln3;->f:Lk5;

    .line 917
    .line 918
    iget-object v3, v3, Lk5;->g:Ljava/util/ArrayList;

    .line 919
    .line 920
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 921
    .line 922
    .line 923
    move-result-object v3

    .line 924
    new-instance v4, Ljava/lang/StringBuilder;

    .line 925
    .line 926
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 927
    .line 928
    .line 929
    const-string v5, "unmatched list"

    .line 930
    .line 931
    invoke-static {v3, v5}, Lc5;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 932
    .line 933
    .line 934
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 935
    .line 936
    .line 937
    move-result v5

    .line 938
    const-string v6, ""

    .line 939
    .line 940
    if-ne v5, v11, :cond_19

    .line 941
    .line 942
    move-object v5, v6

    .line 943
    goto :goto_11

    .line 944
    :cond_19
    const-string v5, "s"

    .line 945
    .line 946
    :goto_11
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 947
    .line 948
    .line 949
    move-result v7

    .line 950
    if-nez v7, :cond_1a

    .line 951
    .line 952
    iget-object v7, v9, Lz5;->a:Lw3;

    .line 953
    .line 954
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 955
    .line 956
    .line 957
    move-result-object v12

    .line 958
    check-cast v12, Ljava/lang/String;

    .line 959
    .line 960
    invoke-virtual {v7, v12}, Lw3;->w(Ljava/lang/String;)Z

    .line 961
    .line 962
    .line 963
    move-result v7

    .line 964
    if-eqz v7, :cond_1a

    .line 965
    .line 966
    const-string v7, "Unknown option"

    .line 967
    .line 968
    invoke-virtual {v7, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 969
    .line 970
    .line 971
    move-result-object v5

    .line 972
    goto :goto_14

    .line 973
    :cond_1a
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 974
    .line 975
    .line 976
    move-result v7

    .line 977
    if-ne v7, v11, :cond_1b

    .line 978
    .line 979
    const-string v7, " at"

    .line 980
    .line 981
    goto :goto_12

    .line 982
    :cond_1b
    const-string v7, " from"

    .line 983
    .line 984
    :goto_12
    iget-object v11, v9, Lz5;->b:Ln3;

    .line 985
    .line 986
    iget-object v11, v11, Ln3;->f:Lk5;

    .line 987
    .line 988
    if-nez v11, :cond_1c

    .line 989
    .line 990
    move v11, v0

    .line 991
    goto :goto_13

    .line 992
    :cond_1c
    iget v11, v11, Lk5;->h:I

    .line 993
    .line 994
    :goto_13
    new-instance v12, Ljava/lang/StringBuilder;

    .line 995
    .line 996
    const-string v13, "Unmatched argument"

    .line 997
    .line 998
    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 999
    .line 1000
    .line 1001
    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1002
    .line 1003
    .line 1004
    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1005
    .line 1006
    .line 1007
    const-string v5, " index "

    .line 1008
    .line 1009
    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1010
    .line 1011
    .line 1012
    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1013
    .line 1014
    .line 1015
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1016
    .line 1017
    .line 1018
    move-result-object v5

    .line 1019
    :goto_14
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1020
    .line 1021
    .line 1022
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1023
    .line 1024
    .line 1025
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 1026
    .line 1027
    .line 1028
    move-result-object v5

    .line 1029
    move-object v7, v6

    .line 1030
    :goto_15
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 1031
    .line 1032
    .line 1033
    move-result v8

    .line 1034
    if-eqz v8, :cond_1f

    .line 1035
    .line 1036
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1037
    .line 1038
    .line 1039
    move-result-object v8

    .line 1040
    check-cast v8, Ljava/lang/String;

    .line 1041
    .line 1042
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 1043
    .line 1044
    .line 1045
    move-result v11

    .line 1046
    if-lez v11, :cond_1d

    .line 1047
    .line 1048
    const-string v11, ", "

    .line 1049
    .line 1050
    invoke-virtual {v7, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1051
    .line 1052
    .line 1053
    move-result-object v7

    .line 1054
    :cond_1d
    if-eqz v8, :cond_1e

    .line 1055
    .line 1056
    const-string v11, " (while processing option:"

    .line 1057
    .line 1058
    invoke-virtual {v8, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 1059
    .line 1060
    .line 1061
    move-result v11

    .line 1062
    if-ltz v11, :cond_1e

    .line 1063
    .line 1064
    invoke-virtual {v8, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 1065
    .line 1066
    .line 1067
    move-result-object v12

    .line 1068
    invoke-virtual {v8, v0, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 1069
    .line 1070
    .line 1071
    move-result-object v8

    .line 1072
    goto :goto_16

    .line 1073
    :cond_1e
    move-object v12, v6

    .line 1074
    :goto_16
    new-instance v11, Ljava/lang/StringBuilder;

    .line 1075
    .line 1076
    invoke-direct {v11, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1077
    .line 1078
    .line 1079
    const-string v7, "\'"

    .line 1080
    .line 1081
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1082
    .line 1083
    .line 1084
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1085
    .line 1086
    .line 1087
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1088
    .line 1089
    .line 1090
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1091
    .line 1092
    .line 1093
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1094
    .line 1095
    .line 1096
    move-result-object v7

    .line 1097
    goto :goto_15

    .line 1098
    :cond_1f
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1099
    .line 1100
    .line 1101
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1102
    .line 1103
    .line 1104
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1105
    .line 1106
    .line 1107
    move-result-object v0

    .line 1108
    invoke-direct {v2, v9, v0}, Lh5;-><init>(Lz5;Ljava/lang/String;)V

    .line 1109
    .line 1110
    .line 1111
    new-instance v0, Ljava/util/ArrayList;

    .line 1112
    .line 1113
    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1114
    .line 1115
    .line 1116
    invoke-virtual {v1, v2}, Ln3;->C(Lp5;)V

    .line 1117
    .line 1118
    .line 1119
    throw v10

    .line 1120
    :cond_20
    invoke-static {}, Lz5;->s()Ln5;

    .line 1121
    .line 1122
    .line 1123
    move-result-object v0

    .line 1124
    invoke-virtual {v0}, Ln5;->c()Z

    .line 1125
    .line 1126
    .line 1127
    move-result v2

    .line 1128
    if-eqz v2, :cond_21

    .line 1129
    .line 1130
    iget-object v2, v1, Ln3;->f:Lk5;

    .line 1131
    .line 1132
    iget-object v2, v2, Lk5;->g:Ljava/util/ArrayList;

    .line 1133
    .line 1134
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 1135
    .line 1136
    .line 1137
    move-result-object v2

    .line 1138
    const/4 v3, 0x3

    .line 1139
    const-string v4, "Unmatched arguments: %s"

    .line 1140
    .line 1141
    invoke-static {v3, v0, v4, v2}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1142
    .line 1143
    .line 1144
    :cond_21
    iget-object v0, v1, Ln3;->f:Lk5;

    .line 1145
    .line 1146
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1147
    .line 1148
    .line 1149
    iget-object v1, v0, Lk5;->a:Lw3;

    .line 1150
    .line 1151
    new-instance v2, Ljava/util/ArrayList;

    .line 1152
    .line 1153
    iget-object v3, v0, Lk5;->c:Ljava/util/ArrayList;

    .line 1154
    .line 1155
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1156
    .line 1157
    .line 1158
    new-instance v2, Ljava/util/LinkedHashSet;

    .line 1159
    .line 1160
    iget-object v3, v0, Lk5;->e:Ljava/util/LinkedHashSet;

    .line 1161
    .line 1162
    invoke-direct {v2, v3}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 1163
    .line 1164
    .line 1165
    new-instance v2, Ljava/util/ArrayList;

    .line 1166
    .line 1167
    iget-object v3, v0, Lk5;->g:Ljava/util/ArrayList;

    .line 1168
    .line 1169
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1170
    .line 1171
    .line 1172
    new-instance v2, Ljava/util/ArrayList;

    .line 1173
    .line 1174
    iget-object v3, v0, Lk5;->i:Ljava/util/ArrayList;

    .line 1175
    .line 1176
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1177
    .line 1178
    .line 1179
    new-instance v2, Ljava/util/ArrayList;

    .line 1180
    .line 1181
    iget-object v3, v0, Lk5;->j:Ljava/util/ArrayList;

    .line 1182
    .line 1183
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1184
    .line 1185
    .line 1186
    new-instance v2, Ljava/util/ArrayList;

    .line 1187
    .line 1188
    iget-object v3, v0, Lk5;->b:Ljava/util/ArrayList;

    .line 1189
    .line 1190
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1191
    .line 1192
    .line 1193
    new-instance v2, Ljava/util/LinkedHashSet;

    .line 1194
    .line 1195
    iget-object v3, v0, Lk5;->f:Ljava/util/LinkedHashSet;

    .line 1196
    .line 1197
    invoke-direct {v2, v3}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 1198
    .line 1199
    .line 1200
    new-instance v2, Ljava/util/ArrayList;

    .line 1201
    .line 1202
    iget-object v3, v0, Lk5;->d:Ljava/util/ArrayList;

    .line 1203
    .line 1204
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1205
    .line 1206
    .line 1207
    new-instance v2, Ljava/util/ArrayList;

    .line 1208
    .line 1209
    iget-object v3, v0, Lk5;->k:Ljava/util/ArrayList;

    .line 1210
    .line 1211
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1212
    .line 1213
    .line 1214
    new-instance v2, Ljava/util/ArrayList;

    .line 1215
    .line 1216
    iget-object v3, v0, Lk5;->p:Ljava/util/ArrayList;

    .line 1217
    .line 1218
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1219
    .line 1220
    .line 1221
    iget-object v0, v0, Lk5;->r:Lm5;

    .line 1222
    .line 1223
    invoke-virtual {v0}, Lm5;->k()V

    .line 1224
    .line 1225
    .line 1226
    iget-object v2, v1, Lw3;->n:Ljava/util/ArrayList;

    .line 1227
    .line 1228
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 1229
    .line 1230
    .line 1231
    move-result-object v2

    .line 1232
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 1233
    .line 1234
    .line 1235
    move-result-object v2

    .line 1236
    :goto_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 1237
    .line 1238
    .line 1239
    move-result v3

    .line 1240
    if-eqz v3, :cond_22

    .line 1241
    .line 1242
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1243
    .line 1244
    .line 1245
    move-result-object v3

    .line 1246
    check-cast v3, Lr3;

    .line 1247
    .line 1248
    invoke-virtual {v0, v3}, Lm5;->l(Lr3;)V

    .line 1249
    .line 1250
    .line 1251
    goto :goto_17

    .line 1252
    :cond_22
    iget-object v1, v1, Lw3;->t:Lz5;

    .line 1253
    .line 1254
    invoke-virtual {v0, v1}, Lm5;->m(Lz5;)V

    .line 1255
    .line 1256
    .line 1257
    :cond_23
    return-void

    .line 1258
    :catch_3
    move-exception v0

    .line 1259
    move-object/from16 v7, p2

    .line 1260
    .line 1261
    goto :goto_18

    .line 1262
    :catch_4
    move-exception v0

    .line 1263
    goto :goto_1a

    .line 1264
    :catch_5
    move-exception v0

    .line 1265
    goto :goto_1b

    .line 1266
    :catch_6
    move-exception v0

    .line 1267
    move-object v7, v3

    .line 1268
    :goto_18
    array-length v2, v6

    .line 1269
    invoke-virtual {v7}, Ljava/util/AbstractCollection;->size()I

    .line 1270
    .line 1271
    .line 1272
    move-result v3

    .line 1273
    sub-int/2addr v2, v3

    .line 1274
    sub-int/2addr v2, v11

    .line 1275
    if-ltz v2, :cond_24

    .line 1276
    .line 1277
    array-length v3, v6

    .line 1278
    if-ge v2, v3, :cond_24

    .line 1279
    .line 1280
    aget-object v3, v6, v2

    .line 1281
    .line 1282
    goto :goto_19

    .line 1283
    :cond_24
    const-string v3, "?"

    .line 1284
    .line 1285
    :goto_19
    new-instance v4, Ljava/lang/StringBuilder;

    .line 1286
    .line 1287
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1288
    .line 1289
    .line 1290
    move-result-object v5

    .line 1291
    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 1292
    .line 1293
    .line 1294
    move-result-object v5

    .line 1295
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1296
    .line 1297
    .line 1298
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1299
    .line 1300
    .line 1301
    invoke-virtual {v0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    .line 1302
    .line 1303
    .line 1304
    move-result-object v5

    .line 1305
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1306
    .line 1307
    .line 1308
    const-string v5, " while processing argument at or before arg["

    .line 1309
    .line 1310
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1311
    .line 1312
    .line 1313
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1314
    .line 1315
    .line 1316
    const-string v2, "] \'"

    .line 1317
    .line 1318
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1319
    .line 1320
    .line 1321
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1322
    .line 1323
    .line 1324
    const-string v2, "\' in "

    .line 1325
    .line 1326
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1327
    .line 1328
    .line 1329
    invoke-static {v6}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 1330
    .line 1331
    .line 1332
    move-result-object v2

    .line 1333
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1334
    .line 1335
    .line 1336
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1337
    .line 1338
    .line 1339
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 1340
    .line 1341
    .line 1342
    move-result-object v2

    .line 1343
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1344
    .line 1345
    .line 1346
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1347
    .line 1348
    .line 1349
    move-result-object v2

    .line 1350
    new-instance v4, Lh5;

    .line 1351
    .line 1352
    invoke-direct {v4, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1353
    .line 1354
    .line 1355
    if-eqz v3, :cond_25

    .line 1356
    .line 1357
    invoke-virtual {v1, v4}, Ln3;->C(Lp5;)V

    .line 1358
    .line 1359
    .line 1360
    throw v10

    .line 1361
    :cond_25
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 1362
    .line 1363
    const-string v1, "ArgSpec and value cannot both be null"

    .line 1364
    .line 1365
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 1366
    .line 1367
    .line 1368
    throw v0

    .line 1369
    :goto_1a
    invoke-virtual {v1, v0}, Ln3;->C(Lp5;)V

    .line 1370
    .line 1371
    .line 1372
    throw v10

    .line 1373
    :goto_1b
    invoke-virtual {v1, v0}, Ln3;->C(Lp5;)V

    .line 1374
    .line 1375
    .line 1376
    throw v10
.end method

.method public final E(Ljava/util/ArrayList;Ljava/util/Stack;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;[Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 25

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v4, p2

    .line 4
    .line 5
    move-object/from16 v5, p3

    .line 6
    .line 7
    move-object/from16 v7, p4

    .line 8
    .line 9
    iget-object v1, v0, Ln3;->f:Lk5;

    .line 10
    .line 11
    iget-object v1, v1, Lk5;->j:Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    new-instance v1, Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 22
    .line 23
    .line 24
    invoke-static {v1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 25
    .line 26
    .line 27
    iget-object v2, v0, Ln3;->f:Lk5;

    .line 28
    .line 29
    iget-object v2, v2, Lk5;->j:Ljava/util/ArrayList;

    .line 30
    .line 31
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 32
    .line 33
    .line 34
    iget-object v1, v0, Ln3;->f:Lk5;

    .line 35
    .line 36
    iget-object v1, v1, Lk5;->i:Ljava/util/ArrayList;

    .line 37
    .line 38
    invoke-static/range {p5 .. p5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 43
    .line 44
    .line 45
    iget-object v1, v0, Ln3;->f:Lk5;

    .line 46
    .line 47
    move-object/from16 v8, p6

    .line 48
    .line 49
    iput-object v8, v1, Lk5;->q:Ljava/util/ArrayList;

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_0
    move-object/from16 v8, p6

    .line 53
    .line 54
    :goto_0
    invoke-virtual {v0}, Ln3;->n()Lp4;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    invoke-virtual {v1}, Lp4;->a()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v9

    .line 62
    invoke-static {}, Lz5;->s()Ln5;

    .line 63
    .line 64
    .line 65
    move-result-object v11

    .line 66
    :goto_1
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 67
    .line 68
    .line 69
    move-result v1

    .line 70
    if-nez v1, :cond_32

    .line 71
    .line 72
    iget-boolean v1, v0, Ln3;->e:Z

    .line 73
    .line 74
    const/4 v10, 0x0

    .line 75
    if-eqz v1, :cond_1

    .line 76
    .line 77
    :goto_2
    invoke-virtual {v4}, Ljava/util/Stack;->empty()Z

    .line 78
    .line 79
    .line 80
    move-result v1

    .line 81
    if-nez v1, :cond_32

    .line 82
    .line 83
    invoke-virtual {v0, v5, v7, v10, v4}, Ln3;->F(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;ZLjava/util/Stack;)V

    .line 84
    .line 85
    .line 86
    goto :goto_2

    .line 87
    :cond_1
    invoke-virtual {v4}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v1

    .line 91
    check-cast v1, Ljava/lang/String;

    .line 92
    .line 93
    iget-object v12, v0, Ln3;->g:Lz5;

    .line 94
    .line 95
    if-eqz v1, :cond_3

    .line 96
    .line 97
    iget-object v2, v12, Lz5;->a:Lw3;

    .line 98
    .line 99
    iget-object v2, v2, Lw3;->o:Lp4;

    .line 100
    .line 101
    iget-boolean v2, v2, Lp4;->c:Z

    .line 102
    .line 103
    if-nez v2, :cond_2

    .line 104
    .line 105
    goto :goto_3

    .line 106
    :cond_2
    invoke-static {v1}, Lz5;->r(Ljava/lang/String;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v2

    .line 110
    goto :goto_4

    .line 111
    :cond_3
    :goto_3
    move-object v2, v1

    .line 112
    :goto_4
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    move-result v3

    .line 116
    xor-int/lit8 v6, v3, 0x1

    .line 117
    .line 118
    invoke-virtual {v11}, Ln5;->b()Z

    .line 119
    .line 120
    .line 121
    move-result v13

    .line 122
    const/4 v14, 0x4

    .line 123
    const/4 v15, 0x1

    .line 124
    if-eqz v13, :cond_5

    .line 125
    .line 126
    move-object/from16 v13, p5

    .line 127
    .line 128
    array-length v10, v13

    .line 129
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->size()I

    .line 130
    .line 131
    .line 132
    move-result v17

    .line 133
    add-int/lit8 v17, v17, 0x1

    .line 134
    .line 135
    sub-int v10, v10, v17

    .line 136
    .line 137
    if-nez v3, :cond_4

    .line 138
    .line 139
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 140
    .line 141
    .line 142
    move-result-object v3

    .line 143
    invoke-static {v4}, Lz5;->e(Ljava/util/Stack;)Ljava/util/Stack;

    .line 144
    .line 145
    .line 146
    move-result-object v10

    .line 147
    invoke-static {v10}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 148
    .line 149
    .line 150
    filled-new-array {v3, v2, v1, v10}, [Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object v1

    .line 154
    const-string v3, "[%d] Processing argument \'%s\' (trimmed from \'%s\'). Remainder=%s"

    .line 155
    .line 156
    invoke-static {v14, v11, v3, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 157
    .line 158
    .line 159
    goto :goto_5

    .line 160
    :cond_4
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 161
    .line 162
    .line 163
    move-result-object v1

    .line 164
    invoke-static {v4}, Lz5;->e(Ljava/util/Stack;)Ljava/util/Stack;

    .line 165
    .line 166
    .line 167
    move-result-object v3

    .line 168
    invoke-static {v3}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 169
    .line 170
    .line 171
    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object v1

    .line 175
    const-string v3, "[%d] Processing argument \'%s\'. Remainder=%s"

    .line 176
    .line 177
    invoke-static {v14, v11, v3, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 178
    .line 179
    .line 180
    goto :goto_5

    .line 181
    :cond_5
    move-object/from16 v13, p5

    .line 182
    .line 183
    :goto_5
    iget-object v1, v12, Lz5;->a:Lw3;

    .line 184
    .line 185
    iget-object v1, v1, Lw3;->o:Lp4;

    .line 186
    .line 187
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 188
    .line 189
    .line 190
    const-string v1, "--"

    .line 191
    .line 192
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 193
    .line 194
    .line 195
    move-result v3

    .line 196
    iget-object v10, v12, Lz5;->a:Lw3;

    .line 197
    .line 198
    const/4 v14, 0x3

    .line 199
    if-eqz v3, :cond_6

    .line 200
    .line 201
    iget-object v2, v10, Lw3;->o:Lp4;

    .line 202
    .line 203
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 204
    .line 205
    .line 206
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 207
    .line 208
    .line 209
    move-result-object v1

    .line 210
    const-string v2, "Found end-of-options delimiter \'%s\'. Treating remainder as positional parameters."

    .line 211
    .line 212
    invoke-static {v14, v11, v2, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 213
    .line 214
    .line 215
    iput-boolean v15, v0, Ln3;->e:Z

    .line 216
    .line 217
    :goto_6
    invoke-virtual {v4}, Ljava/util/Stack;->empty()Z

    .line 218
    .line 219
    .line 220
    move-result v1

    .line 221
    if-nez v1, :cond_32

    .line 222
    .line 223
    const/4 v1, 0x0

    .line 224
    invoke-virtual {v0, v5, v7, v1, v4}, Ln3;->F(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;ZLjava/util/Stack;)V

    .line 225
    .line 226
    .line 227
    goto :goto_6

    .line 228
    :cond_6
    iget-object v1, v10, Lw3;->a:Lv3;

    .line 229
    .line 230
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 231
    .line 232
    .line 233
    move-result-object v1

    .line 234
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    .line 236
    .line 237
    move-result-object v1

    .line 238
    check-cast v1, Lz5;

    .line 239
    .line 240
    if-nez v1, :cond_7

    .line 241
    .line 242
    iget-object v3, v12, Lz5;->a:Lw3;

    .line 243
    .line 244
    iget-object v3, v3, Lw3;->o:Lp4;

    .line 245
    .line 246
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 247
    .line 248
    .line 249
    :cond_7
    if-eqz v1, :cond_8

    .line 250
    .line 251
    move-object v10, v2

    .line 252
    iget-object v2, v0, Ln3;->f:Lk5;

    .line 253
    .line 254
    move-object/from16 v3, p1

    .line 255
    .line 256
    move-object v6, v7

    .line 257
    move-object v7, v13

    .line 258
    invoke-virtual/range {v0 .. v10}, Ln3;->G(Lz5;Lk5;Ljava/util/ArrayList;Ljava/util/Stack;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;[Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    .line 260
    .line 261
    return-void

    .line 262
    :cond_8
    move-object v10, v2

    .line 263
    move-object v13, v7

    .line 264
    iget-object v0, v12, Lz5;->a:Lw3;

    .line 265
    .line 266
    iget-object v0, v0, Lw3;->u:Lw3;

    .line 267
    .line 268
    if-eqz v0, :cond_10

    .line 269
    .line 270
    iget-object v1, v0, Lw3;->a:Lv3;

    .line 271
    .line 272
    iget-object v2, v0, Lw3;->B:Ljava/lang/Boolean;

    .line 273
    .line 274
    if-nez v2, :cond_9

    .line 275
    .line 276
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 277
    .line 278
    :cond_9
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 279
    .line 280
    .line 281
    move-result v2

    .line 282
    if-eqz v2, :cond_10

    .line 283
    .line 284
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 285
    .line 286
    .line 287
    move-result-object v1

    .line 288
    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    .line 290
    .line 291
    move-result-object v1

    .line 292
    check-cast v1, Lz5;

    .line 293
    .line 294
    if-nez v1, :cond_a

    .line 295
    .line 296
    iget-object v0, v0, Lw3;->o:Lp4;

    .line 297
    .line 298
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 299
    .line 300
    .line 301
    :cond_a
    if-eqz v1, :cond_10

    .line 302
    .line 303
    iget-object v0, v1, Lz5;->b:Ln3;

    .line 304
    .line 305
    iget-object v2, v12, Lz5;->a:Lw3;

    .line 306
    .line 307
    iget-object v2, v2, Lw3;->u:Lw3;

    .line 308
    .line 309
    const-string v3, " "

    .line 310
    .line 311
    invoke-virtual {v2, v3}, Lw3;->v(Ljava/lang/String;)Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object v2

    .line 315
    filled-new-array {v10, v2}, [Ljava/lang/Object;

    .line 316
    .line 317
    .line 318
    move-result-object v2

    .line 319
    const-string v3, "\'%s\' is a repeatable subcommand of %s"

    .line 320
    .line 321
    const/4 v4, 0x4

    .line 322
    invoke-static {v4, v11, v3, v2}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 323
    .line 324
    .line 325
    iget-object v2, v0, Ln3;->f:Lk5;

    .line 326
    .line 327
    const/4 v3, 0x0

    .line 328
    if-eqz v2, :cond_e

    .line 329
    .line 330
    iget-object v2, v1, Lz5;->a:Lw3;

    .line 331
    .line 332
    invoke-virtual {v2}, Lw3;->u()Ljava/lang/String;

    .line 333
    .line 334
    .line 335
    move-result-object v2

    .line 336
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 337
    .line 338
    .line 339
    move-result-object v2

    .line 340
    const-string v5, "Subcommand \'%s\' has been matched before. Making a copy..."

    .line 341
    .line 342
    invoke-static {v4, v11, v5, v2}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 343
    .line 344
    .line 345
    new-instance v2, Lz5;

    .line 346
    .line 347
    iget-object v4, v1, Lz5;->a:Lw3;

    .line 348
    .line 349
    iget-object v5, v4, Lw3;->s:Lx3;

    .line 350
    .line 351
    iget-object v6, v5, Lx3;->c:Ljava/lang/Class;

    .line 352
    .line 353
    if-nez v6, :cond_b

    .line 354
    .line 355
    iget-object v6, v5, Lx3;->b:Ljava/lang/Object;

    .line 356
    .line 357
    :cond_b
    if-nez v6, :cond_c

    .line 358
    .line 359
    new-instance v5, Lw3;

    .line 360
    .line 361
    new-instance v6, Lk2;

    .line 362
    .line 363
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 364
    .line 365
    .line 366
    new-instance v7, Lx3;

    .line 367
    .line 368
    invoke-direct {v7, v3, v6}, Lx3;-><init>(Ljava/lang/Object;Lk2;)V

    .line 369
    .line 370
    .line 371
    invoke-direct {v5, v7}, Lw3;-><init>(Lx3;)V

    .line 372
    .line 373
    .line 374
    goto :goto_7

    .line 375
    :cond_c
    iget-object v5, v5, Lx3;->a:Lk2;

    .line 376
    .line 377
    invoke-static {v6, v5}, Lw3;->o(Ljava/lang/Object;Lk2;)Lw3;

    .line 378
    .line 379
    .line 380
    move-result-object v5

    .line 381
    :goto_7
    iget-object v6, v4, Lw3;->t:Lz5;

    .line 382
    .line 383
    iput-object v6, v5, Lw3;->t:Lz5;

    .line 384
    .line 385
    iget-object v6, v4, Lw3;->u:Lw3;

    .line 386
    .line 387
    iput-object v6, v5, Lw3;->u:Lw3;

    .line 388
    .line 389
    iget-object v6, v4, Lw3;->r:[Lv4;

    .line 390
    .line 391
    iput-object v6, v5, Lw3;->r:[Lv4;

    .line 392
    .line 393
    iget-object v6, v4, Lw3;->v:Ljava/lang/Boolean;

    .line 394
    .line 395
    iput-object v6, v5, Lw3;->v:Ljava/lang/Boolean;

    .line 396
    .line 397
    iget-object v6, v4, Lw3;->w:Ljava/lang/String;

    .line 398
    .line 399
    iput-object v6, v5, Lw3;->w:Ljava/lang/String;

    .line 400
    .line 401
    iget-object v6, v4, Lw3;->x:Ljava/util/LinkedHashSet;

    .line 402
    .line 403
    iput-object v6, v5, Lw3;->x:Ljava/util/LinkedHashSet;

    .line 404
    .line 405
    iget-object v6, v4, Lw3;->y:Ljava/lang/Boolean;

    .line 406
    .line 407
    iput-object v6, v5, Lw3;->y:Ljava/lang/Boolean;

    .line 408
    .line 409
    iget-object v6, v4, Lw3;->z:Lk3;

    .line 410
    .line 411
    iput-object v6, v5, Lw3;->z:Lk3;

    .line 412
    .line 413
    iget-object v6, v4, Lw3;->A:Ls5;

    .line 414
    .line 415
    iput-object v6, v5, Lw3;->A:Ls5;

    .line 416
    .line 417
    iget-object v6, v4, Lw3;->B:Ljava/lang/Boolean;

    .line 418
    .line 419
    iput-object v6, v5, Lw3;->B:Ljava/lang/Boolean;

    .line 420
    .line 421
    iget-object v6, v4, Lw3;->C:[Ljava/lang/String;

    .line 422
    .line 423
    iput-object v6, v5, Lw3;->C:[Ljava/lang/String;

    .line 424
    .line 425
    iget-object v6, v4, Lw3;->D:Ljava/lang/String;

    .line 426
    .line 427
    iput-object v6, v5, Lw3;->D:Ljava/lang/String;

    .line 428
    .line 429
    iget-object v6, v4, Lw3;->G:Ljava/lang/Integer;

    .line 430
    .line 431
    iput-object v6, v5, Lw3;->G:Ljava/lang/Integer;

    .line 432
    .line 433
    iget-object v6, v4, Lw3;->H:Ljava/lang/Integer;

    .line 434
    .line 435
    iput-object v6, v5, Lw3;->H:Ljava/lang/Integer;

    .line 436
    .line 437
    iget-object v6, v4, Lw3;->I:Ljava/lang/Integer;

    .line 438
    .line 439
    iput-object v6, v5, Lw3;->I:Ljava/lang/Integer;

    .line 440
    .line 441
    iget-object v6, v4, Lw3;->J:Ljava/lang/Integer;

    .line 442
    .line 443
    iput-object v6, v5, Lw3;->J:Ljava/lang/Integer;

    .line 444
    .line 445
    iget-object v6, v4, Lw3;->K:Ljava/lang/Integer;

    .line 446
    .line 447
    iput-object v6, v5, Lw3;->K:Ljava/lang/Integer;

    .line 448
    .line 449
    iget-object v6, v5, Lw3;->q:Lz4;

    .line 450
    .line 451
    iget-object v7, v4, Lw3;->q:Lz4;

    .line 452
    .line 453
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 454
    .line 455
    .line 456
    iget-object v8, v7, Lz4;->h:Ljava/lang/Boolean;

    .line 457
    .line 458
    iput-object v8, v6, Lz4;->h:Ljava/lang/Boolean;

    .line 459
    .line 460
    iget-object v8, v7, Lz4;->G:Ljava/lang/Boolean;

    .line 461
    .line 462
    iput-object v8, v6, Lz4;->G:Ljava/lang/Boolean;

    .line 463
    .line 464
    iget-object v8, v7, Lz4;->o:Ljava/lang/Boolean;

    .line 465
    .line 466
    iput-object v8, v6, Lz4;->o:Ljava/lang/Boolean;

    .line 467
    .line 468
    iget-object v8, v7, Lz4;->w:Ljava/lang/String;

    .line 469
    .line 470
    iput-object v8, v6, Lz4;->w:Ljava/lang/String;

    .line 471
    .line 472
    iget-object v8, v7, Lz4;->e:[Ljava/lang/String;

    .line 473
    .line 474
    iput-object v8, v6, Lz4;->e:[Ljava/lang/String;

    .line 475
    .line 476
    iget-object v8, v7, Lz4;->d:[Ljava/lang/String;

    .line 477
    .line 478
    iput-object v8, v6, Lz4;->d:[Ljava/lang/String;

    .line 479
    .line 480
    iget-object v8, v7, Lz4;->t:Ljava/lang/String;

    .line 481
    .line 482
    iput-object v8, v6, Lz4;->t:Ljava/lang/String;

    .line 483
    .line 484
    iget-object v8, v7, Lz4;->A:Ljava/util/Map;

    .line 485
    .line 486
    iput-object v8, v6, Lz4;->A:Ljava/util/Map;

    .line 487
    .line 488
    iget-object v8, v7, Lz4;->y:Ljava/lang/String;

    .line 489
    .line 490
    iput-object v8, v6, Lz4;->y:Ljava/lang/String;

    .line 491
    .line 492
    iget-object v8, v7, Lz4;->z:[Ljava/lang/String;

    .line 493
    .line 494
    iput-object v8, v6, Lz4;->z:[Ljava/lang/String;

    .line 495
    .line 496
    iget-object v8, v7, Lz4;->g:[Ljava/lang/String;

    .line 497
    .line 498
    iput-object v8, v6, Lz4;->g:[Ljava/lang/String;

    .line 499
    .line 500
    iget-object v8, v7, Lz4;->x:Ljava/lang/String;

    .line 501
    .line 502
    iput-object v8, v6, Lz4;->x:Ljava/lang/String;

    .line 503
    .line 504
    iget-object v8, v7, Lz4;->f:[Ljava/lang/String;

    .line 505
    .line 506
    iput-object v8, v6, Lz4;->f:[Ljava/lang/String;

    .line 507
    .line 508
    iget-object v8, v7, Lz4;->q:Ljava/lang/String;

    .line 509
    .line 510
    iput-object v8, v6, Lz4;->q:Ljava/lang/String;

    .line 511
    .line 512
    iget-object v8, v7, Lz4;->a:Ll2;

    .line 513
    .line 514
    iput-object v8, v6, Lz4;->a:Ll2;

    .line 515
    .line 516
    iget-object v8, v7, Lz4;->c:Ljava/util/HashMap;

    .line 517
    .line 518
    iput-object v8, v6, Lz4;->c:Ljava/util/HashMap;

    .line 519
    .line 520
    iget-object v8, v7, Lz4;->n:Ljava/lang/Boolean;

    .line 521
    .line 522
    iput-object v8, v6, Lz4;->n:Ljava/lang/Boolean;

    .line 523
    .line 524
    iget-object v8, v7, Lz4;->C:Ljava/lang/Integer;

    .line 525
    .line 526
    iput-object v8, v6, Lz4;->C:Ljava/lang/Integer;

    .line 527
    .line 528
    iget-object v8, v7, Lz4;->F:Li4;

    .line 529
    .line 530
    if-nez v8, :cond_d

    .line 531
    .line 532
    move-object v14, v3

    .line 533
    goto :goto_8

    .line 534
    :cond_d
    new-instance v14, Li4;

    .line 535
    .line 536
    iget-object v3, v8, Li4;->b:Ljava/lang/String;

    .line 537
    .line 538
    iget-object v8, v8, Li4;->c:Ljava/util/ResourceBundle;

    .line 539
    .line 540
    invoke-direct {v14, v4, v3, v8}, Li4;-><init>(Lw3;Ljava/lang/String;Ljava/util/ResourceBundle;)V

    .line 541
    .line 542
    .line 543
    :goto_8
    iput-object v14, v6, Lz4;->F:Li4;

    .line 544
    .line 545
    iget-object v3, v7, Lz4;->v:Ljava/lang/String;

    .line 546
    .line 547
    iput-object v3, v6, Lz4;->v:Ljava/lang/String;

    .line 548
    .line 549
    iget-object v3, v7, Lz4;->u:Ljava/lang/String;

    .line 550
    .line 551
    iput-object v3, v6, Lz4;->u:Ljava/lang/String;

    .line 552
    .line 553
    iget-object v3, v7, Lz4;->p:Ljava/lang/Character;

    .line 554
    .line 555
    iput-object v3, v6, Lz4;->p:Ljava/lang/Character;

    .line 556
    .line 557
    iget-object v3, v7, Lz4;->b:Ljava/util/List;

    .line 558
    .line 559
    iput-object v3, v6, Lz4;->b:Ljava/util/List;

    .line 560
    .line 561
    iget-object v3, v7, Lz4;->l:Ljava/lang/Boolean;

    .line 562
    .line 563
    iput-object v3, v6, Lz4;->l:Ljava/lang/Boolean;

    .line 564
    .line 565
    iget-object v3, v7, Lz4;->k:Ljava/lang/Boolean;

    .line 566
    .line 567
    iput-object v3, v6, Lz4;->k:Ljava/lang/Boolean;

    .line 568
    .line 569
    iget-object v3, v7, Lz4;->m:Ljava/lang/Boolean;

    .line 570
    .line 571
    iput-object v3, v6, Lz4;->m:Ljava/lang/Boolean;

    .line 572
    .line 573
    iget-object v3, v7, Lz4;->i:Ljava/lang/Boolean;

    .line 574
    .line 575
    iput-object v3, v6, Lz4;->i:Ljava/lang/Boolean;

    .line 576
    .line 577
    iget-object v3, v7, Lz4;->j:Ljava/lang/Boolean;

    .line 578
    .line 579
    iput-object v3, v6, Lz4;->j:Ljava/lang/Boolean;

    .line 580
    .line 581
    iget-object v3, v7, Lz4;->r:Ljava/lang/String;

    .line 582
    .line 583
    iput-object v3, v6, Lz4;->r:Ljava/lang/String;

    .line 584
    .line 585
    iget-object v3, v7, Lz4;->s:Ljava/lang/String;

    .line 586
    .line 587
    iput-object v3, v6, Lz4;->s:Ljava/lang/String;

    .line 588
    .line 589
    iget-object v3, v7, Lz4;->B:Ljava/lang/Integer;

    .line 590
    .line 591
    iput-object v3, v6, Lz4;->B:Ljava/lang/Integer;

    .line 592
    .line 593
    iget-object v3, v4, Lw3;->o:Lp4;

    .line 594
    .line 595
    iget-object v6, v5, Lw3;->o:Lp4;

    .line 596
    .line 597
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 598
    .line 599
    .line 600
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 601
    .line 602
    .line 603
    iget-boolean v7, v3, Lp4;->a:Z

    .line 604
    .line 605
    iput-boolean v7, v6, Lp4;->a:Z

    .line 606
    .line 607
    iget-object v7, v3, Lp4;->b:Ljava/lang/String;

    .line 608
    .line 609
    iput-object v7, v6, Lp4;->b:Ljava/lang/String;

    .line 610
    .line 611
    iget-boolean v7, v3, Lp4;->c:Z

    .line 612
    .line 613
    iput-boolean v7, v6, Lp4;->c:Z

    .line 614
    .line 615
    iget-boolean v7, v3, Lp4;->d:Z

    .line 616
    .line 617
    iput-boolean v7, v6, Lp4;->d:Z

    .line 618
    .line 619
    iget-boolean v3, v3, Lp4;->e:Z

    .line 620
    .line 621
    iput-boolean v3, v6, Lp4;->e:Z

    .line 622
    .line 623
    iget-boolean v3, v4, Lw3;->E:Z

    .line 624
    .line 625
    iput-boolean v3, v5, Lw3;->E:Z

    .line 626
    .line 627
    iget-object v3, v4, Lw3;->F:Lt5;

    .line 628
    .line 629
    iput-object v3, v5, Lw3;->F:Lt5;

    .line 630
    .line 631
    iget-object v3, v1, Lz5;->c:Lk2;

    .line 632
    .line 633
    invoke-direct {v2, v5, v3, v15}, Lz5;-><init>(Ljava/lang/Object;Lk2;Z)V

    .line 634
    .line 635
    .line 636
    iget-object v3, v1, Lz5;->f:Ljava/io/PrintWriter;

    .line 637
    .line 638
    iput-object v3, v2, Lz5;->f:Ljava/io/PrintWriter;

    .line 639
    .line 640
    iget-object v3, v1, Lz5;->e:Ljava/io/PrintWriter;

    .line 641
    .line 642
    iput-object v3, v2, Lz5;->e:Ljava/io/PrintWriter;

    .line 643
    .line 644
    iget-object v1, v1, Lz5;->g:Lx2;

    .line 645
    .line 646
    iput-object v1, v2, Lz5;->g:Lx2;

    .line 647
    .line 648
    iget-object v1, v2, Lz5;->b:Ln3;

    .line 649
    .line 650
    iget-object v3, v1, Ln3;->a:Ljava/util/HashMap;

    .line 651
    .line 652
    invoke-virtual {v3}, Ljava/util/HashMap;->clear()V

    .line 653
    .line 654
    .line 655
    iget-object v1, v1, Ln3;->a:Ljava/util/HashMap;

    .line 656
    .line 657
    iget-object v0, v0, Ln3;->a:Ljava/util/HashMap;

    .line 658
    .line 659
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 660
    .line 661
    .line 662
    iget-object v0, v12, Lz5;->a:Lw3;

    .line 663
    .line 664
    iget-object v0, v0, Lw3;->u:Lw3;

    .line 665
    .line 666
    iget-object v1, v2, Lz5;->a:Lw3;

    .line 667
    .line 668
    iput-object v0, v1, Lw3;->u:Lw3;

    .line 669
    .line 670
    iget-object v0, v0, Lw3;->s:Lx3;

    .line 671
    .line 672
    invoke-virtual {v1, v0}, Lw3;->s(Lx3;)V

    .line 673
    .line 674
    .line 675
    new-instance v7, Ljava/util/LinkedHashSet;

    .line 676
    .line 677
    invoke-direct {v7, v13}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 678
    .line 679
    .line 680
    move-object v1, v2

    .line 681
    move-object v6, v7

    .line 682
    goto :goto_9

    .line 683
    :cond_e
    move-object v6, v13

    .line 684
    :goto_9
    iget-object v0, v12, Lz5;->a:Lw3;

    .line 685
    .line 686
    iget-object v0, v0, Lw3;->u:Lw3;

    .line 687
    .line 688
    if-nez v0, :cond_f

    .line 689
    .line 690
    const/4 v3, 0x0

    .line 691
    goto :goto_a

    .line 692
    :cond_f
    iget-object v3, v0, Lw3;->t:Lz5;

    .line 693
    .line 694
    :goto_a
    iget-object v0, v3, Lz5;->b:Ln3;

    .line 695
    .line 696
    iget-object v2, v0, Ln3;->f:Lk5;

    .line 697
    .line 698
    move-object/from16 v0, p0

    .line 699
    .line 700
    move-object/from16 v3, p1

    .line 701
    .line 702
    move-object/from16 v4, p2

    .line 703
    .line 704
    move-object/from16 v5, p3

    .line 705
    .line 706
    move-object/from16 v7, p5

    .line 707
    .line 708
    move-object/from16 v8, p6

    .line 709
    .line 710
    invoke-virtual/range {v0 .. v10}, Ln3;->G(Lz5;Lk5;Ljava/util/ArrayList;Ljava/util/Stack;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;[Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;)V

    .line 711
    .line 712
    .line 713
    move-object v7, v13

    .line 714
    goto/16 :goto_1

    .line 715
    .line 716
    :cond_10
    move-object/from16 v0, p0

    .line 717
    .line 718
    move-object/from16 v4, p2

    .line 719
    .line 720
    move-object v2, v10

    .line 721
    move-object v10, v9

    .line 722
    move-object/from16 v9, p3

    .line 723
    .line 724
    new-instance v1, Ljava/util/LinkedHashMap;

    .line 725
    .line 726
    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 727
    .line 728
    .line 729
    iget-object v3, v12, Lz5;->a:Lw3;

    .line 730
    .line 731
    iget-object v3, v3, Lw3;->o:Lp4;

    .line 732
    .line 733
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 734
    .line 735
    .line 736
    invoke-virtual {v2, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 737
    .line 738
    .line 739
    move-result v3

    .line 740
    const/4 v5, 0x2

    .line 741
    if-lez v3, :cond_15

    .line 742
    .line 743
    const/4 v7, 0x0

    .line 744
    invoke-virtual {v2, v7, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 745
    .line 746
    .line 747
    move-result-object v8

    .line 748
    iget-object v7, v12, Lz5;->a:Lw3;

    .line 749
    .line 750
    iget-object v7, v7, Lw3;->b:Lv3;

    .line 751
    .line 752
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 753
    .line 754
    .line 755
    invoke-static {v1, v8, v12}, Lb5;->i(Ljava/util/Map;Ljava/lang/String;Lz5;)Lc2;

    .line 756
    .line 757
    .line 758
    move-result-object v1

    .line 759
    iget-object v1, v1, Lc2;->a:Ljava/lang/String;

    .line 760
    .line 761
    invoke-virtual {v0, v1}, Ln3;->B(Ljava/lang/String;)Z

    .line 762
    .line 763
    .line 764
    move-result v7

    .line 765
    if-eqz v7, :cond_11

    .line 766
    .line 767
    invoke-virtual {v0, v2}, Ln3;->B(Ljava/lang/String;)Z

    .line 768
    .line 769
    .line 770
    move-result v7

    .line 771
    if-eqz v7, :cond_11

    .line 772
    .line 773
    iget-object v3, v12, Lz5;->a:Lw3;

    .line 774
    .line 775
    invoke-virtual {v3}, Lw3;->u()Ljava/lang/String;

    .line 776
    .line 777
    .line 778
    move-result-object v3

    .line 779
    filled-new-array {v2, v1, v3, v2}, [Ljava/lang/Object;

    .line 780
    .line 781
    .line 782
    move-result-object v1

    .line 783
    const-string v3, "Both \'%s\' and \'%s\' are valid option names in %s. Using \'%s\'..."

    .line 784
    .line 785
    invoke-static {v5, v11, v3, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 786
    .line 787
    .line 788
    const/4 v7, 0x4

    .line 789
    goto :goto_c

    .line 790
    :cond_11
    invoke-virtual {v0, v1}, Ln3;->B(Ljava/lang/String;)Z

    .line 791
    .line 792
    .line 793
    move-result v7

    .line 794
    if-eqz v7, :cond_13

    .line 795
    .line 796
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 797
    .line 798
    .line 799
    move-result v7

    .line 800
    add-int/2addr v7, v3

    .line 801
    invoke-virtual {v2, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 802
    .line 803
    .line 804
    move-result-object v2

    .line 805
    invoke-virtual {v4, v2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 806
    .line 807
    .line 808
    invoke-virtual {v11}, Ln5;->b()Z

    .line 809
    .line 810
    .line 811
    move-result v3

    .line 812
    if-eqz v3, :cond_12

    .line 813
    .line 814
    const-string v3, "Separated \'%s\' option from \'%s\' option parameter"

    .line 815
    .line 816
    filled-new-array {v1, v2}, [Ljava/lang/Object;

    .line 817
    .line 818
    .line 819
    move-result-object v2

    .line 820
    const/4 v7, 0x4

    .line 821
    invoke-static {v7, v11, v3, v2}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 822
    .line 823
    .line 824
    goto :goto_b

    .line 825
    :cond_12
    const/4 v7, 0x4

    .line 826
    :goto_b
    move-object v2, v1

    .line 827
    move v1, v14

    .line 828
    goto :goto_d

    .line 829
    :cond_13
    const/4 v7, 0x4

    .line 830
    invoke-virtual {v11}, Ln5;->b()Z

    .line 831
    .line 832
    .line 833
    move-result v3

    .line 834
    if-eqz v3, :cond_14

    .line 835
    .line 836
    const-string v3, "\'%s\' contains separator \'%s\' but \'%s\' is not a known option"

    .line 837
    .line 838
    filled-new-array {v2, v10, v1}, [Ljava/lang/Object;

    .line 839
    .line 840
    .line 841
    move-result-object v1

    .line 842
    invoke-static {v7, v11, v3, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 843
    .line 844
    .line 845
    :cond_14
    :goto_c
    move v1, v15

    .line 846
    :goto_d
    move v3, v1

    .line 847
    :goto_e
    move-object v1, v2

    .line 848
    goto :goto_f

    .line 849
    :cond_15
    const/4 v7, 0x4

    .line 850
    invoke-virtual {v11}, Ln5;->b()Z

    .line 851
    .line 852
    .line 853
    move-result v1

    .line 854
    if-eqz v1, :cond_16

    .line 855
    .line 856
    const-string v1, "\'%s\' cannot be separated into <option>%s<option-parameter>"

    .line 857
    .line 858
    filled-new-array {v2, v10}, [Ljava/lang/Object;

    .line 859
    .line 860
    .line 861
    move-result-object v3

    .line 862
    invoke-static {v7, v11, v1, v3}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 863
    .line 864
    .line 865
    :cond_16
    move v3, v15

    .line 866
    goto :goto_e

    .line 867
    :goto_f
    invoke-virtual {v0, v1}, Ln3;->B(Ljava/lang/String;)Z

    .line 868
    .line 869
    .line 870
    move-result v2

    .line 871
    const-string v7, "option "

    .line 872
    .line 873
    if-eqz v2, :cond_1b

    .line 874
    .line 875
    iget-object v2, v12, Lz5;->a:Lw3;

    .line 876
    .line 877
    iget-object v2, v2, Lw3;->b:Lv3;

    .line 878
    .line 879
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 880
    .line 881
    .line 882
    move-result-object v2

    .line 883
    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 884
    .line 885
    .line 886
    move-result-object v2

    .line 887
    check-cast v2, Lt3;

    .line 888
    .line 889
    move-object v5, v2

    .line 890
    if-nez v2, :cond_17

    .line 891
    .line 892
    move v2, v15

    .line 893
    goto :goto_10

    .line 894
    :cond_17
    const/4 v2, 0x0

    .line 895
    :goto_10
    if-eqz v2, :cond_18

    .line 896
    .line 897
    iget-object v5, v12, Lz5;->a:Lw3;

    .line 898
    .line 899
    iget-object v5, v5, Lw3;->c:Lv3;

    .line 900
    .line 901
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 902
    .line 903
    .line 904
    move-result-object v5

    .line 905
    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 906
    .line 907
    .line 908
    move-result-object v5

    .line 909
    check-cast v5, Lt3;

    .line 910
    .line 911
    :cond_18
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 912
    .line 913
    .line 914
    iget-object v8, v5, Lt3;->K:Lr5;

    .line 915
    .line 916
    if-eq v3, v15, :cond_19

    .line 917
    .line 918
    iget v12, v8, Lr5;->a:I

    .line 919
    .line 920
    invoke-static {v15, v12}, Ljava/lang/Math;->max(II)I

    .line 921
    .line 922
    .line 923
    move-result v12

    .line 924
    invoke-virtual {v8, v12}, Lr5;->e(I)Lr5;

    .line 925
    .line 926
    .line 927
    move-result-object v8

    .line 928
    :cond_19
    invoke-static {}, Lz5;->s()Ln5;

    .line 929
    .line 930
    .line 931
    move-result-object v12

    .line 932
    invoke-virtual {v12}, Ln5;->b()Z

    .line 933
    .line 934
    .line 935
    move-result v14

    .line 936
    if-eqz v14, :cond_1a

    .line 937
    .line 938
    const-string v14, "Found option named \'%s\': %s, arity=%s"

    .line 939
    .line 940
    filled-new-array {v1, v5, v8}, [Ljava/lang/Object;

    .line 941
    .line 942
    .line 943
    move-result-object v15

    .line 944
    move/from16 v16, v2

    .line 945
    .line 946
    const/4 v2, 0x4

    .line 947
    invoke-static {v2, v12, v14, v15}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 948
    .line 949
    .line 950
    goto :goto_11

    .line 951
    :cond_1a
    move/from16 v16, v2

    .line 952
    .line 953
    :goto_11
    iget-object v2, v0, Ln3;->f:Lk5;

    .line 954
    .line 955
    iget-object v2, v2, Lk5;->q:Ljava/util/ArrayList;

    .line 956
    .line 957
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 958
    .line 959
    .line 960
    new-instance v2, Ljava/lang/StringBuilder;

    .line 961
    .line 962
    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 963
    .line 964
    .line 965
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 966
    .line 967
    .line 968
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 969
    .line 970
    .line 971
    move-result-object v1

    .line 972
    move-object v2, v8

    .line 973
    move-object v8, v1

    .line 974
    move-object v1, v5

    .line 975
    move-object v5, v2

    .line 976
    move v2, v6

    .line 977
    move-object v6, v4

    .line 978
    move v4, v2

    .line 979
    move-object v7, v13

    .line 980
    move/from16 v2, v16

    .line 981
    .line 982
    invoke-virtual/range {v0 .. v8}, Ln3;->f(Lt3;ZIZLr5;Ljava/util/Stack;Ljava/util/HashSet;Ljava/lang/String;)I

    .line 983
    .line 984
    .line 985
    move-object/from16 v7, p4

    .line 986
    .line 987
    move-object v4, v6

    .line 988
    move-object/from16 v19, v10

    .line 989
    .line 990
    goto/16 :goto_1c

    .line 991
    .line 992
    :cond_1b
    move v2, v6

    .line 993
    invoke-virtual {v0}, Ln3;->n()Lp4;

    .line 994
    .line 995
    .line 996
    move-result-object v3

    .line 997
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 998
    .line 999
    .line 1000
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 1001
    .line 1002
    .line 1003
    move-result v3

    .line 1004
    if-le v3, v5, :cond_2e

    .line 1005
    .line 1006
    const-string v3, "-"

    .line 1007
    .line 1008
    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 1009
    .line 1010
    .line 1011
    move-result v3

    .line 1012
    if-eqz v3, :cond_2e

    .line 1013
    .line 1014
    invoke-virtual {v11}, Ln5;->b()Z

    .line 1015
    .line 1016
    .line 1017
    move-result v3

    .line 1018
    if-eqz v3, :cond_1c

    .line 1019
    .line 1020
    const-string v3, "Trying to process \'%s\' as clustered short options"

    .line 1021
    .line 1022
    filled-new-array {v1, v4}, [Ljava/lang/Object;

    .line 1023
    .line 1024
    .line 1025
    move-result-object v6

    .line 1026
    const/4 v8, 0x4

    .line 1027
    invoke-static {v8, v11, v3, v6}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1028
    .line 1029
    .line 1030
    :cond_1c
    const/4 v13, 0x0

    .line 1031
    invoke-virtual {v1, v13, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 1032
    .line 1033
    .line 1034
    move-result-object v3

    .line 1035
    invoke-virtual {v1, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 1036
    .line 1037
    .line 1038
    move-result-object v6

    .line 1039
    invoke-static {}, Lz5;->s()Ln5;

    .line 1040
    .line 1041
    .line 1042
    move-result-object v8

    .line 1043
    move-object/from16 v16, v6

    .line 1044
    .line 1045
    move v6, v15

    .line 1046
    move/from16 v18, v6

    .line 1047
    .line 1048
    :goto_12
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    .line 1049
    .line 1050
    .line 1051
    move-result v19

    .line 1052
    if-lez v19, :cond_26

    .line 1053
    .line 1054
    iget-object v5, v12, Lz5;->a:Lw3;

    .line 1055
    .line 1056
    iget-object v5, v5, Lw3;->d:Lv3;

    .line 1057
    .line 1058
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 1059
    .line 1060
    .line 1061
    move-result-object v5

    .line 1062
    move-object/from16 v14, v16

    .line 1063
    .line 1064
    invoke-virtual {v14, v13}, Ljava/lang/String;->charAt(I)C

    .line 1065
    .line 1066
    .line 1067
    move-result v16

    .line 1068
    invoke-static/range {v16 .. v16}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 1069
    .line 1070
    .line 1071
    move-result-object v15

    .line 1072
    invoke-interface {v5, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 1073
    .line 1074
    .line 1075
    move-result v5

    .line 1076
    if-eqz v5, :cond_25

    .line 1077
    .line 1078
    iget-object v5, v12, Lz5;->a:Lw3;

    .line 1079
    .line 1080
    iget-object v5, v5, Lw3;->d:Lv3;

    .line 1081
    .line 1082
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 1083
    .line 1084
    .line 1085
    move-result-object v5

    .line 1086
    invoke-virtual {v14, v13}, Ljava/lang/String;->charAt(I)C

    .line 1087
    .line 1088
    .line 1089
    move-result v15

    .line 1090
    invoke-static {v15}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 1091
    .line 1092
    .line 1093
    move-result-object v15

    .line 1094
    invoke-interface {v5, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1095
    .line 1096
    .line 1097
    move-result-object v5

    .line 1098
    check-cast v5, Lt3;

    .line 1099
    .line 1100
    iget-object v15, v5, Lt3;->K:Lr5;

    .line 1101
    .line 1102
    new-instance v13, Ljava/lang/StringBuilder;

    .line 1103
    .line 1104
    invoke-direct {v13, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1105
    .line 1106
    .line 1107
    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1108
    .line 1109
    .line 1110
    move/from16 v21, v2

    .line 1111
    .line 1112
    move/from16 v16, v6

    .line 1113
    .line 1114
    const/4 v2, 0x0

    .line 1115
    invoke-virtual {v14, v2}, Ljava/lang/String;->charAt(I)C

    .line 1116
    .line 1117
    .line 1118
    move-result v6

    .line 1119
    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1120
    .line 1121
    .line 1122
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1123
    .line 1124
    .line 1125
    move-result-object v6

    .line 1126
    invoke-virtual {v8}, Ln5;->b()Z

    .line 1127
    .line 1128
    .line 1129
    move-result v13

    .line 1130
    if-eqz v13, :cond_1d

    .line 1131
    .line 1132
    invoke-virtual {v14, v2}, Ljava/lang/String;->charAt(I)C

    .line 1133
    .line 1134
    .line 1135
    move-result v13

    .line 1136
    invoke-static {v13}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 1137
    .line 1138
    .line 1139
    move-result-object v13

    .line 1140
    filled-new-array {v3, v13, v1, v5, v15}, [Ljava/lang/Object;

    .line 1141
    .line 1142
    .line 1143
    move-result-object v13

    .line 1144
    const-string v2, "Found option \'%s%s\' in %s: %s, arity=%s"

    .line 1145
    .line 1146
    move-object/from16 v22, v1

    .line 1147
    .line 1148
    const/4 v1, 0x4

    .line 1149
    invoke-static {v1, v8, v2, v13}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1150
    .line 1151
    .line 1152
    goto :goto_13

    .line 1153
    :cond_1d
    move-object/from16 v22, v1

    .line 1154
    .line 1155
    :goto_13
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1156
    .line 1157
    .line 1158
    const/4 v1, 0x1

    .line 1159
    invoke-virtual {v14, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 1160
    .line 1161
    .line 1162
    move-result-object v2

    .line 1163
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 1164
    .line 1165
    .line 1166
    move-result v1

    .line 1167
    if-lez v1, :cond_1e

    .line 1168
    .line 1169
    const/4 v13, 0x1

    .line 1170
    goto :goto_14

    .line 1171
    :cond_1e
    const/4 v13, 0x0

    .line 1172
    :goto_14
    if-eqz v13, :cond_1f

    .line 1173
    .line 1174
    const/4 v1, 0x2

    .line 1175
    goto :goto_15

    .line 1176
    :cond_1f
    const/4 v1, 0x1

    .line 1177
    :goto_15
    invoke-virtual {v0}, Ln3;->n()Lp4;

    .line 1178
    .line 1179
    .line 1180
    move-result-object v14

    .line 1181
    invoke-virtual {v14}, Lp4;->a()Ljava/lang/String;

    .line 1182
    .line 1183
    .line 1184
    move-result-object v14

    .line 1185
    invoke-virtual {v2, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 1186
    .line 1187
    .line 1188
    move-result v14

    .line 1189
    if-eqz v14, :cond_20

    .line 1190
    .line 1191
    invoke-virtual {v0}, Ln3;->n()Lp4;

    .line 1192
    .line 1193
    .line 1194
    move-result-object v1

    .line 1195
    invoke-virtual {v1}, Lp4;->a()Ljava/lang/String;

    .line 1196
    .line 1197
    .line 1198
    move-result-object v1

    .line 1199
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 1200
    .line 1201
    .line 1202
    move-result v1

    .line 1203
    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 1204
    .line 1205
    .line 1206
    move-result-object v2

    .line 1207
    iget v1, v15, Lr5;->a:I

    .line 1208
    .line 1209
    const/4 v14, 0x1

    .line 1210
    invoke-static {v14, v1}, Ljava/lang/Math;->max(II)I

    .line 1211
    .line 1212
    .line 1213
    move-result v1

    .line 1214
    invoke-virtual {v15, v1}, Lr5;->e(I)Lr5;

    .line 1215
    .line 1216
    .line 1217
    move-result-object v15

    .line 1218
    const/4 v1, 0x3

    .line 1219
    :cond_20
    move-object v14, v2

    .line 1220
    iget v2, v15, Lr5;->a:I

    .line 1221
    .line 1222
    if-lez v2, :cond_21

    .line 1223
    .line 1224
    invoke-static {v14}, Lz5;->f(Ljava/lang/String;)Z

    .line 1225
    .line 1226
    .line 1227
    move-result v2

    .line 1228
    if-nez v2, :cond_21

    .line 1229
    .line 1230
    invoke-virtual {v8}, Ln5;->b()Z

    .line 1231
    .line 1232
    .line 1233
    move-result v2

    .line 1234
    if-eqz v2, :cond_21

    .line 1235
    .line 1236
    const-string v2, "Trying to process \'%s\' as option parameter"

    .line 1237
    .line 1238
    move/from16 v23, v1

    .line 1239
    .line 1240
    filled-new-array {v14}, [Ljava/lang/Object;

    .line 1241
    .line 1242
    .line 1243
    move-result-object v1

    .line 1244
    move-object/from16 v24, v3

    .line 1245
    .line 1246
    const/4 v3, 0x4

    .line 1247
    invoke-static {v3, v8, v2, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1248
    .line 1249
    .line 1250
    goto :goto_16

    .line 1251
    :cond_21
    move/from16 v23, v1

    .line 1252
    .line 1253
    move-object/from16 v24, v3

    .line 1254
    .line 1255
    :goto_16
    invoke-static {v14}, Lz5;->f(Ljava/lang/String;)Z

    .line 1256
    .line 1257
    .line 1258
    move-result v1

    .line 1259
    if-nez v1, :cond_22

    .line 1260
    .line 1261
    invoke-virtual {v4, v14}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1262
    .line 1263
    .line 1264
    :cond_22
    iget-object v1, v0, Ln3;->f:Lk5;

    .line 1265
    .line 1266
    if-eqz v16, :cond_23

    .line 1267
    .line 1268
    iget-object v1, v1, Lk5;->q:Ljava/util/ArrayList;

    .line 1269
    .line 1270
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1271
    .line 1272
    .line 1273
    const/16 v16, 0x0

    .line 1274
    .line 1275
    const/16 v20, 0x1

    .line 1276
    .line 1277
    goto :goto_17

    .line 1278
    :cond_23
    iget-object v1, v1, Lk5;->q:Ljava/util/ArrayList;

    .line 1279
    .line 1280
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 1281
    .line 1282
    .line 1283
    move-result v2

    .line 1284
    const/16 v20, 0x1

    .line 1285
    .line 1286
    add-int/lit8 v2, v2, -0x1

    .line 1287
    .line 1288
    invoke-virtual {v1, v2, v5}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1289
    .line 1290
    .line 1291
    :goto_17
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->size()I

    .line 1292
    .line 1293
    .line 1294
    move-result v1

    .line 1295
    const/4 v2, 0x0

    .line 1296
    move-object v3, v12

    .line 1297
    move v12, v1

    .line 1298
    move-object v1, v5

    .line 1299
    move-object v5, v15

    .line 1300
    move-object/from16 v15, v22

    .line 1301
    .line 1302
    move-object/from16 v22, v3

    .line 1303
    .line 1304
    move-object v3, v6

    .line 1305
    move-object v6, v4

    .line 1306
    move/from16 v4, v21

    .line 1307
    .line 1308
    move-object/from16 v21, v8

    .line 1309
    .line 1310
    move-object v8, v3

    .line 1311
    move-object/from16 v19, v10

    .line 1312
    .line 1313
    move/from16 v3, v23

    .line 1314
    .line 1315
    move-object/from16 v10, v24

    .line 1316
    .line 1317
    const/16 v18, 0x2

    .line 1318
    .line 1319
    const/16 v24, 0x0

    .line 1320
    .line 1321
    move-object/from16 v23, v7

    .line 1322
    .line 1323
    move-object/from16 v7, p4

    .line 1324
    .line 1325
    invoke-virtual/range {v0 .. v8}, Ln3;->f(Lt3;ZIZLr5;Ljava/util/Stack;Ljava/util/HashSet;Ljava/lang/String;)I

    .line 1326
    .line 1327
    .line 1328
    move v2, v4

    .line 1329
    move-object v4, v6

    .line 1330
    invoke-static {v14}, Lz5;->f(Ljava/lang/String;)Z

    .line 1331
    .line 1332
    .line 1333
    move-result v1

    .line 1334
    if-nez v1, :cond_31

    .line 1335
    .line 1336
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 1337
    .line 1338
    .line 1339
    move-result v1

    .line 1340
    if-nez v1, :cond_31

    .line 1341
    .line 1342
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->size()I

    .line 1343
    .line 1344
    .line 1345
    move-result v1

    .line 1346
    if-ge v1, v12, :cond_24

    .line 1347
    .line 1348
    goto/16 :goto_1c

    .line 1349
    .line 1350
    :cond_24
    invoke-virtual {v4}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 1351
    .line 1352
    .line 1353
    move-result-object v1

    .line 1354
    check-cast v1, Ljava/lang/String;

    .line 1355
    .line 1356
    move-object v3, v10

    .line 1357
    move/from16 v6, v16

    .line 1358
    .line 1359
    move/from16 v5, v18

    .line 1360
    .line 1361
    move-object/from16 v10, v19

    .line 1362
    .line 1363
    move-object/from16 v8, v21

    .line 1364
    .line 1365
    move-object/from16 v12, v22

    .line 1366
    .line 1367
    move-object/from16 v7, v23

    .line 1368
    .line 1369
    const/4 v14, 0x3

    .line 1370
    move-object/from16 v16, v1

    .line 1371
    .line 1372
    move/from16 v18, v13

    .line 1373
    .line 1374
    move-object v1, v15

    .line 1375
    move/from16 v15, v20

    .line 1376
    .line 1377
    move/from16 v13, v24

    .line 1378
    .line 1379
    goto/16 :goto_12

    .line 1380
    .line 1381
    :cond_25
    :goto_18
    move-object/from16 v7, p4

    .line 1382
    .line 1383
    move-object v15, v1

    .line 1384
    move-object/from16 v21, v8

    .line 1385
    .line 1386
    move-object/from16 v19, v10

    .line 1387
    .line 1388
    move-object v10, v3

    .line 1389
    goto :goto_19

    .line 1390
    :cond_26
    move-object/from16 v14, v16

    .line 1391
    .line 1392
    goto :goto_18

    .line 1393
    :goto_19
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    .line 1394
    .line 1395
    .line 1396
    move-result v1

    .line 1397
    if-nez v1, :cond_27

    .line 1398
    .line 1399
    goto/16 :goto_1c

    .line 1400
    .line 1401
    :cond_27
    invoke-virtual {v15, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 1402
    .line 1403
    .line 1404
    move-result v1

    .line 1405
    if-eqz v1, :cond_2c

    .line 1406
    .line 1407
    if-eqz v18, :cond_28

    .line 1408
    .line 1409
    invoke-virtual {v10, v14}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1410
    .line 1411
    .line 1412
    move-result-object v16

    .line 1413
    move-object/from16 v1, v16

    .line 1414
    .line 1415
    goto :goto_1a

    .line 1416
    :cond_28
    move-object v1, v14

    .line 1417
    :goto_1a
    invoke-virtual {v4, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1418
    .line 1419
    .line 1420
    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    .line 1421
    .line 1422
    .line 1423
    move-result-object v1

    .line 1424
    check-cast v1, Ljava/lang/String;

    .line 1425
    .line 1426
    invoke-virtual {v1, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1427
    .line 1428
    .line 1429
    move-result v1

    .line 1430
    if-eqz v1, :cond_2a

    .line 1431
    .line 1432
    invoke-virtual/range {v21 .. v21}, Ln5;->b()Z

    .line 1433
    .line 1434
    .line 1435
    move-result v1

    .line 1436
    if-eqz v1, :cond_29

    .line 1437
    .line 1438
    const-string v1, "Could not match any short options in %s, deciding whether to treat as unmatched option or positional parameter..."

    .line 1439
    .line 1440
    filled-new-array {v15}, [Ljava/lang/Object;

    .line 1441
    .line 1442
    .line 1443
    move-result-object v3

    .line 1444
    move-object/from16 v5, v21

    .line 1445
    .line 1446
    const/4 v8, 0x4

    .line 1447
    invoke-static {v8, v5, v1, v3}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1448
    .line 1449
    .line 1450
    :cond_29
    invoke-virtual {v0, v9, v7, v2, v4}, Ln3;->F(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;ZLjava/util/Stack;)V

    .line 1451
    .line 1452
    .line 1453
    goto/16 :goto_1c

    .line 1454
    .line 1455
    :cond_2a
    move-object/from16 v5, v21

    .line 1456
    .line 1457
    const/4 v8, 0x4

    .line 1458
    invoke-virtual {v5}, Ln5;->b()Z

    .line 1459
    .line 1460
    .line 1461
    move-result v1

    .line 1462
    if-eqz v1, :cond_2b

    .line 1463
    .line 1464
    const-string v1, "No option found for %s in %s"

    .line 1465
    .line 1466
    filled-new-array {v14, v15}, [Ljava/lang/Object;

    .line 1467
    .line 1468
    .line 1469
    move-result-object v2

    .line 1470
    invoke-static {v8, v5, v1, v2}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1471
    .line 1472
    .line 1473
    :cond_2b
    invoke-virtual {v4}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 1474
    .line 1475
    .line 1476
    move-result-object v1

    .line 1477
    check-cast v1, Ljava/lang/String;

    .line 1478
    .line 1479
    new-instance v2, Ljava/lang/StringBuilder;

    .line 1480
    .line 1481
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1482
    .line 1483
    .line 1484
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1485
    .line 1486
    .line 1487
    const-string v1, " (while processing option: \'"

    .line 1488
    .line 1489
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1490
    .line 1491
    .line 1492
    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1493
    .line 1494
    .line 1495
    const-string v1, "\')"

    .line 1496
    .line 1497
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1498
    .line 1499
    .line 1500
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1501
    .line 1502
    .line 1503
    move-result-object v1

    .line 1504
    invoke-virtual {v4, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1505
    .line 1506
    .line 1507
    invoke-virtual {v0, v4}, Ln3;->x(Ljava/util/Stack;)V

    .line 1508
    .line 1509
    .line 1510
    goto :goto_1c

    .line 1511
    :cond_2c
    move-object/from16 v5, v21

    .line 1512
    .line 1513
    invoke-virtual {v4, v14}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1514
    .line 1515
    .line 1516
    invoke-virtual {v5}, Ln5;->b()Z

    .line 1517
    .line 1518
    .line 1519
    move-result v1

    .line 1520
    if-eqz v1, :cond_2d

    .line 1521
    .line 1522
    const-string v1, "%s is not an option parameter for %s"

    .line 1523
    .line 1524
    filled-new-array {v14, v15}, [Ljava/lang/Object;

    .line 1525
    .line 1526
    .line 1527
    move-result-object v3

    .line 1528
    const/4 v8, 0x4

    .line 1529
    invoke-static {v8, v5, v1, v3}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1530
    .line 1531
    .line 1532
    :cond_2d
    invoke-virtual {v0, v9, v7, v2, v4}, Ln3;->F(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;ZLjava/util/Stack;)V

    .line 1533
    .line 1534
    .line 1535
    goto :goto_1c

    .line 1536
    :cond_2e
    move-object/from16 v7, p4

    .line 1537
    .line 1538
    move-object v15, v1

    .line 1539
    move-object/from16 v19, v10

    .line 1540
    .line 1541
    invoke-virtual {v4, v15}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1542
    .line 1543
    .line 1544
    invoke-virtual {v11}, Ln5;->b()Z

    .line 1545
    .line 1546
    .line 1547
    move-result v1

    .line 1548
    if-eqz v1, :cond_2f

    .line 1549
    .line 1550
    const-string v1, "Could not find option \'%s\', deciding whether to treat as unmatched option or positional parameter..."

    .line 1551
    .line 1552
    filled-new-array {v15}, [Ljava/lang/Object;

    .line 1553
    .line 1554
    .line 1555
    move-result-object v3

    .line 1556
    const/4 v8, 0x4

    .line 1557
    invoke-static {v8, v11, v1, v3}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1558
    .line 1559
    .line 1560
    goto :goto_1b

    .line 1561
    :cond_2f
    const/4 v8, 0x4

    .line 1562
    :goto_1b
    invoke-virtual {v11}, Ln5;->b()Z

    .line 1563
    .line 1564
    .line 1565
    move-result v1

    .line 1566
    if-eqz v1, :cond_30

    .line 1567
    .line 1568
    const-string v1, "No option named \'%s\' found. Processing as positional parameter"

    .line 1569
    .line 1570
    filled-new-array {v15}, [Ljava/lang/Object;

    .line 1571
    .line 1572
    .line 1573
    move-result-object v3

    .line 1574
    invoke-static {v8, v11, v1, v3}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1575
    .line 1576
    .line 1577
    :cond_30
    invoke-virtual {v0, v9, v7, v2, v4}, Ln3;->F(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;ZLjava/util/Stack;)V

    .line 1578
    .line 1579
    .line 1580
    :cond_31
    :goto_1c
    move-object/from16 v8, p6

    .line 1581
    .line 1582
    move-object v5, v9

    .line 1583
    move-object/from16 v9, v19

    .line 1584
    .line 1585
    goto/16 :goto_1

    .line 1586
    .line 1587
    :cond_32
    return-void
.end method

.method public final F(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;ZLjava/util/Stack;)V
    .locals 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v9, p4

    .line 4
    .line 5
    invoke-static {}, Lz5;->s()Ln5;

    .line 6
    .line 7
    .line 8
    move-result-object v10

    .line 9
    invoke-virtual {v9}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    check-cast v1, Ljava/lang/String;

    .line 14
    .line 15
    iget-boolean v2, v0, Ln3;->e:Z

    .line 16
    .line 17
    iget-object v11, v0, Ln3;->g:Lz5;

    .line 18
    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    iget-object v2, v11, Lz5;->a:Lw3;

    .line 22
    .line 23
    invoke-virtual {v2, v1}, Lw3;->w(Ljava/lang/String;)Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-eqz v1, :cond_0

    .line 28
    .line 29
    iget-object v1, v11, Lz5;->a:Lw3;

    .line 30
    .line 31
    iget-object v1, v1, Lw3;->o:Lp4;

    .line 32
    .line 33
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, v9}, Ln3;->x(Ljava/util/Stack;)V

    .line 37
    .line 38
    .line 39
    return-void

    .line 40
    :cond_0
    iget-object v1, v0, Ln3;->f:Lk5;

    .line 41
    .line 42
    iget-object v1, v1, Lk5;->i:Ljava/util/ArrayList;

    .line 43
    .line 44
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    invoke-virtual {v9}, Ljava/util/AbstractCollection;->size()I

    .line 49
    .line 50
    .line 51
    move-result v2

    .line 52
    sub-int/2addr v1, v2

    .line 53
    invoke-virtual {v10}, Ln5;->b()Z

    .line 54
    .line 55
    .line 56
    move-result v2

    .line 57
    const/4 v12, 0x4

    .line 58
    if-eqz v2, :cond_1

    .line 59
    .line 60
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    iget v2, v0, Ln3;->c:I

    .line 65
    .line 66
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 67
    .line 68
    .line 69
    move-result-object v2

    .line 70
    invoke-static {v9}, Lz5;->e(Ljava/util/Stack;)Ljava/util/Stack;

    .line 71
    .line 72
    .line 73
    move-result-object v3

    .line 74
    invoke-static {v3}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 75
    .line 76
    .line 77
    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    const-string v2, "[%d] Processing next arg as a positional parameter. Command-local position=%d. Remainder=%s"

    .line 82
    .line 83
    invoke-static {v12, v10, v2, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 84
    .line 85
    .line 86
    :cond_1
    invoke-virtual {v0}, Ln3;->n()Lp4;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 91
    .line 92
    .line 93
    iget v13, v0, Ln3;->d:I

    .line 94
    .line 95
    iget-object v1, v0, Ln3;->f:Lk5;

    .line 96
    .line 97
    iget-object v1, v1, Lk5;->q:Ljava/util/ArrayList;

    .line 98
    .line 99
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 100
    .line 101
    .line 102
    move-result v14

    .line 103
    new-instance v15, Ljava/util/ArrayList;

    .line 104
    .line 105
    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 106
    .line 107
    .line 108
    const/4 v1, 0x0

    .line 109
    move v2, v1

    .line 110
    move v3, v2

    .line 111
    move v4, v3

    .line 112
    move/from16 v16, v4

    .line 113
    .line 114
    :goto_0
    iget-object v5, v11, Lz5;->a:Lw3;

    .line 115
    .line 116
    iget-object v5, v5, Lw3;->j:Ljava/util/ArrayList;

    .line 117
    .line 118
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 119
    .line 120
    .line 121
    move-result-object v5

    .line 122
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 123
    .line 124
    .line 125
    move-result v5

    .line 126
    if-ge v2, v5, :cond_14

    .line 127
    .line 128
    iget-object v5, v11, Lz5;->a:Lw3;

    .line 129
    .line 130
    iget-object v5, v5, Lw3;->j:Ljava/util/ArrayList;

    .line 131
    .line 132
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 133
    .line 134
    .line 135
    move-result-object v5

    .line 136
    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object v5

    .line 140
    check-cast v5, Lt4;

    .line 141
    .line 142
    iget-object v6, v5, Lt4;->Q:Lr5;

    .line 143
    .line 144
    invoke-virtual {v0, v5}, Ln3;->v(Lt3;)I

    .line 145
    .line 146
    .line 147
    move-result v7

    .line 148
    iget-object v8, v5, Lt3;->k:Lr3;

    .line 149
    .line 150
    move/from16 v17, v2

    .line 151
    .line 152
    if-eqz v8, :cond_d

    .line 153
    .line 154
    iget-object v8, v0, Ln3;->f:Lk5;

    .line 155
    .line 156
    iget-object v8, v8, Lk5;->r:Lm5;

    .line 157
    .line 158
    iget-object v12, v11, Lz5;->a:Lw3;

    .line 159
    .line 160
    iget-object v12, v12, Lw3;->t:Lz5;

    .line 161
    .line 162
    invoke-virtual {v8, v5, v12}, Lm5;->d(Lt3;Lz5;)Lm5;

    .line 163
    .line 164
    .line 165
    move-result-object v8

    .line 166
    iget-object v12, v8, Lm5;->d:Ljava/util/ArrayList;

    .line 167
    .line 168
    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    .line 169
    .line 170
    .line 171
    move-result v18

    .line 172
    if-nez v18, :cond_2

    .line 173
    .line 174
    invoke-virtual {v8}, Lm5;->g()Ll5;

    .line 175
    .line 176
    .line 177
    move-result-object v2

    .line 178
    invoke-virtual {v2, v1}, Ll5;->a(Z)Z

    .line 179
    .line 180
    .line 181
    move-result v2

    .line 182
    if-eqz v2, :cond_2

    .line 183
    .line 184
    const/4 v2, 0x1

    .line 185
    goto :goto_1

    .line 186
    :cond_2
    move v2, v1

    .line 187
    :goto_1
    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    .line 188
    .line 189
    .line 190
    move-result v19

    .line 191
    if-nez v19, :cond_3

    .line 192
    .line 193
    invoke-virtual {v8}, Lm5;->g()Ll5;

    .line 194
    .line 195
    .line 196
    move-result-object v1

    .line 197
    move/from16 v20, v2

    .line 198
    .line 199
    const/4 v2, 0x1

    .line 200
    invoke-virtual {v1, v2}, Ll5;->a(Z)Z

    .line 201
    .line 202
    .line 203
    move-result v1

    .line 204
    if-eqz v1, :cond_4

    .line 205
    .line 206
    invoke-virtual {v8}, Lm5;->f()Z

    .line 207
    .line 208
    .line 209
    move-result v1

    .line 210
    if-eqz v1, :cond_4

    .line 211
    .line 212
    move/from16 v20, v3

    .line 213
    .line 214
    goto/16 :goto_7

    .line 215
    .line 216
    :cond_3
    move/from16 v20, v2

    .line 217
    .line 218
    const/4 v2, 0x1

    .line 219
    :cond_4
    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    .line 220
    .line 221
    .line 222
    move-result v1

    .line 223
    if-eqz v1, :cond_5

    .line 224
    .line 225
    const/4 v1, 0x0

    .line 226
    goto :goto_2

    .line 227
    :cond_5
    invoke-virtual {v8}, Lm5;->g()Ll5;

    .line 228
    .line 229
    .line 230
    move-result-object v1

    .line 231
    iget v1, v1, Ll5;->b:I

    .line 232
    .line 233
    :goto_2
    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    .line 234
    .line 235
    .line 236
    move-result v12

    .line 237
    if-eqz v12, :cond_6

    .line 238
    .line 239
    const/4 v12, 0x0

    .line 240
    goto :goto_3

    .line 241
    :cond_6
    invoke-virtual {v8}, Lm5;->g()Ll5;

    .line 242
    .line 243
    .line 244
    move-result-object v12

    .line 245
    iget v12, v12, Ll5;->a:I

    .line 246
    .line 247
    :goto_3
    sub-int v1, v12, v1

    .line 248
    .line 249
    if-eqz v20, :cond_9

    .line 250
    .line 251
    iget-object v2, v5, Lt3;->k:Lr3;

    .line 252
    .line 253
    iget-object v2, v2, Lr3;->l:Ljava/util/Set;

    .line 254
    .line 255
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 256
    .line 257
    .line 258
    move-result-object v2

    .line 259
    const/16 v20, 0x0

    .line 260
    .line 261
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 262
    .line 263
    .line 264
    move-result v21

    .line 265
    if-eqz v21, :cond_8

    .line 266
    .line 267
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 268
    .line 269
    .line 270
    move-result-object v21

    .line 271
    check-cast v21, Lt3;

    .line 272
    .line 273
    invoke-virtual/range {v21 .. v21}, Lt3;->q()Z

    .line 274
    .line 275
    .line 276
    move-result v22

    .line 277
    if-eqz v22, :cond_7

    .line 278
    .line 279
    move/from16 v22, v1

    .line 280
    .line 281
    move-object/from16 v1, v21

    .line 282
    .line 283
    check-cast v1, Lt4;

    .line 284
    .line 285
    iget-object v1, v1, Lt4;->R:Lr5;

    .line 286
    .line 287
    iget v1, v1, Lr5;->b:I

    .line 288
    .line 289
    add-int v20, v20, v1

    .line 290
    .line 291
    goto :goto_5

    .line 292
    :cond_7
    move/from16 v22, v1

    .line 293
    .line 294
    :goto_5
    move/from16 v1, v22

    .line 295
    .line 296
    goto :goto_4

    .line 297
    :cond_8
    move/from16 v22, v1

    .line 298
    .line 299
    if-eqz v20, :cond_a

    .line 300
    .line 301
    rem-int v1, v22, v20

    .line 302
    .line 303
    goto :goto_6

    .line 304
    :cond_9
    move/from16 v22, v1

    .line 305
    .line 306
    :cond_a
    move/from16 v1, v22

    .line 307
    .line 308
    :goto_6
    iget-object v2, v5, Lt4;->Q:Lr5;

    .line 309
    .line 310
    move/from16 v20, v3

    .line 311
    .line 312
    iget v3, v2, Lr5;->a:I

    .line 313
    .line 314
    if-gt v3, v1, :cond_c

    .line 315
    .line 316
    iget v2, v2, Lr5;->b:I

    .line 317
    .line 318
    if-lt v2, v1, :cond_c

    .line 319
    .line 320
    invoke-virtual {v8}, Lm5;->g()Ll5;

    .line 321
    .line 322
    .line 323
    move-result-object v1

    .line 324
    iget-object v1, v1, Ll5;->g:Ljava/util/IdentityHashMap;

    .line 325
    .line 326
    invoke-virtual {v1, v5}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    move-result-object v1

    .line 330
    check-cast v1, Ljava/util/Map;

    .line 331
    .line 332
    if-eqz v1, :cond_b

    .line 333
    .line 334
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 335
    .line 336
    .line 337
    move-result-object v2

    .line 338
    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 339
    .line 340
    .line 341
    move-result v1

    .line 342
    if-eqz v1, :cond_b

    .line 343
    .line 344
    goto :goto_7

    .line 345
    :cond_b
    move-object v1, v6

    .line 346
    goto :goto_8

    .line 347
    :cond_c
    :goto_7
    move-object/from16 v2, p1

    .line 348
    .line 349
    move/from16 v18, v13

    .line 350
    .line 351
    move/from16 v12, v20

    .line 352
    .line 353
    const/16 v19, 0x0

    .line 354
    .line 355
    move v13, v4

    .line 356
    move/from16 v20, v17

    .line 357
    .line 358
    goto/16 :goto_f

    .line 359
    .line 360
    :cond_d
    move/from16 v20, v3

    .line 361
    .line 362
    iget v1, v6, Lr5;->a:I

    .line 363
    .line 364
    if-gt v1, v7, :cond_c

    .line 365
    .line 366
    iget v1, v6, Lr5;->b:I

    .line 367
    .line 368
    if-lt v1, v7, :cond_c

    .line 369
    .line 370
    iget-object v1, v5, Lt3;->P:Ljava/util/TreeMap;

    .line 371
    .line 372
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 373
    .line 374
    .line 375
    move-result-object v2

    .line 376
    invoke-virtual {v1, v2}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    .line 378
    .line 379
    move-result-object v1

    .line 380
    if-eqz v1, :cond_b

    .line 381
    .line 382
    goto :goto_7

    .line 383
    :goto_8
    invoke-static {v9}, Lz5;->e(Ljava/util/Stack;)Ljava/util/Stack;

    .line 384
    .line 385
    .line 386
    move-result-object v6

    .line 387
    iget-object v2, v5, Lt3;->K:Lr5;

    .line 388
    .line 389
    invoke-virtual {v10}, Ln5;->b()Z

    .line 390
    .line 391
    .line 392
    move-result v3

    .line 393
    if-eqz v3, :cond_f

    .line 394
    .line 395
    invoke-virtual {v0, v5}, Ln3;->v(Lt3;)I

    .line 396
    .line 397
    .line 398
    move-result v3

    .line 399
    iget-object v8, v5, Lt3;->k:Lr3;

    .line 400
    .line 401
    if-nez v8, :cond_e

    .line 402
    .line 403
    new-instance v8, Ljava/lang/StringBuilder;

    .line 404
    .line 405
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 406
    .line 407
    .line 408
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 409
    .line 410
    .line 411
    const-string v3, " (command-local)"

    .line 412
    .line 413
    :goto_9
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 414
    .line 415
    .line 416
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 417
    .line 418
    .line 419
    move-result-object v3

    .line 420
    goto :goto_a

    .line 421
    :cond_e
    new-instance v8, Ljava/lang/StringBuilder;

    .line 422
    .line 423
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 424
    .line 425
    .line 426
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 427
    .line 428
    .line 429
    const-string v3, " (in group "

    .line 430
    .line 431
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 432
    .line 433
    .line 434
    iget-object v3, v5, Lt3;->k:Lr3;

    .line 435
    .line 436
    invoke-virtual {v3}, Lr3;->j()Ljava/lang/String;

    .line 437
    .line 438
    .line 439
    move-result-object v3

    .line 440
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 441
    .line 442
    .line 443
    const-string v3, ")"

    .line 444
    .line 445
    goto :goto_9

    .line 446
    :goto_a
    invoke-virtual {v1}, Lr5;->c()Ljava/lang/String;

    .line 447
    .line 448
    .line 449
    move-result-object v8

    .line 450
    filled-new-array {v3, v8, v5, v2}, [Ljava/lang/Object;

    .line 451
    .line 452
    .line 453
    move-result-object v3

    .line 454
    const-string v8, "Position %s is in index range %s. Trying to assign args to %s, arity=%s"

    .line 455
    .line 456
    const/4 v12, 0x4

    .line 457
    invoke-static {v12, v10, v8, v3}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 458
    .line 459
    .line 460
    :cond_f
    invoke-virtual {v0, v5, v2, v6}, Ln3;->h(Lt3;Lr5;Ljava/util/Stack;)Z

    .line 461
    .line 462
    .line 463
    invoke-virtual {v6}, Ljava/util/AbstractCollection;->size()I

    .line 464
    .line 465
    .line 466
    move-result v12

    .line 467
    new-instance v3, Ljava/lang/StringBuilder;

    .line 468
    .line 469
    const-string v8, "args["

    .line 470
    .line 471
    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 472
    .line 473
    .line 474
    invoke-virtual {v1}, Lr5;->c()Ljava/lang/String;

    .line 475
    .line 476
    .line 477
    move-result-object v1

    .line 478
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 479
    .line 480
    .line 481
    const-string v1, "] at position "

    .line 482
    .line 483
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 484
    .line 485
    .line 486
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 487
    .line 488
    .line 489
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 490
    .line 491
    .line 492
    move-result-object v8

    .line 493
    move-object v1, v5

    .line 494
    move-object v5, v2

    .line 495
    const/4 v2, 0x0

    .line 496
    const/4 v3, 0x1

    .line 497
    move/from16 v18, v17

    .line 498
    .line 499
    move/from16 v17, v12

    .line 500
    .line 501
    move/from16 v12, v20

    .line 502
    .line 503
    move/from16 v20, v18

    .line 504
    .line 505
    move/from16 v21, v7

    .line 506
    .line 507
    move/from16 v18, v13

    .line 508
    .line 509
    const/16 v19, 0x0

    .line 510
    .line 511
    const/16 v22, 0x1

    .line 512
    .line 513
    move-object/from16 v7, p2

    .line 514
    .line 515
    move v13, v4

    .line 516
    move/from16 v4, p3

    .line 517
    .line 518
    invoke-virtual/range {v0 .. v8}, Ln3;->f(Lt3;ZIZLr5;Ljava/util/Stack;Ljava/util/HashSet;Ljava/lang/String;)I

    .line 519
    .line 520
    .line 521
    move-result v2

    .line 522
    invoke-virtual {v6}, Ljava/util/AbstractCollection;->size()I

    .line 523
    .line 524
    .line 525
    move-result v3

    .line 526
    sub-int v3, v17, v3

    .line 527
    .line 528
    if-gtz v3, :cond_10

    .line 529
    .line 530
    if-lez v2, :cond_11

    .line 531
    .line 532
    :cond_10
    move-object/from16 v2, p1

    .line 533
    .line 534
    goto :goto_b

    .line 535
    :cond_11
    move-object/from16 v2, p1

    .line 536
    .line 537
    goto :goto_c

    .line 538
    :goto_b
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 539
    .line 540
    .line 541
    iget v4, v0, Ln3;->d:I

    .line 542
    .line 543
    sub-int v16, v4, v18

    .line 544
    .line 545
    :goto_c
    iget-object v4, v1, Lt3;->k:Lr3;

    .line 546
    .line 547
    if-nez v4, :cond_12

    .line 548
    .line 549
    invoke-static {v13, v3}, Ljava/lang/Math;->max(II)I

    .line 550
    .line 551
    .line 552
    move-result v4

    .line 553
    goto :goto_d

    .line 554
    :cond_12
    add-int v7, v21, v3

    .line 555
    .line 556
    iget-object v4, v0, Ln3;->f:Lk5;

    .line 557
    .line 558
    iget-object v4, v4, Lk5;->r:Lm5;

    .line 559
    .line 560
    iget-object v5, v11, Lz5;->a:Lw3;

    .line 561
    .line 562
    iget-object v5, v5, Lw3;->t:Lz5;

    .line 563
    .line 564
    invoke-virtual {v4, v1, v5}, Lm5;->d(Lt3;Lz5;)Lm5;

    .line 565
    .line 566
    .line 567
    move-result-object v1

    .line 568
    new-instance v4, Lm3;

    .line 569
    .line 570
    invoke-direct {v4, v1, v7, v10}, Lm3;-><init>(Lm5;ILn5;)V

    .line 571
    .line 572
    .line 573
    invoke-virtual {v15, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 574
    .line 575
    .line 576
    invoke-static {v12, v3}, Ljava/lang/Math;->max(II)I

    .line 577
    .line 578
    .line 579
    move-result v1

    .line 580
    move v12, v1

    .line 581
    move v4, v13

    .line 582
    :goto_d
    iget-object v1, v0, Ln3;->f:Lk5;

    .line 583
    .line 584
    iget-object v1, v1, Lk5;->q:Ljava/util/ArrayList;

    .line 585
    .line 586
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 587
    .line 588
    .line 589
    move-result v1

    .line 590
    add-int v5, v14, v3

    .line 591
    .line 592
    if-le v1, v5, :cond_13

    .line 593
    .line 594
    iget-object v1, v0, Ln3;->f:Lk5;

    .line 595
    .line 596
    iget-object v1, v1, Lk5;->q:Ljava/util/ArrayList;

    .line 597
    .line 598
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 599
    .line 600
    .line 601
    move-result v5

    .line 602
    add-int/lit8 v5, v5, -0x1

    .line 603
    .line 604
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 605
    .line 606
    .line 607
    goto :goto_d

    .line 608
    :cond_13
    :goto_e
    move v3, v12

    .line 609
    goto :goto_10

    .line 610
    :goto_f
    move v4, v13

    .line 611
    goto :goto_e

    .line 612
    :goto_10
    add-int/lit8 v1, v20, 0x1

    .line 613
    .line 614
    move v2, v1

    .line 615
    move/from16 v13, v18

    .line 616
    .line 617
    move/from16 v1, v19

    .line 618
    .line 619
    const/4 v12, 0x4

    .line 620
    goto/16 :goto_0

    .line 621
    .line 622
    :cond_14
    move/from16 v19, v1

    .line 623
    .line 624
    move v12, v3

    .line 625
    move v13, v4

    .line 626
    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    .line 627
    .line 628
    .line 629
    move-result v1

    .line 630
    move/from16 v2, v19

    .line 631
    .line 632
    :goto_11
    if-ge v2, v1, :cond_15

    .line 633
    .line 634
    invoke-virtual {v9}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 635
    .line 636
    .line 637
    add-int/lit8 v2, v2, 0x1

    .line 638
    .line 639
    goto :goto_11

    .line 640
    :cond_15
    iget v1, v0, Ln3;->c:I

    .line 641
    .line 642
    add-int v4, v13, v16

    .line 643
    .line 644
    add-int/2addr v4, v1

    .line 645
    iput v4, v0, Ln3;->c:I

    .line 646
    .line 647
    invoke-virtual {v10}, Ln5;->b()Z

    .line 648
    .line 649
    .line 650
    move-result v1

    .line 651
    if-eqz v1, :cond_16

    .line 652
    .line 653
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 654
    .line 655
    .line 656
    move-result-object v1

    .line 657
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 658
    .line 659
    .line 660
    move-result-object v2

    .line 661
    iget v3, v0, Ln3;->c:I

    .line 662
    .line 663
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 664
    .line 665
    .line 666
    move-result-object v3

    .line 667
    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    .line 668
    .line 669
    .line 670
    move-result-object v1

    .line 671
    const-string v2, "Consumed %d arguments and %d interactive values, moving command-local position to index %d."

    .line 672
    .line 673
    const/4 v3, 0x4

    .line 674
    invoke-static {v3, v10, v2, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 675
    .line 676
    .line 677
    :cond_16
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    .line 678
    .line 679
    .line 680
    move-result v1

    .line 681
    move/from16 v2, v19

    .line 682
    .line 683
    :goto_12
    if-ge v2, v1, :cond_17

    .line 684
    .line 685
    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 686
    .line 687
    .line 688
    move-result-object v3

    .line 689
    add-int/lit8 v2, v2, 0x1

    .line 690
    .line 691
    check-cast v3, Ljava/lang/Runnable;

    .line 692
    .line 693
    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    .line 694
    .line 695
    .line 696
    goto :goto_12

    .line 697
    :cond_17
    if-nez v12, :cond_18

    .line 698
    .line 699
    if-nez v13, :cond_18

    .line 700
    .line 701
    if-nez v16, :cond_18

    .line 702
    .line 703
    invoke-virtual {v9}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 704
    .line 705
    .line 706
    move-result v1

    .line 707
    if-nez v1, :cond_18

    .line 708
    .line 709
    invoke-virtual {v0, v9}, Ln3;->x(Ljava/util/Stack;)V

    .line 710
    .line 711
    .line 712
    :cond_18
    return-void
.end method

.method public final G(Lz5;Lk5;Ljava/util/ArrayList;Ljava/util/Stack;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;[Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    .line 1
    invoke-static {}, Lz5;->s()Ln5;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Ln5;->b()Z

    move-result v1

    const/4 v2, 0x4

    if-eqz v1, :cond_0

    .line 3
    iget-object v1, p1, Lz5;->a:Lw3;

    .line 4
    invoke-virtual {v1}, Lw3;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v3, p10

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 5
    const-string v3, "Found subcommand \'%s\' (%s)"

    invoke-static {v2, v0, v3, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 6
    :cond_0
    iget-object v1, p1, Lz5;->a:Lw3;

    move-object/from16 v7, p8

    .line 7
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 8
    iget-object v1, p1, Lz5;->a:Lw3;

    .line 9
    iget-boolean v3, p0, Ln3;->b:Z

    .line 10
    iget-object v1, v1, Lw3;->y:Ljava/lang/Boolean;

    if-nez v1, :cond_1

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    or-int/2addr v1, v3

    .line 11
    iput-boolean v1, p0, Ln3;->b:Z

    .line 12
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 13
    invoke-virtual {v0}, Ln5;->b()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 14
    iget-object v1, p1, Lz5;->a:Lw3;

    .line 15
    iget-object v1, v1, Lw3;->u:Lw3;

    .line 16
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 17
    const-string v3, "Checking required args for parent %s..."

    invoke-static {v2, v0, v3, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 18
    :cond_2
    invoke-virtual {p5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 19
    :cond_3
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 20
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lt3;

    .line 21
    iget-object v4, v3, Lt3;->J:Lt5;

    iget-boolean v5, v3, Lt3;->a:Z

    .line 22
    sget-object v6, Lt5;->b:Lt5;

    if-eq v4, v6, :cond_4

    if-eqz v5, :cond_3

    .line 23
    :cond_4
    invoke-virtual {v0}, Ln5;->b()Z

    move-result v4

    if-eqz v4, :cond_5

    const/4 v4, -0x1

    .line 24
    invoke-static {v3, v4}, Lz5;->l(Lt3;I)Ljava/lang/String;

    move-result-object v4

    .line 25
    iget-object v6, v3, Lt3;->J:Lt5;

    .line 26
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v4, v6, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 27
    const-string v5, "Postponing validation for required %s: scopeType=%s, inherited=%s"

    invoke-static {v2, v0, v5, v4}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 28
    :cond_5
    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 29
    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 30
    :cond_7
    invoke-virtual {p0}, Ln3;->z()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_1

    .line 31
    :cond_8
    iget-object p0, p0, Ln3;->g:Lz5;

    move-object/from16 p2, p9

    .line 32
    invoke-static {p0, p5, p2}, Lo3;->a(Lz5;Ljava/util/ArrayList;Ljava/lang/String;)Lo3;

    move-result-object p0

    .line 33
    throw p0

    .line 34
    :cond_9
    :goto_1
    new-instance v9, Ljava/util/LinkedHashSet;

    invoke-direct {v9}, Ljava/util/LinkedHashSet;-><init>()V

    .line 35
    iget-object v3, p1, Lz5;->b:Ln3;

    move-object v4, p3

    move-object v5, p4

    move-object/from16 v6, p7

    .line 36
    invoke-virtual/range {v3 .. v9}, Ln3;->D(Ljava/util/ArrayList;Ljava/util/Stack;[Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/AbstractCollection;Ljava/util/LinkedHashSet;)V

    move-object/from16 p0, p6

    .line 37
    invoke-interface {p0, v9}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 38
    iget-object p0, p1, Lz5;->b:Ln3;

    .line 39
    iget-object p0, p0, Ln3;->f:Lk5;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    new-instance p1, Lo5;

    .line 41
    invoke-direct {p1, p0}, Lo5;-><init>(Lk5;)V

    .line 42
    iget-object p0, p2, Lk5;->l:Ljava/util/ArrayList;

    const/4 p2, 0x0

    .line 43
    invoke-virtual {p0, p2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-void
.end method

.method public final I(Lt3;)[C
    .locals 7

    .line 1
    invoke-virtual {p1}, Lt3;->p()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-boolean v1, p1, Lt3;->p:Z

    .line 6
    .line 7
    iget-object v2, p1, Lt3;->q:Ljava/lang/String;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    move-object v0, p1

    .line 12
    check-cast v0, Lo4;

    .line 13
    .line 14
    invoke-virtual {v0}, Lo4;->w()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 20
    .line 21
    const-string v3, "position "

    .line 22
    .line 23
    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    iget v3, p0, Ln3;->c:I

    .line 27
    .line 28
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    :goto_0
    invoke-virtual {p1}, Lt3;->f()[Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    const/4 v3, 0x0

    .line 40
    if-eqz p1, :cond_2

    .line 41
    .line 42
    array-length v4, p1

    .line 43
    if-gtz v4, :cond_1

    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_1
    aget-object p1, p1, v3

    .line 47
    .line 48
    goto :goto_2

    .line 49
    :cond_2
    :goto_1
    const-string p1, ""

    .line 50
    .line 51
    :goto_2
    invoke-static {p1}, Lz5;->f(Ljava/lang/String;)Z

    .line 52
    .line 53
    .line 54
    move-result v4

    .line 55
    const-string v5, "Enter value for "

    .line 56
    .line 57
    if-eqz v4, :cond_3

    .line 58
    .line 59
    new-instance p1, Ljava/lang/StringBuilder;

    .line 60
    .line 61
    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    const-string v4, ": "

    .line 68
    .line 69
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    goto :goto_3

    .line 77
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    .line 78
    .line 79
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    const-string v5, " ("

    .line 86
    .line 87
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    const-string p1, "): "

    .line 94
    .line 95
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    :goto_3
    invoke-static {v2}, Lz5;->f(Ljava/lang/String;)Z

    .line 103
    .line 104
    .line 105
    move-result v4

    .line 106
    if-eqz v4, :cond_4

    .line 107
    .line 108
    move-object v2, p1

    .line 109
    :cond_4
    :try_start_0
    invoke-static {}, Lz5;->s()Ln5;

    .line 110
    .line 111
    .line 112
    move-result-object p1

    .line 113
    invoke-virtual {p1}, Ln5;->b()Z

    .line 114
    .line 115
    .line 116
    move-result v4

    .line 117
    const/4 v5, 0x4

    .line 118
    if-eqz v4, :cond_5

    .line 119
    .line 120
    const-string v4, "Reading value for %s from console..."

    .line 121
    .line 122
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object v6

    .line 126
    invoke-static {v5, p1, v4, v6}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 127
    .line 128
    .line 129
    goto :goto_4

    .line 130
    :catchall_0
    move-exception p1

    .line 131
    goto :goto_7

    .line 132
    :cond_5
    :goto_4
    if-eqz v1, :cond_6

    .line 133
    .line 134
    invoke-static {v2}, Ln3;->J(Ljava/lang/String;)[C

    .line 135
    .line 136
    .line 137
    move-result-object v2

    .line 138
    goto :goto_5

    .line 139
    :cond_6
    invoke-static {v2}, Ln3;->H(Ljava/lang/String;)[C

    .line 140
    .line 141
    .line 142
    move-result-object v2

    .line 143
    :goto_5
    invoke-virtual {p1}, Ln5;->b()Z

    .line 144
    .line 145
    .line 146
    move-result v4

    .line 147
    if-eqz v4, :cond_8

    .line 148
    .line 149
    if-eqz v1, :cond_7

    .line 150
    .line 151
    const-string v1, "User entered %s for %s.%n"

    .line 152
    .line 153
    new-instance v4, Ljava/lang/String;

    .line 154
    .line 155
    invoke-direct {v4, v2}, Ljava/lang/String;-><init>([C)V

    .line 156
    .line 157
    .line 158
    filled-new-array {v4, v0}, [Ljava/lang/Object;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    goto :goto_6

    .line 167
    :cond_7
    const-string v1, "User entered %d characters for %s.%n"

    .line 168
    .line 169
    array-length v4, v2

    .line 170
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 171
    .line 172
    .line 173
    move-result-object v4

    .line 174
    filled-new-array {v4, v0}, [Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object v0

    .line 182
    :goto_6
    new-array v1, v3, [Ljava/lang/Object;

    .line 183
    .line 184
    invoke-static {v5, p1, v0, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    .line 186
    .line 187
    :cond_8
    iget p1, p0, Ln3;->d:I

    .line 188
    .line 189
    add-int/lit8 p1, p1, 0x1

    .line 190
    .line 191
    iput p1, p0, Ln3;->d:I

    .line 192
    .line 193
    return-object v2

    .line 194
    :goto_7
    iget v0, p0, Ln3;->d:I

    .line 195
    .line 196
    add-int/lit8 v0, v0, 0x1

    .line 197
    .line 198
    iput v0, p0, Ln3;->d:I

    .line 199
    .line 200
    throw p1
.end method

.method public final varargs K(Ljava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Class;)V
    .locals 1

    .line 1
    new-instance v0, Lh2;

    .line 2
    .line 3
    invoke-direct {v0, p2, p3}, Lh2;-><init>(Ljava/lang/reflect/Method;[Ljava/lang/Class;)V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Ln3;->a:Ljava/util/HashMap;

    .line 7
    .line 8
    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final L(Lt3;Ljava/lang/String;)[Ljava/lang/String;
    .locals 3

    .line 1
    invoke-virtual {p0}, Ln3;->n()Lp4;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const-string v0, "="

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    invoke-static {p2, v1, p0, p1, v0}, Lt3;->u(Ljava/lang/String;ILp4;Lt3;Ljava/lang/String;)[Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    array-length v0, p0

    .line 13
    if-ge v0, v1, :cond_2

    .line 14
    .line 15
    iget-object v0, p1, Lt3;->x:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {p1, v0}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    const-string v1, "_NULL_"

    .line 22
    .line 23
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-eqz v1, :cond_0

    .line 28
    .line 29
    const/4 v0, 0x0

    .line 30
    :cond_0
    const-string v1, "__unspecified__"

    .line 31
    .line 32
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-eqz v0, :cond_2

    .line 37
    .line 38
    iget-object p0, p1, Lt3;->r:Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {p1, p0}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    const/4 v1, 0x0

    .line 49
    const-string v2, "Value for option "

    .line 50
    .line 51
    if-nez v0, :cond_1

    .line 52
    .line 53
    new-instance p0, Lh5;

    .line 54
    .line 55
    invoke-static {p1, v1}, Lz5;->l(Lt3;I)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    .line 60
    .line 61
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    const-string p1, " should be in KEY=VALUE format but was "

    .line 68
    .line 69
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    throw p0

    .line 83
    :cond_1
    new-instance v0, Lh5;

    .line 84
    .line 85
    invoke-static {p1, v1}, Lz5;->l(Lt3;I)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    new-instance v1, Ljava/lang/StringBuilder;

    .line 90
    .line 91
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    const-string p1, " should be in KEY=VALUE["

    .line 98
    .line 99
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    const-string p0, "KEY=VALUE]... format but was "

    .line 106
    .line 107
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    throw v0

    .line 121
    :cond_2
    return-object p0
.end method

.method public final M(Lt3;ILj3;Ljava/lang/String;I)Ljava/lang/Object;
    .locals 1

    .line 1
    :try_start_0
    invoke-interface {p3, p4}, Lj3;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0
    :try_end_0
    .catch Lw5; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 5
    return-object p0

    .line 6
    :catch_0
    move-exception p0

    .line 7
    invoke-static {p1, p2}, Lz5;->l(Lt3;I)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    iget-object p1, p1, Lt3;->t:Lu4;

    .line 12
    .line 13
    iget-object p3, p1, Lu4;->b:[Ljava/lang/Class;

    .line 14
    .line 15
    iget-object p1, p1, Lu4;->b:[Ljava/lang/Class;

    .line 16
    .line 17
    aget-object p3, p3, p5

    .line 18
    .line 19
    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p3

    .line 23
    aget-object v0, p1, p5

    .line 24
    .line 25
    invoke-static {v0}, Lz5;->j(Ljava/lang/Class;)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-eqz v0, :cond_0

    .line 30
    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    .line 32
    .line 33
    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    const-string p3, "<"

    .line 37
    .line 38
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    add-int/lit8 p5, p5, 0x1

    .line 42
    .line 43
    aget-object p1, p1, p5

    .line 44
    .line 45
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    const-string p1, ">"

    .line 53
    .line 54
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p3

    .line 61
    :cond_0
    const-string p1, "Invalid value for %s: cannot convert \'%s\' to %s (%s)"

    .line 62
    .line 63
    filled-new-array {p2, p4, p3, p0}, [Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    new-instance p2, Lh5;

    .line 72
    .line 73
    invoke-direct {p2, p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 74
    .line 75
    .line 76
    throw p2

    .line 77
    :catch_1
    move-exception p0

    .line 78
    invoke-static {p1, p2}, Lz5;->l(Lt3;I)Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object p2

    .line 86
    new-instance p3, Ljava/lang/StringBuilder;

    .line 87
    .line 88
    const-string p4, "Invalid value for "

    .line 89
    .line 90
    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    const-string p1, ": "

    .line 97
    .line 98
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    new-instance p2, Lh5;

    .line 109
    .line 110
    invoke-direct {p2, p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 111
    .line 112
    .line 113
    throw p2
.end method

.method public final N(Lt3;IZLr5;ILjava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 1
    const/4 p4, 0x1

    .line 2
    iget-object p0, p0, Ln3;->g:Lz5;

    .line 3
    .line 4
    if-eq p2, p4, :cond_0

    .line 5
    .line 6
    if-eqz p3, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    if-eqz p6, :cond_2

    .line 10
    .line 11
    iget-object p2, p0, Lz5;->a:Lw3;

    .line 12
    .line 13
    iget-object p2, p2, Lw3;->o:Lp4;

    .line 14
    .line 15
    iget-boolean p2, p2, Lp4;->c:Z

    .line 16
    .line 17
    if-nez p2, :cond_1

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_1
    invoke-static {p6}, Lz5;->r(Ljava/lang/String;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p6

    .line 24
    :cond_2
    :goto_0
    iget-object p0, p0, Lz5;->a:Lw3;

    .line 25
    .line 26
    iget-object p0, p0, Lw3;->o:Lp4;

    .line 27
    .line 28
    iget-object p2, p1, Lt3;->r:Ljava/lang/String;

    .line 29
    .line 30
    invoke-virtual {p1, p2}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p3

    .line 34
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    .line 35
    .line 36
    .line 37
    move-result p3

    .line 38
    if-nez p3, :cond_3

    .line 39
    .line 40
    filled-new-array {p6}, [Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    goto :goto_1

    .line 45
    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    .line 47
    .line 48
    const/4 p3, 0x0

    .line 49
    invoke-virtual {p1, p2}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p2

    .line 53
    invoke-static {p6, p3, p0, p1, p2}, Lt3;->u(Ljava/lang/String;ILp4;Lt3;Ljava/lang/String;)[Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-static {}, Lz5;->s()Ln5;

    .line 58
    .line 59
    .line 60
    move-result-object p2

    .line 61
    invoke-virtual {p2}, Ln5;->b()Z

    .line 62
    .line 63
    .line 64
    move-result p3

    .line 65
    if-eqz p3, :cond_4

    .line 66
    .line 67
    iget-object p3, p1, Lt3;->r:Ljava/lang/String;

    .line 68
    .line 69
    invoke-virtual {p1, p3}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    array-length p3, p0

    .line 74
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 75
    .line 76
    .line 77
    move-result-object p3

    .line 78
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 79
    .line 80
    .line 81
    move-result-object p4

    .line 82
    const-string p5, "Split"

    .line 83
    .line 84
    filled-new-array {p5, p1, p3, p4}, [Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    const/4 p3, 0x4

    .line 89
    const-string p4, "%s with regex \'%s\' resulted in %s parts: %s"

    .line 90
    .line 91
    invoke-static {p3, p2, p4, p1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 92
    .line 93
    .line 94
    :cond_4
    :goto_1
    return-object p0
.end method

.method public final O(Lt3;Ljava/lang/String;)Z
    .locals 6

    .line 1
    iget-boolean v0, p0, Ln3;->e:Z

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    invoke-virtual {p1}, Lt3;->q()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    goto/16 :goto_3

    .line 13
    .line 14
    :cond_0
    iget-object v0, p0, Ln3;->g:Lz5;

    .line 15
    .line 16
    iget-object v2, v0, Lz5;->a:Lw3;

    .line 17
    .line 18
    iget-object v2, v2, Lw3;->o:Lp4;

    .line 19
    .line 20
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    const-string v2, "--"

    .line 24
    .line 25
    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    const/4 v4, 0x0

    .line 30
    if-eqz v3, :cond_1

    .line 31
    .line 32
    goto/16 :goto_2

    .line 33
    .line 34
    :cond_1
    iget-object v3, v0, Lz5;->a:Lw3;

    .line 35
    .line 36
    iget-object v3, v3, Lw3;->a:Lv3;

    .line 37
    .line 38
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    invoke-interface {v3, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v3

    .line 46
    if-eqz v3, :cond_2

    .line 47
    .line 48
    :goto_0
    move v3, v1

    .line 49
    goto :goto_1

    .line 50
    :cond_2
    iget-object v3, v0, Lz5;->a:Lw3;

    .line 51
    .line 52
    iget-object v3, v3, Lw3;->u:Lw3;

    .line 53
    .line 54
    if-eqz v3, :cond_4

    .line 55
    .line 56
    iget-object v5, v3, Lw3;->B:Ljava/lang/Boolean;

    .line 57
    .line 58
    if-nez v5, :cond_3

    .line 59
    .line 60
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 61
    .line 62
    :cond_3
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    .line 63
    .line 64
    .line 65
    move-result v5

    .line 66
    if-eqz v5, :cond_4

    .line 67
    .line 68
    iget-object v3, v3, Lw3;->a:Lv3;

    .line 69
    .line 70
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 71
    .line 72
    .line 73
    move-result-object v3

    .line 74
    invoke-interface {v3, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result v3

    .line 78
    if-eqz v3, :cond_4

    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_4
    move v3, v4

    .line 82
    :goto_1
    invoke-virtual {p1}, Lt3;->p()Z

    .line 83
    .line 84
    .line 85
    move-result v5

    .line 86
    if-eqz v5, :cond_5

    .line 87
    .line 88
    iget-object v5, v0, Lz5;->a:Lw3;

    .line 89
    .line 90
    iget-object v5, v5, Lw3;->o:Lp4;

    .line 91
    .line 92
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 93
    .line 94
    .line 95
    :cond_5
    invoke-virtual {p1}, Lt3;->p()Z

    .line 96
    .line 97
    .line 98
    move-result p1

    .line 99
    if-eqz p1, :cond_6

    .line 100
    .line 101
    iget-object p1, v0, Lz5;->a:Lw3;

    .line 102
    .line 103
    iget-object p1, p1, Lw3;->o:Lp4;

    .line 104
    .line 105
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 106
    .line 107
    .line 108
    :cond_6
    if-eqz v3, :cond_7

    .line 109
    .line 110
    goto/16 :goto_2

    .line 111
    .line 112
    :cond_7
    if-nez p2, :cond_8

    .line 113
    .line 114
    goto/16 :goto_3

    .line 115
    .line 116
    :cond_8
    iget-object p1, v0, Lz5;->a:Lw3;

    .line 117
    .line 118
    iget-object p1, p1, Lw3;->o:Lp4;

    .line 119
    .line 120
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 121
    .line 122
    .line 123
    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result p1

    .line 127
    if-eqz p1, :cond_9

    .line 128
    .line 129
    goto :goto_2

    .line 130
    :cond_9
    iget-object p1, v0, Lz5;->a:Lw3;

    .line 131
    .line 132
    iget-object p1, p1, Lw3;->b:Lv3;

    .line 133
    .line 134
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 135
    .line 136
    .line 137
    move-result-object p1

    .line 138
    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    move-result p1

    .line 142
    if-eqz p1, :cond_a

    .line 143
    .line 144
    goto :goto_2

    .line 145
    :cond_a
    iget-object p1, v0, Lz5;->a:Lw3;

    .line 146
    .line 147
    iget-object p1, p1, Lw3;->c:Lv3;

    .line 148
    .line 149
    iget-object p1, p1, Lv3;->a:Ljava/util/LinkedHashMap;

    .line 150
    .line 151
    invoke-virtual {p1, p2}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    .line 152
    .line 153
    .line 154
    move-result p1

    .line 155
    if-eqz p1, :cond_b

    .line 156
    .line 157
    goto :goto_2

    .line 158
    :cond_b
    invoke-virtual {p0}, Ln3;->n()Lp4;

    .line 159
    .line 160
    .line 161
    move-result-object p0

    .line 162
    invoke-virtual {p0}, Lp4;->a()Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object p0

    .line 166
    invoke-virtual {p2, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 167
    .line 168
    .line 169
    move-result p0

    .line 170
    if-lez p0, :cond_c

    .line 171
    .line 172
    iget-object p1, v0, Lz5;->a:Lw3;

    .line 173
    .line 174
    iget-object p1, p1, Lw3;->b:Lv3;

    .line 175
    .line 176
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 177
    .line 178
    .line 179
    move-result-object p1

    .line 180
    invoke-virtual {p2, v4, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object p0

    .line 184
    invoke-interface {p1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 185
    .line 186
    .line 187
    move-result p0

    .line 188
    if-eqz p0, :cond_c

    .line 189
    .line 190
    goto :goto_2

    .line 191
    :cond_c
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 192
    .line 193
    .line 194
    move-result p0

    .line 195
    const/4 p1, 0x2

    .line 196
    if-le p0, p1, :cond_d

    .line 197
    .line 198
    const-string p0, "-"

    .line 199
    .line 200
    invoke-virtual {p2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 201
    .line 202
    .line 203
    move-result p0

    .line 204
    if-eqz p0, :cond_d

    .line 205
    .line 206
    iget-object p0, v0, Lz5;->a:Lw3;

    .line 207
    .line 208
    iget-object p0, p0, Lw3;->d:Lv3;

    .line 209
    .line 210
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 211
    .line 212
    .line 213
    move-result-object p0

    .line 214
    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    .line 215
    .line 216
    .line 217
    move-result p1

    .line 218
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 219
    .line 220
    .line 221
    move-result-object p1

    .line 222
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 223
    .line 224
    .line 225
    move-result p0

    .line 226
    if-eqz p0, :cond_d

    .line 227
    .line 228
    :goto_2
    return v4

    .line 229
    :cond_d
    :goto_3
    return v1
.end method

.method public final a(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;)V
    .locals 8

    .line 1
    invoke-virtual {p0}, Ln3;->n()Lp4;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-boolean v0, v0, Lp4;->a:Z

    .line 6
    .line 7
    if-eqz v0, :cond_a

    .line 8
    .line 9
    const-string v0, "@"

    .line 10
    .line 11
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-nez v1, :cond_a

    .line 16
    .line 17
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    if-eqz v1, :cond_a

    .line 22
    .line 23
    const/4 v1, 0x1

    .line 24
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    invoke-static {}, Lz5;->s()Ln5;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    const/4 v3, 0x3

    .line 37
    if-eqz v2, :cond_0

    .line 38
    .line 39
    invoke-virtual {v1}, Ln5;->c()Z

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    if-eqz p0, :cond_a

    .line 44
    .line 45
    const-string p0, "Not expanding @-escaped argument %s (trimmed leading \'@\' char)"

    .line 46
    .line 47
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object p3

    .line 51
    invoke-static {v3, v1, p0, p3}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    goto/16 :goto_4

    .line 55
    .line 56
    :cond_0
    invoke-virtual {v1}, Ln5;->c()Z

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    if-eqz v2, :cond_1

    .line 61
    .line 62
    const-string v2, "Expanding argument file @%s"

    .line 63
    .line 64
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v4

    .line 68
    invoke-static {v3, v1, v2, v4}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    :cond_1
    invoke-static {}, Lz5;->s()Ln5;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    new-instance v2, Ljava/io/File;

    .line 76
    .line 77
    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    .line 81
    .line 82
    .line 83
    move-result v4

    .line 84
    if-nez v4, :cond_3

    .line 85
    .line 86
    invoke-virtual {v1}, Ln5;->c()Z

    .line 87
    .line 88
    .line 89
    move-result p0

    .line 90
    if-eqz p0, :cond_2

    .line 91
    .line 92
    const-string p0, "File %s does not exist or cannot be read; treating argument literally"

    .line 93
    .line 94
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object p3

    .line 98
    invoke-static {v3, v1, p0, p3}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 99
    .line 100
    .line 101
    :cond_2
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    .line 107
    .line 108
    return-void

    .line 109
    :cond_3
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    invoke-interface {p3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    move-result v0

    .line 117
    if-eqz v0, :cond_5

    .line 118
    .line 119
    invoke-virtual {v1}, Ln5;->c()Z

    .line 120
    .line 121
    .line 122
    move-result p0

    .line 123
    if-eqz p0, :cond_4

    .line 124
    .line 125
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object p0

    .line 129
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object p0

    .line 133
    const-string p1, "Already visited file %s; ignoring..."

    .line 134
    .line 135
    invoke-static {v3, v1, p1, p0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 136
    .line 137
    .line 138
    :cond_4
    return-void

    .line 139
    :cond_5
    iget-object v0, p0, Ln3;->g:Lz5;

    .line 140
    .line 141
    new-instance v1, Ljava/util/ArrayList;

    .line 142
    .line 143
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 144
    .line 145
    .line 146
    const/4 v4, 0x0

    .line 147
    :try_start_0
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v5

    .line 151
    invoke-interface {p3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 152
    .line 153
    .line 154
    new-instance v5, Ljava/io/LineNumberReader;

    .line 155
    .line 156
    new-instance v6, Ljava/io/FileReader;

    .line 157
    .line 158
    invoke-direct {v6, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 159
    .line 160
    .line 161
    invoke-direct {v5, v6}, Ljava/io/LineNumberReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 162
    .line 163
    .line 164
    :try_start_1
    iget-object v2, v0, Lz5;->a:Lw3;

    .line 165
    .line 166
    iget-object v2, v2, Lw3;->o:Lp4;

    .line 167
    .line 168
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 169
    .line 170
    .line 171
    const-string v2, "picocli.useSimplifiedAtFiles"

    .line 172
    .line 173
    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v2

    .line 177
    const/16 v4, 0x23

    .line 178
    .line 179
    if-eqz v2, :cond_7

    .line 180
    .line 181
    const-string v6, ""

    .line 182
    .line 183
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 184
    .line 185
    .line 186
    move-result v6

    .line 187
    if-nez v6, :cond_6

    .line 188
    .line 189
    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 190
    .line 191
    .line 192
    move-result v2

    .line 193
    if-eqz v2, :cond_7

    .line 194
    .line 195
    :cond_6
    :goto_0
    invoke-virtual {v5}, Ljava/io/LineNumberReader;->readLine()Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v2

    .line 199
    if-eqz v2, :cond_8

    .line 200
    .line 201
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 202
    .line 203
    .line 204
    move-result v6

    .line 205
    if-lez v6, :cond_6

    .line 206
    .line 207
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v6

    .line 211
    iget-object v7, v0, Lz5;->a:Lw3;

    .line 212
    .line 213
    iget-object v7, v7, Lw3;->o:Lp4;

    .line 214
    .line 215
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 216
    .line 217
    .line 218
    invoke-static {v4}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 219
    .line 220
    .line 221
    move-result-object v7

    .line 222
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v7

    .line 226
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 227
    .line 228
    .line 229
    move-result v6

    .line 230
    if-nez v6, :cond_6

    .line 231
    .line 232
    invoke-virtual {p0, v2, v1, p3}, Ln3;->a(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;)V

    .line 233
    .line 234
    .line 235
    goto :goto_0

    .line 236
    :catchall_0
    move-exception p0

    .line 237
    move-object v4, v5

    .line 238
    goto :goto_3

    .line 239
    :catch_0
    move-exception p0

    .line 240
    move-object v4, v5

    .line 241
    goto :goto_2

    .line 242
    :cond_7
    new-instance v2, Ljava/io/StreamTokenizer;

    .line 243
    .line 244
    invoke-direct {v2, v5}, Ljava/io/StreamTokenizer;-><init>(Ljava/io/Reader;)V

    .line 245
    .line 246
    .line 247
    invoke-virtual {v2}, Ljava/io/StreamTokenizer;->resetSyntax()V

    .line 248
    .line 249
    .line 250
    const/16 v6, 0xff

    .line 251
    .line 252
    const/16 v7, 0x20

    .line 253
    .line 254
    invoke-virtual {v2, v7, v6}, Ljava/io/StreamTokenizer;->wordChars(II)V

    .line 255
    .line 256
    .line 257
    const/4 v6, 0x0

    .line 258
    invoke-virtual {v2, v6, v7}, Ljava/io/StreamTokenizer;->whitespaceChars(II)V

    .line 259
    .line 260
    .line 261
    const/16 v6, 0x22

    .line 262
    .line 263
    invoke-virtual {v2, v6}, Ljava/io/StreamTokenizer;->quoteChar(I)V

    .line 264
    .line 265
    .line 266
    const/16 v6, 0x27

    .line 267
    .line 268
    invoke-virtual {v2, v6}, Ljava/io/StreamTokenizer;->quoteChar(I)V

    .line 269
    .line 270
    .line 271
    iget-object v0, v0, Lz5;->a:Lw3;

    .line 272
    .line 273
    iget-object v0, v0, Lw3;->o:Lp4;

    .line 274
    .line 275
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 276
    .line 277
    .line 278
    invoke-virtual {v2, v4}, Ljava/io/StreamTokenizer;->commentChar(I)V

    .line 279
    .line 280
    .line 281
    :goto_1
    invoke-virtual {v2}, Ljava/io/StreamTokenizer;->nextToken()I

    .line 282
    .line 283
    .line 284
    move-result v0

    .line 285
    const/4 v4, -0x1

    .line 286
    if-eq v0, v4, :cond_8

    .line 287
    .line 288
    iget-object v0, v2, Ljava/io/StreamTokenizer;->sval:Ljava/lang/String;

    .line 289
    .line 290
    invoke-virtual {p0, v0, v1, p3}, Ln3;->a(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 291
    .line 292
    .line 293
    goto :goto_1

    .line 294
    :cond_8
    invoke-static {v5}, Lz5;->d(Ljava/io/BufferedReader;)V

    .line 295
    .line 296
    .line 297
    invoke-static {}, Lz5;->s()Ln5;

    .line 298
    .line 299
    .line 300
    move-result-object p0

    .line 301
    invoke-virtual {p0}, Ln5;->c()Z

    .line 302
    .line 303
    .line 304
    move-result p3

    .line 305
    if-eqz p3, :cond_9

    .line 306
    .line 307
    const-string p3, "Expanded file @%s to arguments %s"

    .line 308
    .line 309
    filled-new-array {p1, v1}, [Ljava/lang/Object;

    .line 310
    .line 311
    .line 312
    move-result-object p1

    .line 313
    invoke-static {v3, p0, p3, p1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 314
    .line 315
    .line 316
    :cond_9
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 317
    .line 318
    .line 319
    return-void

    .line 320
    :catchall_1
    move-exception p0

    .line 321
    goto :goto_3

    .line 322
    :catch_1
    move-exception p0

    .line 323
    :goto_2
    :try_start_2
    new-instance p2, Ll3;

    .line 324
    .line 325
    new-instance p3, Ljava/lang/StringBuilder;

    .line 326
    .line 327
    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    .line 328
    .line 329
    .line 330
    const-string v0, "Could not read argument file @"

    .line 331
    .line 332
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 333
    .line 334
    .line 335
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 336
    .line 337
    .line 338
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 339
    .line 340
    .line 341
    move-result-object p1

    .line 342
    invoke-direct {p2, p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 343
    .line 344
    .line 345
    throw p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 346
    :goto_3
    invoke-static {v4}, Lz5;->d(Ljava/io/BufferedReader;)V

    .line 347
    .line 348
    .line 349
    throw p0

    .line 350
    :cond_a
    :goto_4
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 351
    .line 352
    .line 353
    return-void
.end method

.method public final b(Lt3;Ljava/util/ArrayList;ILjava/lang/String;)I
    .locals 8

    .line 1
    invoke-virtual {p0, p1}, Ln3;->I(Lt3;)[C

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-boolean v1, p1, Lt3;->p:Z

    .line 6
    .line 7
    iget-object v2, p1, Lt3;->t:Lu4;

    .line 8
    .line 9
    new-instance v3, Ljava/lang/String;

    .line 10
    .line 11
    invoke-direct {v3, v0}, Ljava/lang/String;-><init>([C)V

    .line 12
    .line 13
    .line 14
    invoke-static {}, Lz5;->s()Ln5;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    invoke-virtual {v4}, Ln5;->c()Z

    .line 19
    .line 20
    .line 21
    move-result v4

    .line 22
    if-eqz v4, :cond_1

    .line 23
    .line 24
    if-eqz v1, :cond_0

    .line 25
    .line 26
    const-string v4, " (interactive value)"

    .line 27
    .line 28
    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v4

    .line 32
    goto :goto_0

    .line 33
    :cond_0
    const-string v4, "*** (masked interactive value)"

    .line 34
    .line 35
    :goto_0
    invoke-static {}, Lz5;->s()Ln5;

    .line 36
    .line 37
    .line 38
    move-result-object v5

    .line 39
    iget-object v6, p1, Lt3;->N:Ljava/lang/String;

    .line 40
    .line 41
    invoke-virtual {p1}, Lt3;->s()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v7

    .line 45
    filled-new-array {v4, v6, p4, v7}, [Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object p4

    .line 49
    const/4 v4, 0x3

    .line 50
    const-string v6, "Adding %s to %s for %s on %s"

    .line 51
    .line 52
    invoke-static {v4, v5, v6, p4}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    :cond_1
    if-eqz v1, :cond_2

    .line 56
    .line 57
    goto :goto_1

    .line 58
    :cond_2
    const-string v3, "***"

    .line 59
    .line 60
    :goto_1
    iget-object p4, p0, Ln3;->f:Lk5;

    .line 61
    .line 62
    invoke-virtual {p4, p1, v3}, Lk5;->c(Lt3;Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    iget-object p4, p0, Ln3;->f:Lk5;

    .line 66
    .line 67
    invoke-virtual {p4, p1, v3}, Lk5;->b(Lt3;Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    iget-object p4, v2, Lu4;->b:[Ljava/lang/Class;

    .line 71
    .line 72
    const/4 v1, 0x0

    .line 73
    aget-object p4, p4, v1

    .line 74
    .line 75
    const-class v3, [C

    .line 76
    .line 77
    invoke-virtual {v3, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result p4

    .line 81
    if-nez p4, :cond_3

    .line 82
    .line 83
    iget-object p4, v2, Lu4;->a:Ljava/lang/Class;

    .line 84
    .line 85
    invoke-virtual {v3, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    move-result p4

    .line 89
    if-nez p4, :cond_3

    .line 90
    .line 91
    iget-object p4, v2, Lu4;->b:[Ljava/lang/Class;

    .line 92
    .line 93
    invoke-virtual {p0, p4, p1, v1}, Ln3;->w([Ljava/lang/Class;Lt3;I)Lj3;

    .line 94
    .line 95
    .line 96
    move-result-object v5

    .line 97
    new-instance v6, Ljava/lang/String;

    .line 98
    .line 99
    invoke-direct {v6, v0}, Ljava/lang/String;-><init>([C)V

    .line 100
    .line 101
    .line 102
    const/4 v7, 0x0

    .line 103
    move-object v2, p0

    .line 104
    move-object v3, p1

    .line 105
    move v4, p3

    .line 106
    invoke-virtual/range {v2 .. v7}, Ln3;->M(Lt3;ILj3;Ljava/lang/String;I)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    goto :goto_2

    .line 114
    :cond_3
    move v4, p3

    .line 115
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    :goto_2
    add-int/lit8 p3, v4, 0x1

    .line 119
    .line 120
    return p3
.end method

.method public final c(Lt3;)Z
    .locals 14

    .line 1
    iget-object v0, p1, Lt3;->y:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v9

    .line 7
    iget-boolean v0, p1, Lt3;->p:Z

    .line 8
    .line 9
    iget-object v2, p1, Lt3;->z:Ljava/lang/String;

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    move-object v0, v9

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const-string v0, "*****(masked)"

    .line 16
    .line 17
    :goto_0
    invoke-static {}, Lz5;->s()Ln5;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    const/4 v4, 0x4

    .line 22
    const/4 v10, 0x0

    .line 23
    const-string v5, "Applying defaultValue (%s)%s to %s on %s"

    .line 24
    .line 25
    const-string v6, "_NULL_"

    .line 26
    .line 27
    const/4 v11, 0x1

    .line 28
    const-string v7, ""

    .line 29
    .line 30
    if-eqz v9, :cond_2

    .line 31
    .line 32
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v8

    .line 36
    if-nez v8, :cond_2

    .line 37
    .line 38
    invoke-virtual {v3}, Ln5;->b()Z

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    if-eqz v2, :cond_1

    .line 43
    .line 44
    invoke-virtual {p1}, Lt3;->s()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    filled-new-array {v0, v7, p1, v2}, [Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    invoke-static {v4, v3, v5, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    :cond_1
    iget-object v0, p1, Lt3;->K:Lr5;

    .line 56
    .line 57
    iget v2, v0, Lr5;->a:I

    .line 58
    .line 59
    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    .line 60
    .line 61
    .line 62
    move-result v2

    .line 63
    invoke-virtual {v0, v2}, Lr5;->e(I)Lr5;

    .line 64
    .line 65
    .line 66
    move-result-object v5

    .line 67
    new-instance v6, Ljava/util/Stack;

    .line 68
    .line 69
    invoke-direct {v6}, Ljava/util/Stack;-><init>()V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v6, v9}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    new-instance v7, Ljava/util/HashSet;

    .line 76
    .line 77
    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 78
    .line 79
    .line 80
    iget-object v8, p1, Lt3;->N:Ljava/lang/String;

    .line 81
    .line 82
    const/4 v2, 0x0

    .line 83
    const/4 v3, 0x1

    .line 84
    const/4 v4, 0x0

    .line 85
    move-object v0, p0

    .line 86
    move-object v1, p1

    .line 87
    invoke-virtual/range {v0 .. v8}, Ln3;->f(Lt3;ZIZLr5;Ljava/util/Stack;Ljava/util/HashSet;Ljava/lang/String;)I

    .line 88
    .line 89
    .line 90
    iput-boolean v11, p1, Lt3;->E:Z

    .line 91
    .line 92
    goto/16 :goto_2

    .line 93
    .line 94
    :cond_2
    iget-object v8, p1, Lt3;->t:Lu4;

    .line 95
    .line 96
    iget-object v8, v8, Lu4;->a:Ljava/lang/Class;

    .line 97
    .line 98
    invoke-static {v8}, Lz5;->j(Ljava/lang/Class;)Z

    .line 99
    .line 100
    .line 101
    move-result v8

    .line 102
    const/4 v12, 0x0

    .line 103
    if-eqz v8, :cond_6

    .line 104
    .line 105
    invoke-virtual {p1}, Lt3;->j()Z

    .line 106
    .line 107
    .line 108
    move-result v0

    .line 109
    if-eqz v0, :cond_3

    .line 110
    .line 111
    invoke-virtual {p1}, Lt3;->l()Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    if-eqz v0, :cond_3

    .line 116
    .line 117
    invoke-virtual {v3}, Ln5;->b()Z

    .line 118
    .line 119
    .line 120
    move-result v0

    .line 121
    if-eqz v0, :cond_5

    .line 122
    .line 123
    invoke-virtual {p1}, Lt3;->l()Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    invoke-virtual {p1}, Lt3;->s()Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object v2

    .line 131
    filled-new-array {v0, p1, v2}, [Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    const-string v2, "Leaving initial value %s for %s on %s"

    .line 136
    .line 137
    invoke-static {v4, v3, v2, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 138
    .line 139
    .line 140
    goto :goto_1

    .line 141
    :cond_3
    invoke-virtual {v3}, Ln5;->b()Z

    .line 142
    .line 143
    .line 144
    move-result v0

    .line 145
    if-eqz v0, :cond_4

    .line 146
    .line 147
    invoke-virtual {p1}, Lt3;->s()Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    filled-new-array {p1, v0}, [Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    const-string v2, "Applying Optional.empty() to %s on %s"

    .line 156
    .line 157
    invoke-static {v4, v3, v2, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 158
    .line 159
    .line 160
    :cond_4
    const-string v0, "java.util.Optional"

    .line 161
    .line 162
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    const-string v2, "empty"

    .line 167
    .line 168
    invoke-virtual {v0, v2, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    invoke-virtual {v0, v12, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    invoke-virtual {p1, v0}, Lt3;->t(Ljava/lang/Object;)V

    .line 177
    .line 178
    .line 179
    :cond_5
    :goto_1
    iput-boolean v11, p1, Lt3;->E:Z

    .line 180
    .line 181
    goto :goto_2

    .line 182
    :cond_6
    const-string v8, "__unspecified__"

    .line 183
    .line 184
    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 185
    .line 186
    .line 187
    move-result v8

    .line 188
    const-string v13, "defaultValue not defined for %s"

    .line 189
    .line 190
    if-eqz v8, :cond_7

    .line 191
    .line 192
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 193
    .line 194
    .line 195
    move-result-object v0

    .line 196
    invoke-static {v4, v3, v13, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 197
    .line 198
    .line 199
    return v10

    .line 200
    :cond_7
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    move-result v2

    .line 204
    if-eqz v2, :cond_9

    .line 205
    .line 206
    invoke-virtual {v3}, Ln5;->b()Z

    .line 207
    .line 208
    .line 209
    move-result v2

    .line 210
    if-eqz v2, :cond_8

    .line 211
    .line 212
    invoke-virtual {p1}, Lt3;->s()Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object v2

    .line 216
    filled-new-array {v0, v7, p1, v2}, [Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    invoke-static {v4, v3, v5, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 221
    .line 222
    .line 223
    :cond_8
    invoke-virtual {p1, v12}, Lt3;->t(Ljava/lang/Object;)V

    .line 224
    .line 225
    .line 226
    iput-boolean v11, p1, Lt3;->E:Z

    .line 227
    .line 228
    return v11

    .line 229
    :cond_9
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 230
    .line 231
    .line 232
    move-result-object v0

    .line 233
    invoke-static {v4, v3, v13, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 234
    .line 235
    .line 236
    :goto_2
    if-eqz v9, :cond_a

    .line 237
    .line 238
    return v11

    .line 239
    :cond_a
    return v10
.end method

.method public final d(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;)V
    .locals 6

    .line 1
    iget-object v0, p0, Ln3;->f:Lk5;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    iput-boolean v1, v0, Lk5;->o:Z

    .line 5
    .line 6
    invoke-static {}, Lz5;->s()Ln5;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    iget-object v1, p0, Ln3;->g:Lz5;

    .line 11
    .line 12
    iget-object v2, v1, Lz5;->a:Lw3;

    .line 13
    .line 14
    const-string v3, " "

    .line 15
    .line 16
    invoke-virtual {v2, v3}, Lw3;->v(Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    const/4 v3, 0x4

    .line 25
    const-string v4, "Applying default values for command \'%s\'"

    .line 26
    .line 27
    invoke-static {v3, v0, v4, v2}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    iget-object v2, v1, Lz5;->a:Lw3;

    .line 31
    .line 32
    iget-object v2, v2, Lw3;->h:Ljava/util/ArrayList;

    .line 33
    .line 34
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 43
    .line 44
    .line 45
    move-result v4

    .line 46
    if-eqz v4, :cond_2

    .line 47
    .line 48
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    check-cast v4, Lt3;

    .line 53
    .line 54
    iget-object v5, v4, Lt3;->k:Lr3;

    .line 55
    .line 56
    if-nez v5, :cond_0

    .line 57
    .line 58
    invoke-interface {p2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result v5

    .line 62
    if-nez v5, :cond_0

    .line 63
    .line 64
    iget-boolean v5, v4, Lt3;->a:Z

    .line 65
    .line 66
    if-eqz v5, :cond_1

    .line 67
    .line 68
    const/4 v5, -0x1

    .line 69
    invoke-static {v4, v5}, Lz5;->l(Lt3;I)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v4

    .line 73
    filled-new-array {v4}, [Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v4

    .line 77
    const-string v5, "Not applying default value for inherited %s"

    .line 78
    .line 79
    invoke-static {v3, v0, v5, v4}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 80
    .line 81
    .line 82
    goto :goto_0

    .line 83
    :cond_1
    iget-object v5, v1, Lz5;->a:Lw3;

    .line 84
    .line 85
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 86
    .line 87
    .line 88
    invoke-virtual {p0, v4}, Ln3;->c(Lt3;)Z

    .line 89
    .line 90
    .line 91
    move-result v5

    .line 92
    if-eqz v5, :cond_0

    .line 93
    .line 94
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    goto :goto_0

    .line 98
    :cond_2
    iget-object v0, v1, Lz5;->a:Lw3;

    .line 99
    .line 100
    iget-object v0, v0, Lw3;->n:Ljava/util/ArrayList;

    .line 101
    .line 102
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 111
    .line 112
    .line 113
    move-result v2

    .line 114
    if-eqz v2, :cond_3

    .line 115
    .line 116
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    move-result-object v2

    .line 120
    check-cast v2, Lr3;

    .line 121
    .line 122
    iget-object v3, v1, Lz5;->a:Lw3;

    .line 123
    .line 124
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 125
    .line 126
    .line 127
    invoke-virtual {p0, v2, p1, p2}, Ln3;->e(Lr3;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;)V

    .line 128
    .line 129
    .line 130
    goto :goto_1

    .line 131
    :cond_3
    iget-object p0, p0, Ln3;->f:Lk5;

    .line 132
    .line 133
    const/4 p1, 0x0

    .line 134
    iput-boolean p1, p0, Lk5;->o:Z

    .line 135
    .line 136
    return-void
.end method

.method public final e(Lr3;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;)V
    .locals 5

    .line 1
    invoke-static {}, Lz5;->s()Ln5;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p1}, Lr3;->j()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    const/4 v2, 0x4

    .line 14
    const-string v3, "Applying default values for group \'%s\'"

    .line 15
    .line 16
    invoke-static {v2, v0, v3, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    iget-object v1, p1, Lr3;->l:Ljava/util/Set;

    .line 20
    .line 21
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    if-eqz v3, :cond_2

    .line 30
    .line 31
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    check-cast v3, Lt3;

    .line 36
    .line 37
    iget-object v4, v3, Lt3;->I:Lb4;

    .line 38
    .line 39
    invoke-interface {v4}, Lz3;->get()Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    if-eqz v4, :cond_0

    .line 44
    .line 45
    invoke-interface {p3, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result v4

    .line 49
    if-nez v4, :cond_0

    .line 50
    .line 51
    iget-boolean v4, v3, Lt3;->a:Z

    .line 52
    .line 53
    if-eqz v4, :cond_1

    .line 54
    .line 55
    const/4 v4, -0x1

    .line 56
    invoke-static {v3, v4}, Lz5;->l(Lt3;I)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    filled-new-array {v3}, [Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object v3

    .line 64
    const-string v4, "Not applying default value for inherited %s"

    .line 65
    .line 66
    invoke-static {v2, v0, v4, v3}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_1
    invoke-virtual {p0, v3}, Ln3;->c(Lt3;)Z

    .line 71
    .line 72
    .line 73
    move-result v4

    .line 74
    if-eqz v4, :cond_0

    .line 75
    .line 76
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_2
    iget-object p1, p1, Lr3;->k:Ljava/util/List;

    .line 81
    .line 82
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 83
    .line 84
    .line 85
    move-result-object p1

    .line 86
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 87
    .line 88
    .line 89
    move-result v0

    .line 90
    if-eqz v0, :cond_3

    .line 91
    .line 92
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    check-cast v0, Lr3;

    .line 97
    .line 98
    invoke-virtual {p0, v0, p2, p3}, Ln3;->e(Lr3;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;)V

    .line 99
    .line 100
    .line 101
    goto :goto_1

    .line 102
    :cond_3
    return-void
.end method

.method public final f(Lt3;ZIZLr5;Ljava/util/Stack;Ljava/util/HashSet;Ljava/lang/String;)I
    .locals 29

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p3

    move-object/from16 v5, p5

    move-object/from16 v7, p6

    move-object/from16 v9, p7

    .line 1
    iget-object v10, v2, Lt3;->b:Lt3;

    iget-object v8, v1, Ln3;->g:Lz5;

    iget-object v11, v8, Lz5;->c:Lk2;

    .line 2
    iget-object v0, v1, Ln3;->f:Lk5;

    iget-boolean v0, v0, Lk5;->o:Z

    if-nez v0, :cond_0

    invoke-virtual {v2}, Lt3;->p()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    move-object v0, v2

    check-cast v0, Lo4;

    .line 4
    iget-boolean v4, v1, Ln3;->b:Z

    .line 5
    iget-boolean v6, v0, Lo4;->R:Z

    .line 6
    const-string v12, "help"

    invoke-static {v2, v12, v6}, Ln3;->y(Lt3;Ljava/lang/String;Z)V

    or-int/2addr v4, v6

    iput-boolean v4, v1, Ln3;->b:Z

    .line 7
    iget-object v4, v1, Ln3;->f:Lk5;

    .line 8
    iget-boolean v6, v4, Lk5;->n:Z

    .line 9
    iget-boolean v12, v0, Lo4;->T:Z

    .line 10
    const-string v13, "versionHelp"

    invoke-static {v2, v13, v12}, Ln3;->y(Lt3;Ljava/lang/String;Z)V

    or-int/2addr v6, v12

    .line 11
    iput-boolean v6, v4, Lk5;->n:Z

    .line 12
    iget-object v4, v1, Ln3;->f:Lk5;

    .line 13
    iget-boolean v6, v4, Lk5;->m:Z

    .line 14
    iget-boolean v0, v0, Lo4;->S:Z

    .line 15
    const-string v12, "usageHelp"

    invoke-static {v2, v12, v0}, Ln3;->y(Lt3;Ljava/lang/String;Z)V

    or-int/2addr v0, v6

    .line 16
    iput-boolean v0, v4, Lk5;->m:Z

    .line 17
    :cond_0
    iget-object v0, v1, Ln3;->f:Lk5;

    .line 18
    iget-object v4, v0, Lk5;->r:Lm5;

    .line 19
    iget-object v6, v0, Lk5;->a:Lw3;

    iget-object v12, v2, Lt3;->k:Lr3;

    iget-object v13, v2, Lt3;->t:Lu4;

    if-eqz v12, :cond_1

    .line 20
    iget-boolean v0, v0, Lk5;->o:Z

    if-eqz v0, :cond_2

    :cond_1
    move-object/from16 v20, v10

    move-object/from16 v19, v11

    goto/16 :goto_5

    .line 21
    :cond_2
    invoke-static {}, Lz5;->s()Ln5;

    move-result-object v12

    .line 22
    iget-object v0, v6, Lw3;->t:Lz5;

    .line 23
    invoke-virtual {v4, v2, v0}, Lm5;->d(Lt3;Lz5;)Lm5;

    move-result-object v14

    iget-object v0, v14, Lm5;->a:Lr3;

    .line 24
    invoke-virtual {v14}, Lm5;->g()Ll5;

    move-result-object v15

    .line 25
    invoke-virtual {v2}, Lt3;->o()Z

    move-result v18

    move-object/from16 v19, v11

    .line 26
    iget-object v11, v2, Lt3;->d:Ljava/lang/String;

    .line 27
    invoke-virtual {v2, v11}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 28
    invoke-static {v2, v11}, Lt3;->d(Lt3;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v20, v10

    const/4 v10, 0x0

    .line 29
    invoke-virtual {v15, v10}, Ll5;->a(Z)Z

    move-result v21

    iget-object v10, v15, Ll5;->e:Ljava/util/IdentityHashMap;

    if-eqz v21, :cond_6

    .line 30
    invoke-virtual {v2}, Lt3;->r()Z

    move-result v15

    if-nez v15, :cond_4

    .line 31
    invoke-virtual {v10, v2}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    if-nez v15, :cond_3

    const/4 v15, 0x0

    goto :goto_0

    :cond_3
    invoke-virtual {v10, v2}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    :goto_0
    if-lez v15, :cond_6

    :cond_4
    if-nez v18, :cond_6

    .line 32
    invoke-virtual {v2}, Lt3;->r()Z

    move-result v10

    if-eqz v10, :cond_5

    const-string v10, "is required"

    goto :goto_1

    :cond_5
    const-string v10, "has already been matched"

    .line 33
    :goto_1
    invoke-virtual {v14}, Lm5;->g()Ll5;

    move-result-object v15

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    :try_start_0
    iget-object v0, v0, Lr3;->g:Lz3;

    invoke-interface {v0}, Lz3;->get()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 35
    :goto_2
    filled-new-array {v15, v0, v11, v10}, [Ljava/lang/Object;

    move-result-object v0

    .line 36
    const-string v10, "GroupMatch %s is complete: its mandatory elements are all matched. (User object: %s.) %s %s in the group, so it starts a new GroupMatch."

    const/4 v11, 0x3

    invoke-static {v11, v12, v10, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 37
    iget-object v0, v6, Lw3;->t:Lz5;

    .line 38
    invoke-virtual {v14, v0}, Lm5;->a(Lz5;)V

    .line 39
    iget-object v0, v6, Lw3;->t:Lz5;

    .line 40
    invoke-virtual {v4, v2, v0}, Lm5;->d(Lt3;Lz5;)Lm5;

    goto :goto_5

    .line 41
    :cond_6
    invoke-virtual {v10, v2}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    if-nez v15, :cond_7

    const/4 v10, 0x0

    goto :goto_3

    :cond_7
    invoke-virtual {v10, v2}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    :goto_3
    if-lez v10, :cond_8

    if-nez v18, :cond_8

    .line 42
    invoke-virtual {v14}, Lm5;->g()Ll5;

    move-result-object v10

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    :try_start_1
    iget-object v0, v0, Lr3;->g:Lz3;

    invoke-interface {v0}, Lz3;->get()Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 44
    :goto_4
    filled-new-array {v10, v0, v11}, [Ljava/lang/Object;

    move-result-object v0

    .line 45
    const-string v10, "GroupMatch %s is incomplete: its mandatory elements are not all matched. (User object: %s.) However, %s has already been matched in the group, so it starts a new GroupMatch."

    const/4 v11, 0x3

    invoke-static {v11, v12, v10, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 46
    iget-object v0, v6, Lw3;->t:Lz5;

    .line 47
    invoke-virtual {v14, v0}, Lm5;->a(Lz5;)V

    .line 48
    iget-object v0, v6, Lw3;->t:Lz5;

    .line 49
    invoke-virtual {v4, v2, v0}, Lm5;->d(Lt3;Lz5;)Lm5;

    .line 50
    :cond_8
    :goto_5
    invoke-virtual {v7}, Ljava/util/AbstractCollection;->size()I

    .line 51
    iget-object v0, v8, Lz5;->a:Lw3;

    .line 52
    iget-object v0, v0, Lw3;->o:Lp4;

    .line 53
    invoke-virtual {v0}, Lp4;->a()Ljava/lang/String;

    move-result-object v0

    if-eqz v3, :cond_59

    const/4 v4, 0x2

    .line 54
    const-string v6, " "

    const/4 v15, 0x1

    const-string v10, ""

    if-ne v3, v4, :cond_9

    move-object v0, v10

    goto :goto_6

    :cond_9
    if-ne v3, v15, :cond_a

    move-object v0, v6

    .line 55
    :cond_a
    :goto_6
    invoke-static/range {p2 .. p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v22

    .line 56
    invoke-static/range {p4 .. p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v24

    iget-object v3, v1, Ln3;->f:Lk5;

    .line 57
    iget-boolean v3, v3, Lk5;->n:Z

    .line 58
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v26

    iget-object v3, v1, Ln3;->f:Lk5;

    .line 59
    iget-boolean v3, v3, Lk5;->m:Z

    .line 60
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v28

    const-string v21, "negated"

    const-string v23, "unquoted"

    const-string v25, "versionHelpRequested"

    const-string v27, "usageHelpRequested"

    filled-new-array/range {v21 .. v28}, [Ljava/lang/Object;

    move-result-object v3

    .line 61
    const-string v11, "separator"

    invoke-static {v11, v0, v3}, Lz5;->k(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/util/LinkedHashMap;

    move-result-object v0

    .line 62
    iget-object v3, v2, Lt3;->w:Ld5;

    .line 63
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    iget-object v3, v1, Ln3;->f:Lk5;

    const-string v12, "versionHelpRequested"

    invoke-virtual {v0, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    .line 65
    iput-boolean v12, v3, Lk5;->n:Z

    .line 66
    iget-object v3, v1, Ln3;->f:Lk5;

    const-string v12, "usageHelpRequested"

    invoke-virtual {v0, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    .line 67
    iput-boolean v12, v3, Lk5;->m:Z

    .line 68
    const-string v3, "negated"

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    .line 69
    const-string v12, "unquoted"

    invoke-virtual {v0, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    .line 70
    invoke-virtual {v0, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 71
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_b

    move v0, v4

    goto :goto_7

    .line 72
    :cond_b
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    move v0, v4

    move v4, v15

    goto :goto_7

    :cond_c
    move v0, v4

    const/4 v4, 0x3

    .line 73
    :goto_7
    iget-object v6, v8, Lz5;->a:Lw3;

    .line 74
    iget-object v6, v6, Lw3;->o:Lp4;

    .line 75
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    invoke-virtual {v1, v2, v5, v7}, Ln3;->h(Lt3;Lr5;Ljava/util/Stack;)Z

    .line 77
    iget-object v6, v13, Lu4;->a:Ljava/lang/Class;

    iget-object v11, v13, Lu4;->b:[Ljava/lang/Class;

    iget-object v13, v13, Lu4;->a:Ljava/lang/Class;

    invoke-virtual {v6}, Ljava/lang/Class;->isArray()Z

    move-result v18

    const-class v14, [C

    if-eqz v18, :cond_16

    if-eq v6, v14, :cond_16

    .line 78
    invoke-virtual {v2}, Lt3;->i()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_d

    const/4 v10, 0x0

    goto :goto_8

    .line 79
    :cond_d
    invoke-static {v0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v6

    move v10, v6

    .line 80
    :goto_8
    invoke-virtual/range {p0 .. p1}, Ln3;->v(Lt3;)I

    move-result v13

    move-object/from16 v8, p8

    move-object v6, v5

    move v5, v12

    .line 81
    invoke-virtual/range {v1 .. v8}, Ln3;->o(Lt3;ZIZLr5;Ljava/util/Stack;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 82
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 83
    iget-object v5, v2, Lt3;->k:Lr3;

    if-eqz v5, :cond_e

    .line 84
    iget-object v5, v1, Ln3;->f:Lk5;

    iget-boolean v5, v5, Lk5;->o:Z

    if-nez v5, :cond_e

    iget-boolean v5, v2, Lt3;->E:Z

    if-eqz v5, :cond_e

    goto :goto_9

    :cond_e
    const/4 v15, 0x0

    .line 85
    :goto_9
    invoke-interface {v9, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    if-eqz v15, :cond_10

    :cond_f
    const/4 v5, 0x0

    :goto_a
    if-ge v5, v10, :cond_10

    .line 86
    invoke-static {v0, v5}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_a

    .line 87
    :cond_10
    invoke-interface {v9, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    if-eqz v20, :cond_11

    move-object/from16 v12, v20

    .line 88
    invoke-interface {v9, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 89
    :cond_11
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 90
    instance-of v6, v5, Ljava/util/Collection;

    if-eqz v6, :cond_12

    .line 91
    check-cast v5, Ljava/util/Collection;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_b

    .line 92
    :cond_12
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_13
    const/16 v17, 0x0

    .line 93
    aget-object v0, v11, v17

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v0

    const/4 v5, 0x0

    .line 94
    :goto_c
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_14

    .line 95
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v0, v5, v6}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_c

    .line 96
    :cond_14
    invoke-virtual {v2, v0}, Lt3;->t(Ljava/lang/Object;)V

    if-eqz v15, :cond_15

    const/4 v10, 0x0

    .line 97
    iput-boolean v10, v2, Lt3;->E:Z

    .line 98
    :cond_15
    iget-object v0, v1, Ln3;->f:Lk5;

    invoke-virtual {v0, v2, v13}, Lk5;->a(Lt3;I)V

    .line 99
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    goto/16 :goto_33

    :cond_16
    move v5, v12

    move-object/from16 v12, v20

    .line 100
    const-class v6, Ljava/util/Collection;

    invoke-virtual {v6, v13}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    const/4 v7, 0x4

    .line 101
    const-string v15, "Initializing binding for %s on %s with empty %s"

    if-eqz v6, :cond_1e

    .line 102
    invoke-virtual {v2}, Lt3;->i()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    .line 103
    invoke-virtual/range {p0 .. p1}, Ln3;->v(Lt3;)I

    move-result v10

    move-object/from16 v6, p5

    move-object/from16 v8, p8

    move v14, v7

    move-object/from16 v7, p6

    .line 104
    invoke-virtual/range {v1 .. v8}, Ln3;->o(Lt3;ZIZLr5;Ljava/util/Stack;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 105
    iget-object v4, v2, Lt3;->k:Lr3;

    if-eqz v4, :cond_17

    .line 106
    iget-object v4, v1, Ln3;->f:Lk5;

    iget-boolean v4, v4, Lk5;->o:Z

    if-nez v4, :cond_17

    iget-boolean v4, v2, Lt3;->E:Z

    if-eqz v4, :cond_17

    const/16 v18, 0x1

    goto :goto_d

    :cond_17
    const/16 v18, 0x0

    :goto_d
    if-eqz v0, :cond_18

    .line 107
    invoke-interface {v9, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    if-eqz v18, :cond_1a

    .line 108
    :cond_18
    invoke-static {}, Lz5;->s()Ln5;

    move-result-object v0

    const/4 v4, 0x0

    .line 109
    invoke-static {v2, v4}, Lz5;->l(Lt3;I)Ljava/lang/String;

    move-result-object v5

    .line 110
    invoke-virtual {v2}, Lt3;->s()Ljava/lang/String;

    move-result-object v6

    .line 111
    invoke-virtual {v13}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    .line 112
    invoke-static {v14, v0, v15, v5}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 113
    const-class v0, Ljava/util/EnumSet;

    invoke-virtual {v0, v13}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_19

    const-class v0, Ljava/lang/Enum;

    aget-object v5, v11, v4

    invoke-virtual {v0, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 114
    aget-object v0, v11, v4

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    goto :goto_e

    .line 115
    :cond_19
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v13}, Lk2;->b(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    .line 116
    :goto_e
    invoke-virtual {v2, v0}, Lt3;->t(Ljava/lang/Object;)V

    .line 117
    iput-boolean v4, v2, Lt3;->E:Z

    .line 118
    :cond_1a
    invoke-interface {v9, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    if-eqz v12, :cond_1b

    .line 119
    invoke-interface {v9, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 120
    :cond_1b
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 121
    instance-of v6, v5, Ljava/util/Collection;

    if-eqz v6, :cond_1c

    .line 122
    check-cast v5, Ljava/util/Collection;

    invoke-interface {v0, v5}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    goto :goto_f

    .line 123
    :cond_1c
    invoke-interface {v0, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 124
    :cond_1d
    iget-object v1, v1, Ln3;->f:Lk5;

    invoke-virtual {v1, v2, v10}, Lk5;->a(Lt3;I)V

    .line 125
    invoke-virtual {v2, v0}, Lt3;->t(Ljava/lang/Object;)V

    .line 126
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    goto/16 :goto_33

    :cond_1e
    move-object/from16 v6, p5

    move v7, v3

    move-object/from16 v3, p6

    .line 127
    const-class v0, Ljava/util/Map;

    invoke-virtual {v0, v13}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 128
    array-length v0, v11

    const/4 v7, 0x2

    if-lt v0, v7, :cond_2d

    .line 129
    invoke-virtual {v2}, Lt3;->i()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 130
    invoke-static {}, Lz5;->s()Ln5;

    move-result-object v7

    .line 131
    iget-object v8, v2, Lt3;->k:Lr3;

    if-eqz v8, :cond_1f

    .line 132
    iget-object v8, v1, Ln3;->f:Lk5;

    iget-boolean v8, v8, Lk5;->o:Z

    if-nez v8, :cond_1f

    iget-boolean v8, v2, Lt3;->E:Z

    if-eqz v8, :cond_1f

    const/4 v8, 0x1

    goto :goto_10

    :cond_1f
    const/4 v8, 0x0

    :goto_10
    if-eqz v0, :cond_20

    .line 133
    invoke-interface {v9, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_20

    if-eqz v8, :cond_21

    :cond_20
    const/4 v8, 0x0

    goto :goto_11

    :cond_21
    const/4 v8, 0x0

    goto :goto_12

    .line 134
    :goto_11
    invoke-static {v2, v8}, Lz5;->l(Lt3;I)Ljava/lang/String;

    move-result-object v0

    .line 135
    invoke-virtual {v2}, Lt3;->s()Ljava/lang/String;

    move-result-object v14

    .line 136
    invoke-virtual {v13}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v0, v14, v8}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v14, 0x4

    .line 137
    invoke-static {v14, v7, v15, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 138
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v13}, Lk2;->b(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 139
    invoke-virtual {v2, v0}, Lt3;->t(Ljava/lang/Object;)V

    const/4 v8, 0x0

    .line 140
    iput-boolean v8, v2, Lt3;->E:Z

    .line 141
    :goto_12
    invoke-interface {v9, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    if-eqz v12, :cond_22

    .line 142
    invoke-interface {v9, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 143
    :cond_22
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v14

    .line 144
    invoke-virtual/range {p0 .. p1}, Ln3;->v(Lt3;)I

    move-result v15

    .line 145
    invoke-virtual/range {p0 .. p1}, Ln3;->v(Lt3;)I

    move-result v7

    .line 146
    invoke-virtual {v1, v11, v2, v8}, Ln3;->w([Ljava/lang/Class;Lt3;I)Lj3;

    move-result-object v9

    move-object v13, v10

    const/4 v12, 0x1

    .line 147
    invoke-virtual {v1, v11, v2, v12}, Ln3;->w([Ljava/lang/Class;Lt3;I)Lj3;

    move-result-object v10

    .line 148
    iget-object v12, v2, Lt3;->L:Ljava/util/ArrayList;

    invoke-static {v12}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    .line 149
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    .line 150
    invoke-virtual {v1, v8, v12, v2}, Ln3;->s(IILt3;)I

    move/from16 p2, v4

    move v8, v5

    move/from16 v16, v12

    const/4 v5, 0x0

    const/4 v12, 0x0

    .line 151
    :goto_13
    iget v4, v6, Lr5;->a:I

    if-ge v5, v4, :cond_24

    invoke-virtual {v3}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_24

    move v4, v8

    move-object v8, v11

    .line 152
    new-instance v11, Ljava/util/LinkedHashMap;

    invoke-direct {v11}, Ljava/util/LinkedHashMap;-><init>()V

    move/from16 p3, v4

    .line 153
    iget-object v4, v1, Ln3;->f:Lk5;

    add-int/lit8 v19, v7, 0x1

    invoke-virtual {v4, v2, v7, v11}, Lk5;->d(Lt3;ILjava/lang/Object;)V

    .line 154
    invoke-virtual {v1, v2, v3, v12, v6}, Ln3;->g(Lt3;Ljava/util/Stack;ILr5;)Z

    invoke-virtual {v1, v2, v3, v12, v6}, Ln3;->A(Lt3;Ljava/util/Stack;ILr5;)Z

    move-result v4

    if-eqz v4, :cond_23

    move/from16 v3, p2

    move/from16 v4, p3

    move v6, v5

    move-object v11, v8

    move-object v8, v9

    move-object v9, v10

    move/from16 p4, v14

    move/from16 p2, v15

    move/from16 v15, v16

    move-object v14, v13

    goto :goto_14

    .line 155
    :cond_23
    invoke-virtual {v3}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Ljava/lang/String;

    move-object/from16 p4, v6

    move v6, v5

    move-object/from16 v5, p4

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 p4, v14

    move/from16 p2, v15

    move/from16 v15, v16

    move-object v14, v13

    move-object/from16 v13, p8

    invoke-virtual/range {v1 .. v13}, Ln3;->q(Lt3;IZLr5;ILjava/lang/String;[Ljava/lang/Class;Lj3;Lj3;Ljava/util/LinkedHashMap;ILjava/lang/String;)V

    move-object v3, v11

    move-object v11, v8

    move-object v8, v9

    move-object v9, v10

    .line 156
    invoke-interface {v0, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    add-int/lit8 v12, v12, 0x1

    .line 157
    invoke-virtual {v1, v12, v15, v2}, Ln3;->s(IILt3;)I

    move-object/from16 v6, p5

    move-object/from16 v3, p6

    move v5, v12

    move-object v13, v14

    move/from16 v7, v19

    move/from16 v15, p2

    move/from16 v14, p4

    move-object v9, v8

    const/16 p2, 0x1

    const/4 v8, 0x0

    goto :goto_13

    :cond_24
    move/from16 v3, p2

    move v6, v5

    move v4, v8

    move-object v8, v9

    move-object v9, v10

    move/from16 p4, v14

    move/from16 p2, v15

    move/from16 v15, v16

    move-object v14, v13

    move/from16 v19, v7

    .line 158
    :goto_14
    invoke-virtual {v2}, Lt3;->p()Z

    move-result v5

    if-eqz v5, :cond_25

    move-object v5, v2

    check-cast v5, Lo4;

    iget-object v7, v5, Lo4;->V:Ljava/lang/String;

    .line 159
    invoke-virtual {v5, v7}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 160
    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_25

    .line 161
    invoke-virtual {v5, v7}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    goto :goto_15

    :cond_25
    const/4 v14, 0x0

    :goto_15
    if-eqz v14, :cond_27

    if-nez v6, :cond_27

    .line 162
    invoke-virtual/range {p6 .. p6}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_26

    invoke-virtual/range {p6 .. p6}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v1, v2, v5}, Ln3;->O(Lt3;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_26

    .line 163
    invoke-virtual/range {p6 .. p6}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Ljava/lang/String;

    move-object/from16 v5, p5

    move-object/from16 v10, p8

    invoke-virtual/range {v1 .. v10}, Ln3;->k(Lt3;IZLr5;ILjava/lang/String;Lj3;Lj3;Ljava/lang/String;)Z

    move-result v7

    move-object/from16 v12, p6

    if-nez v7, :cond_28

    goto :goto_16

    :cond_26
    move-object/from16 v5, p5

    move-object/from16 v12, p6

    .line 164
    :goto_16
    invoke-virtual {v12, v14}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_17

    :cond_27
    move-object/from16 v5, p5

    move-object/from16 v12, p6

    :cond_28
    :goto_17
    move v13, v6

    :goto_18
    move/from16 v7, v19

    .line 165
    iget v10, v5, Lr5;->b:I

    if-ge v6, v10, :cond_2c

    invoke-virtual {v12}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_2c

    .line 166
    invoke-virtual {v12}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v1, v2, v10}, Ln3;->O(Lt3;Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_29

    goto :goto_19

    :cond_29
    move-object v14, v11

    .line 167
    new-instance v11, Ljava/util/LinkedHashMap;

    invoke-direct {v11}, Ljava/util/LinkedHashMap;-><init>()V

    .line 168
    iget-object v10, v1, Ln3;->f:Lk5;

    add-int/lit8 v19, v7, 0x1

    invoke-virtual {v10, v2, v7, v11}, Lk5;->d(Lt3;ILjava/lang/Object;)V

    .line 169
    invoke-virtual {v12}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    move-object/from16 v10, p8

    invoke-virtual/range {v1 .. v10}, Ln3;->k(Lt3;IZLr5;ILjava/lang/String;Lj3;Lj3;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2a

    goto :goto_19

    .line 170
    :cond_2a
    invoke-virtual {v1, v2, v12, v13, v5}, Ln3;->A(Lt3;Ljava/util/Stack;ILr5;)Z

    move-result v7

    if-eqz v7, :cond_2b

    goto :goto_19

    .line 171
    :cond_2b
    invoke-virtual {v12}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    move-object v10, v9

    move v12, v13

    move-object/from16 v13, p8

    move-object v9, v8

    move-object v8, v14

    invoke-virtual/range {v1 .. v13}, Ln3;->q(Lt3;IZLr5;ILjava/lang/String;[Ljava/lang/Class;Lj3;Lj3;Ljava/util/LinkedHashMap;ILjava/lang/String;)V

    move-object v3, v11

    move-object v11, v8

    move-object v8, v9

    move-object v9, v10

    .line 172
    invoke-interface {v0, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    add-int/lit8 v13, v12, 0x1

    .line 173
    invoke-virtual {v1, v13, v15, v2}, Ln3;->s(IILt3;)I

    move-object/from16 v5, p5

    move-object/from16 v12, p6

    move v6, v13

    const/4 v3, 0x1

    const/4 v4, 0x0

    goto :goto_18

    .line 174
    :cond_2c
    :goto_19
    iget-object v1, v1, Ln3;->f:Lk5;

    move/from16 v3, p2

    invoke-virtual {v1, v2, v3}, Lk5;->a(Lt3;I)V

    .line 175
    invoke-virtual {v2, v0}, Lt3;->t(Ljava/lang/Object;)V

    .line 176
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    sub-int v0, v0, p4

    goto/16 :goto_33

    .line 177
    :cond_2d
    new-instance v0, Lh5;

    .line 178
    iget-object v1, v2, Lt3;->N:Ljava/lang/String;

    .line 179
    array-length v2, v11

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " needs two types (one for the map key, one for the value) but only has "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " types configured."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 180
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 181
    throw v0

    :cond_2e
    move-object v0, v14

    move-object v14, v10

    .line 182
    invoke-static {}, Lz5;->s()Ln5;

    move-result-object v10

    .line 183
    invoke-virtual {v3}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2f

    const/4 v15, 0x0

    :goto_1a
    move/from16 p2, v5

    goto :goto_1b

    .line 184
    :cond_2f
    invoke-virtual {v3}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    goto :goto_1a

    .line 185
    :goto_1b
    iget-object v5, v8, Lz5;->a:Lw3;

    .line 186
    iget-object v5, v5, Lw3;->o:Lp4;

    .line 187
    iget-boolean v5, v5, Lp4;->c:Z

    if-eqz v5, :cond_30

    if-nez p2, :cond_30

    .line 188
    invoke-static {v15}, Lz5;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_1c
    move/from16 p2, v6

    goto :goto_1d

    :cond_30
    move-object v5, v15

    goto :goto_1c

    .line 189
    :goto_1d
    iget-object v6, v2, Lt3;->K:Lr5;

    move/from16 p3, v7

    iget-boolean v7, v2, Lt3;->p:Z

    move/from16 v19, v7

    iget-boolean v7, v2, Lt3;->o:Z

    move/from16 v20, v7

    .line 190
    iget-boolean v7, v6, Lr5;->d:Z

    if-eqz v7, :cond_31

    move-object/from16 v6, p5

    .line 191
    :cond_31
    iget v7, v6, Lr5;->b:I

    move/from16 v22, v7

    iget v7, v6, Lr5;->a:I

    move-object/from16 v23, v14

    if-nez v22, :cond_33

    .line 192
    iget-boolean v14, v6, Lr5;->d:Z

    if-nez v14, :cond_33

    const/4 v14, 0x3

    if-eq v4, v14, :cond_32

    goto :goto_1e

    .line 193
    :cond_32
    new-instance v0, Lo3;

    const/4 v10, 0x0

    .line 194
    invoke-static {v2, v10}, Lz5;->l(Lt3;I)Ljava/lang/String;

    move-result-object v1

    .line 195
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " should be specified without \'"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' parameter"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 196
    invoke-direct {v0, v8, v1}, Lh5;-><init>(Lz5;Ljava/lang/String;)V

    .line 197
    throw v0

    :cond_33
    :goto_1e
    if-lez v7, :cond_34

    .line 198
    invoke-virtual {v3, v15}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v14, 0x0

    .line 199
    invoke-virtual {v1, v2, v3, v14, v6}, Ln3;->g(Lt3;Ljava/util/Stack;ILr5;)Z

    .line 200
    invoke-virtual {v1, v2, v3, v14, v6}, Ln3;->A(Lt3;Ljava/util/Stack;ILr5;)Z

    move-result v6

    .line 201
    invoke-virtual {v3}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    if-eqz v6, :cond_35

    move v15, v14

    goto/16 :goto_32

    :cond_34
    const/4 v14, 0x0

    .line 202
    :cond_35
    aget-object v6, v11, v14

    .line 203
    sget-object v14, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v15, Ljava/lang/Boolean;

    if-gtz v7, :cond_42

    if-eq v6, v15, :cond_36

    if-ne v6, v14, :cond_37

    :cond_36
    move-object/from16 p4, v10

    move-object/from16 v24, v12

    goto :goto_22

    .line 204
    :cond_37
    invoke-virtual {v2}, Lt3;->p()Z

    move-result v24

    move-object/from16 p4, v10

    if-eqz v24, :cond_38

    move-object v10, v2

    check-cast v10, Lo4;

    move-object/from16 v24, v12

    .line 205
    iget-object v12, v10, Lo4;->V:Ljava/lang/String;

    invoke-virtual {v10, v12}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_1f

    :cond_38
    move-object/from16 v24, v12

    move-object/from16 v10, v23

    .line 206
    :goto_1f
    invoke-virtual {v1, v2, v5}, Ln3;->O(Lt3;Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_3a

    if-nez v5, :cond_39

    goto :goto_21

    :cond_39
    :goto_20
    move-object v10, v5

    const/4 v12, 0x1

    const/16 v23, 0x1

    goto/16 :goto_24

    :cond_3a
    :goto_21
    const/4 v12, 0x0

    const/16 v23, 0x0

    goto/16 :goto_24

    :goto_22
    if-lez v22, :cond_3b

    .line 207
    const-string v10, "true"

    invoke-virtual {v10, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_39

    const-string v10, "false"

    invoke-virtual {v10, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_3b

    goto :goto_20

    :cond_3b
    const/4 v10, 0x3

    if-eq v4, v10, :cond_39

    const/4 v12, 0x1

    .line 208
    invoke-virtual {v2, v12}, Lt3;->b(Z)Ljava/lang/Object;

    move-result-object v10

    .line 209
    invoke-virtual {v1, v2, v10}, Ln3;->i(Lt3;Ljava/lang/Object;)Z

    move-result v10

    .line 210
    invoke-virtual {v2}, Lt3;->p()Z

    move-result v18

    if-eqz v18, :cond_3c

    move/from16 v18, v12

    move-object v12, v2

    check-cast v12, Lo4;

    move/from16 p5, v10

    iget-object v10, v12, Lo4;->V:Ljava/lang/String;

    .line 211
    invoke-virtual {v12, v10}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    .line 212
    invoke-static/range {v23 .. v23}, Lz5;->f(Ljava/lang/String;)Z

    move-result v23

    if-nez v23, :cond_3d

    .line 213
    invoke-virtual {v12, v10}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 214
    invoke-virtual {v1, v2, v10}, Ln3;->i(Lt3;Ljava/lang/Object;)Z

    move-result v10

    xor-int/lit8 v10, v10, 0x1

    goto :goto_23

    :cond_3c
    move/from16 p5, v10

    :cond_3d
    move/from16 v10, p5

    .line 215
    :goto_23
    iget-object v12, v1, Ln3;->f:Lk5;

    iget-boolean v12, v12, Lk5;->o:Z

    if-nez v12, :cond_3f

    .line 216
    iget-object v12, v8, Lz5;->a:Lw3;

    .line 217
    iget-object v12, v12, Lw3;->o:Lp4;

    .line 218
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 219
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    const/16 v18, 0x1

    xor-int/lit8 v10, v10, 0x1

    .line 220
    invoke-static {v10}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v10

    .line 221
    invoke-virtual {v2}, Lt3;->p()Z

    move-result v23

    move-object/from16 p5, v10

    if-eqz v23, :cond_3e

    move-object v10, v2

    check-cast v10, Lo4;

    .line 222
    iget-boolean v10, v10, Lo4;->U:Z

    if-eqz v10, :cond_3e

    if-eqz p3, :cond_3e

    .line 223
    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    goto :goto_21

    :cond_3e
    move-object/from16 v10, p5

    goto :goto_21

    :cond_3f
    move-object v10, v5

    goto :goto_21

    :goto_24
    if-eqz v20, :cond_41

    if-eqz v22, :cond_40

    if-nez v12, :cond_41

    .line 224
    :cond_40
    invoke-virtual/range {p0 .. p1}, Ln3;->I(Lt3;)[C

    move-result-object v12

    const/16 v23, 0x0

    goto :goto_26

    :cond_41
    :goto_25
    const/4 v12, 0x0

    goto :goto_26

    :cond_42
    move-object/from16 p4, v10

    move-object/from16 v24, v12

    move-object v10, v5

    move/from16 v23, v7

    goto :goto_25

    :goto_26
    if-nez v23, :cond_43

    if-eqz v5, :cond_45

    .line 225
    invoke-virtual {v3, v5}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_27

    :cond_43
    const/4 v3, 0x1

    if-eq v4, v3, :cond_44

    goto :goto_27

    .line 226
    :cond_44
    iget-object v3, v1, Ln3;->f:Lk5;

    .line 227
    invoke-virtual {v3, v2, v5}, Lk5;->e(Lt3;Ljava/lang/String;)V

    :cond_45
    :goto_27
    if-eqz v12, :cond_46

    move-object v3, v12

    goto :goto_28

    :cond_46
    move-object v3, v10

    .line 228
    :goto_28
    const-string v4, "Setting %s to \'%3$s\' (was \'%2$s\') for %4$s on %5$s"

    if-eqz p2, :cond_47

    if-nez v10, :cond_47

    if-nez v12, :cond_47

    move-object v12, v3

    move-object v5, v10

    const/4 v10, 0x0

    goto/16 :goto_2e

    :cond_47
    if-eqz v12, :cond_48

    .line 229
    const-string v4, "Setting %s to %3$s (interactive value) for %4$s on %5$s"

    :cond_48
    move-object/from16 v22, v4

    if-eq v6, v15, :cond_49

    if-ne v6, v14, :cond_4a

    :cond_49
    const/4 v14, 0x1

    goto :goto_29

    :cond_4a
    const/4 v14, 0x1

    goto :goto_2a

    :goto_29
    if-lt v7, v14, :cond_4c

    .line 230
    invoke-virtual {v1, v2, v5}, Ln3;->i(Lt3;Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 231
    invoke-virtual {v2}, Lt3;->p()Z

    move-result v5

    if-eqz v5, :cond_4b

    move-object v5, v2

    check-cast v5, Lo4;

    .line 232
    iget-boolean v5, v5, Lo4;->U:Z

    if-eqz v5, :cond_4b

    if-eqz p3, :cond_4b

    xor-int/2addr v3, v14

    .line 233
    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v10

    goto :goto_2a

    .line 234
    :cond_4b
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 235
    :cond_4c
    :goto_2a
    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4e

    invoke-virtual {v0, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4e

    if-eqz v12, :cond_4d

    .line 236
    new-instance v10, Ljava/lang/String;

    invoke-direct {v10, v12}, Ljava/lang/String;-><init>([C)V

    :cond_4d
    move-object v5, v10

    const/4 v10, 0x0

    .line 237
    invoke-virtual {v1, v11, v2, v10}, Ln3;->w([Ljava/lang/Class;Lt3;I)Lj3;

    move-result-object v4

    const/4 v3, -0x1

    const/4 v6, 0x0

    .line 238
    invoke-virtual/range {v1 .. v6}, Ln3;->M(Lt3;ILj3;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v12

    :goto_2b
    move v10, v14

    move-object/from16 v4, v22

    goto :goto_2e

    :cond_4e
    if-nez v12, :cond_4f

    .line 239
    invoke-virtual {v10}, Ljava/lang/String;->toCharArray()[C

    move-result-object v12

    :goto_2c
    move-object v5, v10

    goto :goto_2b

    .line 240
    :cond_4f
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v12}, Ljava/lang/String;-><init>([C)V

    if-eqz v19, :cond_50

    :goto_2d
    move-object v10, v0

    goto :goto_2c

    .line 241
    :cond_50
    const-string v0, "***"

    goto :goto_2d

    .line 242
    :goto_2e
    invoke-virtual {v2}, Lt3;->i()Ljava/lang/Object;

    move-result-object v0

    .line 243
    iget-object v3, v2, Lt3;->k:Lr3;

    if-nez v3, :cond_52

    .line 244
    invoke-interface {v9, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_51

    goto :goto_2f

    .line 245
    :cond_51
    iget-object v0, v8, Lz5;->a:Lw3;

    .line 246
    iget-object v0, v0, Lw3;->o:Lp4;

    .line 247
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 248
    new-instance v0, Lo3;

    const/4 v10, 0x0

    .line 249
    invoke-static {v2, v10}, Lz5;->l(Lt3;I)Ljava/lang/String;

    move-result-object v1

    .line 250
    const-string v2, " should be specified only once"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 251
    invoke-direct {v0, v8, v1}, Lh5;-><init>(Lz5;Ljava/lang/String;)V

    .line 252
    throw v0

    .line 253
    :cond_52
    :goto_2f
    invoke-interface {v9, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    if-eqz v24, :cond_53

    move-object/from16 v3, v24

    .line 254
    invoke-interface {v9, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 255
    :cond_53
    invoke-static {v13}, Lz5;->j(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_54

    .line 256
    const-string v3, "java.util.Optional"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-class v6, Ljava/lang/Object;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    const-string v7, "ofNullable"

    invoke-virtual {v3, v7, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v3, v7, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    :cond_54
    if-eqz v20, :cond_56

    if-eqz v19, :cond_55

    goto :goto_30

    .line 257
    :cond_55
    const-string v3, "*****(masked)"

    goto :goto_31

    :cond_56
    :goto_30
    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 258
    :goto_31
    invoke-virtual/range {p4 .. p4}, Ln5;->c()Z

    move-result v6

    if-eqz v6, :cond_57

    .line 259
    iget-object v6, v2, Lt3;->N:Ljava/lang/String;

    .line 260
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 261
    invoke-virtual {v2}, Lt3;->s()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v8, p8

    .line 262
    filled-new-array {v6, v0, v3, v8, v7}, [Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v3, p4

    const/4 v11, 0x3

    .line 263
    invoke-static {v11, v3, v4, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 264
    :cond_57
    invoke-virtual/range {p0 .. p1}, Ln3;->v(Lt3;)I

    move-result v0

    .line 265
    invoke-virtual {v2, v12}, Lt3;->t(Ljava/lang/Object;)V

    .line 266
    iget-object v3, v2, Lt3;->k:Lr3;

    if-eqz v3, :cond_58

    .line 267
    iget-object v3, v1, Ln3;->f:Lk5;

    iget-boolean v3, v3, Lk5;->o:Z

    if-nez v3, :cond_58

    iget-boolean v3, v2, Lt3;->E:Z

    if-eqz v3, :cond_58

    const/4 v8, 0x0

    .line 268
    iput-boolean v8, v2, Lt3;->E:Z

    .line 269
    :cond_58
    iget-object v3, v1, Ln3;->f:Lk5;

    invoke-virtual {v3, v2, v5}, Lk5;->b(Lt3;Ljava/lang/String;)V

    .line 270
    iget-object v3, v1, Ln3;->f:Lk5;

    invoke-virtual {v3, v2, v5}, Lk5;->c(Lt3;Ljava/lang/String;)V

    .line 271
    iget-object v3, v1, Ln3;->f:Lk5;

    invoke-virtual {v3, v2, v0, v12}, Lk5;->d(Lt3;ILjava/lang/Object;)V

    .line 272
    iget-object v1, v1, Ln3;->f:Lk5;

    invoke-virtual {v1, v2, v0}, Lk5;->a(Lt3;I)V

    move v15, v10

    :goto_32
    move v0, v15

    :goto_33
    return v0

    :cond_59
    const/4 v7, 0x0

    .line 273
    throw v7
.end method

.method public final g(Lt3;Ljava/util/Stack;ILr5;)Z
    .locals 1

    .line 1
    invoke-virtual {p2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Ljava/lang/String;

    .line 6
    .line 7
    invoke-virtual {p0, p1, v0}, Ln3;->O(Lt3;Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x0

    .line 14
    return p0

    .line 15
    :cond_0
    invoke-static {p1, p2, p3, p4}, Ln3;->t(Lt3;Ljava/util/Stack;ILr5;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p2

    .line 19
    new-instance p3, Lo3;

    .line 20
    .line 21
    iget-object p4, p0, Ln3;->g:Lz5;

    .line 22
    .line 23
    invoke-direct {p3, p4, p1, p2}, Lo3;-><init>(Lz5;Lt3;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0, p3}, Ln3;->C(Lp5;)V

    .line 27
    .line 28
    .line 29
    const/4 p0, 0x0

    .line 30
    throw p0
.end method

.method public final h(Lt3;Lr5;Ljava/util/Stack;)Z
    .locals 11

    .line 1
    iget-boolean v0, p1, Lt3;->o:Z

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    goto/16 :goto_5

    .line 7
    .line 8
    :cond_0
    invoke-virtual {p3}, Ljava/util/AbstractCollection;->size()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    iget-object v2, p0, Ln3;->g:Lz5;

    .line 13
    .line 14
    if-lez v0, :cond_1

    .line 15
    .line 16
    iget-object v3, v2, Lz5;->a:Lw3;

    .line 17
    .line 18
    iget-object v3, v3, Lw3;->o:Lp4;

    .line 19
    .line 20
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    :cond_1
    iget v3, p2, Lr5;->a:I

    .line 24
    .line 25
    if-le v3, v0, :cond_c

    .line 26
    .line 27
    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 28
    .line 29
    iget-object v4, v2, Lz5;->a:Lw3;

    .line 30
    .line 31
    iget-object v4, v4, Lw3;->j:Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    invoke-virtual {p1}, Lt3;->q()Z

    .line 38
    .line 39
    .line 40
    move-result v5

    .line 41
    if-eqz v5, :cond_2

    .line 42
    .line 43
    invoke-interface {v4, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v5

    .line 47
    if-eqz v5, :cond_2

    .line 48
    .line 49
    invoke-interface {v4, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 54
    .line 55
    .line 56
    move-result v5

    .line 57
    invoke-interface {v4, v3, v5}, Ljava/util/List;->subList(II)Ljava/util/List;

    .line 58
    .line 59
    .line 60
    move-result-object v3

    .line 61
    :cond_2
    iget p2, p2, Lr5;->a:I

    .line 62
    .line 63
    const/4 v4, 0x0

    .line 64
    if-ne p2, v1, :cond_a

    .line 65
    .line 66
    invoke-virtual {p1}, Lt3;->p()Z

    .line 67
    .line 68
    .line 69
    move-result p3

    .line 70
    if-nez p3, :cond_9

    .line 71
    .line 72
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 73
    .line 74
    .line 75
    move-result-object p3

    .line 76
    const-string v3, ""

    .line 77
    .line 78
    const-string v5, ": "

    .line 79
    .line 80
    move-object v6, v5

    .line 81
    move v5, v4

    .line 82
    move-object v4, v3

    .line 83
    :cond_3
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    .line 84
    .line 85
    .line 86
    move-result v7

    .line 87
    if-eqz v7, :cond_4

    .line 88
    .line 89
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object v7

    .line 93
    check-cast v7, Lt4;

    .line 94
    .line 95
    iget-object v8, v7, Lt3;->K:Lr5;

    .line 96
    .line 97
    iget v8, v8, Lr5;->a:I

    .line 98
    .line 99
    if-lez v8, :cond_3

    .line 100
    .line 101
    new-instance v8, Ljava/lang/StringBuilder;

    .line 102
    .line 103
    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    const-string v6, "\'"

    .line 110
    .line 111
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    iget-object v9, v7, Lt3;->d:Ljava/lang/String;

    .line 115
    .line 116
    invoke-virtual {v7, v9}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v9

    .line 120
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object v6

    .line 130
    new-instance v8, Ljava/lang/StringBuilder;

    .line 131
    .line 132
    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    iget-object v3, v7, Lt4;->Q:Lr5;

    .line 139
    .line 140
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 141
    .line 142
    .line 143
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v3

    .line 147
    add-int/lit8 v5, v5, 0x1

    .line 148
    .line 149
    const-string v4, ", "

    .line 150
    .line 151
    move-object v10, v4

    .line 152
    move-object v4, v3

    .line 153
    move-object v3, v10

    .line 154
    goto :goto_0

    .line 155
    :cond_4
    if-gt v5, v1, :cond_6

    .line 156
    .line 157
    sub-int/2addr p2, v0

    .line 158
    if-le p2, v1, :cond_5

    .line 159
    .line 160
    goto :goto_1

    .line 161
    :cond_5
    const-string p2, "Missing required parameter"

    .line 162
    .line 163
    goto :goto_2

    .line 164
    :cond_6
    :goto_1
    const-string p2, "Missing required parameters"

    .line 165
    .line 166
    :goto_2
    if-le v5, v1, :cond_7

    .line 167
    .line 168
    const-string p3, " at indices "

    .line 169
    .line 170
    goto :goto_3

    .line 171
    :cond_7
    const-string p3, " at index "

    .line 172
    .line 173
    :goto_3
    const-string v0, "picocli.verbose.errors"

    .line 174
    .line 175
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object v0

    .line 179
    if-eqz v0, :cond_8

    .line 180
    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    .line 182
    .line 183
    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 184
    .line 185
    .line 186
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    .line 188
    .line 189
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    .line 191
    .line 192
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object p2

    .line 199
    goto :goto_4

    .line 200
    :cond_8
    invoke-virtual {p2, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 201
    .line 202
    .line 203
    move-result-object p2

    .line 204
    goto :goto_4

    .line 205
    :cond_9
    invoke-static {p1, v4}, Lz5;->l(Lt3;I)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object p2

    .line 209
    const-string p3, "Missing required parameter for "

    .line 210
    .line 211
    invoke-virtual {p3, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object p2

    .line 215
    goto :goto_4

    .line 216
    :cond_a
    invoke-virtual {p3}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 217
    .line 218
    .line 219
    move-result v1

    .line 220
    const-string v3, " requires at least "

    .line 221
    .line 222
    if-eqz v1, :cond_b

    .line 223
    .line 224
    new-instance p3, Ljava/lang/StringBuilder;

    .line 225
    .line 226
    invoke-static {p1, v4}, Lz5;->l(Lt3;I)Ljava/lang/String;

    .line 227
    .line 228
    .line 229
    move-result-object v0

    .line 230
    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 231
    .line 232
    .line 233
    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    .line 235
    .line 236
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 237
    .line 238
    .line 239
    const-string p2, " values, but none were specified."

    .line 240
    .line 241
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    .line 243
    .line 244
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 245
    .line 246
    .line 247
    move-result-object p2

    .line 248
    goto :goto_4

    .line 249
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    .line 250
    .line 251
    invoke-static {p1, v4}, Lz5;->l(Lt3;I)Ljava/lang/String;

    .line 252
    .line 253
    .line 254
    move-result-object v4

    .line 255
    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 256
    .line 257
    .line 258
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 259
    .line 260
    .line 261
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 262
    .line 263
    .line 264
    const-string p2, " values, but only "

    .line 265
    .line 266
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    .line 268
    .line 269
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 270
    .line 271
    .line 272
    const-string p2, " were specified: "

    .line 273
    .line 274
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    .line 276
    .line 277
    invoke-static {p3}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 278
    .line 279
    .line 280
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 281
    .line 282
    .line 283
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object p2

    .line 287
    :goto_4
    new-instance p3, Lo3;

    .line 288
    .line 289
    invoke-direct {p3, v2, p1, p2}, Lo3;-><init>(Lz5;Lt3;Ljava/lang/String;)V

    .line 290
    .line 291
    .line 292
    invoke-virtual {p0, p3}, Ln3;->C(Lp5;)V

    .line 293
    .line 294
    .line 295
    const/4 p0, 0x0

    .line 296
    throw p0

    .line 297
    :cond_c
    :goto_5
    return v1
.end method

.method public final i(Lt3;Ljava/lang/Object;)Z
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p2, :cond_0

    .line 3
    .line 4
    goto/16 :goto_1

    .line 5
    .line 6
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-static {v1}, Lz5;->j(Ljava/lang/Class;)Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    const-string v2, "null"

    .line 15
    .line 16
    if-eqz v1, :cond_1

    .line 17
    .line 18
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    const-string v3, "orElse"

    .line 23
    .line 24
    const-class v4, Ljava/lang/Object;

    .line 25
    .line 26
    filled-new-array {v4}, [Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-virtual {v1, p2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 42
    goto :goto_0

    .line 43
    :catch_0
    move-exception v0

    .line 44
    move-object p0, v0

    .line 45
    new-instance p1, Lw5;

    .line 46
    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    .line 48
    .line 49
    const-string v1, "Could not convert \'"

    .line 50
    .line 51
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    const-string p2, "\' to an Optional<Boolean>: "

    .line 62
    .line 63
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    throw p1

    .line 77
    :cond_1
    :goto_0
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v7

    .line 81
    invoke-static {v7}, Lz5;->f(Ljava/lang/String;)Z

    .line 82
    .line 83
    .line 84
    move-result v1

    .line 85
    if-nez v1, :cond_3

    .line 86
    .line 87
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    move-result v1

    .line 91
    if-nez v1, :cond_3

    .line 92
    .line 93
    const-string v1, "Optional.empty"

    .line 94
    .line 95
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result p2

    .line 99
    if-eqz p2, :cond_2

    .line 100
    .line 101
    goto :goto_1

    .line 102
    :cond_2
    iget-object p2, p1, Lt3;->t:Lu4;

    .line 103
    .line 104
    iget-object p2, p2, Lu4;->b:[Ljava/lang/Class;

    .line 105
    .line 106
    invoke-virtual {p0, p2, p1, v0}, Ln3;->w([Ljava/lang/Class;Lt3;I)Lj3;

    .line 107
    .line 108
    .line 109
    move-result-object v6

    .line 110
    const/4 v5, -0x1

    .line 111
    const/4 v8, 0x0

    .line 112
    move-object v3, p0

    .line 113
    move-object v4, p1

    .line 114
    invoke-virtual/range {v3 .. v8}, Ln3;->M(Lt3;ILj3;Ljava/lang/String;I)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    check-cast p0, Ljava/lang/Boolean;

    .line 119
    .line 120
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 121
    .line 122
    .line 123
    move-result p0

    .line 124
    return p0

    .line 125
    :cond_3
    :goto_1
    return v0
.end method

.method public final j(Lt3;IZLr5;ILjava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 1
    iget-object v0, p1, Lt3;->t:Lu4;

    .line 2
    .line 3
    iget-object v1, v0, Lu4;->b:[Ljava/lang/Class;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    aget-object v1, v1, v2

    .line 7
    .line 8
    const-class v3, [C

    .line 9
    .line 10
    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-nez v1, :cond_1

    .line 15
    .line 16
    iget-object v1, v0, Lu4;->a:Ljava/lang/Class;

    .line 17
    .line 18
    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-eqz v1, :cond_0

    .line 23
    .line 24
    goto :goto_1

    .line 25
    :cond_0
    iget-object v0, v0, Lu4;->b:[Ljava/lang/Class;

    .line 26
    .line 27
    invoke-virtual {p0, v0, p1, v2}, Ln3;->w([Ljava/lang/Class;Lt3;I)Lj3;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    :try_start_0
    invoke-virtual/range {p0 .. p6}, Ln3;->N(Lt3;IZLr5;ILjava/lang/String;)[Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    array-length v3, v1

    .line 36
    move v4, v2

    .line 37
    :goto_0
    if-ge v4, v3, :cond_1

    .line 38
    .line 39
    aget-object p4, v1, v4

    .line 40
    .line 41
    const/4 p2, -0x1

    .line 42
    const/4 p5, 0x0

    .line 43
    move-object p3, v0

    .line 44
    invoke-virtual/range {p0 .. p5}, Ln3;->M(Lt3;ILj3;Ljava/lang/String;I)Ljava/lang/Object;
    :try_end_0
    .catch Lp5; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    .line 46
    .line 47
    add-int/lit8 v4, v4, 0x1

    .line 48
    .line 49
    move-object v0, p3

    .line 50
    goto :goto_0

    .line 51
    :catch_0
    move-exception v0

    .line 52
    move-object p0, v0

    .line 53
    invoke-static {}, Lz5;->s()Ln5;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    filled-new-array {p6, p7, p0}, [Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    const/4 p2, 0x4

    .line 66
    const-string p3, "%s cannot be assigned to %s: type conversion fails: %s."

    .line 67
    .line 68
    invoke-static {p2, p1, p3, p0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    return v2

    .line 72
    :cond_1
    :goto_1
    const/4 p0, 0x1

    .line 73
    return p0
.end method

.method public final k(Lt3;IZLr5;ILjava/lang/String;Lj3;Lj3;Ljava/lang/String;)Z
    .locals 6

    .line 1
    invoke-virtual/range {p0 .. p6}, Ln3;->N(Lt3;IZLr5;ILjava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 2
    :try_start_0
    array-length v2, v0

    move v3, v1

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v2, :cond_2

    aget-object p2, v0, v3

    .line 3
    invoke-virtual {p0, p1, p2}, Ln3;->L(Lt3;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 4
    aget-object p4, v5, v1

    const/4 p5, 0x0

    const/4 p2, -0x1

    move-object p3, p7

    invoke-virtual/range {p0 .. p5}, Ln3;->M(Lt3;ILj3;Ljava/lang/String;I)Ljava/lang/Object;

    .line 5
    array-length p2, v5

    if-ne p2, v4, :cond_1

    .line 6
    iget-object p2, p1, Lt3;->x:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 7
    const-string p3, "_NULL_"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    :goto_1
    move-object p4, p2

    goto :goto_2

    .line 8
    :cond_1
    aget-object p2, v5, v4

    goto :goto_1

    :goto_2
    const/4 p2, -0x1

    const/4 p5, 0x1

    move-object p3, p8

    .line 9
    invoke-virtual/range {p0 .. p5}, Ln3;->M(Lt3;ILj3;Ljava/lang/String;I)Ljava/lang/Object;
    :try_end_0
    .catch Lp5; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    move-object p8, p3

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p0, v0

    goto :goto_3

    :cond_2
    return v4

    .line 10
    :goto_3
    invoke-static {}, Lz5;->s()Ln5;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p6, p9, p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p2, 0x4

    .line 11
    const-string p3, "%s cannot be assigned to %s: type conversion fails: %s."

    invoke-static {p2, p1, p3, p0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

.method public final n()Lp4;
    .locals 0

    .line 1
    iget-object p0, p0, Ln3;->g:Lz5;

    .line 2
    .line 3
    iget-object p0, p0, Lz5;->a:Lw3;

    .line 4
    .line 5
    iget-object p0, p0, Lw3;->o:Lp4;

    .line 6
    .line 7
    return-object p0
.end method

.method public final o(Lt3;ZIZLr5;Ljava/util/Stack;Ljava/lang/String;)Ljava/util/List;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v4, p5

    move-object/from16 v10, p6

    .line 1
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 2
    invoke-virtual/range {p0 .. p1}, Ln3;->v(Lt3;)I

    move-result v2

    iget-boolean v12, v1, Lt3;->o:Z

    .line 3
    iget-object v3, v1, Lt3;->L:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    .line 4
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v13

    const/4 v14, 0x0

    .line 5
    invoke-virtual {v0, v14, v13, v1}, Ln3;->r(IILt3;)I

    move/from16 v3, p4

    move v5, v2

    move v6, v14

    move v8, v6

    move/from16 v2, p3

    .line 6
    :goto_0
    iget v7, v4, Lr5;->a:I

    iget v15, v4, Lr5;->b:I

    if-ge v6, v7, :cond_1

    invoke-virtual {v10}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    .line 7
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 8
    iget-object v9, v0, Ln3;->f:Lk5;

    add-int/lit8 v16, v5, 0x1

    invoke-virtual {v9, v1, v5, v7}, Lk5;->d(Lt3;ILjava/lang/Object;)V

    .line 9
    invoke-virtual {v0, v1, v10, v8, v4}, Ln3;->g(Lt3;Ljava/util/Stack;ILr5;)Z

    invoke-virtual {v0, v1, v10, v8, v4}, Ln3;->A(Lt3;Ljava/util/Stack;ILr5;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object/from16 v9, p7

    const/4 v8, 0x1

    goto :goto_1

    .line 10
    :cond_0
    invoke-virtual {v10}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    move v9, v6

    move-object v6, v5

    move v5, v9

    move-object/from16 v9, p7

    const/4 v15, 0x1

    invoke-virtual/range {v0 .. v9}, Ln3;->p(Lt3;IZLr5;ILjava/lang/String;Ljava/util/ArrayList;ILjava/lang/String;)V

    .line 11
    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v8, v8, 0x1

    .line 12
    invoke-virtual {v0, v8, v13, v1}, Ln3;->r(IILt3;)I

    move-object/from16 v4, p5

    move v6, v8

    move v3, v14

    move v2, v15

    move/from16 v5, v16

    goto :goto_0

    :cond_1
    move-object/from16 v9, p7

    const/4 v8, 0x1

    move/from16 v16, v5

    :goto_1
    if-eqz v12, :cond_2

    .line 13
    iget-object v4, v1, Lt3;->K:Lr5;

    .line 14
    iget v4, v4, Lr5;->b:I

    if-nez v4, :cond_2

    .line 15
    invoke-virtual {v0, v1, v11, v6, v9}, Ln3;->b(Lt3;Ljava/util/ArrayList;ILjava/lang/String;)I

    move-result v6

    :cond_2
    move v5, v6

    .line 16
    invoke-virtual {v1}, Lt3;->p()Z

    move-result v4

    if-eqz v4, :cond_3

    move-object v4, v1

    check-cast v4, Lo4;

    iget-object v6, v4, Lo4;->V:Ljava/lang/String;

    .line 17
    invoke-virtual {v4, v6}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move/from16 v17, v14

    .line 18
    const-string v14, ""

    invoke-virtual {v14, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    .line 19
    invoke-virtual {v4, v6}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_2
    move-object v14, v4

    goto :goto_3

    :cond_3
    move/from16 v17, v14

    :cond_4
    const/4 v4, 0x0

    goto :goto_2

    :goto_3
    if-nez v14, :cond_5

    .line 20
    invoke-virtual {v1}, Lt3;->p()Z

    move-result v4

    if-eqz v4, :cond_7

    move-object v4, v1

    check-cast v4, Lo4;

    .line 21
    iget-object v4, v4, Lo4;->W:Ljava/lang/String;

    .line 22
    const-string v6, "_NULL_"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    :cond_5
    if-nez v5, :cond_7

    .line 23
    invoke-virtual {v10}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v10}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v1, v4}, Ln3;->O(Lt3;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 24
    invoke-virtual {v10}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ljava/lang/String;

    move-object/from16 v4, p5

    move-object v7, v9

    invoke-virtual/range {v0 .. v7}, Ln3;->j(Lt3;IZLr5;ILjava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_7

    .line 25
    :cond_6
    invoke-virtual {v10, v14}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    move v14, v5

    :goto_4
    move/from16 v4, v16

    if-ge v5, v15, :cond_9

    .line 26
    invoke-virtual {v10}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_9

    if-eqz v12, :cond_8

    .line 27
    iget-object v6, v1, Lt3;->K:Lr5;

    .line 28
    iget v6, v6, Lr5;->b:I

    if-ne v6, v8, :cond_8

    invoke-virtual {v10}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v0, v1, v6}, Ln3;->O(Lt3;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    .line 29
    invoke-virtual {v0, v1, v11, v5, v9}, Ln3;->b(Lt3;Ljava/util/ArrayList;ILjava/lang/String;)I

    move-result v5

    move/from16 v16, v14

    move v14, v8

    move/from16 v8, v16

    move/from16 v16, v4

    move-object/from16 v4, p5

    goto :goto_7

    .line 30
    :cond_8
    invoke-virtual {v10}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v0, v1, v6}, Ln3;->O(Lt3;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_a

    :cond_9
    move-object/from16 v4, p5

    :goto_5
    move v14, v8

    goto :goto_8

    .line 31
    :cond_a
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 32
    iget-object v7, v0, Ln3;->f:Lk5;

    add-int/lit8 v16, v4, 0x1

    invoke-virtual {v7, v1, v4, v6}, Lk5;->d(Lt3;ILjava/lang/Object;)V

    .line 33
    invoke-virtual {v10}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    move-object v7, v9

    move-object v9, v6

    move-object v6, v4

    move-object/from16 v4, p5

    invoke-virtual/range {v0 .. v7}, Ln3;->j(Lt3;IZLr5;ILjava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_b

    :goto_6
    goto :goto_5

    .line 34
    :cond_b
    invoke-virtual {v0, v1, v10, v14, v4}, Ln3;->A(Lt3;Ljava/util/Stack;ILr5;)Z

    move-result v6

    if-eqz v6, :cond_c

    goto :goto_6

    .line 35
    :cond_c
    invoke-virtual {v10}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move v7, v14

    move v14, v8

    move v8, v7

    move-object v7, v9

    move-object/from16 v9, p7

    invoke-virtual/range {v0 .. v9}, Ln3;->p(Lt3;IZLr5;ILjava/lang/String;Ljava/util/ArrayList;ILjava/lang/String;)V

    move-object v9, v7

    .line 36
    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v2, v8, 0x1

    .line 37
    invoke-virtual {v0, v2, v13, v1}, Ln3;->r(IILt3;)I

    move v5, v2

    move v2, v14

    move/from16 v3, v17

    :goto_7
    add-int/lit8 v6, v8, 0x1

    move-object/from16 v9, p7

    move v8, v14

    move v14, v6

    goto/16 :goto_4

    .line 38
    :goto_8
    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    iget v0, v4, Lr5;->a:I

    if-nez v0, :cond_11

    if-gt v15, v14, :cond_11

    .line 39
    iget-object v0, v1, Lt3;->t:Lu4;

    .line 40
    iget-object v0, v0, Lu4;->b:[Ljava/lang/Class;

    .line 41
    aget-object v2, v0, v17

    invoke-static {v2}, Lz5;->h(Ljava/lang/Class;)Z

    move-result v2

    if-nez v2, :cond_d

    aget-object v2, v0, v17

    invoke-static {v2}, Lz5;->j(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_11

    aget-object v0, v0, v14

    invoke-static {v0}, Lz5;->h(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 42
    :cond_d
    invoke-virtual {v1}, Lt3;->p()Z

    move-result v0

    if-eqz v0, :cond_10

    move-object v0, v1

    check-cast v0, Lo4;

    .line 43
    iget-boolean v0, v0, Lo4;->U:Z

    if-eqz v0, :cond_10

    .line 44
    invoke-virtual {v1, v14}, Lt3;->b(Z)Ljava/lang/Object;

    move-result-object v0

    .line 45
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_e

    .line 46
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    goto :goto_9

    :cond_e
    move/from16 v0, v17

    :goto_9
    if-eqz p2, :cond_f

    .line 47
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_f
    xor-int/2addr v0, v14

    .line 48
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 49
    :cond_10
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_11
    return-object v11
.end method

.method public final p(Lt3;IZLr5;ILjava/lang/String;Ljava/util/ArrayList;ILjava/lang/String;)V
    .locals 5

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    iget-object v0, p0, Ln3;->f:Lk5;

    .line 2
    invoke-virtual {v0, p1, p6}, Lk5;->e(Lt3;Ljava/lang/String;)V

    .line 3
    :goto_0
    invoke-virtual/range {p0 .. p6}, Ln3;->N(Lt3;IZLr5;ILjava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 4
    iget-object p2, p1, Lt3;->t:Lu4;

    .line 5
    iget-object p2, p2, Lu4;->b:[Ljava/lang/Class;

    const/4 p3, 0x0

    .line 6
    invoke-virtual {p0, p2, p1, p3}, Ln3;->w([Ljava/lang/Class;Lt3;I)Lj3;

    move-result-object p2

    .line 7
    array-length v1, v0

    move v2, p3

    :goto_1
    if-ge v2, v1, :cond_4

    aget-object p4, v0, v2

    const/4 p5, 0x0

    move-object p3, p2

    move p2, p8

    .line 8
    invoke-virtual/range {p0 .. p5}, Ln3;->M(Lt3;ILj3;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object p5

    .line 9
    invoke-virtual {p7, p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 10
    invoke-static {}, Lz5;->s()Ln5;

    move-result-object p8

    invoke-virtual {p8}, Ln5;->c()Z

    move-result p8

    if-eqz p8, :cond_3

    .line 11
    iget-boolean p8, p1, Lt3;->o:Z

    if-eqz p8, :cond_2

    .line 12
    iget-boolean p8, p1, Lt3;->p:Z

    if-eqz p8, :cond_1

    goto :goto_2

    .line 13
    :cond_1
    const-string p5, "*****(masked)"

    goto :goto_3

    :cond_2
    :goto_2
    invoke-static {p5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p5

    .line 14
    :goto_3
    invoke-static {}, Lz5;->s()Ln5;

    move-result-object p8

    .line 15
    iget-object v3, p1, Lt3;->N:Ljava/lang/String;

    .line 16
    invoke-virtual {p1}, Lt3;->s()Ljava/lang/String;

    move-result-object v4

    .line 17
    filled-new-array {p5, v3, p9, v4}, [Ljava/lang/Object;

    move-result-object p5

    const/4 v3, 0x3

    .line 18
    const-string v4, "Adding [%s] to %s for %s on %s"

    invoke-static {v3, p8, v4, p5}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 19
    :cond_3
    iget-object p5, p0, Ln3;->f:Lk5;

    invoke-virtual {p5, p1, p4}, Lk5;->c(Lt3;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    move p8, p2

    move-object p2, p3

    goto :goto_1

    .line 20
    :cond_4
    iget-object p0, p0, Ln3;->f:Lk5;

    invoke-virtual {p0, p1, p6}, Lk5;->b(Lt3;Ljava/lang/String;)V

    return-void
.end method

.method public final q(Lt3;IZLr5;ILjava/lang/String;[Ljava/lang/Class;Lj3;Lj3;Ljava/util/LinkedHashMap;ILjava/lang/String;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p6

    const/4 v7, 0x1

    move/from16 v2, p2

    if-eq v2, v7, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    iget-object v3, v0, Ln3;->f:Lk5;

    .line 2
    invoke-virtual {v3, v1, v6}, Lk5;->e(Lt3;Ljava/lang/String;)V

    .line 3
    :goto_0
    invoke-virtual/range {p0 .. p6}, Ln3;->N(Lt3;IZLr5;ILjava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 4
    invoke-static {}, Lz5;->s()Ln5;

    move-result-object v9

    .line 5
    array-length v10, v8

    const/4 v11, 0x0

    move v12, v11

    :goto_1
    if-ge v12, v10, :cond_6

    aget-object v2, v8, v12

    .line 6
    invoke-virtual {v0, v1, v2}, Ln3;->L(Lt3;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .line 7
    aget-object v4, v13, v11

    const/4 v5, 0x0

    move-object/from16 v3, p8

    move/from16 v2, p11

    invoke-virtual/range {v0 .. v5}, Ln3;->M(Lt3;ILj3;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v14

    .line 8
    array-length v0, v13

    if-ne v0, v7, :cond_2

    .line 9
    iget-object v0, v1, Lt3;->x:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 10
    const-string v2, "_NULL_"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v0, 0x0

    :cond_1
    :goto_2
    move-object v4, v0

    goto :goto_3

    .line 11
    :cond_2
    aget-object v0, v13, v7

    goto :goto_2

    :goto_3
    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-object/from16 v3, p9

    move/from16 v2, p11

    .line 12
    invoke-virtual/range {v0 .. v5}, Ln3;->M(Lt3;ILj3;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v2, p10

    .line 13
    invoke-interface {v2, v14, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    iget-boolean v3, v1, Lt3;->o:Z

    if-eqz v3, :cond_4

    .line 15
    iget-boolean v3, v1, Lt3;->p:Z

    if-eqz v3, :cond_3

    goto :goto_5

    .line 16
    :cond_3
    const-string v3, "*****(masked)"

    :goto_4
    move-object/from16 v16, v3

    goto :goto_6

    :cond_4
    :goto_5
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    .line 17
    :goto_6
    invoke-virtual {v9}, Ln5;->c()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    .line 18
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v17

    aget-object v3, p7, v11

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v18

    aget-object v3, p7, v7

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v19

    .line 19
    iget-object v3, v1, Lt3;->N:Ljava/lang/String;

    .line 20
    invoke-virtual {v1}, Lt3;->s()Ljava/lang/String;

    move-result-object v22

    move-object/from16 v21, p12

    move-object/from16 v20, v3

    .line 21
    filled-new-array/range {v15 .. v22}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v5, 0x3

    .line 22
    const-string v14, "Putting [%s : %s] in %s<%s, %s> %s for %s on %s"

    invoke-static {v5, v9, v14, v3}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 23
    :cond_5
    iget-object v3, v0, Ln3;->f:Lk5;

    aget-object v5, v13, v11

    invoke-virtual {v3, v1, v5}, Lk5;->c(Lt3;Ljava/lang/String;)V

    .line 24
    iget-object v3, v0, Ln3;->f:Lk5;

    invoke-virtual {v3, v1, v4}, Lk5;->c(Lt3;Ljava/lang/String;)V

    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_1

    .line 25
    :cond_6
    iget-object v0, v0, Ln3;->f:Lk5;

    invoke-virtual {v0, v1, v6}, Lk5;->b(Lt3;Ljava/lang/String;)V

    return-void
.end method

.method public final r(IILt3;)I
    .locals 0

    .line 1
    iget-object p0, p0, Ln3;->g:Lz5;

    .line 2
    .line 3
    iget-object p0, p0, Lz5;->a:Lw3;

    .line 4
    .line 5
    iget-object p0, p0, Lw3;->o:Lp4;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    return p1
.end method

.method public final s(IILt3;)I
    .locals 0

    .line 1
    iget-object p0, p0, Ln3;->g:Lz5;

    .line 2
    .line 3
    iget-object p0, p0, Lz5;->a:Lw3;

    .line 4
    .line 5
    iget-object p0, p0, Lw3;->o:Lp4;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    return p1
.end method

.method public final u(Ljava/lang/Class;Lt3;)Lj3;
    .locals 3

    .line 1
    iget-object v0, p2, Lt3;->t:Lu4;

    .line 2
    .line 3
    iget-object v0, v0, Lu4;->a:Ljava/lang/Class;

    .line 4
    .line 5
    const-class v1, [C

    .line 6
    .line 7
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iget-object v2, p0, Ln3;->a:Ljava/util/HashMap;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-boolean v0, p2, Lt3;->o:Z

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    check-cast p0, Lj3;

    .line 24
    .line 25
    return-object p0

    .line 26
    :cond_0
    invoke-virtual {v2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_1

    .line 31
    .line 32
    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    check-cast p0, Lj3;

    .line 37
    .line 38
    return-object p0

    .line 39
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Class;->isEnum()Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-eqz v0, :cond_2

    .line 44
    .line 45
    new-instance p2, Lh2;

    .line 46
    .line 47
    invoke-direct {p2, p0, p1}, Lh2;-><init>(Ln3;Ljava/lang/Class;)V

    .line 48
    .line 49
    .line 50
    return-object p2

    .line 51
    :cond_2
    new-instance v0, Lo3;

    .line 52
    .line 53
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    new-instance v1, Ljava/lang/StringBuilder;

    .line 58
    .line 59
    const-string v2, "No TypeConverter registered for "

    .line 60
    .line 61
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    const-string p1, " of "

    .line 68
    .line 69
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    iget-object p0, p0, Ln3;->g:Lz5;

    .line 80
    .line 81
    invoke-direct {v0, p0, p1}, Lh5;-><init>(Lz5;Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    throw v0
.end method

.method public final v(Lt3;)I
    .locals 0

    .line 1
    iget-object p1, p1, Lt3;->k:Lr3;

    .line 2
    .line 3
    if-nez p1, :cond_0

    .line 4
    .line 5
    iget p0, p0, Ln3;->c:I

    .line 6
    .line 7
    return p0

    .line 8
    :cond_0
    iget-object p0, p0, Ln3;->f:Lk5;

    .line 9
    .line 10
    iget-object p0, p0, Lk5;->r:Lm5;

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Lm5;->b(Lr3;)Lm5;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    if-nez p0, :cond_1

    .line 17
    .line 18
    const/4 p0, 0x0

    .line 19
    return p0

    .line 20
    :cond_1
    invoke-virtual {p0}, Lm5;->g()Ll5;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    iget p0, p0, Ll5;->a:I

    .line 25
    .line 26
    return p0
.end method

.method public final w([Ljava/lang/Class;Lt3;I)Lj3;
    .locals 3

    .line 1
    iget-object v0, p2, Lt3;->u:[Lj3;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lj3;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    check-cast v1, [Lj3;

    .line 8
    .line 9
    array-length v1, v1

    .line 10
    if-le v1, p3, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0}, [Lj3;->clone()Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    check-cast v1, [Lj3;

    .line 17
    .line 18
    aget-object v1, v1, p3

    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    const-class v2, Ly5;

    .line 25
    .line 26
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-nez v1, :cond_0

    .line 31
    .line 32
    invoke-virtual {v0}, [Lj3;->clone()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    check-cast p0, [Lj3;

    .line 37
    .line 38
    aget-object p0, p0, p3

    .line 39
    .line 40
    return-object p0

    .line 41
    :cond_0
    aget-object v0, p1, p3

    .line 42
    .line 43
    invoke-static {v0}, Lz5;->j(Ljava/lang/Class;)Z

    .line 44
    .line 45
    .line 46
    move-result v1

    .line 47
    if-eqz v1, :cond_2

    .line 48
    .line 49
    array-length v0, p1

    .line 50
    add-int/lit8 p3, p3, 0x1

    .line 51
    .line 52
    if-le v0, p3, :cond_1

    .line 53
    .line 54
    aget-object p1, p1, p3

    .line 55
    .line 56
    invoke-virtual {p0, p1, p2}, Ln3;->u(Ljava/lang/Class;Lt3;)Lj3;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    new-instance p1, Lg2;

    .line 61
    .line 62
    invoke-direct {p1, p0}, Lg2;-><init>(Lj3;)V

    .line 63
    .line 64
    .line 65
    return-object p1

    .line 66
    :cond_1
    new-instance p0, Lp5;

    .line 67
    .line 68
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    new-instance p3, Ljava/lang/StringBuilder;

    .line 73
    .line 74
    const-string v0, "Cannot create converter for types "

    .line 75
    .line 76
    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    const-string p1, " for "

    .line 83
    .line 84
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    throw p0

    .line 98
    :cond_2
    invoke-virtual {p0, v0, p2}, Ln3;->u(Ljava/lang/Class;Lt3;)Lj3;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    return-object p0
.end method

.method public final x(Ljava/util/Stack;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_4

    .line 6
    .line 7
    iget-object v0, p0, Ln3;->f:Lk5;

    .line 8
    .line 9
    iget-object v1, v0, Lk5;->a:Lw3;

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    :goto_0
    iget-object v2, v1, Lw3;->u:Lw3;

    .line 15
    .line 16
    if-eqz v2, :cond_0

    .line 17
    .line 18
    move-object v1, v2

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    iget-object v1, v1, Lw3;->t:Lz5;

    .line 21
    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    iget-object v1, v1, Lz5;->b:Ln3;

    .line 25
    .line 26
    iget-object v1, v1, Ln3;->f:Lk5;

    .line 27
    .line 28
    if-nez v1, :cond_2

    .line 29
    .line 30
    :cond_1
    move-object v1, v0

    .line 31
    :cond_2
    iget-object v1, v1, Lk5;->j:Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    invoke-virtual {p1}, Ljava/util/AbstractCollection;->size()I

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    sub-int/2addr v1, v2

    .line 42
    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    check-cast p1, Ljava/lang/String;

    .line 47
    .line 48
    if-ltz v1, :cond_3

    .line 49
    .line 50
    iget v2, v0, Lk5;->h:I

    .line 51
    .line 52
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    iput v1, v0, Lk5;->h:I

    .line 57
    .line 58
    :cond_3
    iget-object v0, v0, Lk5;->g:Ljava/util/ArrayList;

    .line 59
    .line 60
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    :cond_4
    invoke-virtual {p0}, Ln3;->n()Lp4;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    return-void
.end method

.method public final z()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Ln3;->b:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object p0, p0, Ln3;->f:Lk5;

    .line 6
    .line 7
    iget-boolean v0, p0, Lk5;->n:Z

    .line 8
    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    iget-boolean p0, p0, Lk5;->m:Z

    .line 12
    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 p0, 0x0

    .line 17
    return p0

    .line 18
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 19
    return p0
.end method
