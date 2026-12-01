.class public final synthetic Lc9;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:B


# direct methods
.method public synthetic constructor <init>(B)V
    .locals 0

    .line 8
    iput-byte p1, p0, Lc9;->a:B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld9;)V
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    iput-byte p1, p0, Lc9;->a:B

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    .line 1
    iget-byte p0, p0, Lc9;->a:B

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 5
    .line 6
    packed-switch p0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    invoke-static {}, Lb9;->n()V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :pswitch_0
    const/4 p0, 0x1

    .line 14
    invoke-static {p0}, Lk7;->t(Z)Lk7;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-virtual {v2}, Lk7;->f()I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    sget-object v3, Lb9;->a:Ljava/lang/String;

    .line 23
    .line 24
    :try_start_0
    new-instance v3, Landroid/content/Intent;

    .line 25
    .line 26
    sget-object v4, Lqa;->i:Ljava/lang/String;

    .line 27
    .line 28
    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    const-wide v4, -0x6ba6fffffc05L

    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 41
    .line 42
    .line 43
    new-instance v4, Landroid/content/Intent;

    .line 44
    .line 45
    sget-object v5, Lb9;->f:Ljava/lang/String;

    .line 46
    .line 47
    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    const-wide v5, -0x6baefffffc05L

    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v5

    .line 59
    invoke-virtual {v4, v5}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 60
    .line 61
    .line 62
    new-instance v5, Landroid/content/Intent;

    .line 63
    .line 64
    sget-object v6, Lqa;->g:Ljava/lang/String;

    .line 65
    .line 66
    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    const-wide v6, -0x6bb6fffffc05L

    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    invoke-static {v6, v7, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v6

    .line 78
    invoke-virtual {v5, v6}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 79
    .line 80
    .line 81
    new-instance v6, Ls7;

    .line 82
    .line 83
    invoke-direct {v6}, Ls7;-><init>()V

    .line 84
    .line 85
    .line 86
    const/high16 v7, 0xc000000

    .line 87
    .line 88
    invoke-static {v6, p0, v4, v7}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 89
    .line 90
    .line 91
    move-result-object v4

    .line 92
    new-instance v13, Lw9;

    .line 93
    .line 94
    const-wide v8, -0x6bbefffffc05L

    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    invoke-static {v8, v9, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v8

    .line 103
    invoke-direct {v13, v8}, Lw9;-><init>(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    const v8, 0x7f030004

    .line 107
    .line 108
    .line 109
    invoke-virtual {v6, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v8

    .line 113
    iput-object v8, v13, Lw9;->b:Ljava/lang/CharSequence;

    .line 114
    .line 115
    invoke-static {}, Ld6;->k()V

    .line 116
    .line 117
    .line 118
    sget-object v8, Ld6;->o:Landroid/content/res/Resources;

    .line 119
    .line 120
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 121
    .line 122
    .line 123
    move-result-object v9

    .line 124
    filled-new-array {v9}, [Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object v9

    .line 128
    const v10, 0x7f020001

    .line 129
    .line 130
    .line 131
    invoke-virtual {v8, v10, v2, v9}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v2

    .line 135
    iput-object v2, v13, Lw9;->c:Ljava/lang/CharSequence;

    .line 136
    .line 137
    invoke-static {}, Lb9;->i()Landroid/graphics/drawable/Icon;

    .line 138
    .line 139
    .line 140
    move-result-object v2

    .line 141
    iput-object v2, v13, Lw9;->d:Landroid/graphics/drawable/Icon;

    .line 142
    .line 143
    const/4 v2, -0x1

    .line 144
    iput v2, v13, Lw9;->f:I

    .line 145
    .line 146
    const v2, -0xb704f

    .line 147
    .line 148
    .line 149
    iput v2, v13, Lw9;->g:I

    .line 150
    .line 151
    iput-object v4, v13, Lw9;->e:Landroid/app/PendingIntent;

    .line 152
    .line 153
    iput-boolean v0, v13, Lw9;->h:Z

    .line 154
    .line 155
    iput-boolean p0, v13, Lw9;->i:Z

    .line 156
    .line 157
    new-instance v0, Landroid/app/Notification$Action$Builder;

    .line 158
    .line 159
    const v2, 0x7f010004

    .line 160
    .line 161
    .line 162
    invoke-static {v6, v2}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 163
    .line 164
    .line 165
    move-result-object v2

    .line 166
    const v8, 0x7f030010

    .line 167
    .line 168
    .line 169
    invoke-virtual {v6, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object v8

    .line 173
    invoke-static {v6, p0, v3, v7}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 174
    .line 175
    .line 176
    move-result-object v3

    .line 177
    invoke-direct {v0, v2, v8, v3}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 178
    .line 179
    .line 180
    invoke-virtual {v0}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 181
    .line 182
    .line 183
    move-result-object v0

    .line 184
    new-instance v2, Landroid/app/Notification$Action$Builder;

    .line 185
    .line 186
    const v3, 0x7f010003

    .line 187
    .line 188
    .line 189
    invoke-static {v6, v3}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 190
    .line 191
    .line 192
    move-result-object v3

    .line 193
    const v8, 0x7f03000f

    .line 194
    .line 195
    .line 196
    invoke-virtual {v6, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object v8

    .line 200
    invoke-direct {v2, v3, v8, v4}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 201
    .line 202
    .line 203
    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 204
    .line 205
    .line 206
    move-result-object v2

    .line 207
    new-instance v3, Landroid/app/Notification$Action$Builder;

    .line 208
    .line 209
    const v4, 0x7f010002

    .line 210
    .line 211
    .line 212
    invoke-static {v6, v4}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 213
    .line 214
    .line 215
    move-result-object v4

    .line 216
    const v8, 0x7f03000c

    .line 217
    .line 218
    .line 219
    invoke-virtual {v6, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 220
    .line 221
    .line 222
    move-result-object v8

    .line 223
    invoke-static {v6, p0, v5, v7}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 224
    .line 225
    .line 226
    move-result-object p0

    .line 227
    invoke-direct {v3, v4, v8, p0}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 228
    .line 229
    .line 230
    invoke-virtual {v3}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 231
    .line 232
    .line 233
    move-result-object p0

    .line 234
    filled-new-array {v0, v2, p0}, [Landroid/app/Notification$Action;

    .line 235
    .line 236
    .line 237
    move-result-object p0

    .line 238
    iput-object p0, v13, Lw9;->k:[Landroid/app/Notification$Action;

    .line 239
    .line 240
    iget-object p0, v13, Lw9;->j:Landroid/os/Bundle;

    .line 241
    .line 242
    const-wide v2, -0x6bd0fffffc05L

    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 248
    .line 249
    .line 250
    move-result-object v0

    .line 251
    const-wide v2, -0x6be2fffffc05L

    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 257
    .line 258
    .line 259
    move-result-object v2

    .line 260
    invoke-virtual {p0, v0, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    .line 262
    .line 263
    invoke-static {}, Lb9;->d()V

    .line 264
    .line 265
    .line 266
    sget-object v8, Lua;->g:Lc8;

    .line 267
    .line 268
    const-wide v2, -0x6beafffffc05L

    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 274
    .line 275
    .line 276
    move-result-object v9

    .line 277
    sget-object v10, Lb9;->a:Ljava/lang/String;

    .line 278
    .line 279
    const/4 v11, 0x0

    .line 280
    const/16 v12, 0x7d0

    .line 281
    .line 282
    invoke-virtual/range {v8 .. v13}, Lc8;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILw9;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 283
    .line 284
    .line 285
    goto :goto_0

    .line 286
    :catchall_0
    move-exception v0

    .line 287
    move-object p0, v0

    .line 288
    const-wide v2, -0x6bf2fffffc05L

    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object v0

    .line 297
    const-wide v2, -0x6c01fffffc05L

    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 303
    .line 304
    .line 305
    move-result-object v1

    .line 306
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 307
    .line 308
    .line 309
    :goto_0
    return-void

    .line 310
    :pswitch_1
    const-wide/16 v1, 0x64

    .line 311
    .line 312
    :try_start_1
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 313
    .line 314
    .line 315
    :catch_0
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 316
    .line 317
    .line 318
    return-void

    .line 319
    :pswitch_2
    new-instance p0, Ljava/lang/StringBuilder;

    .line 320
    .line 321
    const-wide v2, -0x7117fffffc05L

    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 327
    .line 328
    .line 329
    move-result-object v0

    .line 330
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 331
    .line 332
    .line 333
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 334
    .line 335
    .line 336
    move-result-object v0

    .line 337
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 338
    .line 339
    .line 340
    move-result-object v0

    .line 341
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 342
    .line 343
    .line 344
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 345
    .line 346
    .line 347
    move-result-object p0

    .line 348
    const-wide v2, -0x7122fffffc05L

    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 354
    .line 355
    .line 356
    const-wide v2, -0x7131fffffc05L

    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 362
    .line 363
    .line 364
    move-result-object v0

    .line 365
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 366
    .line 367
    .line 368
    :try_start_2
    new-instance v2, Landroid/net/LocalServerSocket;

    .line 369
    .line 370
    invoke-direct {v2, p0}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    .line 371
    .line 372
    .line 373
    :try_start_3
    new-instance v3, Ljava/io/FileOutputStream;

    .line 374
    .line 375
    const-wide v4, -0x714afffffc05L

    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 381
    .line 382
    .line 383
    move-result-object v0

    .line 384
    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 385
    .line 386
    .line 387
    :try_start_4
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 388
    .line 389
    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 390
    .line 391
    .line 392
    move-result-object p0

    .line 393
    invoke-virtual {v3, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 394
    .line 395
    .line 396
    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 397
    .line 398
    .line 399
    :goto_1
    :try_start_6
    invoke-virtual {v2}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    .line 400
    .line 401
    .line 402
    move-result-object p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 403
    :try_start_7
    invoke-static {p0}, Ld9;->a(Landroid/net/LocalSocket;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 404
    .line 405
    .line 406
    :try_start_8
    invoke-virtual {p0}, Landroid/net/LocalSocket;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 407
    .line 408
    .line 409
    goto :goto_1

    .line 410
    :catchall_1
    move-exception v0

    .line 411
    move-object p0, v0

    .line 412
    goto :goto_3

    .line 413
    :catchall_2
    move-exception v0

    .line 414
    move-object v3, v0

    .line 415
    if-eqz p0, :cond_0

    .line 416
    .line 417
    :try_start_9
    invoke-virtual {p0}, Landroid/net/LocalSocket;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 418
    .line 419
    .line 420
    goto :goto_2

    .line 421
    :catchall_3
    move-exception v0

    .line 422
    move-object p0, v0

    .line 423
    :try_start_a
    invoke-virtual {v3, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 424
    .line 425
    .line 426
    :cond_0
    :goto_2
    throw v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 427
    :goto_3
    const-wide v3, -0x7161fffffc05L

    .line 428
    .line 429
    .line 430
    .line 431
    .line 432
    :try_start_b
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 433
    .line 434
    .line 435
    move-result-object v0

    .line 436
    const-wide v3, -0x7170fffffc05L

    .line 437
    .line 438
    .line 439
    .line 440
    .line 441
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 442
    .line 443
    .line 444
    move-result-object v3

    .line 445
    invoke-static {v0, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 446
    .line 447
    .line 448
    goto :goto_1

    .line 449
    :catchall_4
    move-exception v0

    .line 450
    move-object p0, v0

    .line 451
    goto :goto_5

    .line 452
    :catchall_5
    move-exception v0

    .line 453
    move-object p0, v0

    .line 454
    :try_start_c
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 455
    .line 456
    .line 457
    goto :goto_4

    .line 458
    :catchall_6
    move-exception v0

    .line 459
    :try_start_d
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 460
    .line 461
    .line 462
    :goto_4
    throw p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 463
    :goto_5
    :try_start_e
    invoke-virtual {v2}, Landroid/net/LocalServerSocket;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 464
    .line 465
    .line 466
    goto :goto_6

    .line 467
    :catchall_7
    move-exception v0

    .line 468
    :try_start_f
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 469
    .line 470
    .line 471
    :goto_6
    throw p0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    .line 472
    :catchall_8
    move-exception v0

    .line 473
    move-object p0, v0

    .line 474
    new-instance v0, Ljava/lang/RuntimeException;

    .line 475
    .line 476
    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 477
    .line 478
    .line 479
    throw v0

    .line 480
    nop

    .line 481
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
