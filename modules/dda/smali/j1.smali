.class public abstract Lj1;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static final a:I

.field public static b:Lk9;

.field public static c:Ll2;

.field public static d:Li1;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    const-wide v0, -0x4f2efffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 7
    .line 8
    .line 9
    new-instance v0, Ljava/util/Random;

    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v1

    .line 15
    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    .line 16
    .line 17
    .line 18
    :cond_0
    const v1, 0x7effffff

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    const/high16 v2, 0x1000000

    .line 26
    .line 27
    add-int/2addr v1, v2

    .line 28
    ushr-int/lit8 v2, v1, 0x18

    .line 29
    .line 30
    int-to-char v2, v2

    .line 31
    const/16 v3, 0x5f

    .line 32
    .line 33
    if-eq v2, v3, :cond_0

    .line 34
    .line 35
    const-wide v2, -0x4f37fffffc05L

    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 41
    .line 42
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    const-wide v2, -0x4f46fffffc05L

    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    sput v1, Lj1;->a:I

    .line 54
    .line 55
    const/4 v0, 0x0

    .line 56
    sput-object v0, Lj1;->b:Lk9;

    .line 57
    .line 58
    return-void
.end method

.method public static a(Li1;)Z
    .locals 9

    .line 1
    sget-object v0, Lj1;->d:Li1;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eq v0, p0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 8
    .line 9
    const-wide v2, -0x4d61fffffc05L

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    const-wide v3, -0x4d70fffffc05L

    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    const/4 v2, 0x1

    .line 31
    const/4 v3, 0x0

    .line 32
    :try_start_0
    const-class v4, Landroid/os/ServiceManager;

    .line 33
    .line 34
    const-wide v5, -0x4d8bfffffc05L

    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v5

    .line 43
    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 44
    .line 45
    .line 46
    move-result-object v5

    .line 47
    invoke-virtual {v5, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v5, v3, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    const-wide v5, -0x4d9bfffffc05L

    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v5

    .line 62
    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    invoke-virtual {v4, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v4

    .line 73
    instance-of v5, v4, Ljava/util/Map;

    .line 74
    .line 75
    if-eqz v5, :cond_1

    .line 76
    .line 77
    check-cast v4, Ljava/util/Map;

    .line 78
    .line 79
    invoke-interface {v4}, Ljava/util/Map;->clear()V

    .line 80
    .line 81
    .line 82
    goto :goto_0

    .line 83
    :catchall_0
    move-exception v0

    .line 84
    goto :goto_2

    .line 85
    :cond_1
    :goto_0
    const-wide v4, -0x4da2fffffc05L

    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v4

    .line 94
    const-wide v5, -0x4db1fffffc05L

    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v5

    .line 103
    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    .line 105
    .line 106
    const-class v4, Landroid/app/ActivityManager;

    .line 107
    .line 108
    const-wide v5, -0x4dc6fffffc05L

    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v5

    .line 117
    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 118
    .line 119
    .line 120
    move-result-object v4

    .line 121
    invoke-virtual {v4, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 122
    .line 123
    .line 124
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object v4

    .line 128
    if-eqz v4, :cond_2

    .line 129
    .line 130
    const-wide v5, -0x4de0fffffc05L

    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v5

    .line 139
    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 140
    .line 141
    .line 142
    move-result-object v5

    .line 143
    const-wide v6, -0x4df7fffffc05L

    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    invoke-static {v6, v7, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v6

    .line 152
    invoke-virtual {v5, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 153
    .line 154
    .line 155
    move-result-object v5

    .line 156
    invoke-virtual {v5, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 157
    .line 158
    .line 159
    monitor-enter v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 160
    :try_start_1
    invoke-virtual {v5, v4, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 161
    .line 162
    .line 163
    monitor-exit v4

    .line 164
    goto :goto_1

    .line 165
    :catchall_1
    move-exception v0

    .line 166
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 167
    :try_start_2
    throw v0

    .line 168
    :cond_2
    :goto_1
    const-wide v4, -0x4e01fffffc05L

    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v4

    .line 177
    const-wide v5, -0x4e10fffffc05L

    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 187
    .line 188
    .line 189
    goto :goto_3

    .line 190
    :goto_2
    sget-object v4, Lab;->a:[Ljava/lang/String;

    .line 191
    .line 192
    const-wide v5, -0x4e26fffffc05L

    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    invoke-static {v5, v6, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 198
    .line 199
    .line 200
    move-result-object v5

    .line 201
    new-instance v6, Ljava/lang/StringBuilder;

    .line 202
    .line 203
    const-wide v7, -0x4e35fffffc05L

    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    invoke-static {v7, v8, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v4

    .line 212
    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 213
    .line 214
    .line 215
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 216
    .line 217
    .line 218
    move-result-object v0

    .line 219
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    .line 221
    .line 222
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v0

    .line 226
    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    .line 228
    .line 229
    :goto_3
    :try_start_3
    iget-object v0, p0, Li1;->a:Landroid/os/IBinder;

    .line 230
    .line 231
    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 232
    .line 233
    .line 234
    :catchall_2
    sget-object p0, Lj1;->c:Ll2;

    .line 235
    .line 236
    if-eqz p0, :cond_4

    .line 237
    .line 238
    sget-object p0, Lab;->a:[Ljava/lang/String;

    .line 239
    .line 240
    const-wide v4, -0x8d0afffffc05L

    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    invoke-static {v4, v5, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v0

    .line 249
    const-wide v4, -0x8d19fffffc05L

    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    invoke-static {v4, v5, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 255
    .line 256
    .line 257
    move-result-object p0

    .line 258
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    .line 260
    .line 261
    sget-object p0, Lua;->b:Lk9;

    .line 262
    .line 263
    monitor-enter p0

    .line 264
    :try_start_4
    iget-wide v4, p0, Lk9;->b:J

    .line 265
    .line 266
    const-wide/16 v6, 0x1

    .line 267
    .line 268
    add-long/2addr v4, v6

    .line 269
    iput-wide v4, p0, Lk9;->b:J

    .line 270
    .line 271
    iput-boolean v1, p0, Lk9;->a:Z

    .line 272
    .line 273
    sput-object v3, Lua;->g:Lc8;

    .line 274
    .line 275
    sput-object v3, Lf5;->d:Landroid/content/pm/IPackageManager;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 276
    .line 277
    monitor-exit p0

    .line 278
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 279
    .line 280
    const/16 v0, 0x1e

    .line 281
    .line 282
    if-lt p0, v0, :cond_3

    .line 283
    .line 284
    sget-object p0, Lua;->h:Ljava/lang/Object;

    .line 285
    .line 286
    monitor-enter p0

    .line 287
    :try_start_5
    sget-object v0, Lua;->i:Ljava/util/HashMap;

    .line 288
    .line 289
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 290
    .line 291
    .line 292
    move-result-object v0

    .line 293
    new-instance v4, Le6;

    .line 294
    .line 295
    const/16 v5, 0xc

    .line 296
    .line 297
    invoke-direct {v4, v5}, Le6;-><init>(B)V

    .line 298
    .line 299
    .line 300
    invoke-interface {v0, v4}, Ljava/lang/Iterable;->forEach(Ljava/util/function/Consumer;)V

    .line 301
    .line 302
    .line 303
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 304
    invoke-static {}, Lua;->a()V

    .line 305
    .line 306
    .line 307
    goto :goto_4

    .line 308
    :catchall_3
    move-exception v0

    .line 309
    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 310
    throw v0

    .line 311
    :cond_3
    :goto_4
    invoke-static {v1}, Lorg/lsposed/lspd/service/Dex2OatService;->e(Z)V

    .line 312
    .line 313
    .line 314
    sget-object p0, Lua;->d:Lv8;

    .line 315
    .line 316
    iput-boolean v1, p0, Lv8;->c:Z

    .line 317
    .line 318
    sput v1, Lv8;->i:I

    .line 319
    .line 320
    iput-object v3, p0, Lv8;->b:Lu8;

    .line 321
    .line 322
    sget-object v0, Lv8;->e:Ljava/lang/Object;

    .line 323
    .line 324
    monitor-enter v0

    .line 325
    :try_start_7
    sget-object p0, Lv8;->f:Ljava/util/LinkedHashSet;

    .line 326
    .line 327
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->clear()V

    .line 328
    .line 329
    .line 330
    monitor-exit v0

    .line 331
    goto :goto_5

    .line 332
    :catchall_4
    move-exception p0

    .line 333
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 334
    throw p0

    .line 335
    :catchall_5
    move-exception v0

    .line 336
    :try_start_8
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 337
    throw v0

    .line 338
    :cond_4
    :goto_5
    sput-object v3, Lj1;->d:Li1;

    .line 339
    .line 340
    return v2
.end method

.method public static b(Landroid/os/IBinder;Z)V
    .locals 12

    .line 1
    :goto_0
    const-wide v0, -0x4e4cfffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 7
    .line 8
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-static {v0}, Lua;->c(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-wide v0, -0x4e55fffffc05L

    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    if-eqz v0, :cond_8

    .line 29
    .line 30
    invoke-interface {v0}, Landroid/os/IBinder;->pingBinder()Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    if-eqz v1, :cond_8

    .line 35
    .line 36
    new-instance v1, Li1;

    .line 37
    .line 38
    invoke-direct {v1, v0}, Li1;-><init>(Landroid/os/IBinder;)V

    .line 39
    .line 40
    .line 41
    sput-object v1, Lj1;->d:Li1;

    .line 42
    .line 43
    const/4 v3, 0x1

    .line 44
    const/4 v4, 0x0

    .line 45
    :try_start_0
    invoke-interface {v0, v1, v4}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_2

    .line 46
    .line 47
    .line 48
    if-eqz p1, :cond_1

    .line 49
    .line 50
    sget-object p1, Lj1;->c:Ll2;

    .line 51
    .line 52
    if-eqz p1, :cond_1

    .line 53
    .line 54
    const-wide v5, -0x8ce7fffffc05L

    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    const-wide v5, -0x8cf6fffffc05L

    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v5

    .line 72
    invoke-static {p1, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    .line 74
    .line 75
    invoke-static {}, Lorg/lsposed/lspd/service/Dex2OatService;->d()Z

    .line 76
    .line 77
    .line 78
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 79
    .line 80
    const/16 v5, 0x1e

    .line 81
    .line 82
    if-lt p1, v5, :cond_0

    .line 83
    .line 84
    invoke-static {}, Lua;->a()V

    .line 85
    .line 86
    .line 87
    :cond_0
    invoke-static {v3}, Lorg/lsposed/lspd/service/Dex2OatService;->e(Z)V

    .line 88
    .line 89
    .line 90
    :cond_1
    move p1, v4

    .line 91
    move v5, p1

    .line 92
    :goto_1
    const/4 v6, 0x3

    .line 93
    if-ge p1, v6, :cond_5

    .line 94
    .line 95
    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    .line 96
    .line 97
    .line 98
    move-result v6

    .line 99
    if-eqz v6, :cond_5

    .line 100
    .line 101
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 102
    .line 103
    .line 104
    move-result-object v5

    .line 105
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 106
    .line 107
    .line 108
    move-result-object v6

    .line 109
    :try_start_1
    sget-object v7, Lh1;->a:Lh1;

    .line 110
    .line 111
    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    .line 112
    .line 113
    .line 114
    move-result v7

    .line 115
    invoke-virtual {v5, v7}, Landroid/os/Parcel;->writeInt(I)V

    .line 116
    .line 117
    .line 118
    const-wide v7, -0x4e7afffffc05L

    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    const-wide v7, -0x4e89fffffc05L

    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v5, p0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 138
    .line 139
    .line 140
    sget v7, Lj1;->a:I

    .line 141
    .line 142
    invoke-interface {v0, v7, v5, v6, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 143
    .line 144
    .line 145
    move-result v7

    .line 146
    if-eqz v7, :cond_2

    .line 147
    .line 148
    invoke-virtual {v6}, Landroid/os/Parcel;->readException()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 149
    .line 150
    .line 151
    goto :goto_2

    .line 152
    :catchall_0
    move-exception p0

    .line 153
    goto :goto_5

    .line 154
    :catch_0
    move-exception v7

    .line 155
    goto :goto_3

    .line 156
    :catch_1
    move-exception v7

    .line 157
    goto :goto_3

    .line 158
    :cond_2
    :goto_2
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 159
    .line 160
    .line 161
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 162
    .line 163
    .line 164
    move v5, v7

    .line 165
    goto :goto_4

    .line 166
    :goto_3
    const-wide v8, -0x4e91fffffc05L

    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    :try_start_2
    invoke-static {v8, v9, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 172
    .line 173
    .line 174
    move-result-object v8

    .line 175
    new-instance v9, Ljava/lang/StringBuilder;

    .line 176
    .line 177
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 178
    .line 179
    .line 180
    const-wide v10, -0x4ea0fffffc05L

    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    invoke-static {v10, v11, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object v10

    .line 189
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    .line 191
    .line 192
    invoke-static {v7}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v7

    .line 196
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    .line 198
    .line 199
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object v7

    .line 203
    invoke-static {v8, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 204
    .line 205
    .line 206
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 207
    .line 208
    .line 209
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 210
    .line 211
    .line 212
    move v5, v4

    .line 213
    :goto_4
    if-nez v5, :cond_5

    .line 214
    .line 215
    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    .line 216
    .line 217
    .line 218
    move-result v6

    .line 219
    if-nez v6, :cond_3

    .line 220
    .line 221
    goto :goto_6

    .line 222
    :cond_3
    const/4 v6, 0x2

    .line 223
    if-ge p1, v6, :cond_4

    .line 224
    .line 225
    const-wide v6, -0x4eadfffffc05L

    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object v6

    .line 234
    const-wide v7, -0x4ebcfffffc05L

    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object v7

    .line 243
    invoke-static {v6, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    .line 245
    .line 246
    const-wide/16 v6, 0x3e8

    .line 247
    .line 248
    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V

    .line 249
    .line 250
    .line 251
    :cond_4
    add-int/lit8 p1, p1, 0x1

    .line 252
    .line 253
    goto/16 :goto_1

    .line 254
    .line 255
    :goto_5
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 256
    .line 257
    .line 258
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 259
    .line 260
    .line 261
    throw p0

    .line 262
    :cond_5
    :goto_6
    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    .line 263
    .line 264
    .line 265
    move-result p1

    .line 266
    if-nez p1, :cond_6

    .line 267
    .line 268
    invoke-static {v1}, Lj1;->a(Li1;)Z

    .line 269
    .line 270
    .line 271
    :goto_7
    move p1, v3

    .line 272
    goto/16 :goto_0

    .line 273
    .line 274
    :cond_6
    if-eqz v5, :cond_7

    .line 275
    .line 276
    const-wide p0, -0x4ee1fffffc05L

    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    invoke-static {p0, p1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object p0

    .line 285
    const-wide v0, -0x4ef0fffffc05L

    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 291
    .line 292
    .line 293
    move-result-object p1

    .line 294
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    .line 296
    .line 297
    goto :goto_8

    .line 298
    :cond_7
    const-wide p0, -0x4f07fffffc05L

    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    invoke-static {p0, p1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 304
    .line 305
    .line 306
    move-result-object p0

    .line 307
    const-wide v0, -0x4f16fffffc05L

    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 313
    .line 314
    .line 315
    move-result-object p1

    .line 316
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    .line 318
    .line 319
    :goto_8
    return-void

    .line 320
    :catch_2
    move-exception p1

    .line 321
    const-wide v4, -0x4e5efffffc05L

    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 327
    .line 328
    .line 329
    move-result-object v0

    .line 330
    new-instance v4, Ljava/lang/StringBuilder;

    .line 331
    .line 332
    const-wide v5, -0x4e6dfffffc05L

    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 338
    .line 339
    .line 340
    move-result-object v2

    .line 341
    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 342
    .line 343
    .line 344
    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 345
    .line 346
    .line 347
    move-result-object p1

    .line 348
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 349
    .line 350
    .line 351
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 352
    .line 353
    .line 354
    move-result-object p1

    .line 355
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    .line 357
    .line 358
    invoke-static {v1}, Lj1;->a(Li1;)Z

    .line 359
    .line 360
    .line 361
    goto :goto_7

    .line 362
    :cond_8
    const-wide/16 v0, 0x32

    .line 363
    .line 364
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 365
    .line 366
    .line 367
    goto/16 :goto_0
.end method
