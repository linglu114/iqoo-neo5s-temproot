.class public final Lh3;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final a:Lt4;

.field public final b:Lo4;

.field public final c:Lw3;

.field public final d:Lx2;

.field public final e:Ljava/util/LinkedHashMap;

.field public final f:Ljava/util/LinkedHashMap;

.field public final g:Ljava/util/List;

.field public final h:Li0;


# direct methods
.method public constructor <init>(Lw3;Lx2;)V
    .locals 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ls4;

    .line 5
    .line 6
    invoke-direct {v0}, Ls3;-><init>()V

    .line 7
    .line 8
    .line 9
    const-string v1, "${picocli.atfile.label:-@<filename>}"

    .line 10
    .line 11
    iput-object v1, v0, Ls3;->j:Ljava/lang/String;

    .line 12
    .line 13
    const-string v1, "${picocli.atfile.description:-One or more argument files containing options.}"

    .line 14
    .line 15
    filled-new-array {v1}, [Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-virtual {v1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    check-cast v1, [Ljava/lang/String;

    .line 24
    .line 25
    iput-object v1, v0, Ls3;->c:[Ljava/lang/String;

    .line 26
    .line 27
    const-string v1, "0..*"

    .line 28
    .line 29
    invoke-static {v1}, Lr5;->l(Ljava/lang/String;)Lr5;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    iput-object v1, v0, Ls3;->b:Lr5;

    .line 34
    .line 35
    const-string v1, "picocli.atfile"

    .line 36
    .line 37
    iput-object v1, v0, Ls3;->d:Ljava/lang/String;

    .line 38
    .line 39
    new-instance v1, Lt4;

    .line 40
    .line 41
    invoke-direct {v1, v0}, Lt4;-><init>(Ls4;)V

    .line 42
    .line 43
    .line 44
    iput-object v1, p0, Lh3;->a:Lt4;

    .line 45
    .line 46
    const/4 v0, 0x0

    .line 47
    new-array v1, v0, [Ljava/lang/String;

    .line 48
    .line 49
    const-string v2, "--"

    .line 50
    .line 51
    filled-new-array {v2}, [Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    const/4 v3, 0x1

    .line 56
    invoke-static {v1, v0, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 57
    .line 58
    .line 59
    new-instance v1, Ln4;

    .line 60
    .line 61
    invoke-direct {v1}, Ls3;-><init>()V

    .line 62
    .line 63
    .line 64
    const-string v4, ""

    .line 65
    .line 66
    iput-object v4, v1, Ln4;->P:Ljava/lang/String;

    .line 67
    .line 68
    const-string v4, "__unspecified__"

    .line 69
    .line 70
    iput-object v4, v1, Ln4;->Q:Ljava/lang/String;

    .line 71
    .line 72
    const/4 v4, -0x1

    .line 73
    iput v4, v1, Ln4;->R:I

    .line 74
    .line 75
    iput-object v2, v1, Ln4;->K:[Ljava/lang/String;

    .line 76
    .line 77
    const-string v2, "${picocli.endofoptions.description:-This option can be used to separate command-line options from the list of positional parameters.}"

    .line 78
    .line 79
    filled-new-array {v2}, [Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v2

    .line 83
    invoke-virtual {v2}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v2

    .line 87
    check-cast v2, [Ljava/lang/String;

    .line 88
    .line 89
    iput-object v2, v1, Ls3;->c:[Ljava/lang/String;

    .line 90
    .line 91
    const-string v2, "0"

    .line 92
    .line 93
    invoke-static {v2}, Lr5;->l(Ljava/lang/String;)Lr5;

    .line 94
    .line 95
    .line 96
    move-result-object v2

    .line 97
    iput-object v2, v1, Ls3;->b:Lr5;

    .line 98
    .line 99
    const-string v2, "picocli.endofoptions"

    .line 100
    .line 101
    iput-object v2, v1, Ls3;->d:Ljava/lang/String;

    .line 102
    .line 103
    new-instance v2, Lo4;

    .line 104
    .line 105
    invoke-direct {v2, v1}, Lo4;-><init>(Ln4;)V

    .line 106
    .line 107
    .line 108
    iput-object v2, p0, Lh3;->b:Lo4;

    .line 109
    .line 110
    new-instance v1, Ljava/util/LinkedHashMap;

    .line 111
    .line 112
    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 113
    .line 114
    .line 115
    iput-object v1, p0, Lh3;->e:Ljava/util/LinkedHashMap;

    .line 116
    .line 117
    new-instance v1, Ljava/util/LinkedHashMap;

    .line 118
    .line 119
    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 120
    .line 121
    .line 122
    iput-object v1, p0, Lh3;->f:Ljava/util/LinkedHashMap;

    .line 123
    .line 124
    const-string v1, "commandSpec"

    .line 125
    .line 126
    invoke-static {p1, v1}, Lc5;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 127
    .line 128
    .line 129
    iput-object p1, p0, Lh3;->c:Lw3;

    .line 130
    .line 131
    new-instance v1, Ljava/util/ArrayList;

    .line 132
    .line 133
    invoke-virtual {p1}, Lw3;->j()[Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v2

    .line 137
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 138
    .line 139
    .line 140
    move-result-object v2

    .line 141
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 142
    .line 143
    .line 144
    iput-object v1, p0, Lh3;->g:Ljava/util/List;

    .line 145
    .line 146
    invoke-virtual {p1}, Lw3;->u()Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v2

    .line 150
    invoke-virtual {v1, v0, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 151
    .line 152
    .line 153
    new-instance v1, Lw2;

    .line 154
    .line 155
    invoke-direct {v1, p2}, Lw2;-><init>(Lx2;)V

    .line 156
    .line 157
    .line 158
    iget-object p2, v1, Lw2;->b:Ljava/io/Serializable;

    .line 159
    .line 160
    check-cast p2, Ljava/util/ArrayList;

    .line 161
    .line 162
    const-string v2, "picocli.color.commands"

    .line 163
    .line 164
    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v2

    .line 168
    invoke-virtual {v1, v2, p2}, Lw2;->c(Ljava/lang/String;Ljava/util/List;)V

    .line 169
    .line 170
    .line 171
    iget-object p2, v1, Lw2;->c:Ljava/util/AbstractCollection;

    .line 172
    .line 173
    check-cast p2, Ljava/util/ArrayList;

    .line 174
    .line 175
    const-string v2, "picocli.color.options"

    .line 176
    .line 177
    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object v2

    .line 181
    invoke-virtual {v1, v2, p2}, Lw2;->c(Ljava/lang/String;Ljava/util/List;)V

    .line 182
    .line 183
    .line 184
    iget-object p2, v1, Lw2;->d:Ljava/util/AbstractCollection;

    .line 185
    .line 186
    check-cast p2, Ljava/util/ArrayList;

    .line 187
    .line 188
    const-string v2, "picocli.color.parameters"

    .line 189
    .line 190
    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object v2

    .line 194
    invoke-virtual {v1, v2, p2}, Lw2;->c(Ljava/lang/String;Ljava/util/List;)V

    .line 195
    .line 196
    .line 197
    iget-object p2, v1, Lw2;->e:Ljava/util/AbstractCollection;

    .line 198
    .line 199
    check-cast p2, Ljava/util/ArrayList;

    .line 200
    .line 201
    const-string v2, "picocli.color.optionParams"

    .line 202
    .line 203
    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object v2

    .line 207
    invoke-virtual {v1, v2, p2}, Lw2;->c(Ljava/lang/String;Ljava/util/List;)V

    .line 208
    .line 209
    .line 210
    iget-object p2, v1, Lw2;->f:Ljava/lang/Object;

    .line 211
    .line 212
    check-cast p2, Ljava/util/ArrayList;

    .line 213
    .line 214
    const-string v2, "picocli.color.errors"

    .line 215
    .line 216
    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 217
    .line 218
    .line 219
    move-result-object v2

    .line 220
    invoke-virtual {v1, v2, p2}, Lw2;->c(Ljava/lang/String;Ljava/util/List;)V

    .line 221
    .line 222
    .line 223
    iget-object p2, v1, Lw2;->g:Ljava/lang/Object;

    .line 224
    .line 225
    check-cast p2, Ljava/util/ArrayList;

    .line 226
    .line 227
    const-string v2, "picocli.color.stackTraces"

    .line 228
    .line 229
    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v2

    .line 233
    invoke-virtual {v1, v2, p2}, Lw2;->c(Ljava/lang/String;Ljava/util/List;)V

    .line 234
    .line 235
    .line 236
    new-instance p2, Lx2;

    .line 237
    .line 238
    invoke-direct {p2, v1}, Lx2;-><init>(Lw2;)V

    .line 239
    .line 240
    .line 241
    iput-object p2, p0, Lh3;->d:Lx2;

    .line 242
    .line 243
    new-instance p2, Li0;

    .line 244
    .line 245
    invoke-direct {p2, p1}, Li0;-><init>(Lw3;)V

    .line 246
    .line 247
    .line 248
    iput-object p2, p0, Lh3;->h:Li0;

    .line 249
    .line 250
    iget-object p2, p1, Lw3;->a:Lv3;

    .line 251
    .line 252
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 253
    .line 254
    .line 255
    move-result-object p2

    .line 256
    new-instance v1, Ljava/util/IdentityHashMap;

    .line 257
    .line 258
    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    .line 259
    .line 260
    .line 261
    invoke-interface {p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 262
    .line 263
    .line 264
    move-result-object v2

    .line 265
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 266
    .line 267
    .line 268
    move-result-object v2

    .line 269
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 270
    .line 271
    .line 272
    move-result v4

    .line 273
    if-eqz v4, :cond_1

    .line 274
    .line 275
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    move-result-object v4

    .line 279
    check-cast v4, Lz5;

    .line 280
    .line 281
    invoke-virtual {v1, v4}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 282
    .line 283
    .line 284
    move-result v5

    .line 285
    if-nez v5, :cond_0

    .line 286
    .line 287
    new-instance v5, Ljava/util/ArrayList;

    .line 288
    .line 289
    iget-object v6, v4, Lz5;->a:Lw3;

    .line 290
    .line 291
    invoke-virtual {v6}, Lw3;->j()[Ljava/lang/String;

    .line 292
    .line 293
    .line 294
    move-result-object v6

    .line 295
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 296
    .line 297
    .line 298
    move-result-object v6

    .line 299
    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 300
    .line 301
    .line 302
    invoke-virtual {v1, v4, v5}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    .line 304
    .line 305
    goto :goto_0

    .line 306
    :cond_1
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 307
    .line 308
    .line 309
    move-result-object v2

    .line 310
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 311
    .line 312
    .line 313
    move-result-object v2

    .line 314
    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 315
    .line 316
    .line 317
    move-result v4

    .line 318
    if-eqz v4, :cond_3

    .line 319
    .line 320
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 321
    .line 322
    .line 323
    move-result-object v4

    .line 324
    check-cast v4, Ljava/util/Map$Entry;

    .line 325
    .line 326
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    move-result-object v5

    .line 330
    invoke-virtual {v1, v5}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    .line 332
    .line 333
    move-result-object v5

    .line 334
    check-cast v5, Ljava/util/List;

    .line 335
    .line 336
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 337
    .line 338
    .line 339
    move-result-object v6

    .line 340
    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 341
    .line 342
    .line 343
    move-result v6

    .line 344
    if-nez v6, :cond_2

    .line 345
    .line 346
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 347
    .line 348
    .line 349
    move-result-object v4

    .line 350
    invoke-interface {v5, v0, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 351
    .line 352
    .line 353
    goto :goto_1

    .line 354
    :cond_3
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 355
    .line 356
    .line 357
    move-result-object p2

    .line 358
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 359
    .line 360
    .line 361
    move-result-object p2

    .line 362
    :cond_4
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 363
    .line 364
    .line 365
    move-result v0

    .line 366
    if-eqz v0, :cond_8

    .line 367
    .line 368
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 369
    .line 370
    .line 371
    move-result-object v0

    .line 372
    check-cast v0, Ljava/util/Map$Entry;

    .line 373
    .line 374
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 375
    .line 376
    .line 377
    move-result-object v0

    .line 378
    check-cast v0, Lz5;

    .line 379
    .line 380
    invoke-virtual {v1, v0}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 381
    .line 382
    .line 383
    move-result-object v2

    .line 384
    check-cast v2, Ljava/util/List;

    .line 385
    .line 386
    if-nez v2, :cond_5

    .line 387
    .line 388
    goto :goto_2

    .line 389
    :cond_5
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 390
    .line 391
    .line 392
    move-result-object v4

    .line 393
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 394
    .line 395
    .line 396
    move-result-object v5

    .line 397
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 398
    .line 399
    .line 400
    move-result v5

    .line 401
    sub-int/2addr v5, v3

    .line 402
    invoke-virtual {v4, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 403
    .line 404
    .line 405
    move-result-object v4

    .line 406
    iget-object v5, p0, Lh3;->c:Lw3;

    .line 407
    .line 408
    iget-object v5, v5, Lw3;->q:Lz4;

    .line 409
    .line 410
    iget-object v6, v5, Lz4;->a:Ll2;

    .line 411
    .line 412
    if-nez v6, :cond_6

    .line 413
    .line 414
    new-instance v6, Ll2;

    .line 415
    .line 416
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 417
    .line 418
    .line 419
    iput-object v6, v5, Lz4;->a:Ll2;

    .line 420
    .line 421
    :cond_6
    iget-object v0, v0, Lz5;->a:Lw3;

    .line 422
    .line 423
    iget-object v5, p0, Lh3;->d:Lx2;

    .line 424
    .line 425
    new-instance v6, Lh3;

    .line 426
    .line 427
    invoke-direct {v6, v0, v5}, Lh3;-><init>(Lw3;Lx2;)V

    .line 428
    .line 429
    .line 430
    iput-object v2, v6, Lh3;->g:Ljava/util/List;

    .line 431
    .line 432
    iget-object v0, p0, Lh3;->e:Ljava/util/LinkedHashMap;

    .line 433
    .line 434
    invoke-interface {v0, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 435
    .line 436
    .line 437
    iget-object v0, v6, Lh3;->c:Lw3;

    .line 438
    .line 439
    iget-object v0, v0, Lw3;->q:Lz4;

    .line 440
    .line 441
    iget-object v0, v0, Lz4;->n:Ljava/lang/Boolean;

    .line 442
    .line 443
    if-nez v0, :cond_7

    .line 444
    .line 445
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 446
    .line 447
    :cond_7
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 448
    .line 449
    .line 450
    move-result v0

    .line 451
    if-nez v0, :cond_4

    .line 452
    .line 453
    iget-object v0, p0, Lh3;->f:Ljava/util/LinkedHashMap;

    .line 454
    .line 455
    invoke-interface {v0, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 456
    .line 457
    .line 458
    goto :goto_2

    .line 459
    :cond_8
    iget-object p0, p0, Lh3;->a:Lt4;

    .line 460
    .line 461
    iput-object p1, p0, Lt3;->j:Lw3;

    .line 462
    .line 463
    return-void
.end method

.method public static b(Ljava/lang/String;Lt2;Lx2;Lo4;Li0;)Lt2;
    .locals 5

    .line 1
    iget-boolean v0, p3, Lt3;->c:Z

    .line 2
    .line 3
    if-nez v0, :cond_5

    .line 4
    .line 5
    invoke-virtual {p3}, Lo4;->x()[Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    new-instance v1, Lx0;

    .line 10
    .line 11
    const/4 v2, 0x4

    .line 12
    invoke-direct {v1, v2}, Lx0;-><init>(B)V

    .line 13
    .line 14
    .line 15
    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 16
    .line 17
    .line 18
    const/4 v1, 0x0

    .line 19
    aget-object v0, v0, v1

    .line 20
    .line 21
    iget-boolean v3, p3, Lo4;->U:Z

    .line 22
    .line 23
    if-eqz v3, :cond_1

    .line 24
    .line 25
    iget-object v0, p3, Lt3;->j:Lw3;

    .line 26
    .line 27
    if-nez v0, :cond_0

    .line 28
    .line 29
    invoke-static {}, Ls5;->b()Ls5;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    goto :goto_0

    .line 34
    :cond_0
    iget-object v0, v0, Lw3;->A:Ls5;

    .line 35
    .line 36
    :goto_0
    invoke-virtual {p3}, Lo4;->x()[Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v3

    .line 40
    new-instance v4, Lx0;

    .line 41
    .line 42
    invoke-direct {v4, v2}, Lx0;-><init>(B)V

    .line 43
    .line 44
    .line 45
    invoke-static {v3, v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 46
    .line 47
    .line 48
    aget-object v1, v3, v1

    .line 49
    .line 50
    invoke-virtual {v0, v1}, Ls5;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    :cond_1
    iget-object v1, p2, Lx2;->b:Ljava/util/List;

    .line 55
    .line 56
    invoke-virtual {p2, v0, v1}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    iget-object v1, p2, Lx2;->g:Lu2;

    .line 61
    .line 62
    iget-object p2, p2, Lx2;->d:Ljava/util/List;

    .line 63
    .line 64
    invoke-virtual {p4, p3, v1, p2}, Li0;->c(Lt3;Lu2;Ljava/util/List;)Lt2;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    invoke-virtual {p1, p0}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    invoke-virtual {p3}, Lt3;->r()Z

    .line 73
    .line 74
    .line 75
    move-result p1

    .line 76
    if-eqz p1, :cond_3

    .line 77
    .line 78
    invoke-virtual {p0, v0}, Lt2;->a(Lt2;)Lt2;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    invoke-virtual {p0, p2}, Lt2;->a(Lt2;)Lt2;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    const-string p1, ""

    .line 87
    .line 88
    invoke-virtual {p0, p1}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-virtual {p3}, Lt3;->o()Z

    .line 93
    .line 94
    .line 95
    move-result p1

    .line 96
    if-eqz p1, :cond_2

    .line 97
    .line 98
    const-string p1, " ["

    .line 99
    .line 100
    invoke-virtual {p0, p1}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    invoke-virtual {p0, v0}, Lt2;->a(Lt2;)Lt2;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    invoke-virtual {p0, p2}, Lt2;->a(Lt2;)Lt2;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    const-string p1, "]..."

    .line 113
    .line 114
    invoke-virtual {p0, p1}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    :cond_2
    return-object p0

    .line 119
    :cond_3
    const-string p1, "["

    .line 120
    .line 121
    invoke-virtual {p0, p1}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    invoke-virtual {p0, v0}, Lt2;->a(Lt2;)Lt2;

    .line 126
    .line 127
    .line 128
    move-result-object p0

    .line 129
    invoke-virtual {p0, p2}, Lt2;->a(Lt2;)Lt2;

    .line 130
    .line 131
    .line 132
    move-result-object p0

    .line 133
    const-string p1, "]"

    .line 134
    .line 135
    invoke-virtual {p0, p1}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    invoke-virtual {p3}, Lt3;->o()Z

    .line 140
    .line 141
    .line 142
    move-result p1

    .line 143
    if-eqz p1, :cond_4

    .line 144
    .line 145
    const-string p1, "..."

    .line 146
    .line 147
    invoke-virtual {p0, p1}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 148
    .line 149
    .line 150
    move-result-object p0

    .line 151
    :cond_4
    return-object p0

    .line 152
    :cond_5
    return-object p1
.end method

.method public static e(Lx2;Lt3;[Ljava/lang/String;[Z)[Lt2;
    .locals 4

    .line 1
    new-instance v0, Lt2;

    .line 2
    .line 3
    iget-object v1, p0, Lx2;->g:Lu2;

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    sget-object v2, Lz5;->h:Ln5;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    if-eqz p2, :cond_1

    .line 12
    .line 13
    array-length v3, p2

    .line 14
    if-gtz v3, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    aget-object p2, p2, v2

    .line 18
    .line 19
    goto :goto_1

    .line 20
    :cond_1
    :goto_0
    const-string p2, ""

    .line 21
    .line 22
    :goto_1
    invoke-direct {v0, v1, p2, p0}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Lt2;->d()[Lt2;

    .line 26
    .line 27
    .line 28
    move-result-object p2

    .line 29
    array-length v0, p2

    .line 30
    const/4 v1, 0x1

    .line 31
    if-eqz v0, :cond_3

    .line 32
    .line 33
    array-length v0, p2

    .line 34
    if-ne v0, v1, :cond_2

    .line 35
    .line 36
    aget-object v0, p2, v2

    .line 37
    .line 38
    iget-object v0, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-nez v0, :cond_2

    .line 45
    .line 46
    goto :goto_2

    .line 47
    :cond_2
    return-object p2

    .line 48
    :cond_3
    :goto_2
    aget-boolean p2, p3, v2

    .line 49
    .line 50
    if-eqz p2, :cond_4

    .line 51
    .line 52
    new-instance p2, Lt2;

    .line 53
    .line 54
    iget-object v0, p0, Lx2;->g:Lu2;

    .line 55
    .line 56
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    invoke-virtual {p1, v1}, Lt3;->c(Z)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    const-string v1, "  Default: "

    .line 64
    .line 65
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    invoke-direct {p2, v0, p1, p0}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 70
    .line 71
    .line 72
    filled-new-array {p2}, [Lt2;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    aput-boolean v2, p3, v2

    .line 77
    .line 78
    return-object p0

    .line 79
    :cond_4
    sget-object p0, Lu2;->d:Lt2;

    .line 80
    .line 81
    filled-new-array {p0}, [Lt2;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    return-object p0
.end method

.method public static g(Lu2;)Lx2;
    .locals 6

    .line 1
    new-instance v0, Lw2;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lw2;-><init>(Lu2;)V

    .line 4
    .line 5
    .line 6
    const/4 p0, 0x1

    .line 7
    new-array v1, p0, [Lp2;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    sget-object v3, Lr2;->d:Lr2;

    .line 11
    .line 12
    aput-object v3, v1, v2

    .line 13
    .line 14
    iget-object v4, v0, Lw2;->b:Ljava/io/Serializable;

    .line 15
    .line 16
    check-cast v4, Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-virtual {v0, v4, v1}, Lw2;->a(Ljava/util/List;[Lp2;)V

    .line 19
    .line 20
    .line 21
    new-array v1, p0, [Lp2;

    .line 22
    .line 23
    sget-object v4, Lr2;->g:Lr2;

    .line 24
    .line 25
    aput-object v4, v1, v2

    .line 26
    .line 27
    iget-object v5, v0, Lw2;->c:Ljava/util/AbstractCollection;

    .line 28
    .line 29
    check-cast v5, Ljava/util/ArrayList;

    .line 30
    .line 31
    invoke-virtual {v0, v5, v1}, Lw2;->a(Ljava/util/List;[Lp2;)V

    .line 32
    .line 33
    .line 34
    new-array v1, p0, [Lp2;

    .line 35
    .line 36
    aput-object v4, v1, v2

    .line 37
    .line 38
    iget-object v4, v0, Lw2;->d:Ljava/util/AbstractCollection;

    .line 39
    .line 40
    check-cast v4, Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-virtual {v0, v4, v1}, Lw2;->a(Ljava/util/List;[Lp2;)V

    .line 43
    .line 44
    .line 45
    new-array v1, p0, [Lp2;

    .line 46
    .line 47
    sget-object v4, Lr2;->e:Lr2;

    .line 48
    .line 49
    aput-object v4, v1, v2

    .line 50
    .line 51
    iget-object v5, v0, Lw2;->e:Ljava/util/AbstractCollection;

    .line 52
    .line 53
    check-cast v5, Ljava/util/ArrayList;

    .line 54
    .line 55
    invoke-virtual {v0, v5, v1}, Lw2;->a(Ljava/util/List;[Lp2;)V

    .line 56
    .line 57
    .line 58
    const/4 v1, 0x2

    .line 59
    new-array v1, v1, [Lp2;

    .line 60
    .line 61
    sget-object v5, Lr2;->f:Lr2;

    .line 62
    .line 63
    aput-object v5, v1, v2

    .line 64
    .line 65
    aput-object v3, v1, p0

    .line 66
    .line 67
    iget-object v3, v0, Lw2;->f:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast v3, Ljava/util/ArrayList;

    .line 70
    .line 71
    invoke-virtual {v0, v3, v1}, Lw2;->a(Ljava/util/List;[Lp2;)V

    .line 72
    .line 73
    .line 74
    new-array p0, p0, [Lp2;

    .line 75
    .line 76
    aput-object v4, p0, v2

    .line 77
    .line 78
    iget-object v1, v0, Lw2;->g:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast v1, Ljava/util/ArrayList;

    .line 81
    .line 82
    invoke-virtual {v0, v1, p0}, Lw2;->a(Ljava/util/List;[Lp2;)V

    .line 83
    .line 84
    .line 85
    new-instance p0, Lx2;

    .line 86
    .line 87
    invoke-direct {p0, v0}, Lx2;-><init>(Lw2;)V

    .line 88
    .line 89
    .line 90
    return-object p0
.end method

.method public static varargs i(Lu2;IZ[Ljava/lang/String;Ljava/lang/StringBuilder;[Ljava/lang/Object;)V
    .locals 1

    .line 1
    if-eqz p3, :cond_1

    .line 2
    .line 3
    filled-new-array {p1}, [I

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {p0}, Lh3;->g(Lu2;)Lx2;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0, p1}, Lf3;->f(Lx2;[I)Lf3;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    iput-boolean p2, p0, Lf3;->f:Z

    .line 16
    .line 17
    const/4 p1, 0x0

    .line 18
    iput p1, p0, Lf3;->c:I

    .line 19
    .line 20
    array-length p2, p3

    .line 21
    :goto_0
    if-ge p1, p2, :cond_0

    .line 22
    .line 23
    aget-object v0, p3, p1

    .line 24
    .line 25
    invoke-static {v0, p5}, Lz5;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    filled-new-array {v0}, [Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-virtual {p0, v0}, Lf3;->c([Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    add-int/lit8 p1, p1, 0x1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    invoke-virtual {p0, p4}, Lf3;->h(Ljava/lang/StringBuilder;)V

    .line 40
    .line 41
    .line 42
    :cond_1
    return-void
.end method

.method public static j(Ljava/util/List;Ljava/util/ArrayList;)V
    .locals 4

    .line 1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_3

    .line 10
    .line 11
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Lr3;

    .line 16
    .line 17
    iget-object v1, v0, Lr3;->k:Ljava/util/List;

    .line 18
    .line 19
    invoke-static {v1, p1}, Lh3;->j(Ljava/util/List;Ljava/util/ArrayList;)V

    .line 20
    .line 21
    .line 22
    iget-object v1, v0, Lr3;->a:Ljava/lang/String;

    .line 23
    .line 24
    iget-object v2, v0, Lr3;->m:Li4;

    .line 25
    .line 26
    if-eqz v2, :cond_1

    .line 27
    .line 28
    iget-object v3, v0, Lr3;->b:Ljava/lang/String;

    .line 29
    .line 30
    invoke-virtual {v2, v3}, Li4;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    if-eqz v2, :cond_1

    .line 35
    .line 36
    move-object v1, v2

    .line 37
    :cond_1
    iget-object v2, v0, Lr3;->n:Ls5;

    .line 38
    .line 39
    if-eqz v2, :cond_2

    .line 40
    .line 41
    invoke-virtual {v2, v1}, Ls5;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    :cond_2
    if-eqz v1, :cond_0

    .line 46
    .line 47
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_3
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lh3;->c:Lw3;

    .line 2
    .line 3
    iget-object p0, p0, Lw3;->q:Lz4;

    .line 4
    .line 5
    invoke-virtual {p0}, Lz4;->a()Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final c()Lc3;
    .locals 15

    .line 1
    iget-object v0, p0, Lh3;->c:Lw3;

    .line 2
    .line 3
    iget-object v1, v0, Lw3;->i:Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    iget-object v2, v0, Lw3;->j:Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    invoke-virtual {p0}, Lh3;->d()La3;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    iget-object v4, v0, Lw3;->q:Lz4;

    .line 20
    .line 21
    invoke-virtual {v4}, Lz4;->a()Z

    .line 22
    .line 23
    .line 24
    move-result v4

    .line 25
    iget-object v0, v0, Lw3;->q:Lz4;

    .line 26
    .line 27
    iget-object v5, v0, Lz4;->C:Ljava/lang/Integer;

    .line 28
    .line 29
    if-nez v5, :cond_0

    .line 30
    .line 31
    const/16 v5, 0x14

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 35
    .line 36
    .line 37
    move-result v5

    .line 38
    :goto_0
    const/4 v6, 0x1

    .line 39
    add-int/2addr v5, v6

    .line 40
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    const/4 v7, 0x0

    .line 45
    move v8, v7

    .line 46
    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 47
    .line 48
    .line 49
    move-result v9

    .line 50
    iget-object v10, p0, Lh3;->d:Lx2;

    .line 51
    .line 52
    iget-object v11, p0, Lh3;->h:Li0;

    .line 53
    .line 54
    const/4 v12, 0x3

    .line 55
    if-eqz v9, :cond_4

    .line 56
    .line 57
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v9

    .line 61
    check-cast v9, Lo4;

    .line 62
    .line 63
    iget-boolean v13, v9, Lt3;->c:Z

    .line 64
    .line 65
    if-eqz v13, :cond_2

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_2
    invoke-virtual {v3, v9, v11, v10}, La3;->e(Lo4;Li0;Lx2;)[[Lt2;

    .line 69
    .line 70
    .line 71
    move-result-object v9

    .line 72
    if-eqz v4, :cond_3

    .line 73
    .line 74
    aget-object v9, v9, v7

    .line 75
    .line 76
    aget-object v9, v9, v12

    .line 77
    .line 78
    iget v10, v9, Lt2;->c:I

    .line 79
    .line 80
    invoke-virtual {v9, v10}, Lt2;->c(I)I

    .line 81
    .line 82
    .line 83
    move-result v9

    .line 84
    goto :goto_2

    .line 85
    :cond_3
    aget-object v9, v9, v7

    .line 86
    .line 87
    aget-object v9, v9, v12

    .line 88
    .line 89
    iget v9, v9, Lt2;->c:I

    .line 90
    .line 91
    :goto_2
    if-ge v9, v5, :cond_1

    .line 92
    .line 93
    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    .line 94
    .line 95
    .line 96
    move-result v8

    .line 97
    goto :goto_1

    .line 98
    :cond_4
    new-instance v1, Ljava/util/ArrayList;

    .line 99
    .line 100
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {p0}, Lh3;->h()Z

    .line 104
    .line 105
    .line 106
    move-result v2

    .line 107
    if-eqz v2, :cond_5

    .line 108
    .line 109
    iget-object v2, p0, Lh3;->a:Lt4;

    .line 110
    .line 111
    invoke-virtual {v1, v7, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 112
    .line 113
    .line 114
    iget-object v3, v0, Lz4;->F:Li4;

    .line 115
    .line 116
    iput-object v3, v2, Lt3;->i:Li4;

    .line 117
    .line 118
    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 119
    .line 120
    .line 121
    move-result v2

    .line 122
    move v3, v7

    .line 123
    :cond_6
    :goto_3
    if-ge v3, v2, :cond_9

    .line 124
    .line 125
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v9

    .line 129
    add-int/lit8 v3, v3, 0x1

    .line 130
    .line 131
    check-cast v9, Lt4;

    .line 132
    .line 133
    iget-boolean v13, v9, Lt3;->c:Z

    .line 134
    .line 135
    if-eqz v13, :cond_7

    .line 136
    .line 137
    goto :goto_3

    .line 138
    :cond_7
    iget-object v13, v10, Lx2;->g:Lu2;

    .line 139
    .line 140
    iget-object v14, v10, Lx2;->c:Ljava/util/List;

    .line 141
    .line 142
    invoke-virtual {v11, v9, v13, v14}, Li0;->c(Lt3;Lu2;Ljava/util/List;)Lt2;

    .line 143
    .line 144
    .line 145
    move-result-object v9

    .line 146
    iget v13, v9, Lt2;->c:I

    .line 147
    .line 148
    if-eqz v4, :cond_8

    .line 149
    .line 150
    invoke-virtual {v9, v13}, Lt2;->c(I)I

    .line 151
    .line 152
    .line 153
    move-result v13

    .line 154
    :cond_8
    if-ge v13, v5, :cond_6

    .line 155
    .line 156
    invoke-static {v8, v13}, Ljava/lang/Math;->max(II)I

    .line 157
    .line 158
    .line 159
    move-result v8

    .line 160
    goto :goto_3

    .line 161
    :cond_9
    add-int/2addr v8, v12

    .line 162
    invoke-virtual {p0}, Lh3;->k()I

    .line 163
    .line 164
    .line 165
    move-result v1

    .line 166
    add-int/lit8 v1, v1, -0x5

    .line 167
    .line 168
    sub-int/2addr v1, v8

    .line 169
    new-instance v2, Lz2;

    .line 170
    .line 171
    const/4 v3, 0x2

    .line 172
    sget-object v4, Ly2;->a:Ly2;

    .line 173
    .line 174
    invoke-direct {v2, v3, v7, v4}, Lz2;-><init>(IILy2;)V

    .line 175
    .line 176
    .line 177
    new-instance v5, Lz2;

    .line 178
    .line 179
    sget-object v9, Ly2;->b:Ly2;

    .line 180
    .line 181
    invoke-direct {v5, v3, v7, v9}, Lz2;-><init>(IILy2;)V

    .line 182
    .line 183
    .line 184
    new-instance v3, Lz2;

    .line 185
    .line 186
    invoke-direct {v3, v6, v7, v4}, Lz2;-><init>(IILy2;)V

    .line 187
    .line 188
    .line 189
    new-instance v4, Lz2;

    .line 190
    .line 191
    invoke-direct {v4, v8, v6, v9}, Lz2;-><init>(IILy2;)V

    .line 192
    .line 193
    .line 194
    new-instance v7, Lz2;

    .line 195
    .line 196
    sget-object v8, Ly2;->c:Ly2;

    .line 197
    .line 198
    invoke-direct {v7, v1, v6, v8}, Lz2;-><init>(IILy2;)V

    .line 199
    .line 200
    .line 201
    filled-new-array {v2, v5, v3, v4, v7}, [Lz2;

    .line 202
    .line 203
    .line 204
    move-result-object v1

    .line 205
    new-instance v2, Lf3;

    .line 206
    .line 207
    invoke-direct {v2, v10, v1}, Lf3;-><init>(Lx2;[Lz2;)V

    .line 208
    .line 209
    .line 210
    invoke-virtual {v0}, Lz4;->a()Z

    .line 211
    .line 212
    .line 213
    move-result v1

    .line 214
    iput-boolean v1, v2, Lf3;->f:Z

    .line 215
    .line 216
    new-instance v1, Lc3;

    .line 217
    .line 218
    invoke-virtual {p0}, Lh3;->d()La3;

    .line 219
    .line 220
    .line 221
    move-result-object p0

    .line 222
    new-instance v3, Lb3;

    .line 223
    .line 224
    iget-object v4, v0, Lz4;->k:Ljava/lang/Boolean;

    .line 225
    .line 226
    if-nez v4, :cond_a

    .line 227
    .line 228
    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 229
    .line 230
    :cond_a
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 231
    .line 232
    .line 233
    move-result v4

    .line 234
    new-instance v5, Ljava/lang/StringBuilder;

    .line 235
    .line 236
    const-string v6, ""

    .line 237
    .line 238
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 239
    .line 240
    .line 241
    iget-object v0, v0, Lz4;->p:Ljava/lang/Character;

    .line 242
    .line 243
    if-nez v0, :cond_b

    .line 244
    .line 245
    const/16 v0, 0x20

    .line 246
    .line 247
    goto :goto_4

    .line 248
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Character;->charValue()C

    .line 249
    .line 250
    .line 251
    move-result v0

    .line 252
    :goto_4
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 253
    .line 254
    .line 255
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object v0

    .line 259
    invoke-direct {v3, v0, v4}, Lb3;-><init>(Ljava/lang/String;Z)V

    .line 260
    .line 261
    .line 262
    invoke-direct {v1, v10, v2, p0, v3}, Lc3;-><init>(Lx2;Lf3;La3;Lb3;)V

    .line 263
    .line 264
    .line 265
    return-object v1
.end method

.method public final d()La3;
    .locals 4

    .line 1
    new-instance v0, La3;

    .line 2
    .line 3
    iget-object p0, p0, Lh3;->c:Lw3;

    .line 4
    .line 5
    iget-object v1, p0, Lw3;->q:Lz4;

    .line 6
    .line 7
    iget-object v1, v1, Lz4;->k:Ljava/lang/Boolean;

    .line 8
    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 12
    .line 13
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    new-instance v2, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v3, ""

    .line 20
    .line 21
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    iget-object p0, p0, Lw3;->q:Lz4;

    .line 25
    .line 26
    iget-object p0, p0, Lz4;->p:Ljava/lang/Character;

    .line 27
    .line 28
    if-nez p0, :cond_1

    .line 29
    .line 30
    const/16 p0, 0x20

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Character;->charValue()C

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    :goto_0
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-direct {v0, p0, v1}, La3;-><init>(Ljava/lang/String;Z)V

    .line 45
    .line 46
    .line 47
    return-object v0
.end method

.method public final varargs f(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 7

    .line 1
    iget-object v0, p0, Lh3;->d:Lx2;

    .line 2
    .line 3
    iget-object v1, v0, Lx2;->g:Lu2;

    .line 4
    .line 5
    invoke-virtual {p0}, Lh3;->k()I

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    invoke-virtual {p0}, Lh3;->a()Z

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    filled-new-array {p1}, [Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v4

    .line 17
    new-instance v5, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 20
    .line 21
    .line 22
    move-object v6, p2

    .line 23
    invoke-static/range {v1 .. v6}, Lh3;->i(Lu2;IZ[Ljava/lang/String;Ljava/lang/StringBuilder;[Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    new-instance p0, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p2

    .line 32
    const-string v0, "line.separator"

    .line 33
    .line 34
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    const/4 v2, 0x0

    .line 43
    if-eqz v1, :cond_0

    .line 44
    .line 45
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 46
    .line 47
    .line 48
    move-result v1

    .line 49
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    sub-int/2addr v1, v0

    .line 58
    invoke-virtual {p2, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p2

    .line 62
    :cond_0
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    new-instance p2, Ljava/lang/String;

    .line 66
    .line 67
    const/16 v0, 0x20

    .line 68
    .line 69
    if-nez p1, :cond_1

    .line 70
    .line 71
    goto :goto_1

    .line 72
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    add-int/lit8 v1, v1, -0x1

    .line 77
    .line 78
    :goto_0
    if-ltz v1, :cond_2

    .line 79
    .line 80
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    .line 81
    .line 82
    .line 83
    move-result v3

    .line 84
    if-ne v3, v0, :cond_2

    .line 85
    .line 86
    add-int/lit8 v2, v2, 0x1

    .line 87
    .line 88
    add-int/lit8 v1, v1, -0x1

    .line 89
    .line 90
    goto :goto_0

    .line 91
    :cond_2
    :goto_1
    new-array p1, v2, [C

    .line 92
    .line 93
    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([CC)V

    .line 94
    .line 95
    .line 96
    invoke-direct {p2, p1}, Ljava/lang/String;-><init>([C)V

    .line 97
    .line 98
    .line 99
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object p0

    .line 106
    return-object p0
.end method

.method public final h()Z
    .locals 1

    .line 1
    iget-object p0, p0, Lh3;->c:Lw3;

    .line 2
    .line 3
    iget-object v0, p0, Lw3;->o:Lp4;

    .line 4
    .line 5
    iget-boolean v0, v0, Lp4;->a:Z

    .line 6
    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    iget-object p0, p0, Lw3;->q:Lz4;

    .line 10
    .line 11
    iget-object p0, p0, Lz4;->l:Ljava/lang/Boolean;

    .line 12
    .line 13
    if-nez p0, :cond_0

    .line 14
    .line 15
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 16
    .line 17
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    if-eqz p0, :cond_1

    .line 22
    .line 23
    const/4 p0, 0x1

    .line 24
    return p0

    .line 25
    :cond_1
    const/4 p0, 0x0

    .line 26
    return p0
.end method

.method public final k()I
    .locals 0

    .line 1
    iget-object p0, p0, Lh3;->c:Lw3;

    .line 2
    .line 3
    iget-object p0, p0, Lw3;->q:Lz4;

    .line 4
    .line 5
    invoke-virtual {p0}, Lz4;->n()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method
