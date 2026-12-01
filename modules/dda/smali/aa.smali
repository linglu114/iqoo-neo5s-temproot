.class public final Laa;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static final h:Laa;


# instance fields
.field public final a:Ljava/util/concurrent/ExecutorService;

.field public final b:Lz9;

.field public final c:Ljava/util/concurrent/ConcurrentHashMap;

.field public final d:Ljava/util/concurrent/ConcurrentHashMap;

.field public volatile e:Z

.field public f:J

.field public g:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const-wide v0, -0x45b7fffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 7
    .line 8
    .line 9
    new-instance v0, Laa;

    .line 10
    .line 11
    invoke-direct {v0}, Laa;-><init>()V

    .line 12
    .line 13
    .line 14
    sput-object v0, Laa;->h:Laa;

    .line 15
    .line 16
    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iput-object v0, p0, Laa;->a:Ljava/util/concurrent/ExecutorService;

    .line 17
    .line 18
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 24
    .line 25
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 26
    .line 27
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Laa;->d:Ljava/util/concurrent/ConcurrentHashMap;

    .line 31
    .line 32
    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Laa;->e:Z

    .line 34
    .line 35
    const-wide/16 v0, 0x0

    .line 36
    .line 37
    iput-wide v0, p0, Laa;->f:J

    .line 38
    .line 39
    iput-wide v0, p0, Laa;->g:J

    .line 40
    .line 41
    new-instance v0, Landroid/os/HandlerThread;

    .line 42
    .line 43
    const-wide v1, -0x3ddffffffc05L

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 49
    .line 50
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 58
    .line 59
    .line 60
    new-instance v1, Lz9;

    .line 61
    .line 62
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    invoke-direct {v1, p0, v0}, Lz9;-><init>(Laa;Landroid/os/Looper;)V

    .line 67
    .line 68
    .line 69
    iput-object v1, p0, Laa;->b:Lz9;

    .line 70
    .line 71
    return-void
.end method

.method public static a(Ljava/lang/String;Lorg/lsposed/lspd/models/ModuleInfo;)Z
    .locals 1

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    iget-object p1, p1, Lorg/lsposed/lspd/models/ModuleInfo;->b:Ljava/lang/String;

    .line 4
    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    invoke-static {p1}, Lua;->b(Ljava/lang/String;)Ljava/io/File;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    new-instance v0, Ljava/io/File;

    .line 18
    .line 19
    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    new-instance v0, Ljava/io/File;

    .line 27
    .line 28
    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    if-eqz p0, :cond_0

    .line 40
    .line 41
    const/4 p0, 0x1

    .line 42
    return p0

    .line 43
    :cond_0
    const/4 p0, 0x0

    .line 44
    return p0
.end method

.method public static d(Ljava/lang/String;Landroid/content/pm/PackageInfo;Landroid/content/pm/ApplicationInfo;)Lorg/lsposed/lspd/models/ModuleInfo;
    .locals 17

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    if-nez p0, :cond_0

    .line 9
    .line 10
    return-object v3

    .line 11
    :cond_0
    :try_start_0
    new-instance v4, Ljava/util/zip/ZipFile;

    .line 12
    .line 13
    invoke-static/range {p0 .. p0}, Lua;->b(Ljava/lang/String;)Ljava/io/File;

    .line 14
    .line 15
    .line 16
    move-result-object v5

    .line 17
    invoke-direct {v4, v5}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    .line 19
    .line 20
    const-wide v5, -0x3df8fffffc05L

    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    :try_start_1
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v5

    .line 29
    invoke-virtual {v4, v5}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    .line 30
    .line 31
    .line 32
    move-result-object v5

    .line 33
    const/4 v6, 0x0

    .line 34
    if-nez v5, :cond_1

    .line 35
    .line 36
    const-wide v7, -0x3e0bfffffc05L

    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v5

    .line 45
    invoke-virtual {v4, v5}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    .line 46
    .line 47
    .line 48
    move-result-object v5

    .line 49
    if-eqz v5, :cond_3

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :catchall_0
    move-exception v0

    .line 53
    move-object v1, v0

    .line 54
    goto/16 :goto_7

    .line 55
    .line 56
    :cond_1
    :goto_0
    iget-object v5, v1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    .line 57
    .line 58
    if-eqz v5, :cond_3

    .line 59
    .line 60
    const-wide v7, -0x3e1efffffc05L

    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v7

    .line 69
    invoke-virtual {v5, v7}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 70
    .line 71
    .line 72
    move-result v5

    .line 73
    if-eqz v5, :cond_3

    .line 74
    .line 75
    iget-object v5, v1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    .line 76
    .line 77
    const-wide v7, -0x3e2ffffffc05L

    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v7

    .line 86
    invoke-virtual {v5, v7}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v5

    .line 90
    instance-of v7, v5, Ljava/lang/Integer;

    .line 91
    .line 92
    if-eqz v7, :cond_2

    .line 93
    .line 94
    check-cast v5, Ljava/lang/Integer;

    .line 95
    .line 96
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 97
    .line 98
    .line 99
    move-result v5

    .line 100
    goto :goto_1

    .line 101
    :cond_2
    instance-of v7, v5, Ljava/lang/String;

    .line 102
    .line 103
    if-eqz v7, :cond_3

    .line 104
    .line 105
    check-cast v5, Ljava/lang/String;

    .line 106
    .line 107
    invoke-static {v5}, Lc5;->e(Ljava/lang/String;)I

    .line 108
    .line 109
    .line 110
    move-result v5

    .line 111
    :goto_1
    move v7, v5

    .line 112
    goto :goto_2

    .line 113
    :cond_3
    move v5, v6

    .line 114
    goto :goto_1

    .line 115
    :goto_2
    const-wide v8, -0x3e40fffffc05L

    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    invoke-static {v8, v9, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v8

    .line 124
    invoke-virtual {v4, v8}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    .line 125
    .line 126
    .line 127
    move-result-object v8

    .line 128
    if-nez v8, :cond_4

    .line 129
    .line 130
    const-wide v8, -0x3e5ffffffc05L

    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    invoke-static {v8, v9, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v8

    .line 139
    invoke-virtual {v4, v8}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    .line 140
    .line 141
    .line 142
    move-result-object v8

    .line 143
    if-eqz v8, :cond_9

    .line 144
    .line 145
    :cond_4
    const-wide v8, -0x3e80fffffc05L

    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    invoke-static {v8, v9, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v8

    .line 154
    invoke-virtual {v4, v8}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    .line 155
    .line 156
    .line 157
    move-result-object v8

    .line 158
    if-nez v8, :cond_5

    .line 159
    .line 160
    goto :goto_3

    .line 161
    :cond_5
    new-instance v9, Ljava/util/Properties;

    .line 162
    .line 163
    invoke-direct {v9}, Ljava/util/Properties;-><init>()V

    .line 164
    .line 165
    .line 166
    invoke-virtual {v4, v8}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    .line 167
    .line 168
    .line 169
    move-result-object v8

    .line 170
    invoke-virtual {v9, v8}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V

    .line 171
    .line 172
    .line 173
    const-wide v10, -0x3e9cfffffc05L

    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    invoke-static {v10, v11, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object v8

    .line 182
    const-wide v10, -0x3eaafffffc05L

    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    invoke-static {v10, v11, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object v10

    .line 191
    invoke-virtual {v9, v8, v10}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 192
    .line 193
    .line 194
    move-result-object v8

    .line 195
    invoke-static {v8}, Lc5;->e(Ljava/lang/String;)I

    .line 196
    .line 197
    .line 198
    move-result v8

    .line 199
    const-wide v10, -0x3eacfffffc05L

    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    invoke-static {v10, v11, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v10

    .line 208
    const-wide v11, -0x3ebdfffffc05L

    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    invoke-static {v11, v12, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 214
    .line 215
    .line 216
    move-result-object v11

    .line 217
    invoke-virtual {v9, v10, v11}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 218
    .line 219
    .line 220
    move-result-object v10

    .line 221
    invoke-static {v10}, Lc5;->e(Ljava/lang/String;)I

    .line 222
    .line 223
    .line 224
    move-result v10

    .line 225
    invoke-static {v10}, Lorg/lsposed/lspd/models/ModuleInfo;->b(I)Z

    .line 226
    .line 227
    .line 228
    move-result v11

    .line 229
    if-eqz v11, :cond_6

    .line 230
    .line 231
    goto :goto_3

    .line 232
    :cond_6
    invoke-static {v8}, Lorg/lsposed/lspd/models/ModuleInfo;->b(I)Z

    .line 233
    .line 234
    .line 235
    move-result v11

    .line 236
    if-eqz v11, :cond_7

    .line 237
    .line 238
    const/16 v8, 0x64

    .line 239
    .line 240
    :cond_7
    if-ge v10, v8, :cond_8

    .line 241
    .line 242
    move v10, v8

    .line 243
    :cond_8
    if-eqz v5, :cond_a

    .line 244
    .line 245
    const/16 v11, 0x65

    .line 246
    .line 247
    if-ge v10, v11, :cond_a

    .line 248
    .line 249
    :cond_9
    :goto_3
    move-object/from16 v16, v3

    .line 250
    .line 251
    move v8, v7

    .line 252
    move v7, v6

    .line 253
    goto/16 :goto_6

    .line 254
    .line 255
    :cond_a
    const-wide v11, -0x3ebffffffc05L

    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    invoke-static {v11, v12, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 261
    .line 262
    .line 263
    move-result-object v5

    .line 264
    const-wide v11, -0x3ecbfffffc05L

    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    invoke-static {v11, v12, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object v7

    .line 273
    invoke-virtual {v9, v5, v7}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 274
    .line 275
    .line 276
    move-result-object v5

    .line 277
    const-wide v11, -0x3eccfffffc05L

    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    invoke-static {v11, v12, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 283
    .line 284
    .line 285
    move-result-object v7

    .line 286
    invoke-static {v5, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 287
    .line 288
    .line 289
    move-result v5

    .line 290
    const/16 v7, 0x66

    .line 291
    .line 292
    if-lt v10, v7, :cond_b

    .line 293
    .line 294
    const-wide v11, -0x3ed1fffffc05L

    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    invoke-static {v11, v12, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 300
    .line 301
    .line 302
    move-result-object v7

    .line 303
    const-wide v11, -0x3edffffffc05L

    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    invoke-static {v11, v12, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 309
    .line 310
    .line 311
    move-result-object v11

    .line 312
    invoke-virtual {v9, v7, v11}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 313
    .line 314
    .line 315
    move-result-object v7

    .line 316
    const-wide v11, -0x3ee0fffffc05L

    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    invoke-static {v11, v12, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 322
    .line 323
    .line 324
    move-result-object v9

    .line 325
    invoke-static {v7, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 326
    .line 327
    .line 328
    move-result v7

    .line 329
    if-eqz v7, :cond_b

    .line 330
    .line 331
    const/4 v6, 0x1

    .line 332
    :cond_b
    const-wide v11, -0x3ee5fffffc05L

    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    invoke-static {v11, v12, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 338
    .line 339
    .line 340
    move-result-object v7

    .line 341
    invoke-virtual {v4, v7}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    .line 342
    .line 343
    .line 344
    move-result-object v7

    .line 345
    if-eqz v7, :cond_c

    .line 346
    .line 347
    new-instance v9, Ljava/io/BufferedReader;

    .line 348
    .line 349
    new-instance v11, Ljava/io/InputStreamReader;

    .line 350
    .line 351
    invoke-virtual {v4, v7}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    .line 352
    .line 353
    .line 354
    move-result-object v7

    .line 355
    invoke-direct {v11, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 356
    .line 357
    .line 358
    invoke-direct {v9, v11}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 359
    .line 360
    .line 361
    :try_start_2
    invoke-virtual {v9}, Ljava/io/BufferedReader;->lines()Ljava/util/stream/Stream;

    .line 362
    .line 363
    .line 364
    move-result-object v7

    .line 365
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 366
    .line 367
    .line 368
    move-result-object v11

    .line 369
    invoke-interface {v7, v11}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 370
    .line 371
    .line 372
    move-result-object v7

    .line 373
    check-cast v7, Ljava/util/Set;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 374
    .line 375
    :try_start_3
    invoke-virtual {v9}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 376
    .line 377
    .line 378
    :goto_4
    move-object/from16 v16, v7

    .line 379
    .line 380
    move v7, v6

    .line 381
    move v6, v5

    .line 382
    move v5, v10

    .line 383
    goto :goto_6

    .line 384
    :catchall_1
    move-exception v0

    .line 385
    move-object v1, v0

    .line 386
    :try_start_4
    invoke-virtual {v9}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 387
    .line 388
    .line 389
    goto :goto_5

    .line 390
    :catchall_2
    move-exception v0

    .line 391
    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 392
    .line 393
    .line 394
    :goto_5
    throw v1

    .line 395
    :cond_c
    sget-object v7, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 396
    .line 397
    goto :goto_4

    .line 398
    :goto_6
    if-nez v5, :cond_d

    .line 399
    .line 400
    :try_start_6
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_0

    .line 401
    .line 402
    .line 403
    return-object v3

    .line 404
    :catch_0
    move-exception v0

    .line 405
    goto :goto_9

    .line 406
    :catch_1
    move-exception v0

    .line 407
    goto :goto_9

    .line 408
    :catch_2
    move-exception v0

    .line 409
    goto :goto_9

    .line 410
    :cond_d
    :try_start_7
    new-instance v9, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 411
    .line 412
    iget-object v10, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 413
    .line 414
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 415
    .line 416
    .line 417
    move-result-object v12

    .line 418
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 419
    .line 420
    .line 421
    move-result-object v13

    .line 422
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 423
    .line 424
    .line 425
    move-result-object v14

    .line 426
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 427
    .line 428
    .line 429
    move-result-object v15

    .line 430
    move-object/from16 v11, p0

    .line 431
    .line 432
    invoke-direct/range {v9 .. v16}, Lorg/lsposed/lspd/models/ModuleInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/util/Set;)V

    .line 433
    .line 434
    .line 435
    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 436
    .line 437
    iput v1, v9, Lorg/lsposed/lspd/models/ModuleInfo;->c:I

    .line 438
    .line 439
    iput-object v0, v9, Lorg/lsposed/lspd/models/ModuleInfo;->j:Landroid/content/pm/PackageInfo;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 440
    .line 441
    :try_start_8
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_8} :catch_0

    .line 442
    .line 443
    .line 444
    return-object v9

    .line 445
    :goto_7
    :try_start_9
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 446
    .line 447
    .line 448
    goto :goto_8

    .line 449
    :catchall_3
    move-exception v0

    .line 450
    :try_start_a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 451
    .line 452
    .line 453
    :goto_8
    throw v1
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_a} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_a .. :try_end_a} :catch_0

    .line 454
    :goto_9
    const-wide v4, -0x3f00fffffc05L

    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 460
    .line 461
    .line 462
    move-result-object v1

    .line 463
    const-wide v4, -0x3f1dfffffc05L

    .line 464
    .line 465
    .line 466
    .line 467
    .line 468
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 469
    .line 470
    .line 471
    move-result-object v2

    .line 472
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 473
    .line 474
    .line 475
    return-object v3
.end method

.method public static g(Ljava/lang/String;IZI)V
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    if-eqz p2, :cond_0

    .line 4
    .line 5
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-virtual {p0, v0}, Lk7;->I(Z)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    sget-object p2, Lab;->a:[Ljava/lang/String;

    .line 14
    .line 15
    const-wide v2, -0x42fafffffc05L

    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    invoke-static {v2, v3, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    if-eqz p0, :cond_1

    .line 29
    .line 30
    if-nez p1, :cond_1

    .line 31
    .line 32
    const-wide p0, -0x430efffffc05L

    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    invoke-static {p0, p1, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    const-wide p0, -0x432bfffffc05L

    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    invoke-static {p0, p1, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    invoke-virtual {p0}, Lk7;->K()V

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :cond_1
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    iget-object p0, p0, Lk7;->s:Ljava/util/concurrent/ConcurrentHashMap;

    .line 61
    .line 62
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    new-instance p1, Ly6;

    .line 71
    .line 72
    invoke-direct {p1, p3, v0}, Ly6;-><init>(IB)V

    .line 73
    .line 74
    .line 75
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    .line 76
    .line 77
    .line 78
    move-result p0

    .line 79
    if-eqz p0, :cond_2

    .line 80
    .line 81
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    iget-object p1, p0, Lk7;->k:Landroid/os/Handler;

    .line 86
    .line 87
    new-instance p2, Ll6;

    .line 88
    .line 89
    const/4 p3, 0x2

    .line 90
    invoke-direct {p2, p0, p3}, Ll6;-><init>(Ljava/lang/Object;B)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 94
    .line 95
    .line 96
    :cond_2
    return-void
.end method


# virtual methods
.method public final b()Ljava/util/List;
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Laa;->e:Z

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    invoke-virtual {p0}, Laa;->f()V

    .line 7
    .line 8
    .line 9
    goto :goto_0

    .line 10
    :catchall_0
    move-exception v0

    .line 11
    goto :goto_1

    .line 12
    :cond_0
    :goto_0
    iget-object v0, p0, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    new-instance v1, Lq1;

    .line 23
    .line 24
    const/16 v2, 0xb

    .line 25
    .line 26
    invoke-direct {v1, v2}, Lq1;-><init>(B)V

    .line 27
    .line 28
    .line 29
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    check-cast v0, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    .line 43
    :try_start_1
    monitor-exit p0

    .line 44
    return-object v0

    .line 45
    :catchall_1
    move-exception v0

    .line 46
    goto :goto_2

    .line 47
    :goto_1
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 48
    .line 49
    const-wide v2, -0x446dfffffc05L

    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    const-wide v3, -0x448afffffc05L

    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 68
    .line 69
    .line 70
    throw v0

    .line 71
    :goto_2
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 72
    throw v0
.end method

.method public final c(Ljava/lang/String;I)Lorg/lsposed/lspd/models/ModuleInfo;
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 3
    .line 4
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 9
    .line 10
    const/4 v1, -0x1

    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    iget-object v2, v0, Lorg/lsposed/lspd/models/ModuleInfo;->b:Ljava/lang/String;

    .line 14
    .line 15
    invoke-static {v2, v0}, Laa;->a(Ljava/lang/String;Lorg/lsposed/lspd/models/ModuleInfo;)Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-eqz v2, :cond_1

    .line 20
    .line 21
    if-eq p2, v1, :cond_0

    .line 22
    .line 23
    iget-object v2, v0, Lorg/lsposed/lspd/models/ModuleInfo;->h:Landroid/util/SparseBooleanArray;

    .line 24
    .line 25
    invoke-virtual {v2, p2}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-eqz v2, :cond_1

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :catchall_0
    move-exception p1

    .line 33
    goto :goto_2

    .line 34
    :cond_0
    :goto_0
    monitor-exit p0

    .line 35
    return-object v0

    .line 36
    :cond_1
    const/4 v0, 0x0

    .line 37
    invoke-virtual {p0, p1, p2, v0, v0}, Laa;->i(Ljava/lang/String;IZZ)V

    .line 38
    .line 39
    .line 40
    iget-object v0, p0, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 41
    .line 42
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    check-cast p1, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 47
    .line 48
    const/4 v0, 0x0

    .line 49
    if-nez p1, :cond_2

    .line 50
    .line 51
    monitor-exit p0

    .line 52
    return-object v0

    .line 53
    :cond_2
    if-eq p2, v1, :cond_4

    .line 54
    .line 55
    iget-object v1, p1, Lorg/lsposed/lspd/models/ModuleInfo;->h:Landroid/util/SparseBooleanArray;

    .line 56
    .line 57
    invoke-virtual {v1, p2}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 58
    .line 59
    .line 60
    move-result p2

    .line 61
    if-eqz p2, :cond_3

    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_3
    monitor-exit p0

    .line 65
    return-object v0

    .line 66
    :cond_4
    :goto_1
    monitor-exit p0

    .line 67
    return-object p1

    .line 68
    :goto_2
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    throw p1
.end method

.method public final e(Ljava/lang/String;IZI)V
    .locals 11

    .line 1
    iget-object v0, p0, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v3

    .line 7
    check-cast v3, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 8
    .line 9
    if-eqz v3, :cond_3

    .line 10
    .line 11
    iget-object v4, v3, Lorg/lsposed/lspd/models/ModuleInfo;->h:Landroid/util/SparseBooleanArray;

    .line 12
    .line 13
    iget-object v3, v3, Lorg/lsposed/lspd/models/ModuleInfo;->b:Ljava/lang/String;

    .line 14
    .line 15
    invoke-static {v3}, Lua;->b(Ljava/lang/String;)Ljava/io/File;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    sget-object v5, Lab;->a:[Ljava/lang/String;

    .line 24
    .line 25
    if-eqz v3, :cond_0

    .line 26
    .line 27
    invoke-static/range {p1 .. p2}, Lf5;->l(Ljava/lang/String;I)Lea;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    sget-object v6, Lea;->c:Lea;

    .line 32
    .line 33
    if-ne v3, v6, :cond_0

    .line 34
    .line 35
    const-wide v0, -0x4242fffffc05L

    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    invoke-static {v0, v1, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    const-wide v0, -0x425ffffffc05L

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    invoke-static {v0, v1, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    const-wide v0, -0x42a0fffffc05L

    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    invoke-static {v0, v1, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    return-void

    .line 60
    :cond_0
    invoke-virtual {v4, p2}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v4}, Landroid/util/SparseBooleanArray;->size()I

    .line 64
    .line 65
    .line 66
    move-result v4

    .line 67
    if-nez v4, :cond_1

    .line 68
    .line 69
    const/4 v4, 0x1

    .line 70
    goto :goto_0

    .line 71
    :cond_1
    const/4 v4, 0x0

    .line 72
    :goto_0
    or-int v6, p3, v4

    .line 73
    .line 74
    if-eqz v6, :cond_2

    .line 75
    .line 76
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    iget-object v0, p0, Laa;->d:Ljava/util/concurrent/ConcurrentHashMap;

    .line 80
    .line 81
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    iget-wide v7, p0, Laa;->g:J

    .line 85
    .line 86
    const-wide/16 v9, 0x1

    .line 87
    .line 88
    add-long/2addr v7, v9

    .line 89
    iput-wide v7, p0, Laa;->g:J

    .line 90
    .line 91
    :cond_2
    const-wide v7, -0x42a9fffffc05L

    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    const-wide v7, -0x42c6fffffc05L

    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    const-wide v7, -0x42e6fffffc05L

    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    const-wide v7, -0x42f2fffffc05L

    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    sget-object v7, Lua;->k:Ljava/util/concurrent/ExecutorService;

    .line 124
    .line 125
    new-instance v0, Lx9;

    .line 126
    .line 127
    const/4 v4, 0x1

    .line 128
    move-object v1, p0

    .line 129
    move-object v2, p1

    .line 130
    move v3, p2

    .line 131
    move v5, p4

    .line 132
    invoke-direct/range {v0 .. v6}, Lx9;-><init>(Laa;Ljava/lang/String;IZIZ)V

    .line 133
    .line 134
    .line 135
    invoke-interface {v7, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 136
    .line 137
    .line 138
    return-void

    .line 139
    :cond_3
    sget-object v7, Lua;->k:Ljava/util/concurrent/ExecutorService;

    .line 140
    .line 141
    new-instance v0, Lx9;

    .line 142
    .line 143
    const/4 v4, 0x0

    .line 144
    move-object v1, p0

    .line 145
    move-object v2, p1

    .line 146
    move v3, p2

    .line 147
    move v6, p3

    .line 148
    move v5, p4

    .line 149
    invoke-direct/range {v0 .. v6}, Lx9;-><init>(Laa;Ljava/lang/String;IZIZ)V

    .line 150
    .line 151
    .line 152
    invoke-interface {v7, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 153
    .line 154
    .line 155
    return-void
.end method

.method public final f()V
    .locals 10

    .line 1
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    const-wide v1, -0x3f3efffffc05L

    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    const-wide v1, -0x3f5bfffffc05L

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 20
    .line 21
    .line 22
    :try_start_0
    sget-object v1, Lf5;->d:Landroid/content/pm/IPackageManager;

    .line 23
    .line 24
    if-nez v1, :cond_0

    .line 25
    .line 26
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 27
    .line 28
    goto :goto_3

    .line 29
    :catch_0
    move-exception v1

    .line 30
    goto :goto_2

    .line 31
    :cond_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    .line 33
    const/16 v3, 0x25

    .line 34
    .line 35
    const-wide/32 v4, 0x4c2280

    .line 36
    .line 37
    .line 38
    const/4 v6, 0x0

    .line 39
    if-lt v2, v3, :cond_1

    .line 40
    .line 41
    :try_start_1
    const-class v2, Landroid/content/pm/IPackageManager;

    .line 42
    .line 43
    const-wide v7, -0x810bfffffc05L

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    invoke-static {v7, v8, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v3

    .line 52
    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 53
    .line 54
    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 55
    .line 56
    filled-new-array {v7, v8}, [Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    move-result-object v7

    .line 60
    invoke-virtual {v2, v3, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 61
    .line 62
    .line 63
    move-result-object v2

    .line 64
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 69
    .line 70
    .line 71
    move-result-object v4

    .line 72
    filled-new-array {v3, v4}, [Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v3

    .line 76
    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    check-cast v1, Landroid/content/pm/ParceledListSlice;
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 81
    .line 82
    goto :goto_1

    .line 83
    :catch_1
    move-exception v1

    .line 84
    goto :goto_0

    .line 85
    :catch_2
    move-exception v1

    .line 86
    goto :goto_0

    .line 87
    :catch_3
    move-exception v1

    .line 88
    :goto_0
    :try_start_2
    new-instance v2, Ljava/lang/RuntimeException;

    .line 89
    .line 90
    invoke-direct {v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 91
    .line 92
    .line 93
    throw v2

    .line 94
    :cond_1
    const/16 v3, 0x21

    .line 95
    .line 96
    if-lt v2, v3, :cond_2

    .line 97
    .line 98
    invoke-interface {v1, v4, v5, v6}, Landroid/content/pm/IPackageManager;->getInstalledPackages(JI)Landroid/content/pm/ParceledListSlice;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    goto :goto_1

    .line 103
    :cond_2
    const v2, 0x4c2280

    .line 104
    .line 105
    .line 106
    invoke-interface {v1, v2, v6}, Landroid/content/pm/IPackageManager;->getInstalledPackages(II)Landroid/content/pm/ParceledListSlice;

    .line 107
    .line 108
    .line 109
    move-result-object v1

    .line 110
    :goto_1
    invoke-virtual {v1}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    .line 111
    .line 112
    .line 113
    move-result-object v1
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    .line 114
    goto :goto_3

    .line 115
    :goto_2
    const-wide v2, -0x8120fffffc05L

    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v2

    .line 124
    const-wide v3, -0x812ffffffc05L

    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v3

    .line 133
    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 134
    .line 135
    .line 136
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 137
    .line 138
    :goto_3
    :try_start_3
    invoke-static {}, Lm7;->e()Ljava/util/List;

    .line 139
    .line 140
    .line 141
    move-result-object v2
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_4

    .line 142
    goto :goto_4

    .line 143
    :catch_4
    move-exception v2

    .line 144
    const-wide v3, -0x3d9ffffffc05L

    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v3

    .line 153
    const-wide v4, -0x3daefffffc05L

    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object v4

    .line 162
    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 163
    .line 164
    .line 165
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 166
    .line 167
    :goto_4
    new-instance v3, Ljava/util/LinkedList;

    .line 168
    .line 169
    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    .line 170
    .line 171
    .line 172
    new-instance v4, Ljava/util/HashSet;

    .line 173
    .line 174
    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 175
    .line 176
    .line 177
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 178
    .line 179
    .line 180
    move-result-object v1

    .line 181
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 182
    .line 183
    .line 184
    move-result v5

    .line 185
    if-eqz v5, :cond_4

    .line 186
    .line 187
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v5

    .line 191
    check-cast v5, Landroid/content/pm/PackageInfo;

    .line 192
    .line 193
    iget-object v6, v5, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 194
    .line 195
    if-nez v6, :cond_3

    .line 196
    .line 197
    const-wide v5, -0x3f7dfffffc05L

    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    const-wide v5, -0x3f9afffffc05L

    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    goto :goto_5

    .line 214
    :cond_3
    iget-object v7, p0, Laa;->a:Ljava/util/concurrent/ExecutorService;

    .line 215
    .line 216
    new-instance v8, Lr6;

    .line 217
    .line 218
    const/4 v9, 0x2

    .line 219
    invoke-direct {v8, p0, v5, v6, v9}, Lr6;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;B)V

    .line 220
    .line 221
    .line 222
    invoke-interface {v7, v8}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 223
    .line 224
    .line 225
    move-result-object v6

    .line 226
    invoke-virtual {v3, v6}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 227
    .line 228
    .line 229
    iget-object v5, v5, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 230
    .line 231
    invoke-virtual {v4, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 232
    .line 233
    .line 234
    goto :goto_5

    .line 235
    :cond_4
    invoke-virtual {v3}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 236
    .line 237
    .line 238
    move-result-object v1

    .line 239
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 240
    .line 241
    .line 242
    move-result v3

    .line 243
    if-eqz v3, :cond_5

    .line 244
    .line 245
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object v3

    .line 249
    check-cast v3, Ljava/util/concurrent/Future;

    .line 250
    .line 251
    :try_start_4
    invoke-interface {v3}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_4
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_4} :catch_6
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_5

    .line 252
    .line 253
    .line 254
    goto :goto_6

    .line 255
    :catch_5
    move-exception v3

    .line 256
    goto :goto_7

    .line 257
    :catch_6
    move-exception v3

    .line 258
    :goto_7
    const-wide v5, -0x3fd7fffffc05L

    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 264
    .line 265
    .line 266
    move-result-object v5

    .line 267
    const-wide v6, -0x3ff4fffffc05L

    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    invoke-static {v6, v7, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 273
    .line 274
    .line 275
    move-result-object v6

    .line 276
    invoke-static {v5, v6, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 277
    .line 278
    .line 279
    goto :goto_6

    .line 280
    :cond_5
    iget-object v1, p0, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 281
    .line 282
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    .line 283
    .line 284
    .line 285
    move-result-object v1

    .line 286
    invoke-interface {v1, v4}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 287
    .line 288
    .line 289
    iget-object v1, p0, Laa;->d:Ljava/util/concurrent/ConcurrentHashMap;

    .line 290
    .line 291
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    .line 292
    .line 293
    .line 294
    move-result-object v1

    .line 295
    invoke-interface {v1, v4}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 296
    .line 297
    .line 298
    iget-object v1, p0, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 299
    .line 300
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 301
    .line 302
    .line 303
    move-result-object v1

    .line 304
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 305
    .line 306
    .line 307
    move-result-object v1

    .line 308
    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 309
    .line 310
    .line 311
    move-result v3

    .line 312
    const/4 v4, 0x1

    .line 313
    if-eqz v3, :cond_8

    .line 314
    .line 315
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 316
    .line 317
    .line 318
    move-result-object v3

    .line 319
    check-cast v3, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 320
    .line 321
    iget-object v5, v3, Lorg/lsposed/lspd/models/ModuleInfo;->h:Landroid/util/SparseBooleanArray;

    .line 322
    .line 323
    invoke-virtual {v5}, Landroid/util/SparseBooleanArray;->clear()V

    .line 324
    .line 325
    .line 326
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 327
    .line 328
    .line 329
    move-result-object v5

    .line 330
    :cond_7
    :goto_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 331
    .line 332
    .line 333
    move-result v6

    .line 334
    if-eqz v6, :cond_6

    .line 335
    .line 336
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 337
    .line 338
    .line 339
    move-result-object v6

    .line 340
    check-cast v6, Landroid/content/pm/UserInfo;

    .line 341
    .line 342
    iget-object v7, v3, Lorg/lsposed/lspd/models/ModuleInfo;->a:Ljava/lang/String;

    .line 343
    .line 344
    iget v8, v6, Landroid/content/pm/UserInfo;->id:I

    .line 345
    .line 346
    invoke-static {v7, v8}, Lf5;->l(Ljava/lang/String;I)Lea;

    .line 347
    .line 348
    .line 349
    move-result-object v7

    .line 350
    sget-object v8, Lea;->b:Lea;

    .line 351
    .line 352
    if-eq v7, v8, :cond_7

    .line 353
    .line 354
    iget-object v7, v3, Lorg/lsposed/lspd/models/ModuleInfo;->h:Landroid/util/SparseBooleanArray;

    .line 355
    .line 356
    iget v6, v6, Landroid/content/pm/UserInfo;->id:I

    .line 357
    .line 358
    invoke-virtual {v7, v6, v4}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 359
    .line 360
    .line 361
    goto :goto_8

    .line 362
    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 363
    .line 364
    .line 365
    const-wide v1, -0x4018fffffc05L

    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 371
    .line 372
    .line 373
    const-wide v1, -0x4035fffffc05L

    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 379
    .line 380
    .line 381
    const-wide v1, -0x4059fffffc05L

    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 387
    .line 388
    .line 389
    iput-boolean v4, p0, Laa;->e:Z

    .line 390
    .line 391
    return-void
.end method

.method public final h(Landroid/content/pm/PackageInfo;ZZI)V
    .locals 12

    .line 1
    move/from16 v4, p4

    .line 2
    .line 3
    const-wide v0, -0x405cfffffc05L

    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    const-wide v0, -0x4079fffffc05L

    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    const-wide v0, -0x408afffffc05L

    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    iget-object v1, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 33
    .line 34
    if-nez v1, :cond_0

    .line 35
    .line 36
    goto/16 :goto_5

    .line 37
    .line 38
    :cond_0
    iget-object v3, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 39
    .line 40
    new-instance v0, Ljava/util/HashSet;

    .line 41
    .line 42
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 43
    .line 44
    .line 45
    iget-object v5, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 46
    .line 47
    if-eqz v5, :cond_1

    .line 48
    .line 49
    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    :cond_1
    iget-object v5, v1, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    .line 53
    .line 54
    if-eqz v5, :cond_2

    .line 55
    .line 56
    invoke-static {v0, v5}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    :cond_2
    iget-object v5, p0, Laa;->d:Ljava/util/concurrent/ConcurrentHashMap;

    .line 60
    .line 61
    invoke-virtual {v5, v3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    iget-object v0, p0, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 65
    .line 66
    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v6

    .line 70
    check-cast v6, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 71
    .line 72
    iget-object v7, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 73
    .line 74
    if-eqz v7, :cond_3

    .line 75
    .line 76
    invoke-static {v7, v6}, Laa;->a(Ljava/lang/String;Lorg/lsposed/lspd/models/ModuleInfo;)Z

    .line 77
    .line 78
    .line 79
    move-result v7

    .line 80
    if-eqz v7, :cond_3

    .line 81
    .line 82
    const-wide v7, -0x408cfffffc05L

    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    const-wide v7, -0x40a9fffffc05L

    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-object v7, v6

    .line 99
    goto :goto_2

    .line 100
    :cond_3
    iget-object v7, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 101
    .line 102
    invoke-static {v7, p1, v1}, Laa;->d(Ljava/lang/String;Landroid/content/pm/PackageInfo;Landroid/content/pm/ApplicationInfo;)Lorg/lsposed/lspd/models/ModuleInfo;

    .line 103
    .line 104
    .line 105
    move-result-object v7

    .line 106
    if-nez v7, :cond_5

    .line 107
    .line 108
    iget-object v8, v1, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    .line 109
    .line 110
    if-eqz v8, :cond_5

    .line 111
    .line 112
    array-length v9, v8

    .line 113
    const/4 v10, 0x0

    .line 114
    :goto_0
    if-ge v10, v9, :cond_5

    .line 115
    .line 116
    aget-object v7, v8, v10

    .line 117
    .line 118
    invoke-static {v7, p1, v1}, Laa;->d(Ljava/lang/String;Landroid/content/pm/PackageInfo;Landroid/content/pm/ApplicationInfo;)Lorg/lsposed/lspd/models/ModuleInfo;

    .line 119
    .line 120
    .line 121
    move-result-object v7

    .line 122
    if-eqz v7, :cond_4

    .line 123
    .line 124
    goto :goto_1

    .line 125
    :cond_4
    add-int/lit8 v10, v10, 0x1

    .line 126
    .line 127
    goto :goto_0

    .line 128
    :cond_5
    :goto_1
    if-eqz v7, :cond_6

    .line 129
    .line 130
    const-wide v8, -0x40cefffffc05L

    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    invoke-static {v8, v9, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    const-wide v8, -0x40ebfffffc05L

    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    invoke-static {v8, v9, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    invoke-virtual {v0, v3, v7}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    .line 148
    .line 149
    :cond_6
    iget-wide v8, p0, Laa;->f:J

    .line 150
    .line 151
    const-wide/16 v10, 0x1

    .line 152
    .line 153
    add-long/2addr v8, v10

    .line 154
    iput-wide v8, p0, Laa;->f:J

    .line 155
    .line 156
    :goto_2
    const/4 v8, -0x1

    .line 157
    if-ne v4, v8, :cond_7

    .line 158
    .line 159
    goto/16 :goto_5

    .line 160
    .line 161
    :cond_7
    if-eqz v7, :cond_b

    .line 162
    .line 163
    iget-object v5, v7, Lorg/lsposed/lspd/models/ModuleInfo;->h:Landroid/util/SparseBooleanArray;

    .line 164
    .line 165
    :try_start_0
    invoke-static {}, Lm7;->e()Ljava/util/List;

    .line 166
    .line 167
    .line 168
    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 169
    goto :goto_3

    .line 170
    :catch_0
    move-exception v0

    .line 171
    const-wide v8, -0x3d9ffffffc05L

    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    invoke-static {v8, v9, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object v6

    .line 180
    const-wide v8, -0x3daefffffc05L

    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    invoke-static {v8, v9, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object v8

    .line 189
    invoke-static {v6, v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 190
    .line 191
    .line 192
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 193
    .line 194
    :goto_3
    invoke-virtual {v5}, Landroid/util/SparseBooleanArray;->clear()V

    .line 195
    .line 196
    .line 197
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 198
    .line 199
    .line 200
    move-result-object v0

    .line 201
    :cond_8
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 202
    .line 203
    .line 204
    move-result v6

    .line 205
    if-eqz v6, :cond_9

    .line 206
    .line 207
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 208
    .line 209
    .line 210
    move-result-object v6

    .line 211
    check-cast v6, Landroid/content/pm/UserInfo;

    .line 212
    .line 213
    iget-object v8, v7, Lorg/lsposed/lspd/models/ModuleInfo;->a:Ljava/lang/String;

    .line 214
    .line 215
    iget v9, v6, Landroid/content/pm/UserInfo;->id:I

    .line 216
    .line 217
    invoke-static {v8, v9}, Lf5;->l(Ljava/lang/String;I)Lea;

    .line 218
    .line 219
    .line 220
    move-result-object v8

    .line 221
    sget-object v9, Lea;->b:Lea;

    .line 222
    .line 223
    if-eq v8, v9, :cond_8

    .line 224
    .line 225
    const-wide v8, -0x410bfffffc05L

    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    invoke-static {v8, v9, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    const-wide v8, -0x4128fffffc05L

    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    invoke-static {v8, v9, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 239
    .line 240
    .line 241
    const-wide v8, -0x4147fffffc05L

    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    invoke-static {v8, v9, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 247
    .line 248
    .line 249
    iget v6, v6, Landroid/content/pm/UserInfo;->id:I

    .line 250
    .line 251
    const/4 v8, 0x1

    .line 252
    invoke-virtual {v5, v6, v8}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 253
    .line 254
    .line 255
    goto :goto_4

    .line 256
    :cond_9
    if-eqz p2, :cond_d

    .line 257
    .line 258
    invoke-virtual {v5, v4}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 259
    .line 260
    .line 261
    move-result v0

    .line 262
    if-nez v0, :cond_a

    .line 263
    .line 264
    const-wide p0, -0x4157fffffc05L

    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    invoke-static {p0, p1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object p0

    .line 273
    new-instance p1, Ljava/lang/StringBuilder;

    .line 274
    .line 275
    const-wide v0, -0x4174fffffc05L

    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 281
    .line 282
    .line 283
    move-result-object v0

    .line 284
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 285
    .line 286
    .line 287
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 288
    .line 289
    .line 290
    const-wide v0, -0x419afffffc05L

    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 296
    .line 297
    .line 298
    move-result-object v0

    .line 299
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 300
    .line 301
    .line 302
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 303
    .line 304
    .line 305
    const-wide v0, -0x41a7fffffc05L

    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 311
    .line 312
    .line 313
    move-result-object v0

    .line 314
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    .line 316
    .line 317
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 318
    .line 319
    .line 320
    move-result-object p1

    .line 321
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    .line 323
    .line 324
    return-void

    .line 325
    :cond_a
    invoke-static {v5}, Lc5;->q(Landroid/util/SparseBooleanArray;)[I

    .line 326
    .line 327
    .line 328
    move-result-object v0

    .line 329
    iget v5, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 330
    .line 331
    sget-object v8, Lua;->k:Ljava/util/concurrent/ExecutorService;

    .line 332
    .line 333
    move-object v2, v7

    .line 334
    move-object v7, v0

    .line 335
    new-instance v0, Ly9;

    .line 336
    .line 337
    move-object v1, p0

    .line 338
    move-object v3, p1

    .line 339
    move v6, p3

    .line 340
    invoke-direct/range {v0 .. v7}, Ly9;-><init>(Laa;Lorg/lsposed/lspd/models/ModuleInfo;Landroid/content/pm/PackageInfo;IIZ[I)V

    .line 341
    .line 342
    .line 343
    invoke-interface {v8, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 344
    .line 345
    .line 346
    return-void

    .line 347
    :cond_b
    if-eqz v6, :cond_c

    .line 348
    .line 349
    const-wide v7, -0x41b7fffffc05L

    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 355
    .line 356
    .line 357
    const-wide v7, -0x41d4fffffc05L

    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 363
    .line 364
    .line 365
    const-wide v7, -0x41ecfffffc05L

    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 371
    .line 372
    .line 373
    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 374
    .line 375
    .line 376
    invoke-virtual {v5, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    .line 378
    .line 379
    if-eqz p2, :cond_c

    .line 380
    .line 381
    sget-object v0, Lua;->k:Ljava/util/concurrent/ExecutorService;

    .line 382
    .line 383
    new-instance v2, Lc7;

    .line 384
    .line 385
    invoke-direct {v2, v3, v6}, Lc7;-><init>(Ljava/lang/String;Lorg/lsposed/lspd/models/ModuleInfo;)V

    .line 386
    .line 387
    .line 388
    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 389
    .line 390
    .line 391
    :cond_c
    if-eqz p2, :cond_d

    .line 392
    .line 393
    filled-new-array/range {p4 .. p4}, [I

    .line 394
    .line 395
    .line 396
    move-result-object v7

    .line 397
    iget v5, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 398
    .line 399
    sget-object v8, Lua;->k:Ljava/util/concurrent/ExecutorService;

    .line 400
    .line 401
    new-instance v0, Ly9;

    .line 402
    .line 403
    const/4 v2, 0x0

    .line 404
    move-object v1, p0

    .line 405
    move-object v3, p1

    .line 406
    move v6, p3

    .line 407
    move/from16 v4, p4

    .line 408
    .line 409
    invoke-direct/range {v0 .. v7}, Ly9;-><init>(Laa;Lorg/lsposed/lspd/models/ModuleInfo;Landroid/content/pm/PackageInfo;IIZ[I)V

    .line 410
    .line 411
    .line 412
    invoke-interface {v8, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 413
    .line 414
    .line 415
    :cond_d
    :goto_5
    return-void
.end method

.method public final i(Ljava/lang/String;IZZ)V
    .locals 2

    .line 1
    const v0, 0x4c2280

    .line 2
    .line 3
    .line 4
    :try_start_0
    invoke-static {v0, p2, p1}, Lf5;->j(IILjava/lang/String;)Landroid/content/pm/PackageInfo;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 11
    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 15
    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    invoke-virtual {p0, v0, p4, p3, p2}, Laa;->h(Landroid/content/pm/PackageInfo;ZZI)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :cond_0
    iget-object p2, p0, Laa;->d:Ljava/util/concurrent/ConcurrentHashMap;

    .line 23
    .line 24
    invoke-virtual {p2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    iget-object p0, p0, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 28
    .line 29
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :catch_0
    move-exception p0

    .line 34
    const-wide p1, -0x420dfffffc05L

    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    sget-object p3, Lab;->a:[Ljava/lang/String;

    .line 40
    .line 41
    invoke-static {p1, p2, p3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    const-wide v0, -0x422afffffc05L

    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    invoke-static {v0, v1, p3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 55
    .line 56
    .line 57
    return-void
.end method
