.class public final Lf3;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final a:[Lz2;

.field public final b:Ljava/util/ArrayList;

.field public c:I

.field public final d:Lx2;

.field public final e:I

.field public f:Z


# direct methods
.method public constructor <init>(Lx2;[Lz2;)V
    .locals 3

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
    iput-object v0, p0, Lf3;->b:Ljava/util/ArrayList;

    .line 10
    .line 11
    const/4 v0, 0x2

    .line 12
    iput v0, p0, Lf3;->c:I

    .line 13
    .line 14
    const/4 v0, 0x1

    .line 15
    iput-boolean v0, p0, Lf3;->f:Z

    .line 16
    .line 17
    const-string v0, "ansi"

    .line 18
    .line 19
    invoke-static {p1, v0}, Lc5;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    iput-object p1, p0, Lf3;->d:Lx2;

    .line 23
    .line 24
    invoke-virtual {p2}, [Lz2;->clone()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    check-cast p1, [Lz2;

    .line 29
    .line 30
    iput-object p1, p0, Lf3;->a:[Lz2;

    .line 31
    .line 32
    array-length p1, p2

    .line 33
    if-eqz p1, :cond_1

    .line 34
    .line 35
    array-length p1, p2

    .line 36
    const/4 v0, 0x0

    .line 37
    move v1, v0

    .line 38
    :goto_0
    if-ge v0, p1, :cond_0

    .line 39
    .line 40
    aget-object v2, p2, v0

    .line 41
    .line 42
    iget v2, v2, Lz2;->a:I

    .line 43
    .line 44
    add-int/2addr v1, v2

    .line 45
    add-int/lit8 v0, v0, 0x1

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_0
    iput v1, p0, Lf3;->e:I

    .line 49
    .line 50
    return-void

    .line 51
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 52
    .line 53
    const-string p1, "At least one column is required"

    .line 54
    .line 55
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    throw p0
.end method

.method public static varargs f(Lx2;[I)Lf3;
    .locals 6

    .line 1
    array-length v0, p1

    .line 2
    new-array v0, v0, [Lz2;

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    move v2, v1

    .line 6
    :goto_0
    array-length v3, p1

    .line 7
    if-ge v2, v3, :cond_1

    .line 8
    .line 9
    new-instance v3, Lz2;

    .line 10
    .line 11
    aget v4, p1, v2

    .line 12
    .line 13
    array-length v5, p1

    .line 14
    add-int/lit8 v5, v5, -0x1

    .line 15
    .line 16
    if-ne v2, v5, :cond_0

    .line 17
    .line 18
    sget-object v5, Ly2;->c:Ly2;

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_0
    sget-object v5, Ly2;->b:Ly2;

    .line 22
    .line 23
    :goto_1
    invoke-direct {v3, v4, v1, v5}, Lz2;-><init>(IILy2;)V

    .line 24
    .line 25
    .line 26
    aput-object v3, v0, v2

    .line 27
    .line 28
    add-int/lit8 v2, v2, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    new-instance p1, Lf3;

    .line 32
    .line 33
    invoke-direct {p1, p0, v0}, Lf3;-><init>(Lx2;[Lz2;)V

    .line 34
    .line 35
    .line 36
    return-object p1
.end method


# virtual methods
.method public final a()V
    .locals 7

    .line 1
    iget-object v0, p0, Lf3;->a:[Lz2;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    const/4 v2, 0x0

    .line 5
    :goto_0
    if-ge v2, v1, :cond_0

    .line 6
    .line 7
    aget-object v3, v0, v2

    .line 8
    .line 9
    new-instance v4, Lt2;

    .line 10
    .line 11
    iget-object v5, p0, Lf3;->d:Lx2;

    .line 12
    .line 13
    iget-object v6, v5, Lx2;->g:Lu2;

    .line 14
    .line 15
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    iget v3, v3, Lz2;->a:I

    .line 19
    .line 20
    invoke-direct {v4, v6, v3, v5}, Lt2;-><init>(Lu2;ILx2;)V

    .line 21
    .line 22
    .line 23
    iget-object v3, p0, Lf3;->b:Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    add-int/lit8 v2, v2, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    return-void
.end method

.method public final varargs b([Lt2;)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    array-length v2, v1

    .line 6
    iget-object v3, v0, Lf3;->a:[Lz2;

    .line 7
    .line 8
    array-length v4, v3

    .line 9
    if-gt v2, v4, :cond_12

    .line 10
    .line 11
    invoke-virtual {v0}, Lf3;->a()V

    .line 12
    .line 13
    .line 14
    array-length v2, v3

    .line 15
    const/4 v4, 0x2

    .line 16
    const/4 v5, 0x3

    .line 17
    const/4 v6, 0x0

    .line 18
    if-gt v2, v5, :cond_0

    .line 19
    .line 20
    move v2, v6

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    aget-object v2, v3, v5

    .line 23
    .line 24
    iget v2, v2, Lz2;->b:I

    .line 25
    .line 26
    aget-object v7, v1, v4

    .line 27
    .line 28
    invoke-virtual {v7}, Lt2;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v7

    .line 32
    const-string v8, "="

    .line 33
    .line 34
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result v7

    .line 38
    if-eqz v7, :cond_1

    .line 39
    .line 40
    aget-object v7, v3, v5

    .line 41
    .line 42
    iput v6, v7, Lz2;->b:I

    .line 43
    .line 44
    :cond_1
    :goto_0
    move v7, v6

    .line 45
    :goto_1
    array-length v8, v1

    .line 46
    if-ge v7, v8, :cond_10

    .line 47
    .line 48
    iget-object v8, v0, Lf3;->b:Ljava/util/ArrayList;

    .line 49
    .line 50
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 51
    .line 52
    .line 53
    move-result v9

    .line 54
    array-length v10, v3

    .line 55
    div-int/2addr v9, v10

    .line 56
    const/4 v10, 0x1

    .line 57
    sub-int/2addr v9, v10

    .line 58
    aget-object v11, v1, v7

    .line 59
    .line 60
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 61
    .line 62
    .line 63
    move-result v12

    .line 64
    array-length v13, v3

    .line 65
    div-int/2addr v12, v13

    .line 66
    sub-int/2addr v12, v10

    .line 67
    if-gt v9, v12, :cond_f

    .line 68
    .line 69
    if-eqz v11, :cond_c

    .line 70
    .line 71
    iget-object v8, v11, Lt2;->d:Ljava/lang/StringBuilder;

    .line 72
    .line 73
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    .line 74
    .line 75
    .line 76
    move-result v8

    .line 77
    if-nez v8, :cond_2

    .line 78
    .line 79
    goto/16 :goto_5

    .line 80
    .line 81
    :cond_2
    aget-object v8, v3, v7

    .line 82
    .line 83
    iget v12, v8, Lz2;->b:I

    .line 84
    .line 85
    iget-object v13, v8, Lz2;->c:Ly2;

    .line 86
    .line 87
    invoke-virtual {v13}, Ljava/lang/Enum;->ordinal()I

    .line 88
    .line 89
    .line 90
    move-result v14

    .line 91
    if-eqz v14, :cond_b

    .line 92
    .line 93
    if-eq v14, v10, :cond_6

    .line 94
    .line 95
    if-ne v14, v4, :cond_5

    .line 96
    .line 97
    invoke-static {}, Ljava/text/BreakIterator;->getLineInstance()Ljava/text/BreakIterator;

    .line 98
    .line 99
    .line 100
    move-result-object v14

    .line 101
    move v13, v9

    .line 102
    :cond_3
    invoke-virtual {v0, v13, v7}, Lf3;->g(II)Lt2;

    .line 103
    .line 104
    .line 105
    move-result-object v15

    .line 106
    invoke-virtual {v0, v14, v11, v15, v12}, Lf3;->d(Ljava/text/BreakIterator;Lt2;Lt2;I)I

    .line 107
    .line 108
    .line 109
    move-result v12

    .line 110
    iget v15, v11, Lt2;->c:I

    .line 111
    .line 112
    invoke-virtual {v11, v12, v15}, Lt2;->e(II)Lt2;

    .line 113
    .line 114
    .line 115
    move-result-object v11

    .line 116
    iget v12, v8, Lz2;->b:I

    .line 117
    .line 118
    iget v15, v0, Lf3;->c:I

    .line 119
    .line 120
    add-int/2addr v12, v15

    .line 121
    iget v15, v11, Lt2;->c:I

    .line 122
    .line 123
    if-lez v15, :cond_4

    .line 124
    .line 125
    add-int/lit8 v13, v13, 0x1

    .line 126
    .line 127
    invoke-virtual {v0}, Lf3;->a()V

    .line 128
    .line 129
    .line 130
    :cond_4
    iget v15, v11, Lt2;->c:I

    .line 131
    .line 132
    if-gtz v15, :cond_3

    .line 133
    .line 134
    new-instance v8, Le3;

    .line 135
    .line 136
    invoke-direct {v8, v7, v13}, Le3;-><init>(II)V

    .line 137
    .line 138
    .line 139
    goto/16 :goto_6

    .line 140
    .line 141
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 142
    .line 143
    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v1

    .line 147
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 148
    .line 149
    .line 150
    throw v0

    .line 151
    :cond_6
    move v13, v7

    .line 152
    move v14, v9

    .line 153
    :goto_2
    array-length v15, v3

    .line 154
    sub-int/2addr v15, v10

    .line 155
    if-ne v13, v15, :cond_7

    .line 156
    .line 157
    invoke-static {}, Ljava/text/BreakIterator;->getLineInstance()Ljava/text/BreakIterator;

    .line 158
    .line 159
    .line 160
    move-result-object v15

    .line 161
    invoke-virtual {v0, v14, v13}, Lf3;->g(II)Lt2;

    .line 162
    .line 163
    .line 164
    move-result-object v4

    .line 165
    invoke-virtual {v0, v15, v11, v4, v12}, Lf3;->d(Ljava/text/BreakIterator;Lt2;Lt2;I)I

    .line 166
    .line 167
    .line 168
    move-result v4

    .line 169
    goto :goto_3

    .line 170
    :cond_7
    invoke-virtual {v0, v14, v13}, Lf3;->g(II)Lt2;

    .line 171
    .line 172
    .line 173
    move-result-object v4

    .line 174
    new-instance v15, Le3;

    .line 175
    .line 176
    invoke-direct {v15}, Ljava/lang/Object;-><init>()V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v0, v11, v4, v12, v15}, Lf3;->e(Lt2;Lt2;ILe3;)V

    .line 180
    .line 181
    .line 182
    iget v4, v15, Le3;->a:I

    .line 183
    .line 184
    :goto_3
    iget v12, v11, Lt2;->c:I

    .line 185
    .line 186
    invoke-virtual {v11, v4, v12}, Lt2;->e(II)Lt2;

    .line 187
    .line 188
    .line 189
    move-result-object v11

    .line 190
    iget v4, v11, Lt2;->c:I

    .line 191
    .line 192
    if-lez v4, :cond_8

    .line 193
    .line 194
    add-int/lit8 v13, v13, 0x1

    .line 195
    .line 196
    :cond_8
    if-lez v4, :cond_9

    .line 197
    .line 198
    array-length v4, v3

    .line 199
    if-lt v13, v4, :cond_9

    .line 200
    .line 201
    invoke-virtual {v0}, Lf3;->a()V

    .line 202
    .line 203
    .line 204
    add-int/lit8 v14, v14, 0x1

    .line 205
    .line 206
    iget v4, v8, Lz2;->b:I

    .line 207
    .line 208
    iget v12, v0, Lf3;->c:I

    .line 209
    .line 210
    add-int/2addr v4, v12

    .line 211
    move v12, v4

    .line 212
    move v13, v7

    .line 213
    goto :goto_4

    .line 214
    :cond_9
    move v12, v6

    .line 215
    :goto_4
    iget v4, v11, Lt2;->c:I

    .line 216
    .line 217
    if-gtz v4, :cond_a

    .line 218
    .line 219
    new-instance v8, Le3;

    .line 220
    .line 221
    invoke-direct {v8, v13, v14}, Le3;-><init>(II)V

    .line 222
    .line 223
    .line 224
    goto :goto_6

    .line 225
    :cond_a
    const/4 v4, 0x2

    .line 226
    goto :goto_2

    .line 227
    :cond_b
    invoke-virtual {v0, v9, v7}, Lf3;->g(II)Lt2;

    .line 228
    .line 229
    .line 230
    move-result-object v4

    .line 231
    new-instance v8, Le3;

    .line 232
    .line 233
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 234
    .line 235
    .line 236
    invoke-virtual {v0, v11, v4, v12, v8}, Lf3;->e(Lt2;Lt2;ILe3;)V

    .line 237
    .line 238
    .line 239
    new-instance v8, Le3;

    .line 240
    .line 241
    invoke-direct {v8, v7, v9}, Le3;-><init>(II)V

    .line 242
    .line 243
    .line 244
    goto :goto_6

    .line 245
    :cond_c
    :goto_5
    new-instance v8, Le3;

    .line 246
    .line 247
    invoke-direct {v8, v7, v9}, Le3;-><init>(II)V

    .line 248
    .line 249
    .line 250
    :goto_6
    iget v4, v8, Le3;->b:I

    .line 251
    .line 252
    if-ne v4, v9, :cond_d

    .line 253
    .line 254
    iget v4, v8, Le3;->a:I

    .line 255
    .line 256
    if-eq v4, v7, :cond_e

    .line 257
    .line 258
    :cond_d
    array-length v4, v1

    .line 259
    sub-int/2addr v4, v10

    .line 260
    if-eq v7, v4, :cond_e

    .line 261
    .line 262
    invoke-virtual {v0}, Lf3;->a()V

    .line 263
    .line 264
    .line 265
    :cond_e
    add-int/lit8 v7, v7, 0x1

    .line 266
    .line 267
    const/4 v4, 0x2

    .line 268
    goto/16 :goto_1

    .line 269
    .line 270
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 271
    .line 272
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 273
    .line 274
    .line 275
    move-result v1

    .line 276
    array-length v2, v3

    .line 277
    div-int/2addr v1, v2

    .line 278
    new-instance v2, Ljava/lang/StringBuilder;

    .line 279
    .line 280
    const-string v3, "Cannot write to row "

    .line 281
    .line 282
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 283
    .line 284
    .line 285
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 286
    .line 287
    .line 288
    const-string v3, ": rowCount="

    .line 289
    .line 290
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 291
    .line 292
    .line 293
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 294
    .line 295
    .line 296
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v1

    .line 300
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 301
    .line 302
    .line 303
    throw v0

    .line 304
    :cond_10
    array-length v0, v3

    .line 305
    if-gt v0, v5, :cond_11

    .line 306
    .line 307
    return-void

    .line 308
    :cond_11
    aget-object v0, v3, v5

    .line 309
    .line 310
    iput v2, v0, Lz2;->b:I

    .line 311
    .line 312
    return-void

    .line 313
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 314
    .line 315
    array-length v1, v1

    .line 316
    array-length v2, v3

    .line 317
    new-instance v3, Ljava/lang/StringBuilder;

    .line 318
    .line 319
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 320
    .line 321
    .line 322
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 323
    .line 324
    .line 325
    const-string v1, " values don\'t fit in "

    .line 326
    .line 327
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    .line 329
    .line 330
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 331
    .line 332
    .line 333
    const-string v1, " columns"

    .line 334
    .line 335
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 336
    .line 337
    .line 338
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 339
    .line 340
    .line 341
    move-result-object v1

    .line 342
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 343
    .line 344
    .line 345
    throw v0
.end method

.method public final varargs c([Ljava/lang/String;)V
    .locals 9

    .line 1
    array-length v0, p1

    .line 2
    new-array v1, v0, [[Lt2;

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    move v3, v2

    .line 6
    move v4, v3

    .line 7
    :goto_0
    if-ge v3, v0, :cond_1

    .line 8
    .line 9
    aget-object v5, p1, v3

    .line 10
    .line 11
    if-nez v5, :cond_0

    .line 12
    .line 13
    const/4 v5, 0x1

    .line 14
    new-array v5, v5, [Lt2;

    .line 15
    .line 16
    sget-object v6, Lu2;->d:Lt2;

    .line 17
    .line 18
    aput-object v6, v5, v2

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v6, Lt2;

    .line 22
    .line 23
    iget-object v7, p0, Lf3;->d:Lx2;

    .line 24
    .line 25
    iget-object v8, v7, Lx2;->g:Lu2;

    .line 26
    .line 27
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    .line 29
    .line 30
    invoke-direct {v6, v8, v5, v7}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v6}, Lt2;->d()[Lt2;

    .line 34
    .line 35
    .line 36
    move-result-object v5

    .line 37
    :goto_1
    aput-object v5, v1, v3

    .line 38
    .line 39
    array-length v5, v5

    .line 40
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    .line 41
    .line 42
    .line 43
    move-result v4

    .line 44
    add-int/lit8 v3, v3, 0x1

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_1
    new-array p1, v0, [Lt2;

    .line 48
    .line 49
    move v3, v2

    .line 50
    :goto_2
    if-ge v3, v4, :cond_4

    .line 51
    .line 52
    sget-object v5, Lu2;->d:Lt2;

    .line 53
    .line 54
    invoke-static {p1, v5}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    move v5, v2

    .line 58
    :goto_3
    if-ge v5, v0, :cond_3

    .line 59
    .line 60
    aget-object v6, v1, v5

    .line 61
    .line 62
    array-length v7, v6

    .line 63
    if-ge v3, v7, :cond_2

    .line 64
    .line 65
    aget-object v6, v6, v3

    .line 66
    .line 67
    aput-object v6, p1, v5

    .line 68
    .line 69
    :cond_2
    add-int/lit8 v5, v5, 0x1

    .line 70
    .line 71
    goto :goto_3

    .line 72
    :cond_3
    invoke-virtual {p0, p1}, Lf3;->b([Lt2;)V

    .line 73
    .line 74
    .line 75
    add-int/lit8 v3, v3, 0x1

    .line 76
    .line 77
    goto :goto_2

    .line 78
    :cond_4
    return-void
.end method

.method public final d(Ljava/text/BreakIterator;Lt2;Lt2;I)I
    .locals 7

    .line 1
    iget-object v0, p2, Lt2;->d:Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget v1, p2, Lt2;->b:I

    .line 8
    .line 9
    iget v2, p2, Lt2;->c:I

    .line 10
    .line 11
    add-int/2addr v2, v1

    .line 12
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    const-string v1, "-"

    .line 17
    .line 18
    const-string v2, "\u00ff"

    .line 19
    .line 20
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-virtual {p1, v0}, Ljava/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    new-instance v0, Le3;

    .line 28
    .line 29
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1}, Ljava/text/BreakIterator;->first()I

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    :goto_0
    invoke-virtual {p1}, Ljava/text/BreakIterator;->next()I

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    move v6, v2

    .line 41
    move v2, v1

    .line 42
    move v1, v6

    .line 43
    const/4 v3, -0x1

    .line 44
    if-eq v1, v3, :cond_0

    .line 45
    .line 46
    invoke-virtual {p2, v2, v1}, Lt2;->e(II)Lt2;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    iget v3, p3, Lt2;->a:I

    .line 51
    .line 52
    iget v4, v0, Le3;->b:I

    .line 53
    .line 54
    add-int/2addr v4, p4

    .line 55
    iget v5, v2, Lt2;->c:I

    .line 56
    .line 57
    invoke-virtual {v2, v5}, Lt2;->c(I)I

    .line 58
    .line 59
    .line 60
    move-result v5

    .line 61
    add-int/2addr v5, v4

    .line 62
    if-lt v3, v5, :cond_0

    .line 63
    .line 64
    iget v3, v0, Le3;->a:I

    .line 65
    .line 66
    add-int/2addr v3, p4

    .line 67
    invoke-virtual {p0, v2, p3, v3, v0}, Lf3;->e(Lt2;Lt2;ILe3;)V

    .line 68
    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_0
    iget p1, v0, Le3;->a:I

    .line 72
    .line 73
    if-nez p1, :cond_1

    .line 74
    .line 75
    iget p1, p2, Lt2;->c:I

    .line 76
    .line 77
    invoke-virtual {p2, p1}, Lt2;->c(I)I

    .line 78
    .line 79
    .line 80
    move-result p1

    .line 81
    add-int/2addr p1, p4

    .line 82
    iget v1, p3, Lt2;->a:I

    .line 83
    .line 84
    if-le p1, v1, :cond_1

    .line 85
    .line 86
    invoke-virtual {p0, p2, p3, p4, v0}, Lf3;->e(Lt2;Lt2;ILe3;)V

    .line 87
    .line 88
    .line 89
    :cond_1
    iget p0, v0, Le3;->a:I

    .line 90
    .line 91
    return p0
.end method

.method public final e(Lt2;Lt2;ILe3;)V
    .locals 10

    .line 1
    iget v0, p1, Lt2;->c:I

    .line 2
    .line 3
    iget v1, p2, Lt2;->a:I

    .line 4
    .line 5
    sub-int/2addr v1, p3

    .line 6
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    iget v1, p1, Lt2;->b:I

    .line 11
    .line 12
    iget v2, p2, Lt2;->c:I

    .line 13
    .line 14
    if-ge v2, p3, :cond_1

    .line 15
    .line 16
    :goto_0
    if-ge v2, p3, :cond_0

    .line 17
    .line 18
    iget-object v3, p2, Lt2;->d:Ljava/lang/StringBuilder;

    .line 19
    .line 20
    const/16 v4, 0x20

    .line 21
    .line 22
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    add-int/lit8 v2, v2, 0x1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    iput p3, p2, Lt2;->c:I

    .line 29
    .line 30
    :cond_1
    iget-object p3, p1, Lt2;->e:Ljava/util/ArrayList;

    .line 31
    .line 32
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    const/4 v3, 0x0

    .line 37
    :cond_2
    :goto_1
    if-ge v3, v2, :cond_3

    .line 38
    .line 39
    invoke-virtual {p3, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    add-int/lit8 v3, v3, 0x1

    .line 44
    .line 45
    check-cast v4, Ls2;

    .line 46
    .line 47
    iget v5, v4, Ls2;->a:I

    .line 48
    .line 49
    sub-int/2addr v5, v1

    .line 50
    iget v6, v4, Ls2;->b:I

    .line 51
    .line 52
    add-int v7, v5, v6

    .line 53
    .line 54
    if-ltz v7, :cond_2

    .line 55
    .line 56
    iget-object v7, p2, Lt2;->e:Ljava/util/ArrayList;

    .line 57
    .line 58
    iget v8, p2, Lt2;->c:I

    .line 59
    .line 60
    add-int/2addr v5, v8

    .line 61
    new-instance v8, Ls2;

    .line 62
    .line 63
    iget-object v9, v4, Ls2;->c:Ljava/lang/String;

    .line 64
    .line 65
    iget-object v4, v4, Ls2;->d:Ljava/lang/String;

    .line 66
    .line 67
    invoke-direct {v8, v5, v6, v9, v4}, Ls2;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    goto :goto_1

    .line 74
    :cond_3
    iget-object p3, p2, Lt2;->d:Ljava/lang/StringBuilder;

    .line 75
    .line 76
    iget-object v2, p1, Lt2;->d:Ljava/lang/StringBuilder;

    .line 77
    .line 78
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v2

    .line 82
    add-int v3, v1, v0

    .line 83
    .line 84
    invoke-virtual {p3, v2, v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    iget-object p3, p2, Lt2;->d:Ljava/lang/StringBuilder;

    .line 88
    .line 89
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->length()I

    .line 90
    .line 91
    .line 92
    move-result p3

    .line 93
    iput p3, p2, Lt2;->c:I

    .line 94
    .line 95
    iget p2, p4, Le3;->b:I

    .line 96
    .line 97
    iget p3, p1, Lt2;->b:I

    .line 98
    .line 99
    iget-boolean p0, p0, Lf3;->f:Z

    .line 100
    .line 101
    if-nez p0, :cond_4

    .line 102
    .line 103
    sub-int p0, v0, p3

    .line 104
    .line 105
    goto :goto_2

    .line 106
    :cond_4
    invoke-virtual {p1, v0}, Lt2;->c(I)I

    .line 107
    .line 108
    .line 109
    move-result p0

    .line 110
    :goto_2
    add-int/2addr p2, p0

    .line 111
    iput p2, p4, Le3;->b:I

    .line 112
    .line 113
    iget p0, p4, Le3;->a:I

    .line 114
    .line 115
    add-int/2addr p0, v0

    .line 116
    iput p0, p4, Le3;->a:I

    .line 117
    .line 118
    return-void
.end method

.method public final g(II)Lt2;
    .locals 1

    .line 1
    iget-object v0, p0, Lf3;->a:[Lz2;

    .line 2
    .line 3
    array-length v0, v0

    .line 4
    mul-int/2addr p1, v0

    .line 5
    add-int/2addr p1, p2

    .line 6
    iget-object p0, p0, Lf3;->b:Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    check-cast p0, Lt2;

    .line 13
    .line 14
    return-object p0
.end method

.method public final h(Ljava/lang/StringBuilder;)V
    .locals 9

    .line 1
    iget-object v0, p0, Lf3;->a:[Lz2;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    new-instance v2, Ljava/lang/StringBuilder;

    .line 5
    .line 6
    iget v3, p0, Lf3;->e:I

    .line 7
    .line 8
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 9
    .line 10
    .line 11
    const/4 v3, 0x0

    .line 12
    move v4, v3

    .line 13
    :goto_0
    iget-object v5, p0, Lf3;->b:Ljava/util/ArrayList;

    .line 14
    .line 15
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 16
    .line 17
    .line 18
    move-result v6

    .line 19
    if-ge v4, v6, :cond_2

    .line 20
    .line 21
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v5

    .line 25
    check-cast v5, Lt2;

    .line 26
    .line 27
    invoke-virtual {v5}, Lt2;->toString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v6

    .line 31
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    new-instance v6, Ljava/lang/String;

    .line 35
    .line 36
    rem-int v7, v4, v1

    .line 37
    .line 38
    aget-object v8, v0, v7

    .line 39
    .line 40
    iget v8, v8, Lz2;->a:I

    .line 41
    .line 42
    iget v5, v5, Lt2;->c:I

    .line 43
    .line 44
    sub-int/2addr v8, v5

    .line 45
    new-array v5, v8, [C

    .line 46
    .line 47
    const/16 v8, 0x20

    .line 48
    .line 49
    invoke-static {v5, v8}, Ljava/util/Arrays;->fill([CC)V

    .line 50
    .line 51
    .line 52
    invoke-direct {v6, v5}, Ljava/lang/String;-><init>([C)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    add-int/lit8 v5, v1, -0x1

    .line 59
    .line 60
    if-ne v7, v5, :cond_1

    .line 61
    .line 62
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    .line 63
    .line 64
    .line 65
    move-result v5

    .line 66
    add-int/lit8 v5, v5, -0x1

    .line 67
    .line 68
    :goto_1
    if-ltz v5, :cond_0

    .line 69
    .line 70
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->charAt(I)C

    .line 71
    .line 72
    .line 73
    move-result v6

    .line 74
    if-ne v6, v8, :cond_0

    .line 75
    .line 76
    add-int/lit8 v5, v5, -0x1

    .line 77
    .line 78
    goto :goto_1

    .line 79
    :cond_0
    add-int/lit8 v5, v5, 0x1

    .line 80
    .line 81
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v5

    .line 88
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    const-string v5, "line.separator"

    .line 92
    .line 93
    invoke-static {v5}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v5

    .line 97
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 101
    .line 102
    .line 103
    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 104
    .line 105
    goto :goto_0

    .line 106
    :cond_2
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lf3;->h(Ljava/lang/StringBuilder;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method
