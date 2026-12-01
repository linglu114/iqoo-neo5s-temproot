.class public final Lr3;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements La4;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Z

.field public final d:Lr5;

.field public final e:Z

.field public final f:I

.field public final g:Lz3;

.field public final h:Ld4;

.field public final i:Lb4;

.field public final j:Lu4;

.field public final k:Ljava/util/List;

.field public final l:Ljava/util/Set;

.field public m:Li4;

.field public n:Ls5;

.field public final o:Lr3;

.field public final p:Ljava/lang/String;

.field public final q:Ljava/util/List;


# direct methods
.method public constructor <init>(Lq3;)V
    .locals 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "1"

    .line 5
    .line 6
    iput-object v0, p0, Lr3;->p:Ljava/lang/String;

    .line 7
    .line 8
    const-string v0, "__no_heading__"

    .line 9
    .line 10
    iget-object v1, p1, Lq3;->e:Ljava/lang/String;

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const/4 v1, 0x0

    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    move-object v0, v1

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    iget-object v0, p1, Lq3;->e:Ljava/lang/String;

    .line 22
    .line 23
    :goto_0
    iput-object v0, p0, Lr3;->a:Ljava/lang/String;

    .line 24
    .line 25
    const-string v0, "__no_heading_key__"

    .line 26
    .line 27
    iget-object v2, p1, Lq3;->f:Ljava/lang/String;

    .line 28
    .line 29
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-eqz v0, :cond_1

    .line 34
    .line 35
    move-object v0, v1

    .line 36
    goto :goto_1

    .line 37
    :cond_1
    iget-object v0, p1, Lq3;->f:Ljava/lang/String;

    .line 38
    .line 39
    :goto_1
    iput-object v0, p0, Lr3;->b:Ljava/lang/String;

    .line 40
    .line 41
    iget-boolean v0, p1, Lq3;->g:Z

    .line 42
    .line 43
    const/4 v2, 0x1

    .line 44
    if-eqz v0, :cond_2

    .line 45
    .line 46
    iget-boolean v0, p1, Lq3;->i:Z

    .line 47
    .line 48
    if-eqz v0, :cond_2

    .line 49
    .line 50
    move v0, v2

    .line 51
    goto :goto_2

    .line 52
    :cond_2
    const/4 v0, 0x0

    .line 53
    :goto_2
    iput-boolean v0, p0, Lr3;->c:Z

    .line 54
    .line 55
    iget-object v0, p1, Lq3;->h:Lr5;

    .line 56
    .line 57
    iput-object v0, p0, Lr3;->d:Lr5;

    .line 58
    .line 59
    iget v3, v0, Lr5;->b:I

    .line 60
    .line 61
    if-lez v3, :cond_c

    .line 62
    .line 63
    iget-boolean v0, p1, Lq3;->i:Z

    .line 64
    .line 65
    iput-boolean v0, p0, Lr3;->e:Z

    .line 66
    .line 67
    iget v0, p1, Lq3;->j:I

    .line 68
    .line 69
    iput v0, p0, Lr3;->f:I

    .line 70
    .line 71
    iget-object v0, p1, Lq3;->d:Lu4;

    .line 72
    .line 73
    iput-object v0, p0, Lr3;->j:Lu4;

    .line 74
    .line 75
    iget-object v0, p1, Lq3;->a:Lz3;

    .line 76
    .line 77
    iput-object v0, p0, Lr3;->g:Lz3;

    .line 78
    .line 79
    iget-object v1, p1, Lq3;->b:Ld4;

    .line 80
    .line 81
    iput-object v1, p0, Lr3;->h:Ld4;

    .line 82
    .line 83
    iget-object v3, p1, Lq3;->c:Lb4;

    .line 84
    .line 85
    iput-object v3, p0, Lr3;->i:Lb4;

    .line 86
    .line 87
    new-instance v4, Ljava/util/ArrayList;

    .line 88
    .line 89
    iget-object v5, p1, Lq3;->m:Ljava/util/ArrayList;

    .line 90
    .line 91
    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 92
    .line 93
    .line 94
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 95
    .line 96
    .line 97
    move-result-object v4

    .line 98
    iput-object v4, p0, Lr3;->q:Ljava/util/List;

    .line 99
    .line 100
    new-instance v4, Ljava/util/LinkedHashSet;

    .line 101
    .line 102
    iget-object v5, p1, Lq3;->k:Ljava/util/ArrayList;

    .line 103
    .line 104
    invoke-direct {v4, v5}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 105
    .line 106
    .line 107
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 108
    .line 109
    .line 110
    move-result-object v4

    .line 111
    iput-object v4, p0, Lr3;->l:Ljava/util/Set;

    .line 112
    .line 113
    new-instance v5, Ljava/util/ArrayList;

    .line 114
    .line 115
    iget-object v6, p1, Lq3;->l:Ljava/util/ArrayList;

    .line 116
    .line 117
    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 118
    .line 119
    .line 120
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 121
    .line 122
    .line 123
    move-result-object v5

    .line 124
    iput-object v5, p0, Lr3;->k:Ljava/util/List;

    .line 125
    .line 126
    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    .line 127
    .line 128
    .line 129
    move-result v4

    .line 130
    if-eqz v4, :cond_4

    .line 131
    .line 132
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 133
    .line 134
    .line 135
    move-result v4

    .line 136
    if-eqz v4, :cond_4

    .line 137
    .line 138
    new-instance p0, Ll3;

    .line 139
    .line 140
    new-instance p1, Ljava/lang/StringBuilder;

    .line 141
    .line 142
    const-string v2, "ArgGroup has no options or positional parameters, and no subgroups: "

    .line 143
    .line 144
    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 145
    .line 146
    .line 147
    if-nez v0, :cond_3

    .line 148
    .line 149
    move-object v0, v1

    .line 150
    :cond_3
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    const-string v0, " in "

    .line 154
    .line 155
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object p1

    .line 165
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    throw p0

    .line 169
    :cond_4
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 170
    .line 171
    .line 172
    move-result-object v0

    .line 173
    move v1, v2

    .line 174
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 175
    .line 176
    .line 177
    move-result v3

    .line 178
    if-eqz v3, :cond_5

    .line 179
    .line 180
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    move-result-object v3

    .line 184
    check-cast v3, Lr3;

    .line 185
    .line 186
    iput-object p0, v3, Lr3;->o:Lr3;

    .line 187
    .line 188
    new-instance v4, Ljava/lang/StringBuilder;

    .line 189
    .line 190
    iget-object v5, p0, Lr3;->p:Ljava/lang/String;

    .line 191
    .line 192
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    const-string v5, "."

    .line 196
    .line 197
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    .line 199
    .line 200
    add-int/lit8 v5, v1, 0x1

    .line 201
    .line 202
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 203
    .line 204
    .line 205
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v1

    .line 209
    iput-object v1, v3, Lr3;->p:Ljava/lang/String;

    .line 210
    .line 211
    move v1, v5

    .line 212
    goto :goto_3

    .line 213
    :cond_5
    iget-object v0, p0, Lr3;->l:Ljava/util/Set;

    .line 214
    .line 215
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 216
    .line 217
    .line 218
    move-result-object v0

    .line 219
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 220
    .line 221
    .line 222
    move-result v1

    .line 223
    if-eqz v1, :cond_6

    .line 224
    .line 225
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 226
    .line 227
    .line 228
    move-result-object v1

    .line 229
    check-cast v1, Lt3;

    .line 230
    .line 231
    iput-object p0, v1, Lt3;->k:Lr3;

    .line 232
    .line 233
    goto :goto_4

    .line 234
    :cond_6
    iget-boolean v0, p0, Lr3;->e:Z

    .line 235
    .line 236
    const/4 v1, 0x3

    .line 237
    if-nez v0, :cond_7

    .line 238
    .line 239
    iget-boolean p1, p1, Lq3;->g:Z

    .line 240
    .line 241
    if-eqz p1, :cond_7

    .line 242
    .line 243
    invoke-static {}, Lz5;->s()Ln5;

    .line 244
    .line 245
    .line 246
    move-result-object p1

    .line 247
    iget-boolean v0, p0, Lr3;->c:Z

    .line 248
    .line 249
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 250
    .line 251
    .line 252
    move-result-object v0

    .line 253
    invoke-virtual {p0}, Lr3;->l()Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object v3

    .line 257
    filled-new-array {v0, v3}, [Ljava/lang/Object;

    .line 258
    .line 259
    .line 260
    move-result-object v0

    .line 261
    const-string v3, "Setting exclusive=%s because %s is a non-validating group."

    .line 262
    .line 263
    invoke-static {v1, p1, v3, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 264
    .line 265
    .line 266
    :cond_7
    iget-boolean p1, p0, Lr3;->c:Z

    .line 267
    .line 268
    if-eqz p1, :cond_b

    .line 269
    .line 270
    iget-object p1, p0, Lr3;->l:Ljava/util/Set;

    .line 271
    .line 272
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 273
    .line 274
    .line 275
    move-result-object p1

    .line 276
    const-string v0, ""

    .line 277
    .line 278
    move-object v3, v0

    .line 279
    :cond_8
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 280
    .line 281
    .line 282
    move-result v4

    .line 283
    if-eqz v4, :cond_a

    .line 284
    .line 285
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 286
    .line 287
    .line 288
    move-result-object v4

    .line 289
    check-cast v4, Lt3;

    .line 290
    .line 291
    invoke-virtual {v4}, Lt3;->r()Z

    .line 292
    .line 293
    .line 294
    move-result v5

    .line 295
    if-nez v5, :cond_8

    .line 296
    .line 297
    new-instance v5, Ljava/lang/StringBuilder;

    .line 298
    .line 299
    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 300
    .line 301
    .line 302
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    .line 304
    .line 305
    invoke-virtual {v4}, Lt3;->p()Z

    .line 306
    .line 307
    .line 308
    move-result v0

    .line 309
    if-eqz v0, :cond_9

    .line 310
    .line 311
    move-object v0, v4

    .line 312
    check-cast v0, Lo4;

    .line 313
    .line 314
    invoke-virtual {v0}, Lo4;->w()Ljava/lang/String;

    .line 315
    .line 316
    .line 317
    move-result-object v0

    .line 318
    goto :goto_6

    .line 319
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    .line 320
    .line 321
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 322
    .line 323
    .line 324
    iget-object v3, v4, Lt3;->d:Ljava/lang/String;

    .line 325
    .line 326
    invoke-virtual {v4, v3}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 327
    .line 328
    .line 329
    move-result-object v3

    .line 330
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    .line 332
    .line 333
    const-string v3, "["

    .line 334
    .line 335
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 336
    .line 337
    .line 338
    move-object v3, v4

    .line 339
    check-cast v3, Lt4;

    .line 340
    .line 341
    iget-object v3, v3, Lt4;->Q:Lr5;

    .line 342
    .line 343
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 344
    .line 345
    .line 346
    const-string v3, "]"

    .line 347
    .line 348
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 349
    .line 350
    .line 351
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 352
    .line 353
    .line 354
    move-result-object v0

    .line 355
    :goto_6
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 356
    .line 357
    .line 358
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 359
    .line 360
    .line 361
    move-result-object v0

    .line 362
    iput-boolean v2, v4, Lt3;->n:Z

    .line 363
    .line 364
    iput-boolean v2, v4, Lt3;->m:Z

    .line 365
    .line 366
    const-string v3, ","

    .line 367
    .line 368
    goto :goto_5

    .line 369
    :cond_a
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 370
    .line 371
    .line 372
    move-result p1

    .line 373
    if-lez p1, :cond_b

    .line 374
    .line 375
    invoke-static {}, Lz5;->s()Ln5;

    .line 376
    .line 377
    .line 378
    move-result-object p1

    .line 379
    invoke-virtual {p0}, Lr3;->l()Ljava/lang/String;

    .line 380
    .line 381
    .line 382
    move-result-object p0

    .line 383
    filled-new-array {v0, p0}, [Ljava/lang/Object;

    .line 384
    .line 385
    .line 386
    move-result-object p0

    .line 387
    const-string v0, "Made %s required in the group because %s is an exclusive group."

    .line 388
    .line 389
    invoke-static {v1, p1, v0, p0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 390
    .line 391
    .line 392
    :cond_b
    return-void

    .line 393
    :cond_c
    const-string p0, "ArgGroup must have multiplicity that allows at least one occurrence, but had multiplicity="

    .line 394
    .line 395
    invoke-static {v0, p0}, Lc;->k(Ljava/lang/Object;Ljava/lang/String;)V

    .line 396
    .line 397
    .line 398
    throw v1
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lr3;->f()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lr3;->k:Ljava/util/List;

    .line 9
    .line 10
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    check-cast v0, Lr3;

    .line 25
    .line 26
    invoke-virtual {v0, p1}, Lr3;->a(Ljava/util/ArrayList;)V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    return-void
.end method

.method public final b(Ljava/util/ArrayList;)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lr3;->g()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lr3;->k:Ljava/util/List;

    .line 9
    .line 10
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    check-cast v0, Lr3;

    .line 25
    .line 26
    invoke-virtual {v0, p1}, Lr3;->b(Ljava/util/ArrayList;)V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    return-void
.end method

.method public final c()I
    .locals 2

    .line 1
    iget-object v0, p0, Lr3;->l:Ljava/util/Set;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/Set;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object p0, p0, Lr3;->k:Ljava/util/List;

    .line 8
    .line 9
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    check-cast v1, Lr3;

    .line 24
    .line 25
    invoke-virtual {v1}, Lr3;->c()I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    add-int/2addr v0, v1

    .line 30
    goto :goto_0

    .line 31
    :cond_0
    return v0
.end method

.method public final d(Ls5;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lr3;->n:Ls5;

    .line 2
    .line 3
    iget-object p0, p0, Lr3;->k:Ljava/util/List;

    .line 4
    .line 5
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    check-cast v0, Lr3;

    .line 20
    .line 21
    invoke-virtual {v0, p1}, Lr3;->d(Ls5;)V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    return-void
.end method

.method public final e(Li4;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lr3;->m:Li4;

    .line 2
    .line 3
    iget-object p0, p0, Lr3;->k:Ljava/util/List;

    .line 4
    .line 5
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    check-cast v0, Lr3;

    .line 20
    .line 21
    invoke-virtual {v0, p1}, Lr3;->e(Li4;)V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p1, p0, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    instance-of v1, p1, Lr3;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_1

    .line 9
    .line 10
    return v2

    .line 11
    :cond_1
    check-cast p1, Lr3;

    .line 12
    .line 13
    iget-boolean v1, p0, Lr3;->c:Z

    .line 14
    .line 15
    iget-boolean v3, p1, Lr3;->c:Z

    .line 16
    .line 17
    if-ne v1, v3, :cond_2

    .line 18
    .line 19
    iget-object v1, p0, Lr3;->d:Lr5;

    .line 20
    .line 21
    iget-object v3, p1, Lr3;->d:Lr5;

    .line 22
    .line 23
    invoke-static {v1, v3}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-eqz v1, :cond_2

    .line 28
    .line 29
    iget-boolean v1, p0, Lr3;->e:Z

    .line 30
    .line 31
    iget-boolean v3, p1, Lr3;->e:Z

    .line 32
    .line 33
    if-ne v1, v3, :cond_2

    .line 34
    .line 35
    iget v1, p0, Lr3;->f:I

    .line 36
    .line 37
    iget v3, p1, Lr3;->f:I

    .line 38
    .line 39
    if-ne v1, v3, :cond_2

    .line 40
    .line 41
    iget-object v1, p0, Lr3;->a:Ljava/lang/String;

    .line 42
    .line 43
    iget-object v3, p1, Lr3;->a:Ljava/lang/String;

    .line 44
    .line 45
    invoke-static {v1, v3}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result v1

    .line 49
    if-eqz v1, :cond_2

    .line 50
    .line 51
    iget-object v1, p0, Lr3;->b:Ljava/lang/String;

    .line 52
    .line 53
    iget-object v3, p1, Lr3;->b:Ljava/lang/String;

    .line 54
    .line 55
    invoke-static {v1, v3}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    move-result v1

    .line 59
    if-eqz v1, :cond_2

    .line 60
    .line 61
    iget-object v1, p0, Lr3;->k:Ljava/util/List;

    .line 62
    .line 63
    iget-object v3, p1, Lr3;->k:Ljava/util/List;

    .line 64
    .line 65
    invoke-static {v1, v3}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result v1

    .line 69
    if-eqz v1, :cond_2

    .line 70
    .line 71
    iget-object p0, p0, Lr3;->l:Ljava/util/Set;

    .line 72
    .line 73
    iget-object p1, p1, Lr3;->l:Ljava/util/Set;

    .line 74
    .line 75
    invoke-static {p0, p1}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result p0

    .line 79
    if-eqz p0, :cond_2

    .line 80
    .line 81
    return v0

    .line 82
    :cond_2
    return v2
.end method

.method public final f()Ljava/util/List;
    .locals 3

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lr3;->l:Ljava/util/Set;

    .line 7
    .line 8
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_1

    .line 17
    .line 18
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Lt3;

    .line 23
    .line 24
    instance-of v2, v1, Lo4;

    .line 25
    .line 26
    if-eqz v2, :cond_0

    .line 27
    .line 28
    check-cast v1, Lo4;

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0
.end method

.method public final g()Ljava/util/List;
    .locals 3

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lr3;->l:Ljava/util/Set;

    .line 7
    .line 8
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_1

    .line 17
    .line 18
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Lt3;

    .line 23
    .line 24
    instance-of v2, v1, Lt4;

    .line 25
    .line 26
    if-eqz v2, :cond_0

    .line 27
    .line 28
    check-cast v1, Lt4;

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0
.end method

.method public final h(Lx2;Ljava/util/HashSet;)Lt2;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    iget-boolean v3, v0, Lr3;->c:Z

    .line 8
    .line 9
    if-eqz v3, :cond_0

    .line 10
    .line 11
    const-string v3, " | "

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const-string v3, " "

    .line 15
    .line 16
    :goto_0
    new-instance v4, Lt2;

    .line 17
    .line 18
    iget-object v5, v1, Lx2;->g:Lu2;

    .line 19
    .line 20
    iget-object v6, v1, Lx2;->c:Ljava/util/List;

    .line 21
    .line 22
    iget-object v7, v1, Lx2;->g:Lu2;

    .line 23
    .line 24
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    const/4 v8, 0x0

    .line 28
    invoke-direct {v4, v5, v8}, Lt2;-><init>(Lu2;I)V

    .line 29
    .line 30
    .line 31
    iget-object v5, v0, Lr3;->l:Ljava/util/Set;

    .line 32
    .line 33
    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    .line 34
    .line 35
    .line 36
    move-result v9

    .line 37
    iget-object v0, v0, Lr3;->k:Ljava/util/List;

    .line 38
    .line 39
    const-string v11, ""

    .line 40
    .line 41
    if-nez v9, :cond_c

    .line 42
    .line 43
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 44
    .line 45
    .line 46
    move-result-object v9

    .line 47
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v9

    .line 51
    check-cast v9, Lt3;

    .line 52
    .line 53
    iget-object v9, v9, Lt3;->j:Lw3;

    .line 54
    .line 55
    if-eqz v9, :cond_c

    .line 56
    .line 57
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 58
    .line 59
    .line 60
    move-result-object v9

    .line 61
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v9

    .line 65
    check-cast v9, Lt3;

    .line 66
    .line 67
    iget-object v9, v9, Lt3;->j:Lw3;

    .line 68
    .line 69
    iget-object v9, v9, Lw3;->q:Lz4;

    .line 70
    .line 71
    iget-object v9, v9, Lz4;->j:Ljava/lang/Boolean;

    .line 72
    .line 73
    if-nez v9, :cond_1

    .line 74
    .line 75
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 76
    .line 77
    :cond_1
    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    .line 78
    .line 79
    .line 80
    move-result v9

    .line 81
    if-nez v9, :cond_c

    .line 82
    .line 83
    new-instance v9, Ljava/util/ArrayList;

    .line 84
    .line 85
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 86
    .line 87
    .line 88
    new-instance v12, Ljava/util/ArrayList;

    .line 89
    .line 90
    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 91
    .line 92
    .line 93
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 94
    .line 95
    .line 96
    move-result-object v5

    .line 97
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 98
    .line 99
    .line 100
    move-result v13

    .line 101
    if-eqz v13, :cond_3

    .line 102
    .line 103
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v13

    .line 107
    check-cast v13, Lt3;

    .line 108
    .line 109
    instance-of v14, v13, Lo4;

    .line 110
    .line 111
    if-eqz v14, :cond_2

    .line 112
    .line 113
    check-cast v13, La4;

    .line 114
    .line 115
    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    goto :goto_1

    .line 119
    :cond_2
    check-cast v13, Lt4;

    .line 120
    .line 121
    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    goto :goto_1

    .line 125
    :cond_3
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 126
    .line 127
    .line 128
    new-instance v0, Lx0;

    .line 129
    .line 130
    const/4 v5, 0x5

    .line 131
    invoke-direct {v0, v5}, Lx0;-><init>(B)V

    .line 132
    .line 133
    .line 134
    invoke-static {v9, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 138
    .line 139
    .line 140
    move-result v0

    .line 141
    move v5, v8

    .line 142
    :goto_2
    if-ge v5, v0, :cond_7

    .line 143
    .line 144
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v13

    .line 148
    add-int/lit8 v5, v5, 0x1

    .line 149
    .line 150
    check-cast v13, La4;

    .line 151
    .line 152
    iget v14, v4, Lt2;->c:I

    .line 153
    .line 154
    if-lez v14, :cond_4

    .line 155
    .line 156
    move-object v14, v3

    .line 157
    goto :goto_3

    .line 158
    :cond_4
    move-object v14, v11

    .line 159
    :goto_3
    instance-of v15, v13, Lo4;

    .line 160
    .line 161
    if-eqz v15, :cond_6

    .line 162
    .line 163
    check-cast v13, Lo4;

    .line 164
    .line 165
    iget-object v15, v13, Lt3;->j:Lw3;

    .line 166
    .line 167
    new-instance v8, Li0;

    .line 168
    .line 169
    if-nez v15, :cond_5

    .line 170
    .line 171
    new-instance v15, Lw3;

    .line 172
    .line 173
    sget-object v17, Lz5;->h:Ln5;

    .line 174
    .line 175
    new-instance v10, Lk2;

    .line 176
    .line 177
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 178
    .line 179
    .line 180
    move/from16 p0, v0

    .line 181
    .line 182
    new-instance v0, Lx3;

    .line 183
    .line 184
    move/from16 v18, v5

    .line 185
    .line 186
    const/4 v5, 0x0

    .line 187
    invoke-direct {v0, v5, v10}, Lx3;-><init>(Ljava/lang/Object;Lk2;)V

    .line 188
    .line 189
    .line 190
    invoke-direct {v15, v0}, Lw3;-><init>(Lx3;)V

    .line 191
    .line 192
    .line 193
    goto :goto_4

    .line 194
    :cond_5
    move/from16 p0, v0

    .line 195
    .line 196
    move/from16 v18, v5

    .line 197
    .line 198
    :goto_4
    invoke-direct {v8, v15}, Li0;-><init>(Lw3;)V

    .line 199
    .line 200
    .line 201
    invoke-static {v14, v4, v1, v13, v8}, Lh3;->b(Ljava/lang/String;Lt2;Lx2;Lo4;Li0;)Lt2;

    .line 202
    .line 203
    .line 204
    move-result-object v0

    .line 205
    invoke-virtual {v2, v13}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 206
    .line 207
    .line 208
    :goto_5
    move-object v4, v0

    .line 209
    goto :goto_6

    .line 210
    :cond_6
    move/from16 p0, v0

    .line 211
    .line 212
    move/from16 v18, v5

    .line 213
    .line 214
    check-cast v13, Lr3;

    .line 215
    .line 216
    invoke-virtual {v13, v1, v2}, Lr3;->k(Lx2;Ljava/util/HashSet;)Lt2;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    invoke-virtual {v4, v0}, Lt2;->a(Lt2;)Lt2;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    goto :goto_5

    .line 225
    :goto_6
    move/from16 v0, p0

    .line 226
    .line 227
    move/from16 v5, v18

    .line 228
    .line 229
    const/4 v8, 0x0

    .line 230
    goto :goto_2

    .line 231
    :cond_7
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    .line 232
    .line 233
    .line 234
    move-result v0

    .line 235
    const/4 v8, 0x0

    .line 236
    :goto_7
    if-ge v8, v0, :cond_b

    .line 237
    .line 238
    invoke-virtual {v12, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 239
    .line 240
    .line 241
    move-result-object v1

    .line 242
    add-int/lit8 v8, v8, 0x1

    .line 243
    .line 244
    check-cast v1, Lt4;

    .line 245
    .line 246
    iget v5, v4, Lt2;->c:I

    .line 247
    .line 248
    if-lez v5, :cond_8

    .line 249
    .line 250
    move-object v5, v3

    .line 251
    goto :goto_8

    .line 252
    :cond_8
    move-object v5, v11

    .line 253
    :goto_8
    iget-object v9, v1, Lt3;->j:Lw3;

    .line 254
    .line 255
    new-instance v10, Li0;

    .line 256
    .line 257
    if-nez v9, :cond_9

    .line 258
    .line 259
    new-instance v9, Lw3;

    .line 260
    .line 261
    sget-object v13, Lz5;->h:Ln5;

    .line 262
    .line 263
    new-instance v13, Lk2;

    .line 264
    .line 265
    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    .line 266
    .line 267
    .line 268
    new-instance v14, Lx3;

    .line 269
    .line 270
    const/4 v15, 0x0

    .line 271
    invoke-direct {v14, v15, v13}, Lx3;-><init>(Ljava/lang/Object;Lk2;)V

    .line 272
    .line 273
    .line 274
    invoke-direct {v9, v14}, Lw3;-><init>(Lx3;)V

    .line 275
    .line 276
    .line 277
    :cond_9
    invoke-direct {v10, v9}, Li0;-><init>(Lw3;)V

    .line 278
    .line 279
    .line 280
    iget-boolean v9, v1, Lt3;->c:Z

    .line 281
    .line 282
    if-nez v9, :cond_a

    .line 283
    .line 284
    invoke-virtual {v10, v1, v7, v6}, Li0;->c(Lt3;Lu2;Ljava/util/List;)Lt2;

    .line 285
    .line 286
    .line 287
    move-result-object v9

    .line 288
    invoke-virtual {v4, v5}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 289
    .line 290
    .line 291
    move-result-object v4

    .line 292
    invoke-virtual {v4, v9}, Lt2;->a(Lt2;)Lt2;

    .line 293
    .line 294
    .line 295
    move-result-object v4

    .line 296
    :cond_a
    invoke-virtual {v2, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 297
    .line 298
    .line 299
    goto :goto_7

    .line 300
    :cond_b
    return-object v4

    .line 301
    :cond_c
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 302
    .line 303
    .line 304
    move-result-object v5

    .line 305
    :goto_9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 306
    .line 307
    .line 308
    move-result v8

    .line 309
    if-eqz v8, :cond_12

    .line 310
    .line 311
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 312
    .line 313
    .line 314
    move-result-object v8

    .line 315
    check-cast v8, Lt3;

    .line 316
    .line 317
    iget v9, v4, Lt2;->c:I

    .line 318
    .line 319
    if-lez v9, :cond_d

    .line 320
    .line 321
    move-object v9, v3

    .line 322
    goto :goto_a

    .line 323
    :cond_d
    move-object v9, v11

    .line 324
    :goto_a
    instance-of v10, v8, Lo4;

    .line 325
    .line 326
    if-eqz v10, :cond_f

    .line 327
    .line 328
    move-object v10, v8

    .line 329
    check-cast v10, Lo4;

    .line 330
    .line 331
    iget-object v12, v10, Lt3;->j:Lw3;

    .line 332
    .line 333
    new-instance v13, Li0;

    .line 334
    .line 335
    if-nez v12, :cond_e

    .line 336
    .line 337
    new-instance v12, Lw3;

    .line 338
    .line 339
    sget-object v14, Lz5;->h:Ln5;

    .line 340
    .line 341
    new-instance v14, Lk2;

    .line 342
    .line 343
    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    .line 344
    .line 345
    .line 346
    new-instance v15, Lx3;

    .line 347
    .line 348
    move-object/from16 v16, v0

    .line 349
    .line 350
    const/4 v0, 0x0

    .line 351
    invoke-direct {v15, v0, v14}, Lx3;-><init>(Ljava/lang/Object;Lk2;)V

    .line 352
    .line 353
    .line 354
    invoke-direct {v12, v15}, Lw3;-><init>(Lx3;)V

    .line 355
    .line 356
    .line 357
    goto :goto_b

    .line 358
    :cond_e
    move-object/from16 v16, v0

    .line 359
    .line 360
    :goto_b
    invoke-direct {v13, v12}, Li0;-><init>(Lw3;)V

    .line 361
    .line 362
    .line 363
    invoke-static {v9, v4, v1, v10, v13}, Lh3;->b(Ljava/lang/String;Lt2;Lx2;Lo4;Li0;)Lt2;

    .line 364
    .line 365
    .line 366
    move-result-object v0

    .line 367
    move-object v4, v0

    .line 368
    const/4 v15, 0x0

    .line 369
    goto :goto_d

    .line 370
    :cond_f
    move-object/from16 v16, v0

    .line 371
    .line 372
    move-object v0, v8

    .line 373
    check-cast v0, Lt4;

    .line 374
    .line 375
    iget-object v10, v0, Lt3;->j:Lw3;

    .line 376
    .line 377
    new-instance v12, Li0;

    .line 378
    .line 379
    if-nez v10, :cond_10

    .line 380
    .line 381
    new-instance v10, Lw3;

    .line 382
    .line 383
    sget-object v13, Lz5;->h:Ln5;

    .line 384
    .line 385
    new-instance v13, Lk2;

    .line 386
    .line 387
    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    .line 388
    .line 389
    .line 390
    new-instance v14, Lx3;

    .line 391
    .line 392
    const/4 v15, 0x0

    .line 393
    invoke-direct {v14, v15, v13}, Lx3;-><init>(Ljava/lang/Object;Lk2;)V

    .line 394
    .line 395
    .line 396
    invoke-direct {v10, v14}, Lw3;-><init>(Lx3;)V

    .line 397
    .line 398
    .line 399
    goto :goto_c

    .line 400
    :cond_10
    const/4 v15, 0x0

    .line 401
    :goto_c
    invoke-direct {v12, v10}, Li0;-><init>(Lw3;)V

    .line 402
    .line 403
    .line 404
    iget-boolean v10, v0, Lt3;->c:Z

    .line 405
    .line 406
    if-nez v10, :cond_11

    .line 407
    .line 408
    invoke-virtual {v12, v0, v7, v6}, Li0;->c(Lt3;Lu2;Ljava/util/List;)Lt2;

    .line 409
    .line 410
    .line 411
    move-result-object v0

    .line 412
    invoke-virtual {v4, v9}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 413
    .line 414
    .line 415
    move-result-object v4

    .line 416
    invoke-virtual {v4, v0}, Lt2;->a(Lt2;)Lt2;

    .line 417
    .line 418
    .line 419
    move-result-object v4

    .line 420
    :cond_11
    :goto_d
    invoke-virtual {v2, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 421
    .line 422
    .line 423
    move-object/from16 v0, v16

    .line 424
    .line 425
    goto :goto_9

    .line 426
    :cond_12
    move-object/from16 v16, v0

    .line 427
    .line 428
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 429
    .line 430
    .line 431
    move-result-object v0

    .line 432
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 433
    .line 434
    .line 435
    move-result v5

    .line 436
    if-eqz v5, :cond_14

    .line 437
    .line 438
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 439
    .line 440
    .line 441
    move-result-object v5

    .line 442
    check-cast v5, Lr3;

    .line 443
    .line 444
    iget v6, v4, Lt2;->c:I

    .line 445
    .line 446
    if-lez v6, :cond_13

    .line 447
    .line 448
    invoke-virtual {v4, v3}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 449
    .line 450
    .line 451
    move-result-object v4

    .line 452
    :cond_13
    invoke-virtual {v5, v1, v2}, Lr3;->k(Lx2;Ljava/util/HashSet;)Lt2;

    .line 453
    .line 454
    .line 455
    move-result-object v5

    .line 456
    invoke-virtual {v4, v5}, Lt2;->a(Lt2;)Lt2;

    .line 457
    .line 458
    .line 459
    move-result-object v4

    .line 460
    goto :goto_e

    .line 461
    :cond_14
    return-object v4
.end method

.method public final hashCode()I
    .locals 3

    .line 1
    iget-boolean v0, p0, Lr3;->c:Z

    .line 2
    .line 3
    add-int/lit16 v0, v0, 0x286

    .line 4
    .line 5
    mul-int/lit8 v1, v0, 0x25

    .line 6
    .line 7
    iget-object v2, p0, Lr3;->d:Lr5;

    .line 8
    .line 9
    invoke-static {v2}, Lc5;->k(Ljava/lang/Object;)I

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    add-int/2addr v2, v1

    .line 14
    add-int/2addr v2, v0

    .line 15
    mul-int/lit8 v0, v2, 0x25

    .line 16
    .line 17
    iget-boolean v1, p0, Lr3;->e:Z

    .line 18
    .line 19
    add-int/2addr v0, v1

    .line 20
    add-int/2addr v0, v2

    .line 21
    mul-int/lit8 v1, v0, 0x25

    .line 22
    .line 23
    iget v2, p0, Lr3;->f:I

    .line 24
    .line 25
    add-int/2addr v1, v2

    .line 26
    add-int/2addr v1, v0

    .line 27
    mul-int/lit8 v0, v1, 0x25

    .line 28
    .line 29
    iget-object v2, p0, Lr3;->a:Ljava/lang/String;

    .line 30
    .line 31
    invoke-static {v2}, Lc5;->k(Ljava/lang/Object;)I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    add-int/2addr v2, v0

    .line 36
    add-int/2addr v2, v1

    .line 37
    mul-int/lit8 v0, v2, 0x25

    .line 38
    .line 39
    iget-object v1, p0, Lr3;->b:Ljava/lang/String;

    .line 40
    .line 41
    invoke-static {v1}, Lc5;->k(Ljava/lang/Object;)I

    .line 42
    .line 43
    .line 44
    move-result v1

    .line 45
    add-int/2addr v1, v0

    .line 46
    add-int/2addr v1, v2

    .line 47
    mul-int/lit8 v0, v1, 0x25

    .line 48
    .line 49
    iget-object v2, p0, Lr3;->k:Ljava/util/List;

    .line 50
    .line 51
    invoke-static {v2}, Lc5;->k(Ljava/lang/Object;)I

    .line 52
    .line 53
    .line 54
    move-result v2

    .line 55
    add-int/2addr v2, v0

    .line 56
    add-int/2addr v2, v1

    .line 57
    mul-int/lit8 v0, v2, 0x25

    .line 58
    .line 59
    iget-object p0, p0, Lr3;->l:Ljava/util/Set;

    .line 60
    .line 61
    invoke-static {p0}, Lc5;->k(Ljava/lang/Object;)I

    .line 62
    .line 63
    .line 64
    move-result p0

    .line 65
    add-int/2addr p0, v0

    .line 66
    add-int/2addr p0, v2

    .line 67
    return p0
.end method

.method public final i()Ljava/util/Set;
    .locals 2

    .line 1
    new-instance v0, Ljava/util/LinkedHashSet;

    .line 2
    .line 3
    iget-object p0, p0, Lr3;->l:Ljava/util/Set;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 6
    .line 7
    .line 8
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_1

    .line 17
    .line 18
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Lt3;

    .line 23
    .line 24
    invoke-virtual {v1}, Lt3;->r()Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    if-nez v1, :cond_0

    .line 29
    .line 30
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0
.end method

.method public final j()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Lw2;

    .line 2
    .line 3
    sget-object v1, Lu2;->c:Lu2;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lw2;-><init>(Lu2;)V

    .line 6
    .line 7
    .line 8
    new-instance v1, Lx2;

    .line 9
    .line 10
    invoke-direct {v1, v0}, Lx2;-><init>(Lw2;)V

    .line 11
    .line 12
    .line 13
    new-instance v0, Ljava/util/HashSet;

    .line 14
    .line 15
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0, v1, v0}, Lr3;->k(Lx2;Ljava/util/HashSet;)Lt2;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-virtual {p0}, Lt2;->toString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0
.end method

.method public final k(Lx2;Ljava/util/HashSet;)Lt2;
    .locals 3

    .line 1
    invoke-virtual {p0, p1, p2}, Lr3;->h(Lx2;Ljava/util/HashSet;)Lt2;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    invoke-virtual {p0, p1, p2}, Lr3;->m(Lx2;Lt2;)Lt2;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    const/4 v0, 0x1

    .line 10
    :goto_0
    iget-object v1, p0, Lr3;->d:Lr5;

    .line 11
    .line 12
    iget v2, v1, Lr5;->a:I

    .line 13
    .line 14
    if-ge v0, v2, :cond_0

    .line 15
    .line 16
    const-string v1, " ("

    .line 17
    .line 18
    invoke-virtual {p1, v1}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-virtual {p1, p2}, Lt2;->a(Lt2;)Lt2;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    const-string v1, ")"

    .line 27
    .line 28
    invoke-virtual {p1, v1}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    add-int/lit8 v0, v0, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    iget-boolean p0, v1, Lr5;->c:Z

    .line 36
    .line 37
    if-eqz p0, :cond_1

    .line 38
    .line 39
    const-string p0, "..."

    .line 40
    .line 41
    invoke-virtual {p1, p0}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    return-object p0

    .line 46
    :cond_1
    :goto_1
    iget p0, v1, Lr5;->b:I

    .line 47
    .line 48
    if-ge v0, p0, :cond_2

    .line 49
    .line 50
    const-string p0, " ["

    .line 51
    .line 52
    invoke-virtual {p1, p0}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    invoke-virtual {p0, p2}, Lt2;->a(Lt2;)Lt2;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    const-string p1, "]"

    .line 61
    .line 62
    invoke-virtual {p0, p1}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    add-int/lit8 v0, v0, 0x1

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_2
    return-object p1
.end method

.method public final l()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Lw2;

    .line 2
    .line 3
    sget-object v1, Lu2;->c:Lu2;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lw2;-><init>(Lu2;)V

    .line 6
    .line 7
    .line 8
    new-instance v1, Lx2;

    .line 9
    .line 10
    invoke-direct {v1, v0}, Lx2;-><init>(Lw2;)V

    .line 11
    .line 12
    .line 13
    new-instance v0, Ljava/util/HashSet;

    .line 14
    .line 15
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0, v1, v0}, Lr3;->h(Lx2;Ljava/util/HashSet;)Lt2;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-virtual {p0, v1, v0}, Lr3;->m(Lx2;Lt2;)Lt2;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {p0}, Lt2;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0
.end method

.method public final m(Lx2;Lt2;)Lt2;
    .locals 5

    .line 1
    iget-object v0, p0, Lr3;->l:Ljava/util/Set;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/Set;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const-string v2, ""

    .line 8
    .line 9
    iget-object v3, p0, Lr3;->k:Ljava/util/List;

    .line 10
    .line 11
    const/4 v4, 0x1

    .line 12
    if-gt v1, v4, :cond_1

    .line 13
    .line 14
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-nez v1, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    move-object v1, v2

    .line 22
    goto :goto_1

    .line 23
    :cond_1
    :goto_0
    const-string v1, "("

    .line 24
    .line 25
    :goto_1
    invoke-interface {v0}, Ljava/util/Set;->size()I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-gt v0, v4, :cond_2

    .line 30
    .line 31
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-nez v0, :cond_3

    .line 36
    .line 37
    :cond_2
    const-string v2, ")"

    .line 38
    .line 39
    :cond_3
    iget-object p0, p0, Lr3;->d:Lr5;

    .line 40
    .line 41
    iget p0, p0, Lr5;->a:I

    .line 42
    .line 43
    if-lez p0, :cond_4

    .line 44
    .line 45
    goto :goto_2

    .line 46
    :cond_4
    const-string v1, "["

    .line 47
    .line 48
    :goto_2
    if-lez p0, :cond_5

    .line 49
    .line 50
    goto :goto_3

    .line 51
    :cond_5
    const-string v2, "]"

    .line 52
    .line 53
    :goto_3
    new-instance p0, Lt2;

    .line 54
    .line 55
    iget-object v0, p1, Lx2;->g:Lu2;

    .line 56
    .line 57
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 58
    .line 59
    .line 60
    invoke-direct {p0, v0, v1, p1}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {p0, p2}, Lt2;->a(Lt2;)Lt2;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-virtual {p0, v2}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    return-object p0
.end method

.method public final n(Lz5;)V
    .locals 11

    .line 1
    invoke-static {}, Lz5;->s()Ln5;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x4

    .line 6
    iget-object v2, p0, Lr3;->j:Lu4;

    .line 7
    .line 8
    if-eqz v2, :cond_7

    .line 9
    .line 10
    iget-object v3, v2, Lu4;->a:Ljava/lang/Class;

    .line 11
    .line 12
    iget-object v2, v2, Lu4;->b:[Ljava/lang/Class;

    .line 13
    .line 14
    const/4 v4, 0x0

    .line 15
    aget-object v5, v2, v4

    .line 16
    .line 17
    invoke-virtual {p0}, Lr3;->j()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v6

    .line 21
    filled-new-array {v5, v6}, [Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v5

    .line 25
    const-string v6, "Creating new user object of type %s for group %s"

    .line 26
    .line 27
    invoke-static {v1, v0, v6, v5}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    iget-object v5, p1, Lz5;->c:Lk2;

    .line 31
    .line 32
    iget-object v6, p1, Lz5;->b:Ln3;

    .line 33
    .line 34
    aget-object v7, v2, v4

    .line 35
    .line 36
    invoke-static {v5, v7}, Lk2;->a(Lk2;Ljava/lang/Class;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v5

    .line 40
    iget-object v7, p0, Lr3;->i:Lb4;

    .line 41
    .line 42
    iget-object v8, p0, Lr3;->h:Ld4;

    .line 43
    .line 44
    filled-new-array {v5, v8, v7}, [Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v7

    .line 48
    const-string v9, "Created %s, invoking setter %s with scope %s"

    .line 49
    .line 50
    invoke-static {v1, v0, v9, v7}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    iget-object v7, p1, Lz5;->c:Lk2;

    .line 54
    .line 55
    const-class v9, Ljava/util/Collection;

    .line 56
    .line 57
    invoke-virtual {v9, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 58
    .line 59
    .line 60
    move-result v9

    .line 61
    iget-object v10, p0, Lr3;->g:Lz3;

    .line 62
    .line 63
    if-eqz v9, :cond_1

    .line 64
    .line 65
    invoke-interface {v10}, Lz3;->get()Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    check-cast v2, Ljava/util/Collection;

    .line 70
    .line 71
    if-nez v2, :cond_0

    .line 72
    .line 73
    invoke-static {v7, v3}, Lk2;->a(Lk2;Ljava/lang/Class;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v2

    .line 77
    check-cast v2, Ljava/util/Collection;

    .line 78
    .line 79
    invoke-interface {v8, v2}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    :cond_0
    invoke-interface {v2, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    goto :goto_2

    .line 86
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Class;->isArray()Z

    .line 87
    .line 88
    .line 89
    move-result v7

    .line 90
    if-eqz v7, :cond_4

    .line 91
    .line 92
    const-class v7, [C

    .line 93
    .line 94
    if-eq v3, v7, :cond_4

    .line 95
    .line 96
    invoke-interface {v10}, Lz3;->get()Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v3

    .line 100
    if-nez v3, :cond_2

    .line 101
    .line 102
    move v7, v4

    .line 103
    goto :goto_0

    .line 104
    :cond_2
    invoke-static {v3}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 105
    .line 106
    .line 107
    move-result v7

    .line 108
    :goto_0
    aget-object v2, v2, v4

    .line 109
    .line 110
    add-int/lit8 v9, v7, 0x1

    .line 111
    .line 112
    invoke-static {v2, v9}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v2

    .line 116
    move v9, v4

    .line 117
    :goto_1
    if-ge v9, v7, :cond_3

    .line 118
    .line 119
    invoke-static {v3, v9}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object v10

    .line 123
    invoke-static {v2, v9, v10}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 124
    .line 125
    .line 126
    add-int/lit8 v9, v9, 0x1

    .line 127
    .line 128
    goto :goto_1

    .line 129
    :cond_3
    invoke-static {v2, v7, v5}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 130
    .line 131
    .line 132
    invoke-interface {v8, v2}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    goto :goto_2

    .line 136
    :cond_4
    invoke-interface {v8, v5}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    :goto_2
    iget-object v2, p0, Lr3;->l:Ljava/util/Set;

    .line 140
    .line 141
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 142
    .line 143
    .line 144
    move-result-object v2

    .line 145
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 146
    .line 147
    .line 148
    move-result v3

    .line 149
    if-eqz v3, :cond_5

    .line 150
    .line 151
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    move-result-object v3

    .line 155
    check-cast v3, Lt3;

    .line 156
    .line 157
    iget-object v7, v3, Lt3;->d:Ljava/lang/String;

    .line 158
    .line 159
    invoke-virtual {v3, v7}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v7

    .line 163
    invoke-static {v3, v7}, Lt3;->d(Lt3;Ljava/lang/String;)Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v7

    .line 167
    invoke-virtual {p0}, Lr3;->j()Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v8

    .line 171
    filled-new-array {v7, v8, v5}, [Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object v7

    .line 175
    const-string v8, "Initializing %s in group %s: setting scope to user object %s and initializing initial and default values"

    .line 176
    .line 177
    invoke-static {v1, v0, v8, v7}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 178
    .line 179
    .line 180
    iget-object v7, v3, Lt3;->I:Lb4;

    .line 181
    .line 182
    invoke-interface {v7, v5}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    .line 184
    .line 185
    iget-object v7, v6, Ln3;->f:Lk5;

    .line 186
    .line 187
    const/4 v8, 0x1

    .line 188
    iput-boolean v8, v7, Lk5;->o:Z

    .line 189
    .line 190
    invoke-virtual {v3}, Lt3;->a()V

    .line 191
    .line 192
    .line 193
    iget-object v7, p1, Lz5;->a:Lw3;

    .line 194
    .line 195
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 196
    .line 197
    .line 198
    invoke-virtual {v6, v3}, Ln3;->c(Lt3;)Z

    .line 199
    .line 200
    .line 201
    iget-object v3, v6, Ln3;->f:Lk5;

    .line 202
    .line 203
    iput-boolean v4, v3, Lk5;->o:Z

    .line 204
    .line 205
    goto :goto_3

    .line 206
    :cond_5
    iget-object v2, p0, Lr3;->k:Ljava/util/List;

    .line 207
    .line 208
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 209
    .line 210
    .line 211
    move-result-object v2

    .line 212
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 213
    .line 214
    .line 215
    move-result v3

    .line 216
    if-eqz v3, :cond_6

    .line 217
    .line 218
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 219
    .line 220
    .line 221
    move-result-object v3

    .line 222
    check-cast v3, Lr3;

    .line 223
    .line 224
    invoke-virtual {v3}, Lr3;->j()Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object v4

    .line 228
    iget-object v6, v3, Lr3;->h:Ld4;

    .line 229
    .line 230
    invoke-virtual {p0}, Lr3;->j()Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object v7

    .line 234
    filled-new-array {v4, v6, v7, v5}, [Ljava/lang/Object;

    .line 235
    .line 236
    .line 237
    move-result-object v4

    .line 238
    const-string v6, "Setting scope for subgroup %s with setter=%s in group %s to user object %s"

    .line 239
    .line 240
    invoke-static {v1, v0, v6, v4}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 241
    .line 242
    .line 243
    iget-object v3, v3, Lr3;->i:Lb4;

    .line 244
    .line 245
    invoke-interface {v3, v5}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    goto :goto_4

    .line 249
    :cond_6
    iget-object v2, p0, Lr3;->q:Ljava/util/List;

    .line 250
    .line 251
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 252
    .line 253
    .line 254
    move-result-object v2

    .line 255
    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 256
    .line 257
    .line 258
    move-result v3

    .line 259
    if-eqz v3, :cond_8

    .line 260
    .line 261
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 262
    .line 263
    .line 264
    move-result-object v3

    .line 265
    check-cast v3, Lv4;

    .line 266
    .line 267
    iget-object v4, v3, Lv4;->g:Ld4;

    .line 268
    .line 269
    iget-object v6, p1, Lz5;->a:Lw3;

    .line 270
    .line 271
    filled-new-array {v4, v5, v6}, [Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    move-result-object v4

    .line 275
    const-string v6, "Setting @Spec with setter=%s in user object %s to %s"

    .line 276
    .line 277
    invoke-static {v1, v0, v6, v4}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 278
    .line 279
    .line 280
    iget-object v4, v3, Lv4;->e:Lb4;

    .line 281
    .line 282
    invoke-interface {v4, v5}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    iget-object v3, v3, Lv4;->g:Ld4;

    .line 286
    .line 287
    iget-object v4, p1, Lz5;->a:Lw3;

    .line 288
    .line 289
    invoke-interface {v3, v4}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    .line 291
    .line 292
    goto :goto_5

    .line 293
    :cond_7
    invoke-virtual {p0}, Lr3;->j()Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object p1

    .line 297
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 298
    .line 299
    .line 300
    move-result-object p1

    .line 301
    const-string v2, "No type information available for group %s: cannot create new user object. Scope for arg setters is not changed."

    .line 302
    .line 303
    invoke-static {v1, v0, v2, p1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 304
    .line 305
    .line 306
    :cond_8
    invoke-virtual {p0}, Lr3;->j()Ljava/lang/String;

    .line 307
    .line 308
    .line 309
    move-result-object p0

    .line 310
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 311
    .line 312
    .line 313
    move-result-object p0

    .line 314
    const-string p1, "Initialization complete for group %s"

    .line 315
    .line 316
    invoke-static {v1, v0, p1, p0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 317
    .line 318
    .line 319
    return-void
.end method

.method public final o(Lz5;IZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ln5;
    .locals 3

    .line 1
    iget-boolean v0, p0, Lr3;->c:Z

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    iget-object v2, p0, Lr3;->d:Lr5;

    .line 5
    .line 6
    iget-object p0, p0, Lr3;->l:Ljava/util/Set;

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    const/4 p4, 0x1

    .line 11
    if-le p2, p4, :cond_0

    .line 12
    .line 13
    new-instance p0, Ln5;

    .line 14
    .line 15
    new-instance p2, Lo3;

    .line 16
    .line 17
    new-instance p3, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string p4, "Error: "

    .line 20
    .line 21
    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    const-string p4, " are mutually exclusive (specify only one)"

    .line 28
    .line 29
    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p3

    .line 36
    invoke-direct {p2, p1, p3}, Lh5;-><init>(Lz5;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    const/4 p1, 0x3

    .line 40
    invoke-direct {p0, p1, p2}, Ln5;-><init>(ILh5;)V

    .line 41
    .line 42
    .line 43
    return-object p0

    .line 44
    :cond_0
    iget p4, v2, Lr5;->a:I

    .line 45
    .line 46
    if-lez p4, :cond_3

    .line 47
    .line 48
    if-eqz p3, :cond_3

    .line 49
    .line 50
    new-instance p2, Ln5;

    .line 51
    .line 52
    new-instance p3, Lo3;

    .line 53
    .line 54
    const-string p4, "Error: Missing required argument (specify one of these): "

    .line 55
    .line 56
    invoke-virtual {p4, p6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p4

    .line 60
    invoke-direct {p3, p1, p0, p4}, Lo3;-><init>(Lz5;Ljava/util/Collection;Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    invoke-direct {p2, v1, p3}, Ln5;-><init>(ILh5;)V

    .line 64
    .line 65
    .line 66
    return-object p2

    .line 67
    :cond_1
    const-string p5, "Error: Missing required argument(s): "

    .line 68
    .line 69
    if-eqz p4, :cond_2

    .line 70
    .line 71
    new-instance p2, Ln5;

    .line 72
    .line 73
    new-instance p3, Lo3;

    .line 74
    .line 75
    invoke-virtual {p5, p7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p4

    .line 79
    invoke-direct {p3, p1, p0, p4}, Lo3;-><init>(Lz5;Ljava/util/Collection;Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    const/4 p0, 0x5

    .line 83
    invoke-direct {p2, p0, p3}, Ln5;-><init>(ILh5;)V

    .line 84
    .line 85
    .line 86
    return-object p2

    .line 87
    :cond_2
    iget p4, v2, Lr5;->a:I

    .line 88
    .line 89
    if-lez p4, :cond_3

    .line 90
    .line 91
    if-eqz p3, :cond_3

    .line 92
    .line 93
    new-instance p2, Ln5;

    .line 94
    .line 95
    new-instance p3, Lo3;

    .line 96
    .line 97
    invoke-virtual {p5, p7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p4

    .line 101
    invoke-direct {p3, p1, p0, p4}, Lo3;-><init>(Lz5;Ljava/util/Collection;Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    invoke-direct {p2, v1, p3}, Ln5;-><init>(ILh5;)V

    .line 105
    .line 106
    .line 107
    return-object p2

    .line 108
    :cond_3
    if-lez p2, :cond_4

    .line 109
    .line 110
    sget-object p0, Ln5;->d:Ln5;

    .line 111
    .line 112
    return-object p0

    .line 113
    :cond_4
    sget-object p0, Ln5;->e:Ln5;

    .line 114
    .line 115
    return-object p0
.end method

.method public final order()I
    .locals 0

    .line 1
    iget p0, p0, Lr3;->f:I

    .line 2
    .line 3
    return p0
.end method

.method public final p(Lz5;Ljava/util/Set;)Ln5;
    .locals 11

    .line 1
    new-instance v0, Ljava/util/LinkedHashSet;

    .line 2
    .line 3
    iget-object v1, p0, Lr3;->l:Ljava/util/Set;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 6
    .line 7
    .line 8
    new-instance v1, Ljava/util/LinkedHashSet;

    .line 9
    .line 10
    invoke-virtual {p0}, Lr3;->i()Ljava/util/Set;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    invoke-direct {v1, v2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 15
    .line 16
    .line 17
    new-instance v2, Ljava/util/LinkedHashSet;

    .line 18
    .line 19
    invoke-direct {v2, p2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 20
    .line 21
    .line 22
    invoke-interface {v1, p2}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 23
    .line 24
    .line 25
    invoke-interface {v0, v2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 26
    .line 27
    .line 28
    invoke-interface {v0}, Ljava/util/Set;->size()I

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    .line 33
    .line 34
    .line 35
    move-result p2

    .line 36
    const/4 v2, 0x0

    .line 37
    const/4 v3, 0x1

    .line 38
    if-nez p2, :cond_0

    .line 39
    .line 40
    iget-boolean p2, p0, Lr3;->c:Z

    .line 41
    .line 42
    if-nez p2, :cond_0

    .line 43
    .line 44
    move v6, v3

    .line 45
    goto :goto_0

    .line 46
    :cond_0
    move v6, v2

    .line 47
    :goto_0
    if-eqz v6, :cond_1

    .line 48
    .line 49
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 50
    .line 51
    .line 52
    move-result p2

    .line 53
    if-nez p2, :cond_1

    .line 54
    .line 55
    move v7, v3

    .line 56
    goto :goto_1

    .line 57
    :cond_1
    move v7, v2

    .line 58
    :goto_1
    const-string p2, "="

    .line 59
    .line 60
    const-string v2, ""

    .line 61
    .line 62
    invoke-static {v0, p2, v2, v2}, Lt3;->e(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v8

    .line 66
    invoke-virtual {p0}, Lr3;->i()Ljava/util/Set;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    invoke-static {v0, p2, v2, v2}, Lt3;->e(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v9

    .line 74
    invoke-static {v1, p2, v2, v2}, Lt3;->e(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v10

    .line 78
    move-object v3, p0

    .line 79
    move-object v4, p1

    .line 80
    invoke-virtual/range {v3 .. v10}, Lr3;->o(Lz5;IZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ln5;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "ArgGroup[exclusive="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-boolean v1, p0, Lr3;->c:Z

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", multiplicity="

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Lr3;->d:Lr5;

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, ", validate="

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    iget-boolean v1, p0, Lr3;->e:Z

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v1, ", order="

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    iget v1, p0, Lr3;->f:I

    .line 39
    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string v1, ", args=["

    .line 44
    .line 45
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    const-string v1, "="

    .line 49
    .line 50
    const-string v2, ""

    .line 51
    .line 52
    iget-object v3, p0, Lr3;->l:Ljava/util/Set;

    .line 53
    .line 54
    invoke-static {v3, v1, v2, v2}, Lt3;->e(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    const-string v1, "], headingKey="

    .line 62
    .line 63
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    const-string v1, "null"

    .line 67
    .line 68
    iget-object v2, p0, Lr3;->b:Ljava/lang/String;

    .line 69
    .line 70
    const-string v3, "\'"

    .line 71
    .line 72
    if-nez v2, :cond_0

    .line 73
    .line 74
    move-object v2, v1

    .line 75
    goto :goto_0

    .line 76
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    .line 77
    .line 78
    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v2

    .line 91
    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    const-string v2, ", heading="

    .line 95
    .line 96
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    iget-object v2, p0, Lr3;->a:Ljava/lang/String;

    .line 100
    .line 101
    if-nez v2, :cond_1

    .line 102
    .line 103
    goto :goto_1

    .line 104
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    .line 105
    .line 106
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v1

    .line 119
    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    const-string v1, ", subgroups="

    .line 123
    .line 124
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    iget-object p0, p0, Lr3;->k:Ljava/util/List;

    .line 128
    .line 129
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    const-string p0, "]"

    .line 133
    .line 134
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    return-object p0
.end method
