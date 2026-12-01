.class public final Li0;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ln7;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lj;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lj;->b:Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-virtual {p1}, Lj;->d()Ljava/util/ArrayList;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-static {v0}, Ld0;->a(Ljava/util/List;)Ljava/util/ArrayList;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    iput-object v0, p0, Li0;->a:Ljava/lang/Object;

    .line 15
    .line 16
    invoke-virtual {p1}, Lj;->e()Ljava/util/ArrayList;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-static {p0}, Ld0;->a(Ljava/util/List;)Ljava/util/ArrayList;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    iget-object p1, p1, Lj;->d:Ljava/util/ArrayList;

    .line 25
    .line 26
    invoke-static {p1}, Ld0;->a(Ljava/util/List;)Ljava/util/ArrayList;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    if-eqz p1, :cond_0

    .line 34
    .line 35
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 36
    .line 37
    .line 38
    :cond_0
    return-void
.end method

.method public constructor <init>(Lw3;)V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const-string v0, "commandSpec"

    invoke-static {p1, v0}, Lc5;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Li0;->a:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>([Ljava/security/MessageDigest;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Li0;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a([BII)V
    .locals 3

    .line 1
    iget-object p0, p0, Li0;->a:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, [Ljava/security/MessageDigest;

    .line 4
    .line 5
    array-length p2, p0

    .line 6
    const/4 v0, 0x0

    .line 7
    move v1, v0

    .line 8
    :goto_0
    if-ge v1, p2, :cond_0

    .line 9
    .line 10
    aget-object v2, p0, v1

    .line 11
    .line 12
    invoke-virtual {v2, p1, v0, p3}, Ljava/security/MessageDigest;->update([BII)V

    .line 13
    .line 14
    .line 15
    add-int/lit8 v1, v1, 0x1

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    return-void
.end method

.method public b(Ljava/nio/ByteBuffer;)V
    .locals 4

    .line 1
    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object p0, p0, Li0;->a:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, [Ljava/security/MessageDigest;

    .line 8
    .line 9
    array-length v1, p0

    .line 10
    const/4 v2, 0x0

    .line 11
    :goto_0
    if-ge v2, v1, :cond_0

    .line 12
    .line 13
    aget-object v3, p0, v2

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v3, p1}, Ljava/security/MessageDigest;->update(Ljava/nio/ByteBuffer;)V

    .line 19
    .line 20
    .line 21
    add-int/lit8 v2, v2, 0x1

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    return-void
.end method

.method public c(Lt3;Lu2;Ljava/util/List;)Lt2;
    .locals 19

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p0

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    iget-object v2, v2, Li0;->a:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Lw3;

    .line 12
    .line 13
    invoke-virtual {v0}, Lt3;->p()Z

    .line 14
    .line 15
    .line 16
    move-result v4

    .line 17
    iget-object v5, v0, Lt3;->s:Ljava/lang/String;

    .line 18
    .line 19
    iget-object v6, v0, Lt3;->d:Ljava/lang/String;

    .line 20
    .line 21
    if-eqz v4, :cond_0

    .line 22
    .line 23
    iget-object v4, v0, Lt3;->K:Lr5;

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    move-object v4, v0

    .line 27
    check-cast v4, Lt4;

    .line 28
    .line 29
    iget-object v4, v4, Lt4;->R:Lr5;

    .line 30
    .line 31
    :goto_0
    iget-object v7, v2, Lw3;->t:Lz5;

    .line 32
    .line 33
    iget-object v8, v2, Lw3;->o:Lp4;

    .line 34
    .line 35
    if-nez v7, :cond_1

    .line 36
    .line 37
    invoke-static {v1}, Lh3;->g(Lu2;)Lx2;

    .line 38
    .line 39
    .line 40
    move-result-object v7

    .line 41
    goto :goto_1

    .line 42
    :cond_1
    iget-object v7, v7, Lz5;->g:Lx2;

    .line 43
    .line 44
    :goto_1
    iget v9, v4, Lr5;->b:I

    .line 45
    .line 46
    iget-boolean v10, v4, Lr5;->c:Z

    .line 47
    .line 48
    iget v4, v4, Lr5;->a:I

    .line 49
    .line 50
    const-string v11, ""

    .line 51
    .line 52
    if-nez v9, :cond_2

    .line 53
    .line 54
    new-instance v0, Lt2;

    .line 55
    .line 56
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    invoke-direct {v0, v1, v11, v7}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 60
    .line 61
    .line 62
    return-object v0

    .line 63
    :cond_2
    iget-boolean v12, v0, Lt3;->e:Z

    .line 64
    .line 65
    if-eqz v12, :cond_4

    .line 66
    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    .line 68
    .line 69
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v0}, Lt3;->p()Z

    .line 73
    .line 74
    .line 75
    move-result v4

    .line 76
    if-eqz v4, :cond_3

    .line 77
    .line 78
    iget-object v2, v2, Lw3;->o:Lp4;

    .line 79
    .line 80
    invoke-virtual {v2}, Lp4;->a()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v11

    .line 84
    :cond_3
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0, v6}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    invoke-virtual {v7, v0, v3}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    return-object v0

    .line 103
    :cond_4
    iget-object v12, v0, Lt3;->r:Ljava/lang/String;

    .line 104
    .line 105
    invoke-virtual {v0, v12}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v12

    .line 109
    invoke-static {v12}, Lz5;->f(Ljava/lang/String;)Z

    .line 110
    .line 111
    .line 112
    move-result v13

    .line 113
    if-nez v13, :cond_6

    .line 114
    .line 115
    invoke-virtual {v0, v5}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v13

    .line 119
    invoke-static {v13}, Lz5;->f(Ljava/lang/String;)Z

    .line 120
    .line 121
    .line 122
    move-result v13

    .line 123
    if-eqz v13, :cond_5

    .line 124
    .line 125
    goto :goto_2

    .line 126
    :cond_5
    invoke-virtual {v0, v5}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object v12

    .line 130
    :cond_6
    :goto_2
    invoke-static {v12}, Lz5;->f(Ljava/lang/String;)Z

    .line 131
    .line 132
    .line 133
    move-result v5

    .line 134
    const-string v13, " "

    .line 135
    .line 136
    if-eqz v5, :cond_7

    .line 137
    .line 138
    move-object v5, v13

    .line 139
    goto :goto_3

    .line 140
    :cond_7
    move-object v5, v12

    .line 141
    :goto_3
    invoke-static {v12}, Lz5;->f(Ljava/lang/String;)Z

    .line 142
    .line 143
    .line 144
    move-result v14

    .line 145
    const-string v15, " ["

    .line 146
    .line 147
    move-object/from16 p0, v5

    .line 148
    .line 149
    const-string v5, "["

    .line 150
    .line 151
    if-eqz v14, :cond_8

    .line 152
    .line 153
    move-object v14, v15

    .line 154
    goto :goto_4

    .line 155
    :cond_8
    new-instance v14, Ljava/lang/StringBuilder;

    .line 156
    .line 157
    invoke-direct {v14, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 158
    .line 159
    .line 160
    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    .line 162
    .line 163
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v14

    .line 167
    :goto_4
    invoke-static {v12}, Lz5;->f(Ljava/lang/String;)Z

    .line 168
    .line 169
    .line 170
    move-result v16

    .line 171
    move-object/from16 v17, v8

    .line 172
    .line 173
    const/4 v8, 0x1

    .line 174
    if-nez v16, :cond_9

    .line 175
    .line 176
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 177
    .line 178
    .line 179
    move/from16 v16, v8

    .line 180
    .line 181
    goto :goto_5

    .line 182
    :cond_9
    const/16 v16, 0x0

    .line 183
    .line 184
    :goto_5
    invoke-static {v12}, Lz5;->f(Ljava/lang/String;)Z

    .line 185
    .line 186
    .line 187
    move-result v18

    .line 188
    if-nez v18, :cond_a

    .line 189
    .line 190
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 191
    .line 192
    .line 193
    :cond_a
    invoke-virtual {v0, v6}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object v6

    .line 197
    invoke-virtual {v7, v6, v3}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    .line 198
    .line 199
    .line 200
    move-result-object v3

    .line 201
    if-eqz v16, :cond_b

    .line 202
    .line 203
    new-instance v6, Ljava/lang/StringBuilder;

    .line 204
    .line 205
    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    .line 210
    .line 211
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v6

    .line 215
    invoke-virtual {v3, v6}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 216
    .line 217
    .line 218
    move-result-object v6

    .line 219
    invoke-virtual {v6, v3}, Lt2;->a(Lt2;)Lt2;

    .line 220
    .line 221
    .line 222
    move-result-object v6

    .line 223
    const-string v12, "...]"

    .line 224
    .line 225
    invoke-virtual {v6, v12}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 226
    .line 227
    .line 228
    move-result-object v6

    .line 229
    goto :goto_6

    .line 230
    :cond_b
    move-object/from16 v13, p0

    .line 231
    .line 232
    move-object v6, v3

    .line 233
    move-object v15, v14

    .line 234
    :goto_6
    move-object v14, v6

    .line 235
    move v12, v8

    .line 236
    :goto_7
    if-ge v12, v4, :cond_c

    .line 237
    .line 238
    invoke-virtual {v14, v13}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 239
    .line 240
    .line 241
    move-result-object v14

    .line 242
    invoke-virtual {v14, v6}, Lt2;->a(Lt2;)Lt2;

    .line 243
    .line 244
    .line 245
    move-result-object v14

    .line 246
    add-int/lit8 v12, v12, 0x1

    .line 247
    .line 248
    goto :goto_7

    .line 249
    :cond_c
    const-string v6, "]"

    .line 250
    .line 251
    if-nez v10, :cond_e

    .line 252
    .line 253
    move v13, v12

    .line 254
    :goto_8
    if-ge v13, v9, :cond_d

    .line 255
    .line 256
    invoke-virtual {v14, v15}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 257
    .line 258
    .line 259
    move-result-object v14

    .line 260
    invoke-virtual {v14, v3}, Lt2;->a(Lt2;)Lt2;

    .line 261
    .line 262
    .line 263
    move-result-object v14

    .line 264
    add-int/lit8 v13, v13, 0x1

    .line 265
    .line 266
    goto :goto_8

    .line 267
    :cond_d
    :goto_9
    if-ge v12, v9, :cond_e

    .line 268
    .line 269
    invoke-virtual {v14, v6}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 270
    .line 271
    .line 272
    move-result-object v14

    .line 273
    add-int/lit8 v12, v12, 0x1

    .line 274
    .line 275
    goto :goto_9

    .line 276
    :cond_e
    if-nez v10, :cond_f

    .line 277
    .line 278
    goto :goto_a

    .line 279
    :cond_f
    iget-object v3, v0, Lt3;->K:Lr5;

    .line 280
    .line 281
    iget-boolean v9, v3, Lr5;->c:Z

    .line 282
    .line 283
    if-nez v9, :cond_10

    .line 284
    .line 285
    iget v3, v3, Lr5;->a:I

    .line 286
    .line 287
    if-le v3, v8, :cond_10

    .line 288
    .line 289
    new-instance v3, Lt2;

    .line 290
    .line 291
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 292
    .line 293
    .line 294
    const-string v8, "("

    .line 295
    .line 296
    invoke-direct {v3, v1, v8, v7}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 297
    .line 298
    .line 299
    invoke-virtual {v3, v14}, Lt2;->a(Lt2;)Lt2;

    .line 300
    .line 301
    .line 302
    move-result-object v3

    .line 303
    const-string v8, ")"

    .line 304
    .line 305
    invoke-virtual {v3, v8}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 306
    .line 307
    .line 308
    move-result-object v14

    .line 309
    :cond_10
    const-string v3, "..."

    .line 310
    .line 311
    invoke-virtual {v14, v3}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 312
    .line 313
    .line 314
    move-result-object v14

    .line 315
    :goto_a
    invoke-virtual {v0}, Lt3;->p()Z

    .line 316
    .line 317
    .line 318
    move-result v0

    .line 319
    if-eqz v0, :cond_11

    .line 320
    .line 321
    iget-object v0, v2, Lw3;->o:Lp4;

    .line 322
    .line 323
    invoke-virtual {v0}, Lp4;->a()Ljava/lang/String;

    .line 324
    .line 325
    .line 326
    move-result-object v11

    .line 327
    :cond_11
    if-nez v4, :cond_13

    .line 328
    .line 329
    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object v0

    .line 333
    invoke-static {v0}, Lz5;->f(Ljava/lang/String;)Z

    .line 334
    .line 335
    .line 336
    move-result v0

    .line 337
    if-eqz v0, :cond_12

    .line 338
    .line 339
    invoke-virtual {v11, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 340
    .line 341
    .line 342
    move-result-object v0

    .line 343
    goto :goto_b

    .line 344
    :cond_12
    invoke-virtual {v5, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 345
    .line 346
    .line 347
    move-result-object v0

    .line 348
    :goto_b
    new-instance v2, Lt2;

    .line 349
    .line 350
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 351
    .line 352
    .line 353
    invoke-direct {v2, v1, v0, v7}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 354
    .line 355
    .line 356
    invoke-virtual {v2, v14}, Lt2;->a(Lt2;)Lt2;

    .line 357
    .line 358
    .line 359
    move-result-object v0

    .line 360
    invoke-virtual {v0, v6}, Lt2;->b(Ljava/lang/String;)Lt2;

    .line 361
    .line 362
    .line 363
    move-result-object v0

    .line 364
    return-object v0

    .line 365
    :cond_13
    new-instance v0, Lt2;

    .line 366
    .line 367
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 368
    .line 369
    .line 370
    invoke-direct {v0, v1, v11, v7}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 371
    .line 372
    .line 373
    invoke-virtual {v0, v14}, Lt2;->a(Lt2;)Lt2;

    .line 374
    .line 375
    .line 376
    move-result-object v0

    .line 377
    return-object v0
.end method
