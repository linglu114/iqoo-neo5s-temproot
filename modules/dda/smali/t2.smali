.class public final Lt2;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public final a:I

.field public b:I

.field public c:I

.field public d:Ljava/lang/StringBuilder;

.field public e:Ljava/util/ArrayList;

.field public f:Lx2;

.field public final synthetic g:Lu2;


# direct methods
.method public constructor <init>(Lu2;I)V
    .locals 1

    .line 372
    invoke-static {p1}, Lh3;->g(Lu2;)Lx2;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lt2;-><init>(Lu2;ILx2;)V

    return-void
.end method

.method public constructor <init>(Lu2;ILx2;)V
    .locals 0

    .line 359
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt2;->g:Lu2;

    .line 360
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 361
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lt2;->e:Ljava/util/ArrayList;

    .line 362
    iput p2, p0, Lt2;->a:I

    iput-object p3, p0, Lt2;->f:Lx2;

    return-void
.end method

.method public constructor <init>(Lu2;Ljava/lang/String;Lx2;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    move-object/from16 v3, p1

    .line 11
    .line 12
    iput-object v3, v0, Lt2;->g:Lu2;

    .line 13
    .line 14
    new-instance v3, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object v3, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 20
    .line 21
    new-instance v3, Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 24
    .line 25
    .line 26
    iput-object v3, v0, Lt2;->e:Ljava/util/ArrayList;

    .line 27
    .line 28
    iput-object v2, v0, Lt2;->f:Lx2;

    .line 29
    .line 30
    const/4 v3, -0x1

    .line 31
    iput v3, v0, Lt2;->a:I

    .line 32
    .line 33
    iget-object v4, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 34
    .line 35
    const/4 v5, 0x0

    .line 36
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 37
    .line 38
    .line 39
    move v4, v5

    .line 40
    :goto_0
    const-string v6, "@|"

    .line 41
    .line 42
    invoke-virtual {v1, v6, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    .line 43
    .line 44
    .line 45
    move-result v6

    .line 46
    iget-object v7, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 47
    .line 48
    if-ne v6, v3, :cond_1

    .line 49
    .line 50
    if-nez v4, :cond_0

    .line 51
    .line 52
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    iget-object v1, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 56
    .line 57
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    iput v1, v0, Lt2;->c:I

    .line 62
    .line 63
    return-void

    .line 64
    :cond_0
    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    iget-object v1, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 72
    .line 73
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    .line 74
    .line 75
    .line 76
    move-result v1

    .line 77
    iput v1, v0, Lt2;->c:I

    .line 78
    .line 79
    return-void

    .line 80
    :cond_1
    invoke-virtual {v7, v1, v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    const-string v4, "|@"

    .line 84
    .line 85
    invoke-virtual {v1, v4, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    .line 86
    .line 87
    .line 88
    move-result v4

    .line 89
    if-ne v4, v3, :cond_2

    .line 90
    .line 91
    iget-object v2, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 92
    .line 93
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    iget-object v1, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 97
    .line 98
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    .line 99
    .line 100
    .line 101
    move-result v1

    .line 102
    iput v1, v0, Lt2;->c:I

    .line 103
    .line 104
    return-void

    .line 105
    :cond_2
    add-int/lit8 v6, v6, 0x2

    .line 106
    .line 107
    invoke-virtual {v1, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v6

    .line 111
    const-string v7, " "

    .line 112
    .line 113
    const/4 v8, 0x2

    .line 114
    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v6

    .line 118
    array-length v7, v6

    .line 119
    const/4 v8, 0x1

    .line 120
    if-ne v7, v8, :cond_3

    .line 121
    .line 122
    iget-object v2, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 123
    .line 124
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    iget-object v1, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 128
    .line 129
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    .line 130
    .line 131
    .line 132
    move-result v1

    .line 133
    iput v1, v0, Lt2;->c:I

    .line 134
    .line 135
    return-void

    .line 136
    :cond_3
    aget-object v7, v6, v5

    .line 137
    .line 138
    iget-object v9, v2, Lx2;->h:Ljava/util/Map;

    .line 139
    .line 140
    if-nez v9, :cond_4

    .line 141
    .line 142
    invoke-static {v7}, Lr2;->d(Ljava/lang/String;)[Lp2;

    .line 143
    .line 144
    .line 145
    move-result-object v7

    .line 146
    goto :goto_4

    .line 147
    :cond_4
    const-string v10, ","

    .line 148
    .line 149
    invoke-virtual {v7, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v7

    .line 153
    new-instance v10, Ljava/util/ArrayList;

    .line 154
    .line 155
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 156
    .line 157
    .line 158
    array-length v11, v7

    .line 159
    move v12, v5

    .line 160
    :goto_1
    if-ge v12, v11, :cond_7

    .line 161
    .line 162
    aget-object v13, v7, v12

    .line 163
    .line 164
    sget-object v14, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 165
    .line 166
    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v13

    .line 170
    const-string v14, "("

    .line 171
    .line 172
    const-string v15, "_"

    .line 173
    .line 174
    invoke-virtual {v13, v14, v15}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v13

    .line 178
    const-string v14, ")"

    .line 179
    .line 180
    const-string v15, ""

    .line 181
    .line 182
    invoke-virtual {v13, v14, v15}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v13

    .line 186
    invoke-interface {v9, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 187
    .line 188
    .line 189
    move-result v14

    .line 190
    if-eqz v14, :cond_5

    .line 191
    .line 192
    :goto_2
    invoke-interface {v9, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    .line 194
    .line 195
    move-result-object v13

    .line 196
    check-cast v13, Lp2;

    .line 197
    .line 198
    goto :goto_3

    .line 199
    :cond_5
    new-instance v14, Ljava/lang/StringBuilder;

    .line 200
    .line 201
    const-string v15, "fg_"

    .line 202
    .line 203
    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    .line 208
    .line 209
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v13

    .line 213
    goto :goto_2

    .line 214
    :goto_3
    if-eqz v13, :cond_6

    .line 215
    .line 216
    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 217
    .line 218
    .line 219
    :cond_6
    add-int/lit8 v12, v12, 0x1

    .line 220
    .line 221
    goto :goto_1

    .line 222
    :cond_7
    new-array v7, v5, [Lp2;

    .line 223
    .line 224
    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 225
    .line 226
    .line 227
    move-result-object v7

    .line 228
    check-cast v7, [Lp2;

    .line 229
    .line 230
    :goto_4
    iget-object v9, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 231
    .line 232
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->length()I

    .line 233
    .line 234
    .line 235
    move-result v9

    .line 236
    aget-object v10, v6, v8

    .line 237
    .line 238
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 239
    .line 240
    .line 241
    move-result v10

    .line 242
    new-instance v11, Ljava/lang/StringBuilder;

    .line 243
    .line 244
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 245
    .line 246
    .line 247
    array-length v12, v7

    .line 248
    move v13, v5

    .line 249
    :goto_5
    if-ge v13, v12, :cond_8

    .line 250
    .line 251
    aget-object v14, v7, v13

    .line 252
    .line 253
    invoke-interface {v14}, Lp2;->b()Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object v14

    .line 257
    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    .line 259
    .line 260
    add-int/lit8 v13, v13, 0x1

    .line 261
    .line 262
    goto :goto_5

    .line 263
    :cond_8
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 264
    .line 265
    .line 266
    move-result-object v11

    .line 267
    new-instance v12, Ljava/lang/StringBuilder;

    .line 268
    .line 269
    invoke-static {v7}, Lz5;->m([Ljava/lang/Object;)V

    .line 270
    .line 271
    .line 272
    check-cast v7, [Lp2;

    .line 273
    .line 274
    new-instance v13, Ljava/lang/StringBuilder;

    .line 275
    .line 276
    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    .line 277
    .line 278
    .line 279
    array-length v14, v7

    .line 280
    move v15, v5

    .line 281
    :goto_6
    if-ge v15, v14, :cond_9

    .line 282
    .line 283
    aget-object v16, v7, v15

    .line 284
    .line 285
    invoke-interface/range {v16 .. v16}, Lp2;->a()Ljava/lang/String;

    .line 286
    .line 287
    .line 288
    move-result-object v3

    .line 289
    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
    .line 291
    .line 292
    add-int/lit8 v15, v15, 0x1

    .line 293
    .line 294
    const/4 v3, -0x1

    .line 295
    goto :goto_6

    .line 296
    :cond_9
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v3

    .line 300
    invoke-direct {v12, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 301
    .line 302
    .line 303
    iget-object v3, v2, Lx2;->h:Ljava/util/Map;

    .line 304
    .line 305
    if-nez v3, :cond_a

    .line 306
    .line 307
    sget-object v3, Lr2;->c:Lr2;

    .line 308
    .line 309
    goto :goto_7

    .line 310
    :cond_a
    const-string v7, "reset"

    .line 311
    .line 312
    invoke-interface {v3, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 313
    .line 314
    .line 315
    move-result v13

    .line 316
    if-eqz v13, :cond_b

    .line 317
    .line 318
    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    .line 320
    .line 321
    move-result-object v3

    .line 322
    check-cast v3, Lp2;

    .line 323
    .line 324
    goto :goto_7

    .line 325
    :cond_b
    sget-object v3, Lx2;->i:Lv2;

    .line 326
    .line 327
    :goto_7
    invoke-interface {v3}, Lp2;->a()Ljava/lang/String;

    .line 328
    .line 329
    .line 330
    move-result-object v3

    .line 331
    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 332
    .line 333
    .line 334
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    move-result-object v3

    .line 338
    iget-object v7, v0, Lt2;->e:Ljava/util/ArrayList;

    .line 339
    .line 340
    new-instance v12, Ls2;

    .line 341
    .line 342
    invoke-direct {v12, v9, v10, v11, v3}, Ls2;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    .line 343
    .line 344
    .line 345
    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 346
    .line 347
    .line 348
    iget-object v3, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 349
    .line 350
    aget-object v6, v6, v8

    .line 351
    .line 352
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 353
    .line 354
    .line 355
    add-int/lit8 v4, v4, 0x2

    .line 356
    .line 357
    const/4 v3, -0x1

    .line 358
    goto/16 :goto_0
.end method

.method public constructor <init>(Lu2;Lt2;)V
    .locals 1

    .line 363
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt2;->g:Lu2;

    .line 364
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 365
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lt2;->e:Ljava/util/ArrayList;

    .line 366
    iget p1, p2, Lt2;->a:I

    iput p1, p0, Lt2;->a:I

    .line 367
    iget p1, p2, Lt2;->b:I

    iput p1, p0, Lt2;->b:I

    .line 368
    iget p1, p2, Lt2;->c:I

    iput p1, p0, Lt2;->c:I

    .line 369
    new-instance p1, Ljava/lang/StringBuilder;

    iget-object v0, p2, Lt2;->d:Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    iput-object p1, p0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 370
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p2, Lt2;->e:Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lt2;->e:Ljava/util/ArrayList;

    .line 371
    iget-object p1, p2, Lt2;->f:Lx2;

    iput-object p1, p0, Lt2;->f:Lx2;

    return-void
.end method


# virtual methods
.method public final a(Lt2;)Lt2;
    .locals 11

    .line 1
    invoke-virtual {p0}, Lt2;->clone()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lt2;

    .line 6
    .line 7
    new-instance v1, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    iget-object v2, p0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 10
    .line 11
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    iget v3, p0, Lt2;->b:I

    .line 16
    .line 17
    iget v4, p0, Lt2;->c:I

    .line 18
    .line 19
    add-int/2addr v4, v3

    .line 20
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    iput-object v1, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 28
    .line 29
    const/4 v1, 0x0

    .line 30
    iput v1, v0, Lt2;->b:I

    .line 31
    .line 32
    new-instance v2, Ljava/util/ArrayList;

    .line 33
    .line 34
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 35
    .line 36
    .line 37
    iput-object v2, v0, Lt2;->e:Ljava/util/ArrayList;

    .line 38
    .line 39
    iget-object v2, p0, Lt2;->e:Ljava/util/ArrayList;

    .line 40
    .line 41
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    move v4, v1

    .line 46
    :goto_0
    if-ge v4, v3, :cond_0

    .line 47
    .line 48
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v5

    .line 52
    add-int/lit8 v4, v4, 0x1

    .line 53
    .line 54
    check-cast v5, Ls2;

    .line 55
    .line 56
    iget-object v6, v0, Lt2;->e:Ljava/util/ArrayList;

    .line 57
    .line 58
    iget v7, v5, Ls2;->a:I

    .line 59
    .line 60
    iget v8, p0, Lt2;->b:I

    .line 61
    .line 62
    sub-int/2addr v7, v8

    .line 63
    new-instance v8, Ls2;

    .line 64
    .line 65
    iget v9, v5, Ls2;->b:I

    .line 66
    .line 67
    iget-object v10, v5, Ls2;->c:Ljava/lang/String;

    .line 68
    .line 69
    iget-object v5, v5, Ls2;->d:Ljava/lang/String;

    .line 70
    .line 71
    invoke-direct {v8, v7, v9, v10, v5}, Ls2;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_0
    iget-object p0, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 79
    .line 80
    iget-object v2, p1, Lt2;->d:Ljava/lang/StringBuilder;

    .line 81
    .line 82
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v2

    .line 86
    iget v3, p1, Lt2;->b:I

    .line 87
    .line 88
    iget v4, p1, Lt2;->c:I

    .line 89
    .line 90
    add-int/2addr v4, v3

    .line 91
    invoke-virtual {p0, v2, v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    iget-object p0, p1, Lt2;->e:Ljava/util/ArrayList;

    .line 95
    .line 96
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 97
    .line 98
    .line 99
    move-result v2

    .line 100
    :goto_1
    if-ge v1, v2, :cond_1

    .line 101
    .line 102
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v3

    .line 106
    add-int/lit8 v1, v1, 0x1

    .line 107
    .line 108
    check-cast v3, Ls2;

    .line 109
    .line 110
    iget v4, v0, Lt2;->c:I

    .line 111
    .line 112
    iget v5, v3, Ls2;->a:I

    .line 113
    .line 114
    add-int/2addr v4, v5

    .line 115
    iget v5, p1, Lt2;->b:I

    .line 116
    .line 117
    sub-int/2addr v4, v5

    .line 118
    iget-object v5, v0, Lt2;->e:Ljava/util/ArrayList;

    .line 119
    .line 120
    new-instance v6, Ls2;

    .line 121
    .line 122
    iget v7, v3, Ls2;->b:I

    .line 123
    .line 124
    iget-object v8, v3, Ls2;->c:Ljava/lang/String;

    .line 125
    .line 126
    iget-object v3, v3, Ls2;->d:Ljava/lang/String;

    .line 127
    .line 128
    invoke-direct {v6, v4, v7, v8, v3}, Ls2;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    goto :goto_1

    .line 135
    :cond_1
    iget-object p0, v0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 136
    .line 137
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    .line 138
    .line 139
    .line 140
    move-result p0

    .line 141
    iput p0, v0, Lt2;->c:I

    .line 142
    .line 143
    return-object v0
.end method

.method public final b(Ljava/lang/String;)Lt2;
    .locals 3

    .line 1
    new-instance v0, Lt2;

    .line 2
    .line 3
    iget-object v1, p0, Lt2;->g:Lu2;

    .line 4
    .line 5
    iget-object v2, p0, Lt2;->f:Lx2;

    .line 6
    .line 7
    invoke-direct {v0, v1, p1, v2}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lt2;->a(Lt2;)Lt2;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public final c(I)I
    .locals 6

    .line 1
    iget-object v0, p0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 2
    .line 3
    iget v1, p0, Lt2;->b:I

    .line 4
    .line 5
    add-int/2addr p1, v1

    .line 6
    invoke-virtual {v0, v1, p1}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    const/4 v0, 0x0

    .line 11
    move v1, v0

    .line 12
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    if-ge v0, v2, :cond_4

    .line 17
    .line 18
    add-int/lit8 v2, v0, 0x1

    .line 19
    .line 20
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    invoke-static {v3}, Ljava/lang/Character;->isHighSurrogate(C)Z

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    if-eqz v4, :cond_1

    .line 29
    .line 30
    iget v4, p0, Lt2;->c:I

    .line 31
    .line 32
    if-lt v2, v4, :cond_0

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    invoke-static {v4}, Ljava/lang/Character;->isLowSurrogate(C)Z

    .line 40
    .line 41
    .line 42
    move-result v5

    .line 43
    if-eqz v5, :cond_1

    .line 44
    .line 45
    add-int/lit8 v0, v0, 0x2

    .line 46
    .line 47
    invoke-static {v3, v4}, Ljava/lang/Character;->toCodePoint(CC)I

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    goto :goto_2

    .line 52
    :cond_1
    :goto_1
    move v0, v2

    .line 53
    :goto_2
    invoke-static {v3}, Ljava/lang/Character$UnicodeBlock;->of(I)Ljava/lang/Character$UnicodeBlock;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    const/16 v4, 0xb1

    .line 58
    .line 59
    if-eq v3, v4, :cond_3

    .line 60
    .line 61
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->HIRAGANA:Ljava/lang/Character$UnicodeBlock;

    .line 62
    .line 63
    if-eq v2, v4, :cond_3

    .line 64
    .line 65
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->KATAKANA:Ljava/lang/Character$UnicodeBlock;

    .line 66
    .line 67
    if-eq v2, v4, :cond_3

    .line 68
    .line 69
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->KATAKANA_PHONETIC_EXTENSIONS:Ljava/lang/Character$UnicodeBlock;

    .line 70
    .line 71
    if-eq v2, v4, :cond_3

    .line 72
    .line 73
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->HANGUL_COMPATIBILITY_JAMO:Ljava/lang/Character$UnicodeBlock;

    .line 74
    .line 75
    if-eq v2, v4, :cond_3

    .line 76
    .line 77
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->HANGUL_JAMO:Ljava/lang/Character$UnicodeBlock;

    .line 78
    .line 79
    if-eq v2, v4, :cond_3

    .line 80
    .line 81
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->HANGUL_SYLLABLES:Ljava/lang/Character$UnicodeBlock;

    .line 82
    .line 83
    if-eq v2, v4, :cond_3

    .line 84
    .line 85
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->CJK_UNIFIED_IDEOGRAPHS:Ljava/lang/Character$UnicodeBlock;

    .line 86
    .line 87
    if-eq v2, v4, :cond_3

    .line 88
    .line 89
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->CJK_UNIFIED_IDEOGRAPHS_EXTENSION_A:Ljava/lang/Character$UnicodeBlock;

    .line 90
    .line 91
    if-eq v2, v4, :cond_3

    .line 92
    .line 93
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->CJK_UNIFIED_IDEOGRAPHS_EXTENSION_B:Ljava/lang/Character$UnicodeBlock;

    .line 94
    .line 95
    if-eq v2, v4, :cond_3

    .line 96
    .line 97
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->CJK_COMPATIBILITY_FORMS:Ljava/lang/Character$UnicodeBlock;

    .line 98
    .line 99
    if-eq v2, v4, :cond_3

    .line 100
    .line 101
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->CJK_COMPATIBILITY_IDEOGRAPHS:Ljava/lang/Character$UnicodeBlock;

    .line 102
    .line 103
    if-eq v2, v4, :cond_3

    .line 104
    .line 105
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->CJK_RADICALS_SUPPLEMENT:Ljava/lang/Character$UnicodeBlock;

    .line 106
    .line 107
    if-eq v2, v4, :cond_3

    .line 108
    .line 109
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->CJK_SYMBOLS_AND_PUNCTUATION:Ljava/lang/Character$UnicodeBlock;

    .line 110
    .line 111
    if-eq v2, v4, :cond_3

    .line 112
    .line 113
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->ENCLOSED_CJK_LETTERS_AND_MONTHS:Ljava/lang/Character$UnicodeBlock;

    .line 114
    .line 115
    if-eq v2, v4, :cond_3

    .line 116
    .line 117
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->HALFWIDTH_AND_FULLWIDTH_FORMS:Ljava/lang/Character$UnicodeBlock;

    .line 118
    .line 119
    if-ne v2, v4, :cond_2

    .line 120
    .line 121
    const v2, 0xff61

    .line 122
    .line 123
    .line 124
    if-ge v3, v2, :cond_2

    .line 125
    .line 126
    goto :goto_3

    .line 127
    :cond_2
    const/4 v2, 0x1

    .line 128
    goto :goto_4

    .line 129
    :cond_3
    :goto_3
    const/4 v2, 0x2

    .line 130
    :goto_4
    add-int/2addr v1, v2

    .line 131
    goto :goto_0

    .line 132
    :cond_4
    return v1
.end method

.method public final clone()Ljava/lang/Object;
    .locals 2

    .line 1
    new-instance v0, Lt2;

    .line 2
    .line 3
    iget-object v1, p0, Lt2;->g:Lu2;

    .line 4
    .line 5
    invoke-direct {v0, v1, p0}, Lt2;-><init>(Lu2;Lt2;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public final d()[Lt2;
    .locals 12

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    move v2, v1

    .line 8
    move v3, v2

    .line 9
    move v4, v3

    .line 10
    :goto_0
    iget-object v5, p0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 11
    .line 12
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    .line 13
    .line 14
    .line 15
    move-result v5

    .line 16
    iget-object v6, p0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 17
    .line 18
    if-ge v2, v5, :cond_4

    .line 19
    .line 20
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    .line 21
    .line 22
    .line 23
    move-result v5

    .line 24
    const/16 v6, 0xa

    .line 25
    .line 26
    const/4 v7, 0x1

    .line 27
    if-ne v5, v6, :cond_0

    .line 28
    .line 29
    move v8, v7

    .line 30
    goto :goto_1

    .line 31
    :cond_0
    move v8, v1

    .line 32
    :goto_1
    const/16 v9, 0xd

    .line 33
    .line 34
    if-ne v5, v9, :cond_1

    .line 35
    .line 36
    add-int/lit8 v10, v2, 0x1

    .line 37
    .line 38
    iget-object v11, p0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 39
    .line 40
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    .line 41
    .line 42
    .line 43
    move-result v11

    .line 44
    if-ge v10, v11, :cond_1

    .line 45
    .line 46
    iget-object v11, p0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 47
    .line 48
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->charAt(I)C

    .line 49
    .line 50
    .line 51
    move-result v11

    .line 52
    if-ne v11, v6, :cond_1

    .line 53
    .line 54
    move v8, v7

    .line 55
    move v2, v10

    .line 56
    :cond_1
    if-ne v5, v9, :cond_2

    .line 57
    .line 58
    goto :goto_2

    .line 59
    :cond_2
    move v7, v1

    .line 60
    :goto_2
    or-int v5, v8, v7

    .line 61
    .line 62
    if-eqz v5, :cond_3

    .line 63
    .line 64
    invoke-virtual {p0, v3, v4}, Lt2;->e(II)Lt2;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    add-int/lit8 v3, v2, 0x1

    .line 72
    .line 73
    :cond_3
    add-int/lit8 v4, v2, 0x1

    .line 74
    .line 75
    move v2, v4

    .line 76
    goto :goto_0

    .line 77
    :cond_4
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    .line 78
    .line 79
    .line 80
    move-result v1

    .line 81
    invoke-virtual {p0, v3, v1}, Lt2;->e(II)Lt2;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 89
    .line 90
    .line 91
    move-result p0

    .line 92
    new-array p0, p0, [Lt2;

    .line 93
    .line 94
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    check-cast p0, [Lt2;

    .line 99
    .line 100
    return-object p0
.end method

.method public final e(II)Lt2;
    .locals 5

    .line 1
    invoke-virtual {p0}, Lt2;->clone()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lt2;

    .line 6
    .line 7
    iget v1, p0, Lt2;->b:I

    .line 8
    .line 9
    add-int/2addr v1, p1

    .line 10
    iput v1, v0, Lt2;->b:I

    .line 11
    .line 12
    sub-int/2addr p2, p1

    .line 13
    iput p2, v0, Lt2;->c:I

    .line 14
    .line 15
    iget-object p1, v0, Lt2;->e:Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lt2;->e:Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 23
    .line 24
    .line 25
    move-result p1

    .line 26
    const/4 p2, 0x0

    .line 27
    :goto_0
    if-ge p2, p1, :cond_2

    .line 28
    .line 29
    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    add-int/lit8 p2, p2, 0x1

    .line 34
    .line 35
    check-cast v1, Ls2;

    .line 36
    .line 37
    iget v2, v1, Ls2;->a:I

    .line 38
    .line 39
    iget v3, v0, Lt2;->b:I

    .line 40
    .line 41
    iget v4, v0, Lt2;->c:I

    .line 42
    .line 43
    add-int/2addr v4, v3

    .line 44
    if-lt v2, v4, :cond_0

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_0
    iget v4, v1, Ls2;->b:I

    .line 48
    .line 49
    add-int/2addr v2, v4

    .line 50
    if-gt v2, v3, :cond_1

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_1
    iget-object v2, v0, Lt2;->e:Ljava/util/ArrayList;

    .line 54
    .line 55
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_2
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Lt2;->toString()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public final hashCode()I
    .locals 0

    .line 1
    invoke-virtual {p0}, Lt2;->toString()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 11

    .line 1
    iget-object v0, p0, Lt2;->g:Lu2;

    .line 2
    .line 3
    invoke-virtual {v0}, Lu2;->a()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iget v1, p0, Lt2;->b:I

    .line 16
    .line 17
    iget p0, p0, Lt2;->c:I

    .line 18
    .line 19
    add-int/2addr p0, v1

    .line 20
    invoke-virtual {v0, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0

    .line 25
    :cond_0
    iget v0, p0, Lt2;->c:I

    .line 26
    .line 27
    if-nez v0, :cond_1

    .line 28
    .line 29
    const-string p0, ""

    .line 30
    .line 31
    return-object p0

    .line 32
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    iget-object v1, p0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 35
    .line 36
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    iget-object v2, p0, Lt2;->e:Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    mul-int/lit8 v2, v2, 0x14

    .line 47
    .line 48
    add-int/2addr v2, v1

    .line 49
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 50
    .line 51
    .line 52
    iget v1, p0, Lt2;->b:I

    .line 53
    .line 54
    iget v2, p0, Lt2;->c:I

    .line 55
    .line 56
    add-int/2addr v1, v2

    .line 57
    iget-object v2, p0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 58
    .line 59
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    .line 60
    .line 61
    .line 62
    move-result v2

    .line 63
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    iget v2, p0, Lt2;->b:I

    .line 68
    .line 69
    const/4 v3, 0x0

    .line 70
    move-object v4, v3

    .line 71
    :goto_0
    if-ge v2, v1, :cond_7

    .line 72
    .line 73
    iget-object v5, p0, Lt2;->e:Ljava/util/ArrayList;

    .line 74
    .line 75
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 76
    .line 77
    .line 78
    move-result v6

    .line 79
    const/4 v7, 0x0

    .line 80
    :cond_2
    if-ge v7, v6, :cond_3

    .line 81
    .line 82
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v8

    .line 86
    add-int/lit8 v7, v7, 0x1

    .line 87
    .line 88
    check-cast v8, Ls2;

    .line 89
    .line 90
    iget v9, v8, Ls2;->a:I

    .line 91
    .line 92
    if-lt v2, v9, :cond_2

    .line 93
    .line 94
    iget v10, v8, Ls2;->b:I

    .line 95
    .line 96
    add-int/2addr v9, v10

    .line 97
    if-ge v2, v9, :cond_2

    .line 98
    .line 99
    goto :goto_1

    .line 100
    :cond_3
    move-object v8, v3

    .line 101
    :goto_1
    if-eq v8, v4, :cond_6

    .line 102
    .line 103
    if-eqz v4, :cond_4

    .line 104
    .line 105
    iget-object v4, v4, Ls2;->d:Ljava/lang/String;

    .line 106
    .line 107
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    :cond_4
    if-eqz v8, :cond_5

    .line 111
    .line 112
    iget-object v4, v8, Ls2;->c:Ljava/lang/String;

    .line 113
    .line 114
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    :cond_5
    move-object v4, v8

    .line 118
    :cond_6
    iget-object v5, p0, Lt2;->d:Ljava/lang/StringBuilder;

    .line 119
    .line 120
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    .line 121
    .line 122
    .line 123
    move-result v5

    .line 124
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    add-int/lit8 v2, v2, 0x1

    .line 128
    .line 129
    goto :goto_0

    .line 130
    :cond_7
    if-eqz v4, :cond_8

    .line 131
    .line 132
    iget-object p0, v4, Ls2;->d:Ljava/lang/String;

    .line 133
    .line 134
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    :cond_8
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    return-object p0
.end method
