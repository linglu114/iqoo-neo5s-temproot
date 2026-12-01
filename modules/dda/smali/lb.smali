.class public final Llb;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final a:Lt7;

.field public final b:Lz;

.field public final c:Lu;

.field public final d:Ljava/util/Set;

.field public final e:I

.field public final f:I

.field public final g:Ljava/util/OptionalInt;

.field public h:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(Lt7;Lz;Ljava/util/Set;Lu;IILjava/util/OptionalInt;)V
    .locals 1

    .line 1
    sget v0, Loa;->a:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Llb;->a:Lt7;

    .line 7
    .line 8
    iput-object p2, p0, Llb;->b:Lz;

    .line 9
    .line 10
    iput-object p3, p0, Llb;->d:Ljava/util/Set;

    .line 11
    .line 12
    iput-object p4, p0, Llb;->c:Lu;

    .line 13
    .line 14
    iput p5, p0, Llb;->e:I

    .line 15
    .line 16
    iput p6, p0, Llb;->f:I

    .line 17
    .line 18
    iput-object p7, p0, Llb;->g:Ljava/util/OptionalInt;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public final a(Ljava/nio/ByteBuffer;Ljava/security/cert/CertificateFactory;Lt;)V
    .locals 20

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p3

    .line 4
    .line 5
    sget-object v3, Lf0;->z0:Lf0;

    .line 6
    .line 7
    invoke-static/range {p1 .. p1}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    .line 12
    .line 13
    .line 14
    move-result v4

    .line 15
    new-array v4, v4, [B

    .line 16
    .line 17
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 21
    .line 22
    .line 23
    iget-object v4, v2, Lt;->g:Ljava/util/ArrayList;

    .line 24
    .line 25
    iget-object v5, v2, Lj;->b:Ljava/util/ArrayList;

    .line 26
    .line 27
    iget-object v6, v2, Lt;->i:Ljava/util/ArrayList;

    .line 28
    .line 29
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 30
    .line 31
    .line 32
    move-result v7

    .line 33
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 34
    .line 35
    .line 36
    move-result v8

    .line 37
    iput v7, v2, Lt;->l:I

    .line 38
    .line 39
    iput v8, v2, Lt;->m:I

    .line 40
    .line 41
    if-ltz v7, :cond_0

    .line 42
    .line 43
    if-le v7, v8, :cond_1

    .line 44
    .line 45
    :cond_0
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 46
    .line 47
    .line 48
    move-result-object v9

    .line 49
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 50
    .line 51
    .line 52
    move-result-object v10

    .line 53
    filled-new-array {v9, v10}, [Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v9

    .line 57
    sget-object v10, Lf0;->n0:Lf0;

    .line 58
    .line 59
    invoke-virtual {v2, v10, v9}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    :cond_1
    invoke-static/range {p1 .. p1}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 63
    .line 64
    .line 65
    move-result-object v9

    .line 66
    invoke-static/range {p1 .. p1}, Lc5;->m(Ljava/nio/ByteBuffer;)[B

    .line 67
    .line 68
    .line 69
    move-result-object v10

    .line 70
    new-instance v11, Ljava/util/ArrayList;

    .line 71
    .line 72
    const/4 v12, 0x1

    .line 73
    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(I)V

    .line 74
    .line 75
    .line 76
    const/4 v14, 0x0

    .line 77
    :goto_0
    invoke-virtual {v9}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 78
    .line 79
    .line 80
    move-result v15

    .line 81
    if-eqz v15, :cond_3

    .line 82
    .line 83
    add-int/2addr v14, v12

    .line 84
    :try_start_0
    invoke-static {v9}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 85
    .line 86
    .line 87
    move-result-object v15

    .line 88
    const/16 p1, 0x0

    .line 89
    .line 90
    invoke-virtual {v15}, Ljava/nio/ByteBuffer;->getInt()I

    .line 91
    .line 92
    .line 93
    move-result v13

    .line 94
    invoke-static {v15}, Lc5;->m(Ljava/nio/ByteBuffer;)[B

    .line 95
    .line 96
    .line 97
    move-result-object v15

    .line 98
    new-instance v12, Ls;

    .line 99
    .line 100
    invoke-direct {v12, v13}, Ls;-><init>(I)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    invoke-static {v13}, Lva;->a(I)Lva;

    .line 107
    .line 108
    .line 109
    move-result-object v12

    .line 110
    if-nez v12, :cond_2

    .line 111
    .line 112
    sget-object v12, Lf0;->k0:Lf0;

    .line 113
    .line 114
    move-object/from16 v17, v9

    .line 115
    .line 116
    const/4 v15, 0x1

    .line 117
    new-array v9, v15, [Ljava/lang/Object;

    .line 118
    .line 119
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 120
    .line 121
    .line 122
    move-result-object v13

    .line 123
    aput-object v13, v9, p1

    .line 124
    .line 125
    invoke-virtual {v2, v12, v9}, Lt;->g(Lf0;[Ljava/lang/Object;)V

    .line 126
    .line 127
    .line 128
    goto :goto_1

    .line 129
    :cond_2
    move-object/from16 v17, v9

    .line 130
    .line 131
    new-instance v9, Lw;

    .line 132
    .line 133
    invoke-direct {v9, v12, v15}, Ly;-><init>(Lva;[B)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Li; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    .line 137
    .line 138
    .line 139
    :goto_1
    move-object/from16 v9, v17

    .line 140
    .line 141
    const/4 v12, 0x1

    .line 142
    goto :goto_0

    .line 143
    :catch_0
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    sget-object v1, Lf0;->d0:Lf0;

    .line 152
    .line 153
    invoke-virtual {v2, v1, v0}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 154
    .line 155
    .line 156
    return-void

    .line 157
    :cond_3
    const/16 p1, 0x0

    .line 158
    .line 159
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    .line 160
    .line 161
    .line 162
    move-result v9

    .line 163
    if-eqz v9, :cond_4

    .line 164
    .line 165
    sget-object v0, Lf0;->p0:Lf0;

    .line 166
    .line 167
    move/from16 v9, p1

    .line 168
    .line 169
    new-array v1, v9, [Ljava/lang/Object;

    .line 170
    .line 171
    invoke-virtual {v2, v0, v1}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 172
    .line 173
    .line 174
    return-void

    .line 175
    :cond_4
    move/from16 v9, p1

    .line 176
    .line 177
    :try_start_1
    iget v12, v2, Lt;->l:I

    .line 178
    .line 179
    iget v13, v2, Lt;->m:I
    :try_end_1
    .catch Lp; {:try_start_1 .. :try_end_1} :catch_e

    .line 180
    .line 181
    :try_start_2
    invoke-static {v11, v12, v13, v9}, Lc5;->j(Ljava/util/ArrayList;IIZ)Ljava/util/ArrayList;

    .line 182
    .line 183
    .line 184
    move-result-object v11
    :try_end_2
    .catch Lu9; {:try_start_2 .. :try_end_2} :catch_d

    .line 185
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 186
    .line 187
    .line 188
    move-result v9

    .line 189
    const/4 v12, 0x0

    .line 190
    :goto_2
    if-ge v12, v9, :cond_7

    .line 191
    .line 192
    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 193
    .line 194
    .line 195
    move-result-object v13

    .line 196
    add-int/lit8 v12, v12, 0x1

    .line 197
    .line 198
    check-cast v13, Lw;

    .line 199
    .line 200
    iget-object v14, v13, Ly;->a:Lva;

    .line 201
    .line 202
    iget-object v15, v14, Lva;->d:Lfa;

    .line 203
    .line 204
    move/from16 v17, v9

    .line 205
    .line 206
    iget-object v9, v15, Lfa;->a:Ljava/lang/Object;

    .line 207
    .line 208
    check-cast v9, Ljava/lang/String;

    .line 209
    .line 210
    iget-object v15, v15, Lfa;->b:Ljava/lang/Object;

    .line 211
    .line 212
    check-cast v15, Ljava/security/spec/AlgorithmParameterSpec;

    .line 213
    .line 214
    move-object/from16 v18, v9

    .line 215
    .line 216
    iget-object v9, v14, Lva;->b:Ljava/lang/String;

    .line 217
    .line 218
    :try_start_3
    invoke-static {v9}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    .line 219
    .line 220
    .line 221
    move-result-object v9

    .line 222
    move-object/from16 v19, v11

    .line 223
    .line 224
    new-instance v11, Ljava/security/spec/X509EncodedKeySpec;

    .line 225
    .line 226
    invoke-direct {v11, v10}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    .line 227
    .line 228
    .line 229
    invoke-virtual {v9, v11}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    .line 230
    .line 231
    .line 232
    move-result-object v9
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4

    .line 233
    :try_start_4
    invoke-static/range {v18 .. v18}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    .line 234
    .line 235
    .line 236
    move-result-object v11

    .line 237
    invoke-virtual {v11, v9}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    .line 238
    .line 239
    .line 240
    if-eqz v15, :cond_5

    .line 241
    .line 242
    invoke-virtual {v11, v15}, Ljava/security/Signature;->setParameter(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 243
    .line 244
    .line 245
    :cond_5
    const/4 v9, 0x0

    .line 246
    goto :goto_3

    .line 247
    :catch_1
    move-exception v0

    .line 248
    goto :goto_4

    .line 249
    :catch_2
    move-exception v0

    .line 250
    goto :goto_4

    .line 251
    :catch_3
    move-exception v0

    .line 252
    goto :goto_4

    .line 253
    :goto_3
    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 254
    .line 255
    .line 256
    invoke-virtual {v11, v0}, Ljava/security/Signature;->update(Ljava/nio/ByteBuffer;)V

    .line 257
    .line 258
    .line 259
    iget-object v9, v13, Ly;->b:[B

    .line 260
    .line 261
    invoke-virtual {v11, v9}, Ljava/security/Signature;->verify([B)Z

    .line 262
    .line 263
    .line 264
    move-result v11

    .line 265
    if-nez v11, :cond_6

    .line 266
    .line 267
    sget-object v0, Lf0;->o0:Lf0;

    .line 268
    .line 269
    filled-new-array {v14}, [Ljava/lang/Object;

    .line 270
    .line 271
    .line 272
    move-result-object v1

    .line 273
    invoke-virtual {v2, v0, v1}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 274
    .line 275
    .line 276
    return-void

    .line 277
    :cond_6
    iget-object v11, v2, Lt;->j:Ljava/util/HashMap;

    .line 278
    .line 279
    invoke-virtual {v11, v14, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    .line 281
    .line 282
    iget-object v9, v1, Llb;->d:Ljava/util/Set;

    .line 283
    .line 284
    iget-object v11, v14, Lva;->c:Ll7;

    .line 285
    .line 286
    invoke-interface {v9, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catch Ljava/security/InvalidKeyException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/security/SignatureException; {:try_start_4 .. :try_end_4} :catch_1

    .line 287
    .line 288
    .line 289
    move/from16 v9, v17

    .line 290
    .line 291
    move-object/from16 v11, v19

    .line 292
    .line 293
    goto :goto_2

    .line 294
    :goto_4
    sget-object v1, Lf0;->m0:Lf0;

    .line 295
    .line 296
    filled-new-array {v14, v0}, [Ljava/lang/Object;

    .line 297
    .line 298
    .line 299
    move-result-object v0

    .line 300
    invoke-virtual {v2, v1, v0}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 301
    .line 302
    .line 303
    return-void

    .line 304
    :catch_4
    move-exception v0

    .line 305
    sget-object v1, Lf0;->b0:Lf0;

    .line 306
    .line 307
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 308
    .line 309
    .line 310
    move-result-object v0

    .line 311
    invoke-virtual {v2, v1, v0}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 312
    .line 313
    .line 314
    return-void

    .line 315
    :cond_7
    const/4 v9, 0x0

    .line 316
    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 317
    .line 318
    .line 319
    invoke-static {v0}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 320
    .line 321
    .line 322
    move-result-object v9

    .line 323
    invoke-static {v0}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 324
    .line 325
    .line 326
    move-result-object v11

    .line 327
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 328
    .line 329
    .line 330
    move-result v12

    .line 331
    if-eq v12, v7, :cond_8

    .line 332
    .line 333
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 334
    .line 335
    .line 336
    move-result-object v7

    .line 337
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 338
    .line 339
    .line 340
    move-result-object v12

    .line 341
    filled-new-array {v7, v12}, [Ljava/lang/Object;

    .line 342
    .line 343
    .line 344
    move-result-object v7

    .line 345
    sget-object v12, Lf0;->s0:Lf0;

    .line 346
    .line 347
    invoke-virtual {v2, v12, v7}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 348
    .line 349
    .line 350
    :cond_8
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 351
    .line 352
    .line 353
    move-result v7

    .line 354
    if-eq v7, v8, :cond_9

    .line 355
    .line 356
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 357
    .line 358
    .line 359
    move-result-object v8

    .line 360
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 361
    .line 362
    .line 363
    move-result-object v7

    .line 364
    filled-new-array {v8, v7}, [Ljava/lang/Object;

    .line 365
    .line 366
    .line 367
    move-result-object v7

    .line 368
    sget-object v8, Lf0;->t0:Lf0;

    .line 369
    .line 370
    invoke-virtual {v2, v8, v7}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 371
    .line 372
    .line 373
    :cond_9
    invoke-static {v0}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 374
    .line 375
    .line 376
    move-result-object v7

    .line 377
    const/4 v0, -0x1

    .line 378
    move v8, v0

    .line 379
    :goto_5
    invoke-virtual {v11}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 380
    .line 381
    .line 382
    move-result v0

    .line 383
    const/4 v12, 0x2

    .line 384
    if-eqz v0, :cond_a

    .line 385
    .line 386
    add-int/lit8 v13, v8, 0x1

    .line 387
    .line 388
    invoke-static {v11}, Lc5;->m(Ljava/nio/ByteBuffer;)[B

    .line 389
    .line 390
    .line 391
    move-result-object v0

    .line 392
    move-object/from16 v14, p2

    .line 393
    .line 394
    :try_start_5
    invoke-static {v0, v14}, Lpb;->b([BLjava/security/cert/CertificateFactory;)Ljava/security/cert/X509Certificate;

    .line 395
    .line 396
    .line 397
    move-result-object v8
    :try_end_5
    .catch Ljava/security/cert/CertificateException; {:try_start_5 .. :try_end_5} :catch_5

    .line 398
    new-instance v12, Lu7;

    .line 399
    .line 400
    invoke-direct {v12, v8, v0}, Lu7;-><init>(Ljava/security/cert/X509Certificate;[B)V

    .line 401
    .line 402
    .line 403
    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 404
    .line 405
    .line 406
    move v8, v13

    .line 407
    goto :goto_5

    .line 408
    :catch_5
    move-exception v0

    .line 409
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 410
    .line 411
    .line 412
    move-result-object v1

    .line 413
    add-int/2addr v8, v12

    .line 414
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 415
    .line 416
    .line 417
    move-result-object v3

    .line 418
    filled-new-array {v1, v3, v0}, [Ljava/lang/Object;

    .line 419
    .line 420
    .line 421
    move-result-object v0

    .line 422
    sget-object v1, Lf0;->c0:Lf0;

    .line 423
    .line 424
    invoke-virtual {v2, v1, v0}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 425
    .line 426
    .line 427
    return-void

    .line 428
    :cond_a
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    .line 429
    .line 430
    .line 431
    move-result v0

    .line 432
    if-eqz v0, :cond_b

    .line 433
    .line 434
    sget-object v0, Lf0;->r0:Lf0;

    .line 435
    .line 436
    const/4 v8, 0x0

    .line 437
    new-array v1, v8, [Ljava/lang/Object;

    .line 438
    .line 439
    invoke-virtual {v2, v0, v1}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 440
    .line 441
    .line 442
    return-void

    .line 443
    :cond_b
    const/4 v8, 0x0

    .line 444
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 445
    .line 446
    .line 447
    move-result-object v0

    .line 448
    move-object v8, v0

    .line 449
    check-cast v8, Ljava/security/cert/X509Certificate;

    .line 450
    .line 451
    :try_start_6
    invoke-virtual {v8}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    .line 452
    .line 453
    .line 454
    move-result-object v0

    .line 455
    invoke-static {v0}, Lb5;->d(Ljava/security/PublicKey;)[B

    .line 456
    .line 457
    .line 458
    move-result-object v0
    :try_end_6
    .catch Ljava/security/InvalidKeyException; {:try_start_6 .. :try_end_6} :catch_6

    .line 459
    goto :goto_6

    .line 460
    :catch_6
    move-exception v0

    .line 461
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 462
    .line 463
    new-instance v13, Ljava/lang/StringBuilder;

    .line 464
    .line 465
    const-string v14, "Caught an exception encoding the public key: "

    .line 466
    .line 467
    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 468
    .line 469
    .line 470
    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 471
    .line 472
    .line 473
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 474
    .line 475
    .line 476
    move-result-object v13

    .line 477
    invoke-virtual {v11, v13}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 478
    .line 479
    .line 480
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 481
    .line 482
    .line 483
    invoke-virtual {v8}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    .line 484
    .line 485
    .line 486
    move-result-object v0

    .line 487
    invoke-interface {v0}, Ljava/security/Key;->getEncoded()[B

    .line 488
    .line 489
    .line 490
    move-result-object v0

    .line 491
    :goto_6
    invoke-static {v10, v0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 492
    .line 493
    .line 494
    move-result v8

    .line 495
    if-nez v8, :cond_c

    .line 496
    .line 497
    invoke-static {v0}, Lc5;->s([B)Ljava/lang/String;

    .line 498
    .line 499
    .line 500
    move-result-object v0

    .line 501
    invoke-static {v10}, Lc5;->s([B)Ljava/lang/String;

    .line 502
    .line 503
    .line 504
    move-result-object v1

    .line 505
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    .line 506
    .line 507
    .line 508
    move-result-object v0

    .line 509
    sget-object v1, Lf0;->u0:Lf0;

    .line 510
    .line 511
    invoke-virtual {v2, v1, v0}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 512
    .line 513
    .line 514
    return-void

    .line 515
    :cond_c
    const/4 v0, 0x0

    .line 516
    :goto_7
    invoke-virtual {v9}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 517
    .line 518
    .line 519
    move-result v8

    .line 520
    if-eqz v8, :cond_d

    .line 521
    .line 522
    const/16 v16, 0x1

    .line 523
    .line 524
    add-int/lit8 v0, v0, 0x1

    .line 525
    .line 526
    :try_start_7
    invoke-static {v9}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 527
    .line 528
    .line 529
    move-result-object v8

    .line 530
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->getInt()I

    .line 531
    .line 532
    .line 533
    move-result v10

    .line 534
    invoke-static {v8}, Lc5;->m(Ljava/nio/ByteBuffer;)[B

    .line 535
    .line 536
    .line 537
    move-result-object v8

    .line 538
    new-instance v11, Lr;

    .line 539
    .line 540
    invoke-direct {v11, v10, v8}, Lr;-><init>(I[B)V

    .line 541
    .line 542
    .line 543
    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_7
    .catch Li; {:try_start_7 .. :try_end_7} :catch_7
    .catch Ljava/nio/BufferUnderflowException; {:try_start_7 .. :try_end_7} :catch_7

    .line 544
    .line 545
    .line 546
    goto :goto_7

    .line 547
    :catch_7
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 548
    .line 549
    .line 550
    move-result-object v0

    .line 551
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 552
    .line 553
    .line 554
    move-result-object v0

    .line 555
    sget-object v1, Lf0;->e0:Lf0;

    .line 556
    .line 557
    invoke-virtual {v2, v1, v0}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 558
    .line 559
    .line 560
    return-void

    .line 561
    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    .line 562
    .line 563
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 564
    .line 565
    .line 566
    move-result v8

    .line 567
    invoke-direct {v0, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 568
    .line 569
    .line 570
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 571
    .line 572
    .line 573
    move-result v8

    .line 574
    const/4 v9, 0x0

    .line 575
    :goto_8
    if-ge v9, v8, :cond_e

    .line 576
    .line 577
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 578
    .line 579
    .line 580
    move-result-object v10

    .line 581
    add-int/lit8 v9, v9, 0x1

    .line 582
    .line 583
    check-cast v10, Ls;

    .line 584
    .line 585
    iget v10, v10, Ls;->a:I

    .line 586
    .line 587
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 588
    .line 589
    .line 590
    move-result-object v10

    .line 591
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 592
    .line 593
    .line 594
    goto :goto_8

    .line 595
    :cond_e
    new-instance v6, Ljava/util/ArrayList;

    .line 596
    .line 597
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 598
    .line 599
    .line 600
    move-result v8

    .line 601
    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 602
    .line 603
    .line 604
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 605
    .line 606
    .line 607
    move-result v8

    .line 608
    const/4 v9, 0x0

    .line 609
    :goto_9
    if-ge v9, v8, :cond_f

    .line 610
    .line 611
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 612
    .line 613
    .line 614
    move-result-object v10

    .line 615
    add-int/lit8 v9, v9, 0x1

    .line 616
    .line 617
    check-cast v10, Lr;

    .line 618
    .line 619
    iget v10, v10, Lr;->a:I

    .line 620
    .line 621
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 622
    .line 623
    .line 624
    move-result-object v10

    .line 625
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 626
    .line 627
    .line 628
    goto :goto_9

    .line 629
    :cond_f
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    .line 630
    .line 631
    .line 632
    move-result v4

    .line 633
    if-nez v4, :cond_10

    .line 634
    .line 635
    sget-object v1, Lf0;->v0:Lf0;

    .line 636
    .line 637
    filled-new-array {v0, v6}, [Ljava/lang/Object;

    .line 638
    .line 639
    .line 640
    move-result-object v0

    .line 641
    invoke-virtual {v2, v1, v0}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 642
    .line 643
    .line 644
    return-void

    .line 645
    :cond_10
    const/4 v0, 0x0

    .line 646
    const/4 v15, 0x0

    .line 647
    :goto_a
    invoke-virtual {v7}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 648
    .line 649
    .line 650
    move-result v4

    .line 651
    iget-object v6, v1, Llb;->g:Ljava/util/OptionalInt;

    .line 652
    .line 653
    if-eqz v4, :cond_17

    .line 654
    .line 655
    const/16 v16, 0x1

    .line 656
    .line 657
    add-int/lit8 v0, v0, 0x1

    .line 658
    .line 659
    :try_start_8
    invoke-static {v7}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 660
    .line 661
    .line 662
    move-result-object v4

    .line 663
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    .line 664
    .line 665
    .line 666
    move-result v8

    .line 667
    invoke-virtual {v4}, Ljava/nio/Buffer;->remaining()I

    .line 668
    .line 669
    .line 670
    move-result v9

    .line 671
    new-array v9, v9, [B

    .line 672
    .line 673
    invoke-virtual {v4, v9}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 674
    .line 675
    .line 676
    iget-object v4, v2, Lt;->k:Ljava/util/ArrayList;

    .line 677
    .line 678
    new-instance v10, Lq;

    .line 679
    .line 680
    invoke-direct {v10, v8, v9}, Lq;-><init>(I[B)V

    .line 681
    .line 682
    .line 683
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_8
    .catch Li; {:try_start_8 .. :try_end_8} :catch_c
    .catch Ljava/nio/BufferUnderflowException; {:try_start_8 .. :try_end_8} :catch_c

    .line 684
    .line 685
    .line 686
    const v4, 0x3ba06f8c

    .line 687
    .line 688
    .line 689
    if-ne v8, v4, :cond_12

    .line 690
    .line 691
    :try_start_9
    invoke-static {v9}, Lya;->c([B)Lya;

    .line 692
    .line 693
    .line 694
    move-result-object v4

    .line 695
    iput-object v4, v2, Lt;->n:Lya;
    :try_end_9
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_9} :catch_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9 .. :try_end_9} :catch_8
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_9

    .line 696
    .line 697
    const/4 v9, 0x0

    .line 698
    :try_start_a
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 699
    .line 700
    .line 701
    move-result-object v6
    :try_end_a
    .catch Ljava/lang/SecurityException; {:try_start_a .. :try_end_a} :catch_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_a} :catch_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_9

    .line 702
    :try_start_b
    check-cast v6, Ljava/security/cert/X509Certificate;

    .line 703
    .line 704
    invoke-virtual {v4, v6}, Lya;->b(Ljava/security/cert/X509Certificate;)Lya;

    .line 705
    .line 706
    .line 707
    move-result-object v4

    .line 708
    iget-object v6, v2, Lt;->n:Lya;

    .line 709
    .line 710
    iget-object v6, v6, Lya;->b:Ljava/util/ArrayList;

    .line 711
    .line 712
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 713
    .line 714
    .line 715
    move-result v6

    .line 716
    iget-object v4, v4, Lya;->b:Ljava/util/ArrayList;

    .line 717
    .line 718
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 719
    .line 720
    .line 721
    move-result v4
    :try_end_b
    .catch Ljava/lang/SecurityException; {:try_start_b .. :try_end_b} :catch_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b .. :try_end_b} :catch_8
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_9

    .line 722
    if-eq v6, v4, :cond_11

    .line 723
    .line 724
    const/4 v9, 0x0

    .line 725
    :try_start_c
    new-array v4, v9, [Ljava/lang/Object;
    :try_end_c
    .catch Ljava/lang/SecurityException; {:try_start_c .. :try_end_c} :catch_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_c} :catch_a
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_9

    .line 726
    .line 727
    :try_start_d
    invoke-virtual {v2, v3, v4}, Lt;->f(Lf0;[Ljava/lang/Object;)V
    :try_end_d
    .catch Ljava/lang/SecurityException; {:try_start_d .. :try_end_d} :catch_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d .. :try_end_d} :catch_8
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_9

    .line 728
    .line 729
    .line 730
    goto :goto_b

    .line 731
    :catch_8
    const/4 v9, 0x0

    .line 732
    goto :goto_c

    .line 733
    :cond_11
    :goto_b
    const/4 v6, 0x1

    .line 734
    goto :goto_a

    .line 735
    :catch_9
    :try_start_e
    sget-object v4, Lf0;->y0:Lf0;

    .line 736
    .line 737
    const/4 v9, 0x0

    .line 738
    new-array v6, v9, [Ljava/lang/Object;

    .line 739
    .line 740
    invoke-virtual {v2, v4, v6}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 741
    .line 742
    .line 743
    goto :goto_b

    .line 744
    :catch_a
    :goto_c
    new-array v4, v9, [Ljava/lang/Object;

    .line 745
    .line 746
    invoke-virtual {v2, v3, v4}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 747
    .line 748
    .line 749
    goto :goto_b

    .line 750
    :catch_b
    sget-object v4, Lf0;->x0:Lf0;

    .line 751
    .line 752
    const/4 v9, 0x0

    .line 753
    new-array v6, v9, [Ljava/lang/Object;

    .line 754
    .line 755
    invoke-virtual {v2, v4, v6}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 756
    .line 757
    .line 758
    goto :goto_b

    .line 759
    :cond_12
    const v4, 0x559f8b02

    .line 760
    .line 761
    .line 762
    if-ne v8, v4, :cond_15

    .line 763
    .line 764
    invoke-static {v9}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 765
    .line 766
    .line 767
    move-result-object v4

    .line 768
    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 769
    .line 770
    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 771
    .line 772
    .line 773
    move-result-object v4

    .line 774
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    .line 775
    .line 776
    .line 777
    move-result v4

    .line 778
    invoke-virtual {v6}, Ljava/util/OptionalInt;->isPresent()Z

    .line 779
    .line 780
    .line 781
    move-result v8

    .line 782
    if-eqz v8, :cond_13

    .line 783
    .line 784
    invoke-virtual {v6}, Ljava/util/OptionalInt;->getAsInt()I

    .line 785
    .line 786
    .line 787
    move-result v6

    .line 788
    if-eq v4, v6, :cond_14

    .line 789
    .line 790
    sget-object v8, Lf0;->E0:Lf0;

    .line 791
    .line 792
    new-array v9, v12, [Ljava/lang/Object;

    .line 793
    .line 794
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 795
    .line 796
    .line 797
    move-result-object v4

    .line 798
    const/4 v10, 0x0

    .line 799
    aput-object v4, v9, v10

    .line 800
    .line 801
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 802
    .line 803
    .line 804
    move-result-object v4

    .line 805
    const/16 v16, 0x1

    .line 806
    .line 807
    aput-object v4, v9, v16

    .line 808
    .line 809
    invoke-virtual {v2, v8, v9}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 810
    .line 811
    .line 812
    goto :goto_d

    .line 813
    :cond_13
    sget-object v6, Lf0;->D0:Lf0;

    .line 814
    .line 815
    const/4 v15, 0x1

    .line 816
    new-array v8, v15, [Ljava/lang/Object;

    .line 817
    .line 818
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 819
    .line 820
    .line 821
    move-result-object v4

    .line 822
    const/4 v9, 0x0

    .line 823
    aput-object v4, v8, v9

    .line 824
    .line 825
    invoke-virtual {v2, v6, v8}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 826
    .line 827
    .line 828
    :cond_14
    :goto_d
    const/4 v6, 0x1

    .line 829
    const/4 v15, 0x1

    .line 830
    goto/16 :goto_a

    .line 831
    .line 832
    :cond_15
    const v4, -0x3d594c46

    .line 833
    .line 834
    .line 835
    if-ne v8, v4, :cond_16

    .line 836
    .line 837
    iget v4, v1, Llb;->f:I

    .line 838
    .line 839
    const v6, 0x1b93ad61

    .line 840
    .line 841
    .line 842
    if-eq v4, v6, :cond_11

    .line 843
    .line 844
    sget-object v4, Lf0;->H0:Lf0;

    .line 845
    .line 846
    const/4 v9, 0x0

    .line 847
    new-array v6, v9, [Ljava/lang/Object;

    .line 848
    .line 849
    invoke-virtual {v2, v4, v6}, Lt;->g(Lf0;[Ljava/lang/Object;)V

    .line 850
    .line 851
    .line 852
    goto :goto_b

    .line 853
    :cond_16
    sget-object v4, Lf0;->l0:Lf0;

    .line 854
    .line 855
    const/4 v6, 0x1

    .line 856
    new-array v9, v6, [Ljava/lang/Object;

    .line 857
    .line 858
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 859
    .line 860
    .line 861
    move-result-object v8

    .line 862
    const/4 v10, 0x0

    .line 863
    aput-object v8, v9, v10

    .line 864
    .line 865
    invoke-virtual {v2, v4, v9}, Lt;->g(Lf0;[Ljava/lang/Object;)V
    :try_end_e
    .catch Li; {:try_start_e .. :try_end_e} :catch_c
    .catch Ljava/nio/BufferUnderflowException; {:try_start_e .. :try_end_e} :catch_c

    .line 866
    .line 867
    .line 868
    goto/16 :goto_a

    .line 869
    .line 870
    :catch_c
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 871
    .line 872
    .line 873
    move-result-object v0

    .line 874
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 875
    .line 876
    .line 877
    move-result-object v0

    .line 878
    sget-object v1, Lf0;->f0:Lf0;

    .line 879
    .line 880
    invoke-virtual {v2, v1, v0}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 881
    .line 882
    .line 883
    return-void

    .line 884
    :cond_17
    invoke-virtual {v6}, Ljava/util/OptionalInt;->isPresent()Z

    .line 885
    .line 886
    .line 887
    move-result v0

    .line 888
    if-eqz v0, :cond_18

    .line 889
    .line 890
    if-nez v15, :cond_18

    .line 891
    .line 892
    invoke-virtual {v6}, Ljava/util/OptionalInt;->getAsInt()I

    .line 893
    .line 894
    .line 895
    move-result v0

    .line 896
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 897
    .line 898
    .line 899
    move-result-object v0

    .line 900
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 901
    .line 902
    .line 903
    move-result-object v0

    .line 904
    sget-object v1, Lf0;->F0:Lf0;

    .line 905
    .line 906
    invoke-virtual {v2, v1, v0}, Lt;->g(Lf0;[Ljava/lang/Object;)V

    .line 907
    .line 908
    .line 909
    :cond_18
    return-void

    .line 910
    :catch_d
    move-exception v0

    .line 911
    :try_start_f
    new-instance v1, Lp;

    .line 912
    .line 913
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 914
    .line 915
    .line 916
    move-result-object v0

    .line 917
    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 918
    .line 919
    .line 920
    throw v1
    :try_end_f
    .catch Lp; {:try_start_f .. :try_end_f} :catch_e

    .line 921
    :catch_e
    sget-object v0, Lf0;->q0:Lf0;

    .line 922
    .line 923
    const/4 v9, 0x0

    .line 924
    new-array v1, v9, [Ljava/lang/Object;

    .line 925
    .line 926
    invoke-virtual {v2, v0, v1}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 927
    .line 928
    .line 929
    return-void
.end method

.method public final b()Lu;
    .locals 14

    .line 1
    iget v0, p0, Llb;->f:I

    .line 2
    .line 3
    iget-object v1, p0, Llb;->b:Lz;

    .line 4
    .line 5
    iget-object v2, p0, Llb;->c:Lu;

    .line 6
    .line 7
    iget-object v3, v2, Lu;->g:Ljava/util/ArrayList;

    .line 8
    .line 9
    iget-object v4, p0, Llb;->a:Lt7;

    .line 10
    .line 11
    :try_start_0
    invoke-static {v4, v1, v0}, Lc5;->f(Lt7;Lz;I)Lwa;

    .line 12
    .line 13
    .line 14
    move-result-object v5
    :try_end_0
    .catch Lxa; {:try_start_0 .. :try_end_0} :catch_5

    .line 15
    iget-object v6, v5, Lwa;->a:Ljava/nio/ByteBuffer;

    .line 16
    .line 17
    iput-object v6, p0, Llb;->h:Ljava/nio/ByteBuffer;

    .line 18
    .line 19
    const-wide/16 v6, 0x0

    .line 20
    .line 21
    iget-wide v8, v5, Lwa;->b:J

    .line 22
    .line 23
    invoke-virtual {v4, v6, v7, v8, v9}, Lt7;->e(JJ)Lo7;

    .line 24
    .line 25
    .line 26
    move-result-object v6

    .line 27
    iget-wide v7, v5, Lwa;->c:J

    .line 28
    .line 29
    iget-wide v9, v5, Lwa;->d:J

    .line 30
    .line 31
    sub-long/2addr v9, v7

    .line 32
    invoke-virtual {v4, v7, v8, v9, v10}, Lt7;->e(JJ)Lo7;

    .line 33
    .line 34
    .line 35
    move-result-object v7

    .line 36
    iget-object v5, v5, Lwa;->e:Ljava/nio/ByteBuffer;

    .line 37
    .line 38
    const/4 v8, 0x0

    .line 39
    :try_start_1
    iget-object v9, p0, Llb;->h:Ljava/nio/ByteBuffer;
    :try_end_1
    .catch Li; {:try_start_1 .. :try_end_1} :catch_3

    .line 40
    .line 41
    if-nez v9, :cond_0

    .line 42
    .line 43
    :try_start_2
    invoke-static {v4, v1, v0}, Lc5;->f(Lt7;Lz;I)Lwa;

    .line 44
    .line 45
    .line 46
    move-result-object v0
    :try_end_2
    .catch Lxa; {:try_start_2 .. :try_end_2} :catch_0
    .catch Li; {:try_start_2 .. :try_end_2} :catch_3

    .line 47
    :try_start_3
    iget-object v9, v0, Lwa;->a:Ljava/nio/ByteBuffer;

    .line 48
    .line 49
    iput-object v9, p0, Llb;->h:Ljava/nio/ByteBuffer;

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :catch_0
    move-exception v0

    .line 53
    new-instance v1, Lv;

    .line 54
    .line 55
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    throw v1

    .line 63
    :cond_0
    :goto_0
    invoke-static {v9}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 64
    .line 65
    .line 66
    move-result-object v0
    :try_end_3
    .catch Li; {:try_start_3 .. :try_end_3} :catch_3

    .line 67
    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 68
    .line 69
    .line 70
    move-result v1

    .line 71
    if-nez v1, :cond_1

    .line 72
    .line 73
    sget-object v0, Lf0;->g0:Lf0;

    .line 74
    .line 75
    new-array v1, v8, [Ljava/lang/Object;

    .line 76
    .line 77
    invoke-virtual {v2, v0, v1}, Lu;->f(Lf0;[Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    goto :goto_2

    .line 81
    :cond_1
    :try_start_4
    const-string v1, "X.509"

    .line 82
    .line 83
    invoke-static {v1}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    .line 84
    .line 85
    .line 86
    move-result-object v1
    :try_end_4
    .catch Ljava/security/cert/CertificateException; {:try_start_4 .. :try_end_4} :catch_2

    .line 87
    move v4, v8

    .line 88
    :goto_1
    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 89
    .line 90
    .line 91
    move-result v9

    .line 92
    if-eqz v9, :cond_2

    .line 93
    .line 94
    add-int/lit8 v9, v4, 0x1

    .line 95
    .line 96
    new-instance v10, Lt;

    .line 97
    .line 98
    invoke-direct {v10}, Lt;-><init>()V

    .line 99
    .line 100
    .line 101
    iput v4, v10, Lj;->a:I

    .line 102
    .line 103
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    :try_start_5
    invoke-static {v0}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 107
    .line 108
    .line 109
    move-result-object v4

    .line 110
    invoke-virtual {p0, v4, v1, v10}, Llb;->a(Ljava/nio/ByteBuffer;Ljava/security/cert/CertificateFactory;Lt;)V
    :try_end_5
    .catch Li; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/nio/BufferUnderflowException; {:try_start_5 .. :try_end_5} :catch_1

    .line 111
    .line 112
    .line 113
    move v4, v9

    .line 114
    goto :goto_1

    .line 115
    :catch_1
    sget-object v0, Lf0;->a0:Lf0;

    .line 116
    .line 117
    new-array v1, v8, [Ljava/lang/Object;

    .line 118
    .line 119
    invoke-virtual {v10, v0, v1}, Lt;->f(Lf0;[Ljava/lang/Object;)V

    .line 120
    .line 121
    .line 122
    goto :goto_2

    .line 123
    :catch_2
    move-exception p0

    .line 124
    new-instance v0, Ljava/lang/RuntimeException;

    .line 125
    .line 126
    const-string v1, "Failed to obtain X.509 CertificateFactory"

    .line 127
    .line 128
    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 129
    .line 130
    .line 131
    throw v0

    .line 132
    :catch_3
    sget-object v0, Lf0;->Z:Lf0;

    .line 133
    .line 134
    new-array v1, v8, [Ljava/lang/Object;

    .line 135
    .line 136
    invoke-virtual {v2, v0, v1}, Lu;->f(Lf0;[Ljava/lang/Object;)V

    .line 137
    .line 138
    .line 139
    :cond_2
    :goto_2
    invoke-virtual {v2}, Lu;->a()Z

    .line 140
    .line 141
    .line 142
    move-result v0

    .line 143
    if-eqz v0, :cond_3

    .line 144
    .line 145
    goto/16 :goto_9

    .line 146
    .line 147
    :cond_3
    sget v0, Loa;->a:I

    .line 148
    .line 149
    iget-object v0, p0, Llb;->d:Ljava/util/Set;

    .line 150
    .line 151
    invoke-static {v6, v7, v5, v0, v2}, Lb5;->s(Lo7;Lo7;Ljava/nio/ByteBuffer;Ljava/util/Set;Lu;)V

    .line 152
    .line 153
    .line 154
    new-instance v0, Ljava/util/TreeMap;

    .line 155
    .line 156
    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 157
    .line 158
    .line 159
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 160
    .line 161
    .line 162
    move-result v1

    .line 163
    move v4, v8

    .line 164
    :goto_3
    if-ge v4, v1, :cond_4

    .line 165
    .line 166
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    move-result-object v5

    .line 170
    add-int/lit8 v4, v4, 0x1

    .line 171
    .line 172
    check-cast v5, Lt;

    .line 173
    .line 174
    iget v6, v5, Lt;->m:I

    .line 175
    .line 176
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 177
    .line 178
    .line 179
    move-result-object v6

    .line 180
    invoke-virtual {v0, v6, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    goto :goto_3

    .line 184
    :cond_4
    new-instance v1, Ljava/util/ArrayList;

    .line 185
    .line 186
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 187
    .line 188
    .line 189
    move-result v3

    .line 190
    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 191
    .line 192
    .line 193
    invoke-virtual {v0}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    .line 194
    .line 195
    .line 196
    move-result-object v0

    .line 197
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 198
    .line 199
    .line 200
    move-result-object v0

    .line 201
    move v3, v8

    .line 202
    move v4, v3

    .line 203
    move v5, v4

    .line 204
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 205
    .line 206
    .line 207
    move-result v6

    .line 208
    sget-object v7, Lf0;->C0:Lf0;

    .line 209
    .line 210
    const/4 v9, 0x1

    .line 211
    if-eqz v6, :cond_a

    .line 212
    .line 213
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 214
    .line 215
    .line 216
    move-result-object v6

    .line 217
    check-cast v6, Lt;

    .line 218
    .line 219
    iget v10, v6, Lt;->l:I

    .line 220
    .line 221
    iget v11, v6, Lt;->m:I

    .line 222
    .line 223
    if-nez v3, :cond_5

    .line 224
    .line 225
    move v3, v10

    .line 226
    goto :goto_5

    .line 227
    :cond_5
    add-int/lit8 v12, v4, 0x1

    .line 228
    .line 229
    if-eq v10, v12, :cond_7

    .line 230
    .line 231
    if-ne v10, v4, :cond_6

    .line 232
    .line 233
    iget-object v10, v6, Lt;->k:Ljava/util/ArrayList;

    .line 234
    .line 235
    invoke-interface {v10}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 236
    .line 237
    .line 238
    move-result-object v10

    .line 239
    new-instance v12, Lc0;

    .line 240
    .line 241
    const/4 v13, 0x4

    .line 242
    invoke-direct {v12, v13}, Lc0;-><init>(B)V

    .line 243
    .line 244
    .line 245
    invoke-interface {v10, v12}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    .line 246
    .line 247
    .line 248
    move-result-object v10

    .line 249
    new-instance v12, Ll0;

    .line 250
    .line 251
    invoke-direct {v12, v9}, Ll0;-><init>(B)V

    .line 252
    .line 253
    .line 254
    invoke-interface {v10, v12}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    .line 255
    .line 256
    .line 257
    move-result v10

    .line 258
    if-nez v10, :cond_7

    .line 259
    .line 260
    :cond_6
    sget-object v0, Lf0;->A0:Lf0;

    .line 261
    .line 262
    new-array v5, v8, [Ljava/lang/Object;

    .line 263
    .line 264
    invoke-virtual {v2, v0, v5}, Lu;->f(Lf0;[Ljava/lang/Object;)V

    .line 265
    .line 266
    .line 267
    goto :goto_6

    .line 268
    :cond_7
    :goto_5
    iget-object v4, v6, Lt;->n:Lya;

    .line 269
    .line 270
    if-eqz v4, :cond_9

    .line 271
    .line 272
    iget-object v4, v4, Lya;->b:Ljava/util/ArrayList;

    .line 273
    .line 274
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 275
    .line 276
    .line 277
    move-result v4

    .line 278
    if-ge v4, v5, :cond_8

    .line 279
    .line 280
    new-array v0, v8, [Ljava/lang/Object;

    .line 281
    .line 282
    invoke-virtual {v2, v7, v0}, Lu;->f(Lf0;[Ljava/lang/Object;)V

    .line 283
    .line 284
    .line 285
    move v4, v11

    .line 286
    goto :goto_6

    .line 287
    :cond_8
    iget-object v5, v6, Lt;->n:Lya;

    .line 288
    .line 289
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 290
    .line 291
    .line 292
    move v5, v4

    .line 293
    :cond_9
    move v4, v11

    .line 294
    goto :goto_4

    .line 295
    :cond_a
    :goto_6
    iget v0, p0, Llb;->e:I

    .line 296
    .line 297
    if-gt v3, v0, :cond_c

    .line 298
    .line 299
    iget-object p0, p0, Llb;->g:Ljava/util/OptionalInt;

    .line 300
    .line 301
    invoke-virtual {p0}, Ljava/util/OptionalInt;->isPresent()Z

    .line 302
    .line 303
    .line 304
    move-result v0

    .line 305
    if-eqz v0, :cond_b

    .line 306
    .line 307
    invoke-virtual {p0}, Ljava/util/OptionalInt;->getAsInt()I

    .line 308
    .line 309
    .line 310
    move-result p0

    .line 311
    sub-int/2addr p0, v9

    .line 312
    goto :goto_7

    .line 313
    :cond_b
    const p0, 0x7fffffff

    .line 314
    .line 315
    .line 316
    :goto_7
    if-ge v4, p0, :cond_d

    .line 317
    .line 318
    :cond_c
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 319
    .line 320
    .line 321
    move-result-object p0

    .line 322
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 323
    .line 324
    .line 325
    move-result-object v0

    .line 326
    filled-new-array {p0, v0}, [Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    move-result-object p0

    .line 330
    sget-object v0, Lf0;->B0:Lf0;

    .line 331
    .line 332
    invoke-virtual {v2, v0, p0}, Lu;->f(Lf0;[Ljava/lang/Object;)V

    .line 333
    .line 334
    .line 335
    :cond_d
    :try_start_6
    invoke-static {v1}, Lya;->a(Ljava/util/ArrayList;)Lya;

    .line 336
    .line 337
    .line 338
    move-result-object p0

    .line 339
    iput-object p0, v2, Lu;->f:Lya;
    :try_end_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_4

    .line 340
    .line 341
    goto :goto_8

    .line 342
    :catch_4
    new-array p0, v8, [Ljava/lang/Object;

    .line 343
    .line 344
    invoke-virtual {v2, v7, p0}, Lu;->f(Lf0;[Ljava/lang/Object;)V

    .line 345
    .line 346
    .line 347
    :goto_8
    invoke-virtual {v2}, Lu;->a()Z

    .line 348
    .line 349
    .line 350
    move-result p0

    .line 351
    if-nez p0, :cond_e

    .line 352
    .line 353
    iput-boolean v9, v2, Lf;->b:Z

    .line 354
    .line 355
    :cond_e
    :goto_9
    return-object v2

    .line 356
    :catch_5
    move-exception p0

    .line 357
    new-instance v0, Lv;

    .line 358
    .line 359
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 360
    .line 361
    .line 362
    move-result-object p0

    .line 363
    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 364
    .line 365
    .line 366
    throw v0
.end method
