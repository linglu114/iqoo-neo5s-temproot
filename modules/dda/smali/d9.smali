.class public final Ld9;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static final synthetic a:I


# direct methods
.method private static constructor <clinit>()V
    .locals 2

    .line 1
    const-wide v0, -0x7281fffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public static a(Landroid/net/LocalSocket;)V
    .locals 8

    .line 1
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-ltz v2, :cond_10

    .line 12
    .line 13
    const/4 v3, 0x1

    .line 14
    if-eq v2, v3, :cond_f

    .line 15
    .line 16
    const/4 v4, 0x2

    .line 17
    const/4 v5, 0x0

    .line 18
    const/4 v6, 0x0

    .line 19
    if-eq v2, v4, :cond_c

    .line 20
    .line 21
    const/4 v4, 0x4

    .line 22
    if-eq v2, v4, :cond_4

    .line 23
    .line 24
    const/4 v5, 0x5

    .line 25
    if-eq v2, v5, :cond_2

    .line 26
    .line 27
    const/4 v1, 0x6

    .line 28
    if-ne v2, v1, :cond_1

    .line 29
    .line 30
    invoke-virtual {p0}, Landroid/net/LocalSocket;->getPeerCredentials()Landroid/net/Credentials;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-virtual {v0}, Landroid/net/Credentials;->getUid()I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-nez v0, :cond_0

    .line 39
    .line 40
    invoke-static {v3}, Lk7;->t(Z)Lk7;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    iget-boolean v0, v0, Lk7;->g:Z

    .line 45
    .line 46
    if-eqz v0, :cond_0

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_0
    move v3, v6

    .line 50
    :goto_0
    invoke-virtual {p0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write(I)V

    .line 55
    .line 56
    .line 57
    return-void

    .line 58
    :cond_1
    new-instance p0, Ljava/io/IOException;

    .line 59
    .line 60
    const-wide v3, -0x71e4fffffc05L

    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    new-instance v1, Ljava/lang/StringBuilder;

    .line 70
    .line 71
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    throw p0

    .line 85
    :cond_2
    :try_start_0
    invoke-virtual {p0}, Landroid/net/LocalSocket;->getPeerCredentials()Landroid/net/Credentials;

    .line 86
    .line 87
    .line 88
    move-result-object v2

    .line 89
    invoke-virtual {v2}, Landroid/net/Credentials;->getUid()I

    .line 90
    .line 91
    .line 92
    move-result v5

    .line 93
    if-eqz v5, :cond_3

    .line 94
    .line 95
    const-wide v1, -0x71fdfffffc05L

    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v1

    .line 104
    const-wide v5, -0x720bfffffc05L

    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v2

    .line 113
    invoke-static {v4, v1, v2}, Lf;->c(ILjava/lang/String;Ljava/lang/String;)Lf;

    .line 114
    .line 115
    .line 116
    move-result-object v1

    .line 117
    goto :goto_1

    .line 118
    :catchall_0
    move-exception v1

    .line 119
    goto :goto_2

    .line 120
    :cond_3
    invoke-static {v1}, Ln1;->d(Ljava/io/InputStream;)[Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v1

    .line 124
    invoke-virtual {v2}, Landroid/net/Credentials;->getPid()I

    .line 125
    .line 126
    .line 127
    move-result v2

    .line 128
    invoke-static {v1, v2}, Lab;->j([Ljava/lang/String;I)Lf;

    .line 129
    .line 130
    .line 131
    move-result-object v1

    .line 132
    :goto_1
    invoke-virtual {p0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    .line 133
    .line 134
    .line 135
    move-result-object v2

    .line 136
    invoke-static {v2, v1}, Ln1;->k(Ljava/io/OutputStream;Lf;)V

    .line 137
    .line 138
    .line 139
    iget-boolean v1, v1, Lf;->b:Z

    .line 140
    .line 141
    if-eqz v1, :cond_b

    .line 142
    .line 143
    new-instance v1, Ljava/lang/Thread;

    .line 144
    .line 145
    new-instance v2, Lc9;

    .line 146
    .line 147
    invoke-direct {v2, v3}, Lc9;-><init>(B)V

    .line 148
    .line 149
    .line 150
    const-wide v3, -0x7230fffffc05L

    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v3

    .line 159
    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 160
    .line 161
    .line 162
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 163
    .line 164
    .line 165
    return-void

    .line 166
    :goto_2
    :try_start_1
    invoke-virtual {p0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    .line 167
    .line 168
    .line 169
    move-result-object p0

    .line 170
    const-wide v2, -0x723cfffffc05L

    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object v0

    .line 179
    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object v1

    .line 183
    const/4 v2, 0x3

    .line 184
    invoke-static {v2, v0, v1}, Lf;->c(ILjava/lang/String;Ljava/lang/String;)Lf;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    invoke-static {p0, v0}, Ln1;->k(Ljava/io/OutputStream;Lf;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 189
    .line 190
    .line 191
    goto/16 :goto_7

    .line 192
    .line 193
    :cond_4
    invoke-static {v1}, Ld9;->c(Ljava/io/InputStream;)Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object v0

    .line 197
    invoke-static {v1}, Ld9;->b(Ljava/io/InputStream;)I

    .line 198
    .line 199
    .line 200
    move-result v1

    .line 201
    invoke-static {v3}, Lk7;->t(Z)Lk7;

    .line 202
    .line 203
    .line 204
    move-result-object v2

    .line 205
    new-instance v3, Lh7;

    .line 206
    .line 207
    invoke-direct {v3, v0, v1}, Lh7;-><init>(Ljava/lang/String;I)V

    .line 208
    .line 209
    .line 210
    invoke-virtual {v2, v3, v5}, Lk7;->G(Lh7;Landroid/os/IBinder;)Z

    .line 211
    .line 212
    .line 213
    move-result v3

    .line 214
    if-eqz v3, :cond_5

    .line 215
    .line 216
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 217
    .line 218
    goto :goto_3

    .line 219
    :cond_5
    iget v3, v2, Lk7;->j:I

    .line 220
    .line 221
    if-ne v1, v3, :cond_6

    .line 222
    .line 223
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 224
    .line 225
    goto :goto_3

    .line 226
    :cond_6
    invoke-virtual {v2}, Lk7;->n()V

    .line 227
    .line 228
    .line 229
    iget-object v2, v2, Lk7;->s:Ljava/util/concurrent/ConcurrentHashMap;

    .line 230
    .line 231
    new-instance v3, Lh7;

    .line 232
    .line 233
    invoke-direct {v3, v0, v1}, Lh7;-><init>(Ljava/lang/String;I)V

    .line 234
    .line 235
    .line 236
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 237
    .line 238
    invoke-virtual {v2, v3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    .line 240
    .line 241
    move-result-object v0

    .line 242
    check-cast v0, Ljava/util/List;

    .line 243
    .line 244
    :goto_3
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 245
    .line 246
    .line 247
    move-result-object v1

    .line 248
    move v2, v6

    .line 249
    :cond_7
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 250
    .line 251
    .line 252
    move-result v3

    .line 253
    if-eqz v3, :cond_8

    .line 254
    .line 255
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 256
    .line 257
    .line 258
    move-result-object v3

    .line 259
    check-cast v3, Lt9;

    .line 260
    .line 261
    iget-object v3, v3, Lt9;->e:Lna;

    .line 262
    .line 263
    if-eqz v3, :cond_7

    .line 264
    .line 265
    iget-object v3, v3, Lna;->c:Ljava/util/ArrayList;

    .line 266
    .line 267
    if-eqz v3, :cond_7

    .line 268
    .line 269
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 270
    .line 271
    .line 272
    move-result v3

    .line 273
    add-int/2addr v2, v3

    .line 274
    goto :goto_4

    .line 275
    :cond_8
    invoke-virtual {p0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    .line 276
    .line 277
    .line 278
    move-result-object p0

    .line 279
    invoke-static {p0, v2}, Ld9;->d(Ljava/io/OutputStream;I)V

    .line 280
    .line 281
    .line 282
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 283
    .line 284
    .line 285
    move-result-object v0

    .line 286
    :cond_9
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 287
    .line 288
    .line 289
    move-result v1

    .line 290
    if-eqz v1, :cond_b

    .line 291
    .line 292
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 293
    .line 294
    .line 295
    move-result-object v1

    .line 296
    check-cast v1, Lt9;

    .line 297
    .line 298
    iget-object v2, v1, Lt9;->e:Lna;

    .line 299
    .line 300
    if-eqz v2, :cond_9

    .line 301
    .line 302
    iget-object v2, v2, Lna;->c:Ljava/util/ArrayList;

    .line 303
    .line 304
    if-nez v2, :cond_a

    .line 305
    .line 306
    goto :goto_5

    .line 307
    :cond_a
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 308
    .line 309
    .line 310
    move-result v3

    .line 311
    move v4, v6

    .line 312
    :goto_6
    if-ge v4, v3, :cond_9

    .line 313
    .line 314
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 315
    .line 316
    .line 317
    move-result-object v5

    .line 318
    add-int/lit8 v4, v4, 0x1

    .line 319
    .line 320
    check-cast v5, Ljava/lang/String;

    .line 321
    .line 322
    iget-object v7, v1, Lt9;->a:Ljava/lang/String;

    .line 323
    .line 324
    invoke-static {p0, v7}, Ld9;->e(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 325
    .line 326
    .line 327
    iget-object v7, v1, Lt9;->d:Ljava/lang/String;

    .line 328
    .line 329
    invoke-static {p0, v7}, Ld9;->e(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 330
    .line 331
    .line 332
    invoke-static {p0, v5}, Ld9;->e(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 333
    .line 334
    .line 335
    goto :goto_6

    .line 336
    :catchall_1
    :cond_b
    :goto_7
    return-void

    .line 337
    :cond_c
    invoke-static {v1}, Ld9;->c(Ljava/io/InputStream;)Ljava/lang/String;

    .line 338
    .line 339
    .line 340
    move-result-object v0

    .line 341
    invoke-static {v1}, Ld9;->b(Ljava/io/InputStream;)I

    .line 342
    .line 343
    .line 344
    move-result v2

    .line 345
    invoke-static {v1}, Ld9;->b(Ljava/io/InputStream;)I

    .line 346
    .line 347
    .line 348
    move-result v4

    .line 349
    invoke-static {v1}, Ld9;->b(Ljava/io/InputStream;)I

    .line 350
    .line 351
    .line 352
    move-result v1

    .line 353
    invoke-static {v1}, Lorg/lsposed/lspd/service/Dex2OatService;->b(I)V

    .line 354
    .line 355
    .line 356
    invoke-virtual {p0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    .line 357
    .line 358
    .line 359
    move-result-object p0

    .line 360
    sget-object v1, Lua;->d:Lv8;

    .line 361
    .line 362
    invoke-virtual {v1, v4, v2, v0}, Lv8;->v(IILjava/lang/String;)Z

    .line 363
    .line 364
    .line 365
    move-result v1

    .line 366
    if-nez v1, :cond_e

    .line 367
    .line 368
    sget-object v1, Lua;->d:Lv8;

    .line 369
    .line 370
    invoke-virtual {v1, v4, v2}, Lv8;->u(II)Z

    .line 371
    .line 372
    .line 373
    move-result v1

    .line 374
    if-nez v1, :cond_e

    .line 375
    .line 376
    invoke-static {v3}, Lk7;->t(Z)Lk7;

    .line 377
    .line 378
    .line 379
    move-result-object v1

    .line 380
    new-instance v4, Lh7;

    .line 381
    .line 382
    invoke-direct {v4, v0, v2}, Lh7;-><init>(Ljava/lang/String;I)V

    .line 383
    .line 384
    .line 385
    invoke-virtual {v1, v4, v5}, Lk7;->G(Lh7;Landroid/os/IBinder;)Z

    .line 386
    .line 387
    .line 388
    move-result v0

    .line 389
    if-nez v0, :cond_d

    .line 390
    .line 391
    goto :goto_8

    .line 392
    :cond_d
    invoke-virtual {p0, v6}, Ljava/io/OutputStream;->write(I)V

    .line 393
    .line 394
    .line 395
    return-void

    .line 396
    :cond_e
    :goto_8
    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write(I)V

    .line 397
    .line 398
    .line 399
    sget v0, Lj1;->a:I

    .line 400
    .line 401
    invoke-static {p0, v0}, Ld9;->d(Ljava/io/OutputStream;I)V

    .line 402
    .line 403
    .line 404
    return-void

    .line 405
    :cond_f
    sget-object v0, Lua;->e:Lorg/lsposed/lspd/service/LSPSystemServerService;

    .line 406
    .line 407
    invoke-virtual {v0}, Lorg/lsposed/lspd/service/LSPSystemServerService;->d()V

    .line 408
    .line 409
    .line 410
    invoke-virtual {p0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    .line 411
    .line 412
    .line 413
    move-result-object p0

    .line 414
    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write(I)V

    .line 415
    .line 416
    .line 417
    sget v0, Lj1;->a:I

    .line 418
    .line 419
    invoke-static {p0, v0}, Ld9;->d(Ljava/io/OutputStream;I)V

    .line 420
    .line 421
    .line 422
    return-void

    .line 423
    :cond_10
    new-instance p0, Ljava/io/EOFException;

    .line 424
    .line 425
    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    .line 426
    .line 427
    .line 428
    throw p0
.end method

.method public static b(Ljava/io/InputStream;)I
    .locals 4

    .line 1
    const/4 v0, 0x4

    .line 2
    new-array v1, v0, [B

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    :goto_0
    if-ge v2, v0, :cond_1

    .line 6
    .line 7
    rsub-int/lit8 v3, v2, 0x4

    .line 8
    .line 9
    invoke-virtual {p0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    if-ltz v3, :cond_0

    .line 14
    .line 15
    add-int/2addr v2, v3

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    .line 18
    .line 19
    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    .line 20
    .line 21
    .line 22
    throw p0

    .line 23
    :cond_1
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    return p0
.end method

.method public static c(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 5

    .line 1
    invoke-static {p0}, Ld9;->b(Ljava/io/InputStream;)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-ltz v0, :cond_2

    .line 6
    .line 7
    new-instance v1, Ljava/lang/String;

    .line 8
    .line 9
    new-array v2, v0, [B

    .line 10
    .line 11
    const/4 v3, 0x0

    .line 12
    :goto_0
    if-ge v3, v0, :cond_1

    .line 13
    .line 14
    sub-int v4, v0, v3

    .line 15
    .line 16
    invoke-virtual {p0, v2, v3, v4}, Ljava/io/InputStream;->read([BII)I

    .line 17
    .line 18
    .line 19
    move-result v4

    .line 20
    if-ltz v4, :cond_0

    .line 21
    .line 22
    add-int/2addr v3, v4

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    .line 25
    .line 26
    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    .line 27
    .line 28
    .line 29
    throw p0

    .line 30
    :cond_1
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 31
    .line 32
    invoke-direct {v1, v2, p0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 33
    .line 34
    .line 35
    return-object v1

    .line 36
    :cond_2
    new-instance p0, Ljava/io/IOException;

    .line 37
    .line 38
    const-wide v1, -0x724bfffffc05L

    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 44
    .line 45
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    new-instance v2, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    throw p0
.end method

.method public static d(Ljava/io/OutputStream;I)V
    .locals 2

    .line 1
    const/4 v0, 0x4

    .line 2
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static e(Ljava/io/OutputStream;Ljava/lang/String;)V
    .locals 2

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 4
    .line 5
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    array-length v0, p1

    .line 10
    invoke-static {p0, v0}, Ld9;->d(Ljava/io/OutputStream;I)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 18
    .line 19
    const-wide v0, -0x726efffffc05L

    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    sget-object p1, Lab;->a:[Ljava/lang/String;

    .line 25
    .line 26
    invoke-static {v0, v1, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    throw p0
.end method
