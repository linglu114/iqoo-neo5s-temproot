.class public final Lorg/lsposed/lspd/cli/CliMain;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# direct methods
.method public static a(Lf;Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Lf;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/lang/String;

    .line 4
    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 8
    .line 9
    iget-object v0, p0, Lf;->e:Ljava/io/Serializable;

    .line 10
    .line 11
    check-cast v0, Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    iget-object p1, p0, Lf;->d:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast p1, Ljava/lang/String;

    .line 20
    .line 21
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-nez v1, :cond_1

    .line 26
    .line 27
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 28
    .line 29
    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-nez v0, :cond_2

    .line 37
    .line 38
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 39
    .line 40
    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    :cond_2
    :goto_0
    iget p0, p0, Lf;->a:I

    .line 44
    .line 45
    if-eqz p0, :cond_3

    .line 46
    .line 47
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    .line 48
    .line 49
    .line 50
    :cond_3
    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 17

    .line 1
    invoke-static/range {p0 .. p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-wide v1, -0x2d2fffffc05L

    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 11
    .line 12
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    invoke-static {}, Landroid/system/Os;->getuid()I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    const/4 v2, 0x4

    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    const-wide v4, -0x2d9fffffc05L

    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    const-wide v4, -0x2e7fffffc05L

    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v3

    .line 45
    invoke-static {v2, v0, v3}, Lf;->c(ILjava/lang/String;Ljava/lang/String;)Lf;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-static {v0, v1}, Lorg/lsposed/lspd/cli/CliMain;->a(Lf;Z)V

    .line 50
    .line 51
    .line 52
    return-void

    .line 53
    :cond_0
    :try_start_0
    invoke-static {}, Lm7;->b()Z

    .line 54
    .line 55
    .line 56
    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    goto :goto_0

    .line 58
    :catchall_0
    const/4 v4, 0x0

    .line 59
    :goto_0
    move-object/from16 v6, p0

    .line 60
    .line 61
    :try_start_1
    invoke-static {v6, v4}, Lorg/lsposed/lspd/cli/CliCommand;->parse([Ljava/lang/String;Z)Lorg/lsposed/lspd/cli/CliCommand$Parsed;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    invoke-virtual {v4}, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->root()Lorg/lsposed/lspd/cli/CliCommand;

    .line 66
    .line 67
    .line 68
    move-result-object v7

    .line 69
    iget-boolean v1, v7, Lorg/lsposed/lspd/cli/CliCommand;->json:Z
    :try_end_1
    .catch Lh5; {:try_start_1 .. :try_end_1} :catch_8

    .line 70
    .line 71
    invoke-virtual {v4}, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->parseResult()Lo5;

    .line 72
    .line 73
    .line 74
    move-result-object v7

    .line 75
    sget-object v8, Lz5;->h:Ln5;

    .line 76
    .line 77
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    .line 79
    .line 80
    new-instance v8, Ljava/util/ArrayList;

    .line 81
    .line 82
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v7, v8}, Lo5;->a(Ljava/util/ArrayList;)V

    .line 86
    .line 87
    .line 88
    invoke-static {}, Lz5;->s()Ln5;

    .line 89
    .line 90
    .line 91
    move-result-object v7

    .line 92
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 93
    .line 94
    .line 95
    move-result v9

    .line 96
    const/4 v10, 0x0

    .line 97
    :goto_1
    const/4 v11, 0x1

    .line 98
    if-ge v10, v9, :cond_17

    .line 99
    .line 100
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v13

    .line 104
    add-int/lit8 v10, v10, 0x1

    .line 105
    .line 106
    check-cast v13, Lz5;

    .line 107
    .line 108
    iget-object v14, v13, Lz5;->g:Lx2;

    .line 109
    .line 110
    iget-object v15, v13, Lz5;->e:Ljava/io/PrintWriter;

    .line 111
    .line 112
    if-nez v15, :cond_1

    .line 113
    .line 114
    sget-object v15, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 115
    .line 116
    const-string v16, "sun.stdout.encoding"

    .line 117
    .line 118
    invoke-static/range {v16 .. v16}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v16

    .line 122
    invoke-static/range {v16 .. v16}, Lz5;->c(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 123
    .line 124
    .line 125
    move-result-object v5

    .line 126
    new-instance v12, Ljava/io/PrintWriter;

    .line 127
    .line 128
    new-instance v0, Ljava/io/BufferedWriter;

    .line 129
    .line 130
    new-instance v2, Ljava/io/OutputStreamWriter;

    .line 131
    .line 132
    invoke-direct {v2, v15, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    .line 133
    .line 134
    .line 135
    invoke-direct {v0, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 136
    .line 137
    .line 138
    invoke-direct {v12, v0, v11}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;Z)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v13, v12}, Lz5;->o(Ljava/io/PrintWriter;)V

    .line 142
    .line 143
    .line 144
    :cond_1
    iget-object v0, v13, Lz5;->e:Ljava/io/PrintWriter;

    .line 145
    .line 146
    iget-object v2, v13, Lz5;->b:Ln3;

    .line 147
    .line 148
    iget-object v2, v2, Ln3;->f:Lk5;

    .line 149
    .line 150
    const-string v5, " "

    .line 151
    .line 152
    if-eqz v2, :cond_4

    .line 153
    .line 154
    iget-boolean v12, v2, Lk5;->m:Z

    .line 155
    .line 156
    if-eqz v12, :cond_4

    .line 157
    .line 158
    iget-object v2, v13, Lz5;->a:Lw3;

    .line 159
    .line 160
    invoke-virtual {v2, v5}, Lw3;->v(Ljava/lang/String;)Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v2

    .line 164
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object v2

    .line 168
    const-string v5, "Printing usage help for \'%s\' as requested."

    .line 169
    .line 170
    const/4 v8, 0x4

    .line 171
    invoke-static {v8, v7, v5, v2}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 172
    .line 173
    .line 174
    new-instance v2, Ljava/lang/StringBuilder;

    .line 175
    .line 176
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 177
    .line 178
    .line 179
    iget-object v5, v13, Lz5;->a:Lw3;

    .line 180
    .line 181
    iget-object v7, v5, Lw3;->q:Lz4;

    .line 182
    .line 183
    iget-object v8, v7, Lz4;->a:Ll2;

    .line 184
    .line 185
    if-nez v8, :cond_2

    .line 186
    .line 187
    new-instance v8, Ll2;

    .line 188
    .line 189
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 190
    .line 191
    .line 192
    iput-object v8, v7, Lz4;->a:Ll2;

    .line 193
    .line 194
    :cond_2
    new-instance v7, Lh3;

    .line 195
    .line 196
    invoke-direct {v7, v5, v14}, Lh3;-><init>(Lw3;Lx2;)V

    .line 197
    .line 198
    .line 199
    invoke-virtual {v13, v2, v7}, Lz5;->u(Ljava/lang/StringBuilder;Lh3;)V

    .line 200
    .line 201
    .line 202
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 203
    .line 204
    .line 205
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 206
    .line 207
    .line 208
    iget-object v0, v13, Lz5;->a:Lw3;

    .line 209
    .line 210
    iget-object v0, v0, Lw3;->H:Ljava/lang/Integer;

    .line 211
    .line 212
    if-nez v0, :cond_3

    .line 213
    .line 214
    const/4 v0, 0x0

    .line 215
    goto :goto_2

    .line 216
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 217
    .line 218
    .line 219
    move-result v0

    .line 220
    :goto_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 221
    .line 222
    .line 223
    move-result-object v12

    .line 224
    goto/16 :goto_b

    .line 225
    .line 226
    :cond_4
    if-eqz v2, :cond_7

    .line 227
    .line 228
    iget-boolean v2, v2, Lk5;->n:Z

    .line 229
    .line 230
    if-eqz v2, :cond_7

    .line 231
    .line 232
    iget-object v2, v13, Lz5;->a:Lw3;

    .line 233
    .line 234
    invoke-virtual {v2, v5}, Lw3;->v(Ljava/lang/String;)Ljava/lang/String;

    .line 235
    .line 236
    .line 237
    move-result-object v2

    .line 238
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 239
    .line 240
    .line 241
    move-result-object v2

    .line 242
    const-string v5, "Printing version info for \'%s\' as requested."

    .line 243
    .line 244
    const/4 v8, 0x4

    .line 245
    invoke-static {v8, v7, v5, v2}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 246
    .line 247
    .line 248
    iget-object v2, v14, Lx2;->g:Lu2;

    .line 249
    .line 250
    const/4 v5, 0x0

    .line 251
    new-array v7, v5, [Ljava/lang/Object;

    .line 252
    .line 253
    iget-object v5, v13, Lz5;->a:Lw3;

    .line 254
    .line 255
    invoke-virtual {v5}, Lw3;->D()[Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object v5

    .line 259
    array-length v8, v5

    .line 260
    const/4 v9, 0x0

    .line 261
    :goto_3
    if-ge v9, v8, :cond_5

    .line 262
    .line 263
    aget-object v10, v5, v9

    .line 264
    .line 265
    new-instance v12, Lt2;

    .line 266
    .line 267
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 268
    .line 269
    .line 270
    invoke-static {v10, v7}, Lz5;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 271
    .line 272
    .line 273
    move-result-object v10

    .line 274
    iget-object v14, v13, Lz5;->g:Lx2;

    .line 275
    .line 276
    invoke-direct {v12, v2, v10, v14}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 277
    .line 278
    .line 279
    invoke-virtual {v0, v12}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 280
    .line 281
    .line 282
    add-int/lit8 v9, v9, 0x1

    .line 283
    .line 284
    goto :goto_3

    .line 285
    :cond_5
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 286
    .line 287
    .line 288
    iget-object v0, v13, Lz5;->a:Lw3;

    .line 289
    .line 290
    iget-object v0, v0, Lw3;->I:Ljava/lang/Integer;

    .line 291
    .line 292
    if-nez v0, :cond_6

    .line 293
    .line 294
    const/4 v0, 0x0

    .line 295
    goto :goto_4

    .line 296
    :cond_6
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 297
    .line 298
    .line 299
    move-result v0

    .line 300
    :goto_4
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 301
    .line 302
    .line 303
    move-result-object v12

    .line 304
    goto/16 :goto_b

    .line 305
    .line 306
    :cond_7
    iget-object v0, v13, Lz5;->a:Lw3;

    .line 307
    .line 308
    iget-object v0, v0, Lw3;->y:Ljava/lang/Boolean;

    .line 309
    .line 310
    if-nez v0, :cond_8

    .line 311
    .line 312
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 313
    .line 314
    :cond_8
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 315
    .line 316
    .line 317
    move-result v0

    .line 318
    if-eqz v0, :cond_16

    .line 319
    .line 320
    iget-object v0, v13, Lz5;->a:Lw3;

    .line 321
    .line 322
    invoke-virtual {v0, v5}, Lw3;->v(Ljava/lang/String;)Ljava/lang/String;

    .line 323
    .line 324
    .line 325
    move-result-object v0

    .line 326
    iget-object v2, v13, Lz5;->f:Ljava/io/PrintWriter;

    .line 327
    .line 328
    if-nez v2, :cond_9

    .line 329
    .line 330
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 331
    .line 332
    const-string v5, "sun.stderr.encoding"

    .line 333
    .line 334
    invoke-static {v5}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    move-result-object v5

    .line 338
    invoke-static {v5}, Lz5;->c(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 339
    .line 340
    .line 341
    move-result-object v5

    .line 342
    new-instance v8, Ljava/io/PrintWriter;

    .line 343
    .line 344
    new-instance v9, Ljava/io/BufferedWriter;

    .line 345
    .line 346
    new-instance v10, Ljava/io/OutputStreamWriter;

    .line 347
    .line 348
    invoke-direct {v10, v2, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    .line 349
    .line 350
    .line 351
    invoke-direct {v9, v10}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 352
    .line 353
    .line 354
    invoke-direct {v8, v9, v11}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;Z)V

    .line 355
    .line 356
    .line 357
    invoke-virtual {v13, v8}, Lz5;->n(Ljava/io/PrintWriter;)V

    .line 358
    .line 359
    .line 360
    :cond_9
    iget-object v2, v13, Lz5;->a:Lw3;

    .line 361
    .line 362
    iget-object v2, v2, Lw3;->s:Lx3;

    .line 363
    .line 364
    invoke-virtual {v2}, Lx3;->a()Ljava/lang/Object;

    .line 365
    .line 366
    .line 367
    iget-object v2, v13, Lz5;->a:Lw3;

    .line 368
    .line 369
    iget-object v2, v2, Lw3;->s:Lx3;

    .line 370
    .line 371
    invoke-virtual {v2}, Lx3;->a()Ljava/lang/Object;

    .line 372
    .line 373
    .line 374
    const-string v2, "helpCommand \'%s\' does not implement IHelpCommandInitializable2 or IHelpCommandInitializable..."

    .line 375
    .line 376
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 377
    .line 378
    .line 379
    move-result-object v5

    .line 380
    const/4 v8, 0x4

    .line 381
    invoke-static {v8, v7, v2, v5}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 382
    .line 383
    .line 384
    const-string v2, "Executing helpCommand \'%s\'..."

    .line 385
    .line 386
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 387
    .line 388
    .line 389
    move-result-object v0

    .line 390
    invoke-static {v8, v7, v2, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 391
    .line 392
    .line 393
    new-instance v0, Ljava/util/ArrayList;

    .line 394
    .line 395
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 396
    .line 397
    .line 398
    invoke-static {}, Lz5;->s()Ln5;

    .line 399
    .line 400
    .line 401
    move-result-object v2

    .line 402
    iget-object v5, v13, Lz5;->a:Lw3;

    .line 403
    .line 404
    iget-object v5, v5, Lw3;->s:Lx3;

    .line 405
    .line 406
    invoke-virtual {v5}, Lx3;->a()Ljava/lang/Object;

    .line 407
    .line 408
    .line 409
    move-result-object v5

    .line 410
    instance-of v7, v5, Ljava/util/concurrent/Callable;

    .line 411
    .line 412
    const-string v8, "Error while calling command ("

    .line 413
    .line 414
    if-eqz v7, :cond_a

    .line 415
    .line 416
    :try_start_2
    const-string v7, "Invoking Callable::call on user object %s@%s..."

    .line 417
    .line 418
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 419
    .line 420
    .line 421
    move-result-object v9

    .line 422
    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 423
    .line 424
    .line 425
    move-result-object v9

    .line 426
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    .line 427
    .line 428
    .line 429
    move-result v10

    .line 430
    invoke-static {v10}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 431
    .line 432
    .line 433
    move-result-object v10

    .line 434
    filled-new-array {v9, v10}, [Ljava/lang/Object;

    .line 435
    .line 436
    .line 437
    move-result-object v9

    .line 438
    const/4 v10, 0x4

    .line 439
    invoke-static {v10, v2, v7, v9}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 440
    .line 441
    .line 442
    move-object v2, v5

    .line 443
    check-cast v2, Ljava/util/concurrent/Callable;

    .line 444
    .line 445
    invoke-interface {v2}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    .line 446
    .line 447
    .line 448
    move-result-object v2

    .line 449
    iput-object v2, v13, Lz5;->d:Ljava/lang/Object;

    .line 450
    .line 451
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Lh5; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lo2; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 452
    .line 453
    .line 454
    goto/16 :goto_7

    .line 455
    .line 456
    :catch_0
    move-exception v0

    .line 457
    invoke-static {v8, v5, v0, v13}, Lc;->j(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;Lz5;)V

    .line 458
    .line 459
    .line 460
    return-void

    .line 461
    :catch_1
    move-exception v0

    .line 462
    throw v0

    .line 463
    :catch_2
    move-exception v0

    .line 464
    throw v0

    .line 465
    :cond_a
    instance-of v7, v5, Ljava/lang/Runnable;

    .line 466
    .line 467
    if-eqz v7, :cond_b

    .line 468
    .line 469
    :try_start_3
    const-string v7, "Invoking Runnable::run on user object %s@%s..."

    .line 470
    .line 471
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 472
    .line 473
    .line 474
    move-result-object v8

    .line 475
    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 476
    .line 477
    .line 478
    move-result-object v8

    .line 479
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    .line 480
    .line 481
    .line 482
    move-result v9

    .line 483
    invoke-static {v9}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 484
    .line 485
    .line 486
    move-result-object v9

    .line 487
    filled-new-array {v8, v9}, [Ljava/lang/Object;

    .line 488
    .line 489
    .line 490
    move-result-object v8

    .line 491
    const/4 v10, 0x4

    .line 492
    invoke-static {v10, v2, v7, v8}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 493
    .line 494
    .line 495
    move-object v2, v5

    .line 496
    check-cast v2, Ljava/lang/Runnable;

    .line 497
    .line 498
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    .line 499
    .line 500
    .line 501
    const/4 v2, 0x0

    .line 502
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Lh5; {:try_start_3 .. :try_end_3} :catch_5
    .catch Lo2; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 503
    .line 504
    .line 505
    goto/16 :goto_7

    .line 506
    .line 507
    :catch_3
    move-exception v0

    .line 508
    const-string v1, "Error while running command ("

    .line 509
    .line 510
    invoke-static {v1, v5, v0, v13}, Lc;->j(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;Lz5;)V

    .line 511
    .line 512
    .line 513
    return-void

    .line 514
    :catch_4
    move-exception v0

    .line 515
    throw v0

    .line 516
    :catch_5
    move-exception v0

    .line 517
    throw v0

    .line 518
    :cond_b
    instance-of v7, v5, Ljava/lang/reflect/Method;

    .line 519
    .line 520
    if-eqz v7, :cond_14

    .line 521
    .line 522
    :try_start_4
    move-object v7, v5

    .line 523
    check-cast v7, Ljava/lang/reflect/Method;

    .line 524
    .line 525
    iget-object v9, v13, Lz5;->a:Lw3;

    .line 526
    .line 527
    invoke-virtual {v9}, Lw3;->m()[Ljava/lang/Object;

    .line 528
    .line 529
    .line 530
    move-result-object v9

    .line 531
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getModifiers()I

    .line 532
    .line 533
    .line 534
    move-result v10

    .line 535
    invoke-static {v10}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    .line 536
    .line 537
    .line 538
    move-result v10

    .line 539
    if-eqz v10, :cond_c

    .line 540
    .line 541
    const-string v10, "Invoking static method %s with parameters %s"

    .line 542
    .line 543
    invoke-static {v9}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 544
    .line 545
    .line 546
    move-result-object v12

    .line 547
    filled-new-array {v7, v12}, [Ljava/lang/Object;

    .line 548
    .line 549
    .line 550
    move-result-object v12

    .line 551
    const/4 v14, 0x4

    .line 552
    invoke-static {v14, v2, v10, v12}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 553
    .line 554
    .line 555
    const/4 v2, 0x0

    .line 556
    invoke-virtual {v7, v2, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 557
    .line 558
    .line 559
    move-result-object v2

    .line 560
    goto :goto_6

    .line 561
    :catch_6
    move-exception v0

    .line 562
    goto :goto_9

    .line 563
    :catch_7
    move-exception v0

    .line 564
    goto/16 :goto_a

    .line 565
    .line 566
    :cond_c
    iget-object v10, v13, Lz5;->a:Lw3;

    .line 567
    .line 568
    iget-object v10, v10, Lw3;->u:Lw3;

    .line 569
    .line 570
    if-eqz v10, :cond_d

    .line 571
    .line 572
    iget-object v10, v10, Lw3;->s:Lx3;

    .line 573
    .line 574
    invoke-virtual {v10}, Lx3;->a()Ljava/lang/Object;

    .line 575
    .line 576
    .line 577
    move-result-object v10

    .line 578
    goto :goto_5

    .line 579
    :cond_d
    iget-object v10, v13, Lz5;->c:Lk2;

    .line 580
    .line 581
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    .line 582
    .line 583
    .line 584
    move-result-object v12

    .line 585
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 586
    .line 587
    .line 588
    invoke-static {v12}, Lk2;->b(Ljava/lang/Class;)Ljava/lang/Object;

    .line 589
    .line 590
    .line 591
    move-result-object v10

    .line 592
    :goto_5
    const-string v12, "Invoking method %s on %s@%s with parameters %s"

    .line 593
    .line 594
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 595
    .line 596
    .line 597
    move-result-object v14

    .line 598
    invoke-virtual {v14}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 599
    .line 600
    .line 601
    move-result-object v14

    .line 602
    invoke-virtual {v10}, Ljava/lang/Object;->hashCode()I

    .line 603
    .line 604
    .line 605
    move-result v15

    .line 606
    invoke-static {v15}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 607
    .line 608
    .line 609
    move-result-object v15

    .line 610
    invoke-static {v9}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 611
    .line 612
    .line 613
    move-result-object v11

    .line 614
    filled-new-array {v7, v14, v15, v11}, [Ljava/lang/Object;

    .line 615
    .line 616
    .line 617
    move-result-object v11

    .line 618
    const/4 v14, 0x4

    .line 619
    invoke-static {v14, v2, v12, v11}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 620
    .line 621
    .line 622
    invoke-virtual {v7, v10, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 623
    .line 624
    .line 625
    move-result-object v2

    .line 626
    :goto_6
    iput-object v2, v13, Lz5;->d:Ljava/lang/Object;

    .line 627
    .line 628
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_4 .. :try_end_4} :catch_7
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6

    .line 629
    .line 630
    .line 631
    :goto_7
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 632
    .line 633
    .line 634
    move-result v2

    .line 635
    const/4 v5, 0x0

    .line 636
    const/4 v7, 0x0

    .line 637
    :cond_e
    :goto_8
    if-ge v7, v2, :cond_11

    .line 638
    .line 639
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 640
    .line 641
    .line 642
    move-result-object v8

    .line 643
    add-int/lit8 v7, v7, 0x1

    .line 644
    .line 645
    instance-of v9, v8, Ljava/lang/Integer;

    .line 646
    .line 647
    if-eqz v9, :cond_e

    .line 648
    .line 649
    check-cast v8, Ljava/lang/Integer;

    .line 650
    .line 651
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 652
    .line 653
    .line 654
    move-result v8

    .line 655
    if-lez v8, :cond_f

    .line 656
    .line 657
    if-gt v8, v5, :cond_10

    .line 658
    .line 659
    :cond_f
    if-ge v8, v5, :cond_e

    .line 660
    .line 661
    if-gtz v5, :cond_e

    .line 662
    .line 663
    :cond_10
    move v5, v8

    .line 664
    goto :goto_8

    .line 665
    :cond_11
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 666
    .line 667
    .line 668
    move-result-object v12

    .line 669
    goto :goto_b

    .line 670
    :goto_9
    const-string v1, "Unhandled error while calling command ("

    .line 671
    .line 672
    invoke-static {v1, v5, v0, v13}, Lc;->j(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;Lz5;)V

    .line 673
    .line 674
    .line 675
    return-void

    .line 676
    :goto_a
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    .line 677
    .line 678
    .line 679
    move-result-object v0

    .line 680
    instance-of v1, v0, Lh5;

    .line 681
    .line 682
    if-nez v1, :cond_13

    .line 683
    .line 684
    instance-of v1, v0, Lo2;

    .line 685
    .line 686
    if-nez v1, :cond_12

    .line 687
    .line 688
    invoke-static {v8, v5, v0, v13}, Lc;->j(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;Lz5;)V

    .line 689
    .line 690
    .line 691
    return-void

    .line 692
    :cond_12
    check-cast v0, Lo2;

    .line 693
    .line 694
    throw v0

    .line 695
    :cond_13
    check-cast v0, Lh5;

    .line 696
    .line 697
    throw v0

    .line 698
    :cond_14
    new-instance v0, Lv3;

    .line 699
    .line 700
    iget-object v1, v13, Lz5;->a:Lw3;

    .line 701
    .line 702
    iget-object v1, v1, Lw3;->a:Lv3;

    .line 703
    .line 704
    invoke-direct {v0, v1}, Lv3;-><init>(Lv3;)V

    .line 705
    .line 706
    .line 707
    invoke-virtual {v0}, Ljava/util/AbstractMap;->isEmpty()Z

    .line 708
    .line 709
    .line 710
    move-result v0

    .line 711
    if-eqz v0, :cond_15

    .line 712
    .line 713
    new-instance v0, Lo2;

    .line 714
    .line 715
    new-instance v1, Ljava/lang/StringBuilder;

    .line 716
    .line 717
    const-string v2, "Parsed command ("

    .line 718
    .line 719
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 720
    .line 721
    .line 722
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 723
    .line 724
    .line 725
    const-string v2, ") is not a Method, Runnable or Callable"

    .line 726
    .line 727
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 728
    .line 729
    .line 730
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 731
    .line 732
    .line 733
    move-result-object v1

    .line 734
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 735
    .line 736
    .line 737
    throw v0

    .line 738
    :cond_15
    new-instance v0, Lh5;

    .line 739
    .line 740
    const-string v1, "Missing required subcommand"

    .line 741
    .line 742
    invoke-direct {v0, v13, v1}, Lh5;-><init>(Lz5;Ljava/lang/String;)V

    .line 743
    .line 744
    .line 745
    throw v0

    .line 746
    :cond_16
    const/4 v2, 0x4

    .line 747
    goto/16 :goto_1

    .line 748
    .line 749
    :cond_17
    const/4 v2, 0x0

    .line 750
    const-string v0, "Help was not requested. Continuing to process ParseResult..."

    .line 751
    .line 752
    const/4 v5, 0x0

    .line 753
    new-array v5, v5, [Ljava/lang/Object;

    .line 754
    .line 755
    const/4 v8, 0x4

    .line 756
    invoke-static {v8, v7, v0, v5}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 757
    .line 758
    .line 759
    move-object v12, v2

    .line 760
    :goto_b
    if-eqz v12, :cond_18

    .line 761
    .line 762
    goto/16 :goto_c

    .line 763
    .line 764
    :cond_18
    invoke-virtual {v4}, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->isNotAction()Z

    .line 765
    .line 766
    .line 767
    move-result v0

    .line 768
    if-eqz v0, :cond_1b

    .line 769
    .line 770
    const-wide v5, -0x308fffffc05L

    .line 771
    .line 772
    .line 773
    .line 774
    .line 775
    invoke-static {v5, v6, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 776
    .line 777
    .line 778
    move-result-object v0

    .line 779
    invoke-virtual {v4}, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->missingSubcommandMessage()Ljava/lang/String;

    .line 780
    .line 781
    .line 782
    move-result-object v2

    .line 783
    const/4 v3, 0x2

    .line 784
    invoke-static {v3, v0, v2}, Lf;->c(ILjava/lang/String;Ljava/lang/String;)Lf;

    .line 785
    .line 786
    .line 787
    move-result-object v0

    .line 788
    if-eqz v1, :cond_19

    .line 789
    .line 790
    const/4 v1, 0x1

    .line 791
    invoke-static {v0, v1}, Lorg/lsposed/lspd/cli/CliMain;->a(Lf;Z)V

    .line 792
    .line 793
    .line 794
    goto/16 :goto_c

    .line 795
    .line 796
    :cond_19
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 797
    .line 798
    iget-object v2, v0, Lf;->d:Ljava/lang/Object;

    .line 799
    .line 800
    check-cast v2, Ljava/lang/String;

    .line 801
    .line 802
    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 803
    .line 804
    .line 805
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 806
    .line 807
    invoke-virtual {v1}, Ljava/io/PrintStream;->println()V

    .line 808
    .line 809
    .line 810
    invoke-virtual {v4}, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->commandLine()Lz5;

    .line 811
    .line 812
    .line 813
    move-result-object v1

    .line 814
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 815
    .line 816
    iget-object v3, v1, Lz5;->g:Lx2;

    .line 817
    .line 818
    new-instance v4, Ljava/lang/StringBuilder;

    .line 819
    .line 820
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 821
    .line 822
    .line 823
    iget-object v5, v1, Lz5;->a:Lw3;

    .line 824
    .line 825
    iget-object v6, v5, Lw3;->q:Lz4;

    .line 826
    .line 827
    iget-object v7, v6, Lz4;->a:Ll2;

    .line 828
    .line 829
    if-nez v7, :cond_1a

    .line 830
    .line 831
    new-instance v7, Ll2;

    .line 832
    .line 833
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 834
    .line 835
    .line 836
    iput-object v7, v6, Lz4;->a:Ll2;

    .line 837
    .line 838
    :cond_1a
    new-instance v6, Lh3;

    .line 839
    .line 840
    invoke-direct {v6, v5, v3}, Lh3;-><init>(Lw3;Lx2;)V

    .line 841
    .line 842
    .line 843
    invoke-virtual {v1, v4, v6}, Lz5;->u(Ljava/lang/StringBuilder;Lh3;)V

    .line 844
    .line 845
    .line 846
    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->print(Ljava/lang/Object;)V

    .line 847
    .line 848
    .line 849
    invoke-virtual {v2}, Ljava/io/PrintStream;->flush()V

    .line 850
    .line 851
    .line 852
    iget v0, v0, Lf;->a:I

    .line 853
    .line 854
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 855
    .line 856
    .line 857
    goto :goto_c

    .line 858
    :cond_1b
    :try_start_5
    invoke-static {v6}, Lm7;->k([Ljava/lang/String;)Lf;

    .line 859
    .line 860
    .line 861
    move-result-object v0

    .line 862
    invoke-static {v0, v1}, Lorg/lsposed/lspd/cli/CliMain;->a(Lf;Z)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 863
    .line 864
    .line 865
    goto :goto_c

    .line 866
    :catchall_1
    move-exception v0

    .line 867
    const-wide v4, -0x30efffffc05L

    .line 868
    .line 869
    .line 870
    .line 871
    .line 872
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 873
    .line 874
    .line 875
    move-result-object v2

    .line 876
    new-instance v4, Ljava/lang/StringBuilder;

    .line 877
    .line 878
    const-wide v5, -0x321fffffc05L

    .line 879
    .line 880
    .line 881
    .line 882
    .line 883
    invoke-static {v5, v6, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 884
    .line 885
    .line 886
    move-result-object v3

    .line 887
    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 888
    .line 889
    .line 890
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 891
    .line 892
    .line 893
    move-result-object v3

    .line 894
    if-eqz v3, :cond_1c

    .line 895
    .line 896
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 897
    .line 898
    .line 899
    move-result-object v5

    .line 900
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    .line 901
    .line 902
    .line 903
    move-result v5

    .line 904
    if-eqz v5, :cond_1d

    .line 905
    .line 906
    :cond_1c
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 907
    .line 908
    .line 909
    move-result-object v0

    .line 910
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 911
    .line 912
    .line 913
    move-result-object v3

    .line 914
    :cond_1d
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 915
    .line 916
    .line 917
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 918
    .line 919
    .line 920
    move-result-object v0

    .line 921
    const/4 v3, 0x3

    .line 922
    invoke-static {v3, v2, v0}, Lf;->c(ILjava/lang/String;Ljava/lang/String;)Lf;

    .line 923
    .line 924
    .line 925
    move-result-object v0

    .line 926
    invoke-static {v0, v1}, Lorg/lsposed/lspd/cli/CliMain;->a(Lf;Z)V

    .line 927
    .line 928
    .line 929
    :goto_c
    return-void

    .line 930
    :catch_8
    move-exception v0

    .line 931
    const-wide v4, -0x302fffffc05L

    .line 932
    .line 933
    .line 934
    .line 935
    .line 936
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 937
    .line 938
    .line 939
    move-result-object v2

    .line 940
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 941
    .line 942
    .line 943
    move-result-object v0

    .line 944
    const/4 v3, 0x2

    .line 945
    invoke-static {v3, v2, v0}, Lf;->c(ILjava/lang/String;Ljava/lang/String;)Lf;

    .line 946
    .line 947
    .line 948
    move-result-object v0

    .line 949
    invoke-static {v0, v1}, Lorg/lsposed/lspd/cli/CliMain;->a(Lf;Z)V

    .line 950
    .line 951
    .line 952
    return-void
.end method
