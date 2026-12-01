.class public abstract Lt3;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final A:Ljava/lang/String;

.field public B:Ljava/lang/Object;

.field public final C:Z

.field public D:Le4;

.field public E:Z

.field public final F:Lv4;

.field public final G:Lz3;

.field public final H:Ld4;

.field public final I:Lb4;

.field public final J:Lt5;

.field public K:Lr5;

.field public L:Ljava/util/ArrayList;

.field public M:Ljava/util/ArrayList;

.field public N:Ljava/lang/String;

.field public final O:Ljava/util/ArrayList;

.field public final P:Ljava/util/TreeMap;

.field public final a:Z

.field public final b:Lt3;

.field public final c:Z

.field public final d:Ljava/lang/String;

.field public final e:Z

.field public final f:[Ljava/lang/String;

.field public final g:Ljava/lang/String;

.field public final h:Lg3;

.field public i:Li4;

.field public j:Lw3;

.field public k:Lr3;

.field public final l:Ljava/lang/Object;

.field public m:Z

.field public n:Z

.field public final o:Z

.field public final p:Z

.field public final q:Ljava/lang/String;

.field public final r:Ljava/lang/String;

.field public final s:Ljava/lang/String;

.field public final t:Lu4;

.field public final u:[Lj3;

.field public final v:Ljava/lang/Iterable;

.field public final w:Ld5;

.field public final x:Ljava/lang/String;

.field public final y:Ljava/lang/String;

.field public final z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ls3;)V
    .locals 12

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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
    new-instance v0, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lt3;->O:Ljava/util/ArrayList;

    .line 24
    .line 25
    new-instance v0, Ljava/util/TreeMap;

    .line 26
    .line 27
    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Lt3;->P:Ljava/util/TreeMap;

    .line 31
    .line 32
    iget-object v0, p1, Ls3;->a:Ljava/lang/Object;

    .line 33
    .line 34
    iget-object v1, p1, Ls3;->z:Ljava/lang/Iterable;

    .line 35
    .line 36
    iget-object v2, p1, Ls3;->u:Ljava/lang/String;

    .line 37
    .line 38
    iget-object v3, p1, Ls3;->F:Lt5;

    .line 39
    .line 40
    iget-object v4, p1, Ls3;->o:Lt3;

    .line 41
    .line 42
    iput-object v0, p0, Lt3;->l:Ljava/lang/Object;

    .line 43
    .line 44
    iget-object v0, p1, Ls3;->c:[Ljava/lang/String;

    .line 45
    .line 46
    const/4 v5, 0x0

    .line 47
    if-nez v0, :cond_0

    .line 48
    .line 49
    new-array v0, v5, [Ljava/lang/String;

    .line 50
    .line 51
    :cond_0
    iput-object v0, p0, Lt3;->f:[Ljava/lang/String;

    .line 52
    .line 53
    iget-object v0, p1, Ls3;->d:Ljava/lang/String;

    .line 54
    .line 55
    iput-object v0, p0, Lt3;->g:Ljava/lang/String;

    .line 56
    .line 57
    iget-object v0, p1, Ls3;->l:Ljava/lang/String;

    .line 58
    .line 59
    const-string v6, ""

    .line 60
    .line 61
    if-nez v0, :cond_1

    .line 62
    .line 63
    move-object v0, v6

    .line 64
    :cond_1
    iput-object v0, p0, Lt3;->r:Ljava/lang/String;

    .line 65
    .line 66
    iget-object v0, p1, Ls3;->m:Ljava/lang/String;

    .line 67
    .line 68
    if-nez v0, :cond_2

    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_2
    move-object v6, v0

    .line 72
    :goto_0
    iput-object v6, p0, Lt3;->s:Ljava/lang/String;

    .line 73
    .line 74
    iget-object v0, p1, Ls3;->j:Ljava/lang/String;

    .line 75
    .line 76
    invoke-static {v0}, Lz5;->f(Ljava/lang/String;)Z

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    if-eqz v0, :cond_3

    .line 81
    .line 82
    const-string v0, "PARAM"

    .line 83
    .line 84
    goto :goto_1

    .line 85
    :cond_3
    iget-object v0, p1, Ls3;->j:Ljava/lang/String;

    .line 86
    .line 87
    :goto_1
    iput-object v0, p0, Lt3;->d:Ljava/lang/String;

    .line 88
    .line 89
    iget-boolean v0, p1, Ls3;->k:Z

    .line 90
    .line 91
    iput-boolean v0, p0, Lt3;->e:Z

    .line 92
    .line 93
    iget-object v0, p1, Ls3;->t:[Lj3;

    .line 94
    .line 95
    if-nez v0, :cond_4

    .line 96
    .line 97
    new-array v0, v5, [Lj3;

    .line 98
    .line 99
    :cond_4
    iput-object v0, p0, Lt3;->u:[Lj3;

    .line 100
    .line 101
    iget-object v0, p1, Ls3;->A:Ld5;

    .line 102
    .line 103
    if-eqz v0, :cond_5

    .line 104
    .line 105
    goto :goto_2

    .line 106
    :cond_5
    new-instance v0, Ld5;

    .line 107
    .line 108
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 109
    .line 110
    .line 111
    :goto_2
    iput-object v0, p0, Lt3;->w:Ld5;

    .line 112
    .line 113
    iget-object v0, p1, Ls3;->y:Lg3;

    .line 114
    .line 115
    if-nez v0, :cond_6

    .line 116
    .line 117
    sget-object v0, Lg3;->c:Lg3;

    .line 118
    .line 119
    :cond_6
    iput-object v0, p0, Lt3;->h:Lg3;

    .line 120
    .line 121
    iget-boolean v0, p1, Ls3;->n:Z

    .line 122
    .line 123
    iput-boolean v0, p0, Lt3;->c:Z

    .line 124
    .line 125
    iget-boolean v0, p1, Ls3;->p:Z

    .line 126
    .line 127
    iput-boolean v0, p0, Lt3;->a:Z

    .line 128
    .line 129
    if-nez v4, :cond_7

    .line 130
    .line 131
    sget-object v0, Lt5;->b:Lt5;

    .line 132
    .line 133
    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    move-result v0

    .line 137
    if-eqz v0, :cond_7

    .line 138
    .line 139
    move-object v4, p0

    .line 140
    :cond_7
    iput-object v4, p0, Lt3;->b:Lt3;

    .line 141
    .line 142
    iget-boolean v11, p1, Ls3;->g:Z

    .line 143
    .line 144
    iput-boolean v11, p0, Lt3;->o:Z

    .line 145
    .line 146
    iget-boolean v0, p1, Ls3;->h:Z

    .line 147
    .line 148
    iput-boolean v0, p0, Lt3;->p:Z

    .line 149
    .line 150
    iget-object v0, p1, Ls3;->i:Ljava/lang/String;

    .line 151
    .line 152
    iput-object v0, p0, Lt3;->q:Ljava/lang/String;

    .line 153
    .line 154
    iget-object v0, p1, Ls3;->v:Ljava/lang/Object;

    .line 155
    .line 156
    iput-object v0, p0, Lt3;->B:Ljava/lang/Object;

    .line 157
    .line 158
    iget-boolean v0, p1, Ls3;->w:Z

    .line 159
    .line 160
    iput-boolean v0, p0, Lt3;->C:Z

    .line 161
    .line 162
    iget-object v0, p1, Ls3;->x:Le4;

    .line 163
    .line 164
    iput-object v0, p0, Lt3;->D:Le4;

    .line 165
    .line 166
    iget-object v0, p1, Ls3;->G:Lv4;

    .line 167
    .line 168
    iput-object v0, p0, Lt3;->F:Lv4;

    .line 169
    .line 170
    const-string v0, "__no_default_value__"

    .line 171
    .line 172
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 173
    .line 174
    .line 175
    move-result v0

    .line 176
    if-eqz v0, :cond_8

    .line 177
    .line 178
    const/4 v2, 0x0

    .line 179
    :cond_8
    iput-object v2, p0, Lt3;->y:Ljava/lang/String;

    .line 180
    .line 181
    iget-boolean v0, p1, Ls3;->e:Z

    .line 182
    .line 183
    iput-boolean v0, p0, Lt3;->m:Z

    .line 184
    .line 185
    iget-boolean v0, p1, Ls3;->f:Z

    .line 186
    .line 187
    iput-boolean v0, p0, Lt3;->n:Z

    .line 188
    .line 189
    iget-object v0, p1, Ls3;->B:Ljava/lang/String;

    .line 190
    .line 191
    iput-object v0, p0, Lt3;->N:Ljava/lang/String;

    .line 192
    .line 193
    iget-object v0, p1, Ls3;->C:Lz3;

    .line 194
    .line 195
    iput-object v0, p0, Lt3;->G:Lz3;

    .line 196
    .line 197
    iget-object v0, p1, Ls3;->D:Ld4;

    .line 198
    .line 199
    iput-object v0, p0, Lt3;->H:Ld4;

    .line 200
    .line 201
    iget-object v0, p1, Ls3;->E:Lb4;

    .line 202
    .line 203
    iput-object v0, p0, Lt3;->I:Lb4;

    .line 204
    .line 205
    iput-object v3, p0, Lt3;->J:Lt5;

    .line 206
    .line 207
    iget-object v0, p1, Ls3;->H:Ljava/lang/String;

    .line 208
    .line 209
    iput-object v0, p0, Lt3;->x:Ljava/lang/String;

    .line 210
    .line 211
    iget-object v0, p1, Ls3;->I:Ljava/lang/String;

    .line 212
    .line 213
    iput-object v0, p0, Lt3;->z:Ljava/lang/String;

    .line 214
    .line 215
    iget-object v0, p1, Ls3;->J:Ljava/lang/String;

    .line 216
    .line 217
    iput-object v0, p0, Lt3;->A:Ljava/lang/String;

    .line 218
    .line 219
    iget-object v0, p1, Ls3;->b:Lr5;

    .line 220
    .line 221
    if-nez v0, :cond_d

    .line 222
    .line 223
    const-string v0, "0"

    .line 224
    .line 225
    if-eqz v11, :cond_9

    .line 226
    .line 227
    invoke-static {v0}, Lr5;->l(Ljava/lang/String;)Lr5;

    .line 228
    .line 229
    .line 230
    move-result-object v0

    .line 231
    goto :goto_4

    .line 232
    :cond_9
    invoke-virtual {p0}, Lt3;->p()Z

    .line 233
    .line 234
    .line 235
    move-result v2

    .line 236
    const-string v3, "1"

    .line 237
    .line 238
    if-eqz v2, :cond_c

    .line 239
    .line 240
    iget-object v2, p1, Ls3;->q:Ljava/lang/Class;

    .line 241
    .line 242
    if-eqz v2, :cond_b

    .line 243
    .line 244
    invoke-static {v2}, Lz5;->h(Ljava/lang/Class;)Z

    .line 245
    .line 246
    .line 247
    move-result v2

    .line 248
    if-eqz v2, :cond_a

    .line 249
    .line 250
    goto :goto_3

    .line 251
    :cond_a
    invoke-static {v3}, Lr5;->l(Ljava/lang/String;)Lr5;

    .line 252
    .line 253
    .line 254
    move-result-object v0

    .line 255
    goto :goto_4

    .line 256
    :cond_b
    :goto_3
    invoke-static {v0}, Lr5;->l(Ljava/lang/String;)Lr5;

    .line 257
    .line 258
    .line 259
    move-result-object v0

    .line 260
    goto :goto_4

    .line 261
    :cond_c
    invoke-static {v3}, Lr5;->l(Ljava/lang/String;)Lr5;

    .line 262
    .line 263
    .line 264
    move-result-object v0

    .line 265
    :goto_4
    invoke-virtual {v0}, Lr5;->k()Lr5;

    .line 266
    .line 267
    .line 268
    move-result-object v0

    .line 269
    :cond_d
    move-object v9, v0

    .line 270
    iput-object v9, p0, Lt3;->K:Lr5;

    .line 271
    .line 272
    iget-object v0, p1, Ls3;->s:Lu4;

    .line 273
    .line 274
    if-nez v0, :cond_f

    .line 275
    .line 276
    iget-object v6, p1, Ls3;->q:Ljava/lang/Class;

    .line 277
    .line 278
    iget-object v7, p1, Ls3;->r:[Ljava/lang/Class;

    .line 279
    .line 280
    sget-object v8, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 281
    .line 282
    invoke-virtual {p0}, Lt3;->p()Z

    .line 283
    .line 284
    .line 285
    move-result p1

    .line 286
    if-eqz p1, :cond_e

    .line 287
    .line 288
    sget-object p1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 289
    .line 290
    :goto_5
    move-object v10, p1

    .line 291
    goto :goto_6

    .line 292
    :cond_e
    const-class p1, Ljava/lang/String;

    .line 293
    .line 294
    goto :goto_5

    .line 295
    :goto_6
    invoke-static/range {v6 .. v11}, Lu4;->b(Ljava/lang/Class;[Ljava/lang/Class;Ljava/util/List;Lr5;Ljava/lang/Class;Z)Lu4;

    .line 296
    .line 297
    .line 298
    move-result-object v0

    .line 299
    iput-object v0, p0, Lt3;->t:Lu4;

    .line 300
    .line 301
    goto :goto_7

    .line 302
    :cond_f
    iput-object v0, p0, Lt3;->t:Lu4;

    .line 303
    .line 304
    :goto_7
    iget-object p1, v0, Lu4;->b:[Ljava/lang/Class;

    .line 305
    .line 306
    if-nez v1, :cond_13

    .line 307
    .line 308
    aget-object v0, p1, v5

    .line 309
    .line 310
    invoke-virtual {v0}, Ljava/lang/Class;->isEnum()Z

    .line 311
    .line 312
    .line 313
    move-result v0

    .line 314
    if-eqz v0, :cond_13

    .line 315
    .line 316
    new-instance v0, Ljava/util/ArrayList;

    .line 317
    .line 318
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 319
    .line 320
    .line 321
    aget-object v1, p1, v5

    .line 322
    .line 323
    invoke-virtual {v1}, Ljava/lang/Class;->isEnum()Z

    .line 324
    .line 325
    .line 326
    move-result v1

    .line 327
    if-nez v1, :cond_10

    .line 328
    .line 329
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 330
    .line 331
    goto :goto_9

    .line 332
    :cond_10
    new-instance v1, Ljava/util/ArrayList;

    .line 333
    .line 334
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 335
    .line 336
    .line 337
    aget-object p1, p1, v5

    .line 338
    .line 339
    invoke-virtual {p1}, Ljava/lang/Class;->getEnumConstants()[Ljava/lang/Object;

    .line 340
    .line 341
    .line 342
    move-result-object p1

    .line 343
    array-length v2, p1

    .line 344
    :goto_8
    if-ge v5, v2, :cond_11

    .line 345
    .line 346
    aget-object v3, p1, v5

    .line 347
    .line 348
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 349
    .line 350
    .line 351
    move-result-object v3

    .line 352
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 353
    .line 354
    .line 355
    add-int/lit8 v5, v5, 0x1

    .line 356
    .line 357
    goto :goto_8

    .line 358
    :cond_11
    move-object p1, v1

    .line 359
    :goto_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 360
    .line 361
    .line 362
    move-result-object p1

    .line 363
    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 364
    .line 365
    .line 366
    move-result v1

    .line 367
    if-eqz v1, :cond_12

    .line 368
    .line 369
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 370
    .line 371
    .line 372
    move-result-object v1

    .line 373
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 374
    .line 375
    .line 376
    move-result-object v1

    .line 377
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 378
    .line 379
    .line 380
    goto :goto_a

    .line 381
    :cond_12
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 382
    .line 383
    .line 384
    move-result-object p1

    .line 385
    iput-object p1, p0, Lt3;->v:Ljava/lang/Iterable;

    .line 386
    .line 387
    goto :goto_b

    .line 388
    :cond_13
    iput-object v1, p0, Lt3;->v:Ljava/lang/Iterable;

    .line 389
    .line 390
    :goto_b
    iget-boolean p1, p0, Lt3;->o:Z

    .line 391
    .line 392
    if-eqz p1, :cond_15

    .line 393
    .line 394
    iget-object p1, p0, Lt3;->K:Lr5;

    .line 395
    .line 396
    iget v0, p1, Lr5;->a:I

    .line 397
    .line 398
    if-nez v0, :cond_14

    .line 399
    .line 400
    iget p1, p1, Lr5;->b:I

    .line 401
    .line 402
    if-eqz p1, :cond_15

    .line 403
    .line 404
    const/4 v0, 0x1

    .line 405
    if-ne p1, v0, :cond_14

    .line 406
    .line 407
    goto :goto_c

    .line 408
    :cond_14
    new-instance p1, Ll3;

    .line 409
    .line 410
    iget-object p0, p0, Lt3;->K:Lr5;

    .line 411
    .line 412
    new-instance v0, Ljava/lang/StringBuilder;

    .line 413
    .line 414
    const-string v1, "Interactive options and positional parameters are only supported for arity=0 and arity=0..1; not for arity="

    .line 415
    .line 416
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 417
    .line 418
    .line 419
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 420
    .line 421
    .line 422
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 423
    .line 424
    .line 425
    move-result-object p0

    .line 426
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 427
    .line 428
    .line 429
    throw p1

    .line 430
    :cond_15
    :goto_c
    iget-object p1, p0, Lt3;->r:Ljava/lang/String;

    .line 431
    .line 432
    invoke-static {p1}, Lz5;->f(Ljava/lang/String;)Z

    .line 433
    .line 434
    .line 435
    move-result p1

    .line 436
    if-nez p1, :cond_17

    .line 437
    .line 438
    iget-object p0, p0, Lt3;->t:Lu4;

    .line 439
    .line 440
    iget-object p0, p0, Lu4;->a:Ljava/lang/Class;

    .line 441
    .line 442
    invoke-static {p0}, Lz5;->i(Ljava/lang/Class;)Z

    .line 443
    .line 444
    .line 445
    move-result p0

    .line 446
    if-nez p0, :cond_17

    .line 447
    .line 448
    const-string p0, "picocli.ignore.invalid.split"

    .line 449
    .line 450
    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 451
    .line 452
    .line 453
    move-result-object p0

    .line 454
    if-eqz p0, :cond_16

    .line 455
    .line 456
    goto :goto_d

    .line 457
    :cond_16
    new-instance p0, Ll3;

    .line 458
    .line 459
    const-string p1, "Only multi-value options and positional parameters should have a split regex (this check can be disabled by setting system property \'picocli.ignore.invalid.split\')"

    .line 460
    .line 461
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 462
    .line 463
    .line 464
    throw p0

    .line 465
    :cond_17
    :goto_d
    return-void
.end method

.method public static d(Lt3;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lt3;->p()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    move-object v0, p0

    .line 8
    check-cast v0, Lo4;

    .line 9
    .line 10
    invoke-virtual {v0}, Lo4;->w()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 16
    .line 17
    const-string v1, "params["

    .line 18
    .line 19
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    move-object v1, p0

    .line 23
    check-cast v1, Lt4;

    .line 24
    .line 25
    iget-object v1, v1, Lt4;->Q:Lr5;

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const-string v1, "]"

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    :goto_0
    iget-object p0, p0, Lt3;->K:Lr5;

    .line 40
    .line 41
    iget p0, p0, Lr5;->a:I

    .line 42
    .line 43
    if-lez p0, :cond_1

    .line 44
    .line 45
    new-instance p0, Ljava/lang/StringBuilder;

    .line 46
    .line 47
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 48
    .line 49
    .line 50
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string v0, "="

    .line 54
    .line 55
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    return-object p0

    .line 66
    :cond_1
    return-object v0
.end method

.method public static e(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_3

    .line 15
    .line 16
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Lt3;

    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-lez v2, :cond_0

    .line 27
    .line 28
    const-string v2, ", "

    .line 29
    .line 30
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    :cond_0
    invoke-virtual {v1}, Lt3;->q()Z

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    iget-object v3, v1, Lt3;->d:Ljava/lang/String;

    .line 38
    .line 39
    if-eqz v2, :cond_1

    .line 40
    .line 41
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v1, v3}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_1
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    move-object v2, v1

    .line 59
    check-cast v2, Lo4;

    .line 60
    .line 61
    invoke-virtual {v2}, Lo4;->w()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    iget-object v2, v1, Lt3;->K:Lr5;

    .line 69
    .line 70
    iget v2, v2, Lr5;->a:I

    .line 71
    .line 72
    if-lez v2, :cond_2

    .line 73
    .line 74
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v1, v3}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    :cond_2
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    goto :goto_0

    .line 88
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    return-object p0
.end method

.method public static u(Ljava/lang/String;ILp4;Lt3;Ljava/lang/String;)[Ljava/lang/String;
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    move-object/from16 v3, p4

    .line 8
    .line 9
    new-instance v4, Ljava/util/LinkedList;

    .line 10
    .line 11
    invoke-direct {v4}, Ljava/util/LinkedList;-><init>()V

    .line 12
    .line 13
    .line 14
    new-instance v5, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 17
    .line 18
    .line 19
    new-instance v6, Ljava/lang/StringBuilder;

    .line 20
    .line 21
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 22
    .line 23
    .line 24
    const/4 v7, 0x0

    .line 25
    move-object v11, v5

    .line 26
    move v8, v7

    .line 27
    move v9, v8

    .line 28
    move v10, v9

    .line 29
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 30
    .line 31
    .line 32
    move-result v12

    .line 33
    const/16 v13, 0x5c

    .line 34
    .line 35
    const/16 v14, 0x22

    .line 36
    .line 37
    if-ge v8, v12, :cond_5

    .line 38
    .line 39
    invoke-virtual {v0, v8}, Ljava/lang/String;->codePointAt(I)I

    .line 40
    .line 41
    .line 42
    move-result v12

    .line 43
    if-eq v12, v14, :cond_2

    .line 44
    .line 45
    if-eq v12, v13, :cond_1

    .line 46
    .line 47
    :cond_0
    :goto_1
    move v9, v7

    .line 48
    goto :goto_3

    .line 49
    :cond_1
    xor-int/lit8 v9, v9, 0x1

    .line 50
    .line 51
    goto :goto_3

    .line 52
    :cond_2
    if-nez v9, :cond_0

    .line 53
    .line 54
    xor-int/lit8 v11, v10, 0x1

    .line 55
    .line 56
    if-nez v10, :cond_3

    .line 57
    .line 58
    move-object v13, v6

    .line 59
    goto :goto_2

    .line 60
    :cond_3
    move-object v13, v5

    .line 61
    :goto_2
    if-nez v10, :cond_4

    .line 62
    .line 63
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    move v10, v11

    .line 67
    move-object v11, v13

    .line 68
    goto :goto_4

    .line 69
    :cond_4
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v9

    .line 73
    invoke-virtual {v4, v9}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 77
    .line 78
    .line 79
    move v10, v11

    .line 80
    move-object v11, v13

    .line 81
    goto :goto_1

    .line 82
    :goto_3
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    :goto_4
    invoke-static {v12}, Ljava/lang/Character;->charCount(I)I

    .line 86
    .line 87
    .line 88
    move-result v12

    .line 89
    add-int/2addr v8, v12

    .line 90
    goto :goto_0

    .line 91
    :cond_5
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    .line 92
    .line 93
    .line 94
    move-result v8

    .line 95
    const/4 v9, 0x2

    .line 96
    if-lez v8, :cond_6

    .line 97
    .line 98
    invoke-static {}, Lz5;->s()Ln5;

    .line 99
    .line 100
    .line 101
    move-result-object v8

    .line 102
    const-string v10, "Unbalanced quotes in [%s] for %s (value=%s)"

    .line 103
    .line 104
    filled-new-array {v6, v2, v0}, [Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v11

    .line 108
    invoke-static {v9, v8, v10, v11}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v8

    .line 115
    invoke-virtual {v4, v8}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 119
    .line 120
    .line 121
    :cond_6
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v5

    .line 125
    invoke-virtual {v5, v3, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v5

    .line 129
    move v6, v7

    .line 130
    :goto_5
    array-length v8, v5

    .line 131
    if-ge v6, v8, :cond_d

    .line 132
    .line 133
    aget-object v8, v5, v6

    .line 134
    .line 135
    new-instance v10, Ljava/lang/StringBuilder;

    .line 136
    .line 137
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 138
    .line 139
    .line 140
    move v11, v7

    .line 141
    move v12, v11

    .line 142
    move v15, v12

    .line 143
    :goto_6
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    .line 144
    .line 145
    .line 146
    move-result v7

    .line 147
    if-ge v11, v7, :cond_b

    .line 148
    .line 149
    invoke-virtual {v8, v11}, Ljava/lang/String;->codePointAt(I)I

    .line 150
    .line 151
    .line 152
    move-result v7

    .line 153
    if-eq v7, v14, :cond_8

    .line 154
    .line 155
    if-eq v7, v13, :cond_7

    .line 156
    .line 157
    const/4 v12, 0x0

    .line 158
    goto :goto_7

    .line 159
    :cond_7
    xor-int/lit8 v12, v12, 0x1

    .line 160
    .line 161
    goto :goto_7

    .line 162
    :cond_8
    if-nez v12, :cond_a

    .line 163
    .line 164
    xor-int/lit8 v16, v15, 0x1

    .line 165
    .line 166
    if-eqz v15, :cond_9

    .line 167
    .line 168
    invoke-virtual {v4}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    move-result-object v15

    .line 172
    check-cast v15, Ljava/lang/String;

    .line 173
    .line 174
    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    .line 176
    .line 177
    :cond_9
    move/from16 v15, v16

    .line 178
    .line 179
    :cond_a
    :goto_7
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 180
    .line 181
    .line 182
    invoke-static {v7}, Ljava/lang/Character;->charCount(I)I

    .line 183
    .line 184
    .line 185
    move-result v7

    .line 186
    add-int/2addr v11, v7

    .line 187
    goto :goto_6

    .line 188
    :cond_b
    move-object/from16 v7, p2

    .line 189
    .line 190
    iget-boolean v8, v7, Lp4;->c:Z

    .line 191
    .line 192
    if-eqz v8, :cond_c

    .line 193
    .line 194
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v8

    .line 198
    invoke-static {v8}, Lz5;->r(Ljava/lang/String;)Ljava/lang/String;

    .line 199
    .line 200
    .line 201
    move-result-object v8

    .line 202
    goto :goto_8

    .line 203
    :cond_c
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object v8

    .line 207
    :goto_8
    aput-object v8, v5, v6

    .line 208
    .line 209
    add-int/lit8 v6, v6, 0x1

    .line 210
    .line 211
    const/4 v7, 0x0

    .line 212
    goto :goto_5

    .line 213
    :cond_d
    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    .line 214
    .line 215
    .line 216
    move-result v6

    .line 217
    if-nez v6, :cond_e

    .line 218
    .line 219
    invoke-static {}, Lz5;->s()Ln5;

    .line 220
    .line 221
    .line 222
    move-result-object v5

    .line 223
    const-string v6, "Unable to respect quotes while splitting value %s for %s (unprocessed remainder: %s)"

    .line 224
    .line 225
    filled-new-array {v0, v2, v4}, [Ljava/lang/Object;

    .line 226
    .line 227
    .line 228
    move-result-object v2

    .line 229
    invoke-static {v9, v5, v6, v2}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 230
    .line 231
    .line 232
    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 233
    .line 234
    .line 235
    move-result-object v0

    .line 236
    return-object v0

    .line 237
    :cond_e
    return-object v5
.end method


# virtual methods
.method public final a()V
    .locals 6

    .line 1
    iget-object v0, p0, Lt3;->t:Lu4;

    .line 2
    .line 3
    invoke-static {}, Lz5;->s()Ln5;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {p0}, Lt3;->j()Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    const/4 v3, 0x4

    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    :try_start_0
    iget-object v2, p0, Lt3;->H:Ld4;

    .line 15
    .line 16
    invoke-virtual {p0}, Lt3;->l()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v4

    .line 20
    invoke-interface {v2, v4}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    const-string v2, "Set initial value for %s of type %s to %s."

    .line 24
    .line 25
    iget-object v4, v0, Lu4;->a:Ljava/lang/Class;

    .line 26
    .line 27
    invoke-virtual {p0}, Lt3;->l()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v5

    .line 35
    filled-new-array {p0, v4, v5}, [Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    invoke-static {v3, v1, v2, v4}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :catch_0
    move-exception v2

    .line 44
    iget-object v0, v0, Lu4;->a:Ljava/lang/Class;

    .line 45
    .line 46
    invoke-virtual {p0}, Lt3;->l()Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    filled-new-array {p0, v0, v3, v2}, [Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    const/4 v0, 0x2

    .line 59
    const-string v2, "Could not set initial value for %s of type %s to %s: %s"

    .line 60
    .line 61
    invoke-static {v0, v1, v2, p0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    return-void

    .line 65
    :cond_0
    const-string v0, "Initial value not available for %s"

    .line 66
    .line 67
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-static {v3, v1, v0, p0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    return-void
.end method

.method public final b(Z)Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lt3;->y:Ljava/lang/String;

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    :cond_0
    if-nez v0, :cond_1

    .line 10
    .line 11
    invoke-virtual {p0}, Lt3;->l()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    :cond_1
    return-object v0
.end method

.method public final c(Z)Ljava/lang/String;
    .locals 3

    .line 1
    invoke-virtual {p0, p1}, Lt3;->b(Z)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_2

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {p1}, Ljava/lang/Class;->isArray()Z

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    if-eqz p1, :cond_2

    .line 16
    .line 17
    new-instance p1, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 20
    .line 21
    .line 22
    const/4 v0, 0x0

    .line 23
    move v1, v0

    .line 24
    :goto_0
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    if-ge v1, v2, :cond_1

    .line 29
    .line 30
    if-lez v1, :cond_0

    .line 31
    .line 32
    const-string v2, ", "

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_0
    const-string v2, ""

    .line 36
    .line 37
    :goto_1
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-static {p0, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    add-int/lit8 v1, v1, 0x1

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    const-string p0, "["

    .line 51
    .line 52
    invoke-virtual {p1, v0, p0}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    const-string p1, "]"

    .line 57
    .line 58
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    return-object p0

    .line 66
    :cond_2
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    return-object p0
.end method

.method public final f()[Ljava/lang/String;
    .locals 14

    .line 1
    iget-object v0, p0, Lt3;->f:[Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Ljava/lang/String;

    .line 8
    .line 9
    iget-object v1, p0, Lt3;->i:Li4;

    .line 10
    .line 11
    if-eqz v1, :cond_2

    .line 12
    .line 13
    iget-object v2, p0, Lt3;->g:Ljava/lang/String;

    .line 14
    .line 15
    invoke-virtual {p0, v2}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    invoke-virtual {v1, v2}, Li4;->b(Ljava/lang/String;)[Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    if-nez v1, :cond_1

    .line 24
    .line 25
    invoke-virtual {p0}, Lt3;->h()Ljava/util/Collection;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    if-eqz v2, :cond_2

    .line 38
    .line 39
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    check-cast v2, Ljava/lang/String;

    .line 44
    .line 45
    iget-object v3, p0, Lt3;->i:Li4;

    .line 46
    .line 47
    invoke-virtual {v3, v2}, Li4;->b(Ljava/lang/String;)[Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    if-eqz v2, :cond_0

    .line 52
    .line 53
    move-object v0, v2

    .line 54
    goto :goto_0

    .line 55
    :cond_1
    move-object v0, v1

    .line 56
    :cond_2
    :goto_0
    array-length v1, v0

    .line 57
    if-nez v1, :cond_3

    .line 58
    .line 59
    return-object v0

    .line 60
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 63
    .line 64
    .line 65
    array-length v2, v0

    .line 66
    const/4 v3, 0x0

    .line 67
    move v4, v3

    .line 68
    :goto_1
    const-string v5, "${COMPLETION-CANDIDATES}"

    .line 69
    .line 70
    if-ge v4, v2, :cond_6

    .line 71
    .line 72
    aget-object v6, v0, v4

    .line 73
    .line 74
    invoke-virtual {v6, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 75
    .line 76
    .line 77
    move-result v6

    .line 78
    if-eqz v6, :cond_5

    .line 79
    .line 80
    iget-object v2, p0, Lt3;->v:Ljava/lang/Iterable;

    .line 81
    .line 82
    if-eqz v2, :cond_6

    .line 83
    .line 84
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 89
    .line 90
    .line 91
    move-result v4

    .line 92
    if-eqz v4, :cond_6

    .line 93
    .line 94
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v4

    .line 98
    check-cast v4, Ljava/lang/String;

    .line 99
    .line 100
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    .line 101
    .line 102
    .line 103
    move-result v6

    .line 104
    if-lez v6, :cond_4

    .line 105
    .line 106
    const-string v6, ", "

    .line 107
    .line 108
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    :cond_4
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    goto :goto_2

    .line 115
    :cond_5
    add-int/lit8 v4, v4, 0x1

    .line 116
    .line 117
    goto :goto_1

    .line 118
    :cond_6
    invoke-virtual {p0, v3}, Lt3;->c(Z)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v2

    .line 122
    invoke-virtual {p0}, Lt3;->p()Z

    .line 123
    .line 124
    .line 125
    move-result v4

    .line 126
    if-eqz v4, :cond_7

    .line 127
    .line 128
    move-object v4, p0

    .line 129
    check-cast v4, Lo4;

    .line 130
    .line 131
    iget-object v4, v4, Lo4;->V:Ljava/lang/String;

    .line 132
    .line 133
    goto :goto_3

    .line 134
    :cond_7
    const-string v4, ""

    .line 135
    .line 136
    :goto_3
    iget-object v6, p0, Lt3;->x:Ljava/lang/String;

    .line 137
    .line 138
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v6

    .line 142
    array-length v7, v0

    .line 143
    new-array v7, v7, [Ljava/lang/String;

    .line 144
    .line 145
    move v8, v3

    .line 146
    :goto_4
    array-length v9, v0

    .line 147
    if-ge v8, v9, :cond_8

    .line 148
    .line 149
    aget-object v9, v0, v8

    .line 150
    .line 151
    const-string v10, "${DEFAULT-VALUE}"

    .line 152
    .line 153
    const-string v11, "%"

    .line 154
    .line 155
    const-string v12, "%%"

    .line 156
    .line 157
    invoke-virtual {v2, v11, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v13

    .line 161
    invoke-virtual {v9, v10, v13}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v9

    .line 165
    const-string v10, "${FALLBACK-VALUE}"

    .line 166
    .line 167
    invoke-virtual {v4, v11, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v13

    .line 171
    invoke-virtual {v9, v10, v13}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 172
    .line 173
    .line 174
    move-result-object v9

    .line 175
    const-string v10, "${MAP-FALLBACK-VALUE}"

    .line 176
    .line 177
    invoke-virtual {v6, v11, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object v11

    .line 181
    invoke-virtual {v9, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v9

    .line 185
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object v10

    .line 189
    invoke-virtual {v9, v5, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 190
    .line 191
    .line 192
    move-result-object v9

    .line 193
    new-array v10, v3, [Ljava/lang/Object;

    .line 194
    .line 195
    invoke-static {v9, v10}, Lz5;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v9

    .line 199
    aput-object v9, v7, v8

    .line 200
    .line 201
    add-int/lit8 v8, v8, 0x1

    .line 202
    .line 203
    goto :goto_4

    .line 204
    :cond_8
    iget-object p0, p0, Lt3;->j:Lw3;

    .line 205
    .line 206
    if-nez p0, :cond_9

    .line 207
    .line 208
    return-object v7

    .line 209
    :cond_9
    iget-object p0, p0, Lw3;->p:Ls5;

    .line 210
    .line 211
    invoke-virtual {p0, v7}, Ls5;->d([Ljava/lang/String;)[Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object p0

    .line 215
    return-object p0
.end method

.method public final g(Lt3;)Z
    .locals 2

    .line 1
    iget-object v0, p0, Lt3;->j:Lw3;

    .line 2
    .line 3
    iget-object v1, p1, Lt3;->j:Lw3;

    .line 4
    .line 5
    if-ne v0, v1, :cond_0

    .line 6
    .line 7
    iget-object v0, p0, Lt3;->y:Ljava/lang/String;

    .line 8
    .line 9
    iget-object v1, p1, Lt3;->y:Ljava/lang/String;

    .line 10
    .line 11
    invoke-static {v0, v1}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    iget-object v0, p0, Lt3;->x:Ljava/lang/String;

    .line 18
    .line 19
    iget-object v1, p1, Lt3;->x:Ljava/lang/String;

    .line 20
    .line 21
    invoke-static {v0, v1}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    iget-object v0, p0, Lt3;->K:Lr5;

    .line 28
    .line 29
    iget-object v1, p1, Lt3;->K:Lr5;

    .line 30
    .line 31
    invoke-static {v0, v1}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-eqz v0, :cond_0

    .line 36
    .line 37
    iget-boolean v0, p0, Lt3;->c:Z

    .line 38
    .line 39
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    iget-boolean v1, p1, Lt3;->c:Z

    .line 44
    .line 45
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-eqz v0, :cond_0

    .line 54
    .line 55
    iget-boolean v0, p0, Lt3;->a:Z

    .line 56
    .line 57
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    iget-boolean v1, p1, Lt3;->a:Z

    .line 62
    .line 63
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    if-eqz v0, :cond_0

    .line 72
    .line 73
    iget-object v0, p0, Lt3;->d:Ljava/lang/String;

    .line 74
    .line 75
    iget-object v1, p1, Lt3;->d:Ljava/lang/String;

    .line 76
    .line 77
    invoke-static {v0, v1}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    if-eqz v0, :cond_0

    .line 82
    .line 83
    iget-boolean v0, p0, Lt3;->e:Z

    .line 84
    .line 85
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    iget-boolean v1, p1, Lt3;->e:Z

    .line 90
    .line 91
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result v0

    .line 99
    if-eqz v0, :cond_0

    .line 100
    .line 101
    iget-boolean v0, p0, Lt3;->m:Z

    .line 102
    .line 103
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    iget-boolean v1, p1, Lt3;->m:Z

    .line 108
    .line 109
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 110
    .line 111
    .line 112
    move-result-object v1

    .line 113
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    move-result v0

    .line 117
    if-eqz v0, :cond_0

    .line 118
    .line 119
    iget-object v0, p0, Lt3;->r:Ljava/lang/String;

    .line 120
    .line 121
    iget-object v1, p1, Lt3;->r:Ljava/lang/String;

    .line 122
    .line 123
    invoke-static {v0, v1}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v0

    .line 127
    if-eqz v0, :cond_0

    .line 128
    .line 129
    iget-object v0, p0, Lt3;->s:Ljava/lang/String;

    .line 130
    .line 131
    iget-object v1, p1, Lt3;->s:Ljava/lang/String;

    .line 132
    .line 133
    invoke-static {v0, v1}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    move-result v0

    .line 137
    if-eqz v0, :cond_0

    .line 138
    .line 139
    iget-object v0, p0, Lt3;->f:[Ljava/lang/String;

    .line 140
    .line 141
    iget-object v1, p1, Lt3;->f:[Ljava/lang/String;

    .line 142
    .line 143
    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    move-result v0

    .line 147
    if-eqz v0, :cond_0

    .line 148
    .line 149
    iget-object v0, p0, Lt3;->g:Ljava/lang/String;

    .line 150
    .line 151
    iget-object v1, p1, Lt3;->g:Ljava/lang/String;

    .line 152
    .line 153
    invoke-static {v0, v1}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 154
    .line 155
    .line 156
    move-result v0

    .line 157
    if-eqz v0, :cond_0

    .line 158
    .line 159
    iget-object v0, p0, Lt3;->w:Ld5;

    .line 160
    .line 161
    iget-object v1, p1, Lt3;->w:Ld5;

    .line 162
    .line 163
    invoke-static {v0, v1}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 164
    .line 165
    .line 166
    move-result v0

    .line 167
    if-eqz v0, :cond_0

    .line 168
    .line 169
    iget-object v0, p0, Lt3;->t:Lu4;

    .line 170
    .line 171
    iget-object v1, p1, Lt3;->t:Lu4;

    .line 172
    .line 173
    invoke-virtual {v0, v1}, Lu4;->equals(Ljava/lang/Object;)Z

    .line 174
    .line 175
    .line 176
    move-result v0

    .line 177
    if-eqz v0, :cond_0

    .line 178
    .line 179
    iget-object p0, p0, Lt3;->J:Lt5;

    .line 180
    .line 181
    iget-object p1, p1, Lt3;->J:Lt5;

    .line 182
    .line 183
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 184
    .line 185
    .line 186
    move-result p0

    .line 187
    if-eqz p0, :cond_0

    .line 188
    .line 189
    const/4 p0, 0x1

    .line 190
    return p0

    .line 191
    :cond_0
    const/4 p0, 0x0

    .line 192
    return p0
.end method

.method public abstract h()Ljava/util/Collection;
.end method

.method public final i()Ljava/lang/Object;
    .locals 4

    .line 1
    iget-object v0, p0, Lt3;->G:Lz3;

    .line 2
    .line 3
    instance-of v1, v0, Lc4;

    .line 4
    .line 5
    if-eqz v1, :cond_2

    .line 6
    .line 7
    move-object v1, v0

    .line 8
    check-cast v1, Lc4;

    .line 9
    .line 10
    invoke-interface {v1}, Lc4;->a()Lb4;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    if-nez v1, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    :try_start_0
    invoke-interface {v1}, Lz3;->get()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 21
    if-eqz v1, :cond_1

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :catch_0
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 25
    return-object p0

    .line 26
    :cond_2
    :goto_1
    :try_start_1
    invoke-interface {v0}, Lz3;->get()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object p0
    :try_end_1
    .catch Lp5; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 30
    return-object p0

    .line 31
    :catch_1
    move-exception v0

    .line 32
    new-instance v1, Lp5;

    .line 33
    .line 34
    new-instance v2, Ljava/lang/StringBuilder;

    .line 35
    .line 36
    const-string v3, "Could not get value for "

    .line 37
    .line 38
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    const-string p0, ": "

    .line 45
    .line 46
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    invoke-direct {v1, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 57
    .line 58
    .line 59
    throw v1

    .line 60
    :catch_2
    move-exception p0

    .line 61
    throw p0
.end method

.method public final j()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lt3;->C:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object p0, p0, Lt3;->D:Le4;

    .line 6
    .line 7
    sget-object v0, Le4;->a:Le4;

    .line 8
    .line 9
    if-eq p0, v0, :cond_1

    .line 10
    .line 11
    sget-object v0, Le4;->b:Le4;

    .line 12
    .line 13
    if-ne p0, v0, :cond_0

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

.method public final k()I
    .locals 2

    .line 1
    iget-object v0, p0, Lt3;->j:Lw3;

    .line 2
    .line 3
    invoke-static {v0}, Lc5;->k(Ljava/lang/Object;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    mul-int/lit8 v0, v0, 0x25

    .line 8
    .line 9
    add-int/lit8 v0, v0, 0x11

    .line 10
    .line 11
    iget-object v1, p0, Lt3;->y:Ljava/lang/String;

    .line 12
    .line 13
    invoke-static {v1}, Lc5;->k(Ljava/lang/Object;)I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    mul-int/lit8 v1, v1, 0x25

    .line 18
    .line 19
    add-int/2addr v1, v0

    .line 20
    iget-object v0, p0, Lt3;->x:Ljava/lang/String;

    .line 21
    .line 22
    invoke-static {v0}, Lc5;->k(Ljava/lang/Object;)I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    mul-int/lit8 v0, v0, 0x25

    .line 27
    .line 28
    add-int/2addr v0, v1

    .line 29
    iget-object v1, p0, Lt3;->K:Lr5;

    .line 30
    .line 31
    invoke-static {v1}, Lc5;->k(Ljava/lang/Object;)I

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    mul-int/lit8 v1, v1, 0x25

    .line 36
    .line 37
    add-int/2addr v1, v0

    .line 38
    iget-boolean v0, p0, Lt3;->c:Z

    .line 39
    .line 40
    mul-int/lit8 v0, v0, 0x25

    .line 41
    .line 42
    add-int/2addr v0, v1

    .line 43
    iget-boolean v1, p0, Lt3;->a:Z

    .line 44
    .line 45
    mul-int/lit8 v1, v1, 0x25

    .line 46
    .line 47
    add-int/2addr v1, v0

    .line 48
    iget-object v0, p0, Lt3;->d:Ljava/lang/String;

    .line 49
    .line 50
    invoke-static {v0}, Lc5;->k(Ljava/lang/Object;)I

    .line 51
    .line 52
    .line 53
    move-result v0

    .line 54
    mul-int/lit8 v0, v0, 0x25

    .line 55
    .line 56
    add-int/2addr v0, v1

    .line 57
    iget-boolean v1, p0, Lt3;->e:Z

    .line 58
    .line 59
    mul-int/lit8 v1, v1, 0x25

    .line 60
    .line 61
    add-int/2addr v1, v0

    .line 62
    iget-boolean v0, p0, Lt3;->m:Z

    .line 63
    .line 64
    mul-int/lit8 v0, v0, 0x25

    .line 65
    .line 66
    add-int/2addr v0, v1

    .line 67
    iget-object v1, p0, Lt3;->r:Ljava/lang/String;

    .line 68
    .line 69
    invoke-static {v1}, Lc5;->k(Ljava/lang/Object;)I

    .line 70
    .line 71
    .line 72
    move-result v1

    .line 73
    mul-int/lit8 v1, v1, 0x25

    .line 74
    .line 75
    add-int/2addr v1, v0

    .line 76
    iget-object v0, p0, Lt3;->s:Ljava/lang/String;

    .line 77
    .line 78
    invoke-static {v0}, Lc5;->k(Ljava/lang/Object;)I

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    mul-int/lit8 v0, v0, 0x25

    .line 83
    .line 84
    add-int/2addr v0, v1

    .line 85
    iget-object v1, p0, Lt3;->f:[Ljava/lang/String;

    .line 86
    .line 87
    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 88
    .line 89
    .line 90
    move-result v1

    .line 91
    mul-int/lit8 v1, v1, 0x25

    .line 92
    .line 93
    add-int/2addr v1, v0

    .line 94
    iget-object v0, p0, Lt3;->g:Ljava/lang/String;

    .line 95
    .line 96
    invoke-static {v0}, Lc5;->k(Ljava/lang/Object;)I

    .line 97
    .line 98
    .line 99
    move-result v0

    .line 100
    mul-int/lit8 v0, v0, 0x25

    .line 101
    .line 102
    add-int/2addr v0, v1

    .line 103
    iget-object v1, p0, Lt3;->w:Ld5;

    .line 104
    .line 105
    invoke-static {v1}, Lc5;->k(Ljava/lang/Object;)I

    .line 106
    .line 107
    .line 108
    move-result v1

    .line 109
    mul-int/lit8 v1, v1, 0x25

    .line 110
    .line 111
    add-int/2addr v1, v0

    .line 112
    iget-object v0, p0, Lt3;->t:Lu4;

    .line 113
    .line 114
    invoke-virtual {v0}, Lu4;->hashCode()I

    .line 115
    .line 116
    .line 117
    move-result v0

    .line 118
    mul-int/lit8 v0, v0, 0x25

    .line 119
    .line 120
    add-int/2addr v0, v1

    .line 121
    iget-object p0, p0, Lt3;->J:Lt5;

    .line 122
    .line 123
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 124
    .line 125
    .line 126
    move-result p0

    .line 127
    mul-int/lit8 p0, p0, 0x25

    .line 128
    .line 129
    add-int/2addr p0, v0

    .line 130
    return p0
.end method

.method public final l()Ljava/lang/Object;
    .locals 2

    .line 1
    iget-object v0, p0, Lt3;->D:Le4;

    .line 2
    .line 3
    sget-object v1, Le4;->b:Le4;

    .line 4
    .line 5
    if-ne v0, v1, :cond_0

    .line 6
    .line 7
    iget-object v0, p0, Lt3;->F:Lv4;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    :try_start_0
    iget-object v0, v0, Lv4;->f:Lz3;

    .line 12
    .line 13
    invoke-interface {v0}, Lz3;->get()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    iput-object v0, p0, Lt3;->B:Ljava/lang/Object;

    .line 18
    .line 19
    sget-object v0, Le4;->a:Le4;

    .line 20
    .line 21
    iput-object v0, p0, Lt3;->D:Le4;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    .line 23
    :catch_0
    :cond_0
    iget-object p0, p0, Lt3;->B:Ljava/lang/Object;

    .line 24
    .line 25
    return-object p0
.end method

.method public m(Z)Z
    .locals 2

    .line 1
    sget-object v0, Lg3;->a:Lg3;

    .line 2
    .line 3
    iget-object v1, p0, Lt3;->h:Lg3;

    .line 4
    .line 5
    if-ne v1, v0, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    sget-object v0, Lg3;->b:Lg3;

    .line 9
    .line 10
    if-ne v1, v0, :cond_1

    .line 11
    .line 12
    goto :goto_1

    .line 13
    :cond_1
    invoke-virtual {p0}, Lt3;->l()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    if-nez v0, :cond_2

    .line 18
    .line 19
    iget-object v0, p0, Lt3;->y:Ljava/lang/String;

    .line 20
    .line 21
    invoke-virtual {p0, v0}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    if-nez v0, :cond_2

    .line 26
    .line 27
    goto :goto_1

    .line 28
    :cond_2
    if-eqz p1, :cond_3

    .line 29
    .line 30
    iget-object p0, p0, Lt3;->t:Lu4;

    .line 31
    .line 32
    iget-object p0, p0, Lu4;->a:Ljava/lang/Class;

    .line 33
    .line 34
    invoke-static {p0}, Lz5;->h(Ljava/lang/Class;)Z

    .line 35
    .line 36
    .line 37
    move-result p0

    .line 38
    if-nez p0, :cond_3

    .line 39
    .line 40
    :goto_0
    const/4 p0, 0x1

    .line 41
    return p0

    .line 42
    :cond_3
    :goto_1
    const/4 p0, 0x0

    .line 43
    return p0
.end method

.method public final n(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lt3;->j:Lw3;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    return-object p1

    .line 6
    :cond_0
    iget-object p0, p0, Lw3;->p:Ls5;

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Ls5;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method public final o()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lt3;->t:Lu4;

    .line 2
    .line 3
    iget-object p0, p0, Lu4;->a:Ljava/lang/Class;

    .line 4
    .line 5
    invoke-static {p0}, Lz5;->i(Ljava/lang/Class;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public p()Z
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public q()Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final r()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lt3;->m:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lt3;->y:Ljava/lang/String;

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    if-nez p0, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x1

    .line 14
    return p0

    .line 15
    :cond_0
    const/4 p0, 0x0

    .line 16
    return p0
.end method

.method public final s()Ljava/lang/String;
    .locals 2

    .line 1
    :try_start_0
    iget-object p0, p0, Lt3;->I:Lb4;

    .line 2
    .line 3
    invoke-interface {p0}, Lz3;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    const-string p0, "<no user object>"

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    const-string v1, "@"

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    return-object p0

    .line 49
    :catch_0
    move-exception p0

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    .line 51
    .line 52
    const-string v1, "?: "

    .line 53
    .line 54
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    return-object p0
.end method

.method public final t(Ljava/lang/Object;)V
    .locals 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lt3;->H:Ld4;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lp5; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4
    .line 5
    .line 6
    return-void

    .line 7
    :catch_0
    move-exception v0

    .line 8
    new-instance v1, Lp5;

    .line 9
    .line 10
    new-instance v2, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v3, "Could not set value ("

    .line 13
    .line 14
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    const-string p1, ") for "

    .line 21
    .line 22
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    const-string p0, ": "

    .line 29
    .line 30
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-direct {v1, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 41
    .line 42
    .line 43
    throw v1

    .line 44
    :catch_1
    move-exception p0

    .line 45
    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lt3;->N:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method
