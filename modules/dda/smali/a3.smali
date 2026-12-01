.class public final La3;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final a:Z

.field public final b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(IZLp7;)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    :try_start_0
    new-instance v0, Ljava/io/RandomAccessFile;

    .line 5
    .line 6
    new-instance v1, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 9
    .line 10
    .line 11
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 12
    .line 13
    const-wide v3, -0x5ac1fffffc05L

    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    const-wide v3, -0x5ac8fffffc05L

    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    const-wide v3, -0x5acdfffffc05L

    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    iput-object v0, p0, La3;->b:Ljava/lang/Object;

    .line 57
    .line 58
    iput-boolean p2, p0, La3;->a:Z

    .line 59
    .line 60
    iput-object p3, p0, La3;->c:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    .line 62
    return-void

    .line 63
    :catch_0
    move-exception p0

    .line 64
    new-instance p1, Ljava/io/IOException;

    .line 65
    .line 66
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 67
    .line 68
    .line 69
    throw p1
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-boolean p2, p0, La3;->a:Z

    .line 72
    iput-object p1, p0, La3;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/io/PrintWriter;)V
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, La3;->c:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v2, Lp7;

    .line 8
    .line 9
    iget-object v3, v0, La3;->b:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v3, Ljava/io/RandomAccessFile;

    .line 12
    .line 13
    :try_start_0
    iget-wide v4, v2, Lp7;->a:J

    .line 14
    .line 15
    invoke-virtual {v0, v4, v5}, La3;->d(J)J

    .line 16
    .line 17
    .line 18
    move-result-wide v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    const/4 v7, 0x0

    .line 20
    :goto_0
    const-wide/16 v8, 0x0

    .line 21
    .line 22
    cmp-long v8, v4, v8

    .line 23
    .line 24
    sget-object v9, Lab;->a:[Ljava/lang/String;

    .line 25
    .line 26
    if-eqz v8, :cond_3

    .line 27
    .line 28
    :try_start_1
    invoke-virtual {v0, v4, v5}, La3;->d(J)J

    .line 29
    .line 30
    .line 31
    move-result-wide v7

    .line 32
    invoke-virtual {v0}, La3;->c()J

    .line 33
    .line 34
    .line 35
    move-result-wide v10

    .line 36
    invoke-virtual {v0}, La3;->c()J

    .line 37
    .line 38
    .line 39
    move-result-wide v12

    .line 40
    invoke-virtual {v0}, La3;->c()J

    .line 41
    .line 42
    .line 43
    move-result-wide v14

    .line 44
    invoke-virtual {v0}, La3;->b()I

    .line 45
    .line 46
    .line 47
    move-result v6

    .line 48
    move-wide/from16 v16, v4

    .line 49
    .line 50
    invoke-virtual {v0}, La3;->c()J

    .line 51
    .line 52
    .line 53
    move-result-wide v4

    .line 54
    long-to-int v4, v4

    .line 55
    new-array v4, v4, [B

    .line 56
    .line 57
    invoke-virtual {v3, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 58
    .line 59
    .line 60
    new-instance v5, Ljava/lang/String;

    .line 61
    .line 62
    move-wide/from16 v18, v7

    .line 63
    .line 64
    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 65
    .line 66
    invoke-direct {v5, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 67
    .line 68
    .line 69
    iget v4, v2, Lp7;->b:I

    .line 70
    .line 71
    int-to-long v7, v4

    .line 72
    add-long/2addr v7, v10

    .line 73
    invoke-virtual {v0, v7, v8}, La3;->d(J)J

    .line 74
    .line 75
    .line 76
    move-result-wide v7

    .line 77
    iget v4, v2, Lp7;->c:I

    .line 78
    .line 79
    move-wide/from16 v20, v7

    .line 80
    .line 81
    int-to-long v7, v4

    .line 82
    add-long/2addr v7, v10

    .line 83
    iget-boolean v4, v0, La3;->a:Z

    .line 84
    .line 85
    if-eqz v4, :cond_0

    .line 86
    .line 87
    const-wide v22, 0xffffffffffffffL

    .line 88
    .line 89
    .line 90
    .line 91
    .line 92
    and-long v7, v7, v22

    .line 93
    .line 94
    :cond_0
    invoke-virtual {v3, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v0}, La3;->b()I

    .line 98
    .line 99
    .line 100
    move-result v4

    .line 101
    const-wide v7, -0x5acffffffc05L

    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    invoke-static {v7, v8, v9}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v7

    .line 110
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 111
    .line 112
    .line 113
    move-result-object v8

    .line 114
    filled-new-array {v8}, [Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object v8

    .line 118
    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v7

    .line 122
    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    const-wide v7, -0x5ad7fffffc05L

    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    invoke-static {v7, v8, v9}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v5

    .line 137
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 138
    .line 139
    .line 140
    move-result-object v7

    .line 141
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 142
    .line 143
    .line 144
    move-result-object v8

    .line 145
    filled-new-array {v7, v8}, [Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object v7

    .line 149
    invoke-static {v5, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v5

    .line 153
    invoke-virtual {v1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 154
    .line 155
    .line 156
    new-instance v5, Ljava/lang/StringBuilder;

    .line 157
    .line 158
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 159
    .line 160
    .line 161
    const-wide v7, -0x5af3fffffc05L

    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    invoke-static {v7, v8, v9}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v7

    .line 170
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 171
    .line 172
    .line 173
    move-result-object v8

    .line 174
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 175
    .line 176
    .line 177
    move-result-object v10

    .line 178
    filled-new-array {v8, v10}, [Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    move-result-object v8

    .line 182
    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v7

    .line 186
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    .line 188
    .line 189
    const-wide v7, -0x5b23fffffc05L

    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    invoke-static {v7, v8, v9}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v7

    .line 198
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    cmp-long v7, v14, v20

    .line 202
    .line 203
    const/4 v8, 0x1

    .line 204
    if-nez v7, :cond_1

    .line 205
    .line 206
    move v7, v8

    .line 207
    goto :goto_1

    .line 208
    :cond_1
    const/4 v7, 0x0

    .line 209
    :goto_1
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 210
    .line 211
    .line 212
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object v5

    .line 216
    invoke-virtual {v1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 217
    .line 218
    .line 219
    new-instance v5, Ljava/lang/StringBuilder;

    .line 220
    .line 221
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 222
    .line 223
    .line 224
    const-wide v10, -0x5b28fffffc05L

    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    invoke-static {v10, v11, v9}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v7

    .line 233
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 234
    .line 235
    .line 236
    move-result-object v10

    .line 237
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 238
    .line 239
    .line 240
    move-result-object v11

    .line 241
    filled-new-array {v10, v11}, [Ljava/lang/Object;

    .line 242
    .line 243
    .line 244
    move-result-object v10

    .line 245
    invoke-static {v7, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v7

    .line 249
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    .line 251
    .line 252
    const-wide v10, -0x5b5afffffc05L

    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    invoke-static {v10, v11, v9}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    move-result-object v7

    .line 261
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 262
    .line 263
    .line 264
    if-ne v6, v4, :cond_2

    .line 265
    .line 266
    move v4, v8

    .line 267
    goto :goto_2

    .line 268
    :cond_2
    const/4 v4, 0x0

    .line 269
    :goto_2
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 270
    .line 271
    .line 272
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 273
    .line 274
    .line 275
    move-result-object v4

    .line 276
    invoke-virtual {v1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 277
    .line 278
    .line 279
    move v7, v8

    .line 280
    move-wide/from16 v4, v18

    .line 281
    .line 282
    goto/16 :goto_0

    .line 283
    .line 284
    :catchall_0
    move-exception v0

    .line 285
    goto :goto_3

    .line 286
    :cond_3
    if-nez v7, :cond_4

    .line 287
    .line 288
    const-wide v4, -0x5b5ffffffc05L

    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    invoke-static {v4, v5, v9}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object v0

    .line 297
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 298
    .line 299
    .line 300
    :cond_4
    :try_start_2
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 301
    .line 302
    .line 303
    return-void

    .line 304
    :goto_3
    :try_start_3
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 305
    .line 306
    .line 307
    :try_start_4
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 308
    .line 309
    .line 310
    :catch_0
    return-void

    .line 311
    :catchall_1
    move-exception v0

    .line 312
    :try_start_5
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    .line 313
    .line 314
    .line 315
    :catch_1
    throw v0
.end method

.method public b()I
    .locals 2

    .line 1
    const/4 v0, 0x4

    .line 2
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, La3;->b:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Ljava/io/RandomAccessFile;

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-virtual {p0, v1}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    return p0
.end method

.method public c()J
    .locals 3

    .line 1
    iget-boolean v0, p0, La3;->a:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/16 v1, 0x8

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const/4 v1, 0x4

    .line 9
    :goto_0
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 14
    .line 15
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 16
    .line 17
    .line 18
    iget-object p0, p0, La3;->b:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p0, Ljava/io/RandomAccessFile;

    .line 21
    .line 22
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    invoke-virtual {p0, v2}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 27
    .line 28
    .line 29
    if-eqz v0, :cond_1

    .line 30
    .line 31
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getLong()J

    .line 32
    .line 33
    .line 34
    move-result-wide v0

    .line 35
    return-wide v0

    .line 36
    :cond_1
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    invoke-static {p0}, Ljava/lang/Integer;->toUnsignedLong(I)J

    .line 41
    .line 42
    .line 43
    move-result-wide v0

    .line 44
    return-wide v0
.end method

.method public d(J)J
    .locals 2

    .line 1
    iget-boolean v0, p0, La3;->a:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const-wide v0, 0xffffffffffffffL

    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    and-long/2addr p1, v0

    .line 11
    :cond_0
    iget-object v0, p0, La3;->b:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Ljava/io/RandomAccessFile;

    .line 14
    .line 15
    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0}, La3;->c()J

    .line 19
    .line 20
    .line 21
    move-result-wide p0

    .line 22
    return-wide p0
.end method

.method public e(Lo4;Li0;Lx2;)[[Lt2;
    .locals 11

    .line 1
    invoke-virtual {p1}, Lo4;->x()[Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Lx0;

    .line 6
    .line 7
    const/4 v2, 0x4

    .line 8
    invoke-direct {v1, v2}, Lx0;-><init>(B)V

    .line 9
    .line 10
    .line 11
    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 12
    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    aget-object v2, v0, v1

    .line 16
    .line 17
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    const/4 v3, 0x2

    .line 22
    const/4 v4, 0x1

    .line 23
    if-ne v2, v3, :cond_0

    .line 24
    .line 25
    move v2, v4

    .line 26
    goto :goto_0

    .line 27
    :cond_0
    move v2, v1

    .line 28
    :goto_0
    const-string v3, ""

    .line 29
    .line 30
    if-lez v2, :cond_1

    .line 31
    .line 32
    aget-object v5, v0, v1

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_1
    move-object v5, v3

    .line 36
    :goto_1
    if-lez v2, :cond_2

    .line 37
    .line 38
    array-length v6, v0

    .line 39
    if-le v6, v4, :cond_2

    .line 40
    .line 41
    const-string v6, ","

    .line 42
    .line 43
    goto :goto_2

    .line 44
    :cond_2
    move-object v6, v3

    .line 45
    :goto_2
    iput-object v6, p0, La3;->c:Ljava/lang/Object;

    .line 46
    .line 47
    iget-boolean v6, p1, Lo4;->U:Z

    .line 48
    .line 49
    if-eqz v6, :cond_4

    .line 50
    .line 51
    iget-object v6, p1, Lt3;->j:Lw3;

    .line 52
    .line 53
    iget-object v6, v6, Lw3;->A:Ls5;

    .line 54
    .line 55
    if-lez v2, :cond_3

    .line 56
    .line 57
    invoke-virtual {v6, v5}, Ls5;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v5

    .line 61
    :cond_3
    move v7, v1

    .line 62
    :goto_3
    array-length v8, v0

    .line 63
    if-ge v7, v8, :cond_4

    .line 64
    .line 65
    aget-object v8, v0, v7

    .line 66
    .line 67
    invoke-virtual {v6, v8}, Ls5;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v8

    .line 71
    aput-object v8, v0, v7

    .line 72
    .line 73
    add-int/lit8 v7, v7, 0x1

    .line 74
    .line 75
    goto :goto_3

    .line 76
    :cond_4
    array-length v6, v0

    .line 77
    sub-int/2addr v6, v2

    .line 78
    new-instance v7, Ljava/lang/StringBuilder;

    .line 79
    .line 80
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 81
    .line 82
    .line 83
    move v8, v2

    .line 84
    :goto_4
    add-int v9, v2, v6

    .line 85
    .line 86
    if-ge v8, v9, :cond_6

    .line 87
    .line 88
    if-le v8, v2, :cond_5

    .line 89
    .line 90
    const-string v9, ", "

    .line 91
    .line 92
    goto :goto_5

    .line 93
    :cond_5
    move-object v9, v3

    .line 94
    :goto_5
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    aget-object v9, v0, v8

    .line 98
    .line 99
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    add-int/lit8 v8, v8, 0x1

    .line 103
    .line 104
    goto :goto_4

    .line 105
    :cond_6
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    iget-object v2, p3, Lx2;->g:Lu2;

    .line 110
    .line 111
    iget-object v6, p3, Lx2;->g:Lu2;

    .line 112
    .line 113
    iget-object v7, p3, Lx2;->b:Ljava/util/List;

    .line 114
    .line 115
    iget-object v8, p3, Lx2;->d:Ljava/util/List;

    .line 116
    .line 117
    invoke-virtual {p2, p1, v2, v8}, Li0;->c(Lt3;Lu2;Ljava/util/List;)Lt2;

    .line 118
    .line 119
    .line 120
    move-result-object v2

    .line 121
    iget v8, v2, Lt2;->c:I

    .line 122
    .line 123
    if-lez v8, :cond_7

    .line 124
    .line 125
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 126
    .line 127
    .line 128
    move-result v8

    .line 129
    if-nez v8, :cond_7

    .line 130
    .line 131
    iget-object p2, p2, Li0;->a:Ljava/lang/Object;

    .line 132
    .line 133
    check-cast p2, Lw3;

    .line 134
    .line 135
    iget-object p2, p2, Lw3;->o:Lp4;

    .line 136
    .line 137
    invoke-virtual {p2}, Lp4;->a()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object p2

    .line 141
    iput-object p2, p0, La3;->c:Ljava/lang/Object;

    .line 142
    .line 143
    iget-object p2, v2, Lt2;->d:Ljava/lang/StringBuilder;

    .line 144
    .line 145
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object p2

    .line 149
    iget v8, v2, Lt2;->b:I

    .line 150
    .line 151
    iget v9, v2, Lt2;->c:I

    .line 152
    .line 153
    add-int/2addr v9, v8

    .line 154
    invoke-virtual {p2, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object p2

    .line 158
    iget-object v8, p0, La3;->c:Ljava/lang/Object;

    .line 159
    .line 160
    check-cast v8, Ljava/lang/String;

    .line 161
    .line 162
    invoke-virtual {p2, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 163
    .line 164
    .line 165
    move-result p2

    .line 166
    invoke-virtual {v2, v1, p2}, Lt2;->e(II)Lt2;

    .line 167
    .line 168
    .line 169
    move-result-object v8

    .line 170
    iget-object v9, p0, La3;->c:Ljava/lang/Object;

    .line 171
    .line 172
    check-cast v9, Ljava/lang/String;

    .line 173
    .line 174
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 175
    .line 176
    .line 177
    move-result v9

    .line 178
    add-int/2addr v9, p2

    .line 179
    iget p2, v2, Lt2;->c:I

    .line 180
    .line 181
    invoke-virtual {v2, v9, p2}, Lt2;->e(II)Lt2;

    .line 182
    .line 183
    .line 184
    move-result-object p2

    .line 185
    invoke-virtual {v8, p2}, Lt2;->a(Lt2;)Lt2;

    .line 186
    .line 187
    .line 188
    move-result-object v2

    .line 189
    :cond_7
    invoke-virtual {p3, v0, v7}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    .line 190
    .line 191
    .line 192
    move-result-object p2

    .line 193
    invoke-virtual {p2, v2}, Lt2;->a(Lt2;)Lt2;

    .line 194
    .line 195
    .line 196
    move-result-object p2

    .line 197
    iget-boolean v0, p1, Lt3;->n:Z

    .line 198
    .line 199
    if-nez v0, :cond_8

    .line 200
    .line 201
    invoke-virtual {p1}, Lt3;->r()Z

    .line 202
    .line 203
    .line 204
    move-result v0

    .line 205
    if-eqz v0, :cond_8

    .line 206
    .line 207
    iget-object v0, p0, La3;->b:Ljava/lang/Object;

    .line 208
    .line 209
    move-object v3, v0

    .line 210
    check-cast v3, Ljava/lang/String;

    .line 211
    .line 212
    :cond_8
    sget-object v0, Lu2;->d:Lt2;

    .line 213
    .line 214
    iget-boolean v2, p0, La3;->a:Z

    .line 215
    .line 216
    invoke-virtual {p1, v2}, Lo4;->m(Z)Z

    .line 217
    .line 218
    .line 219
    move-result v2

    .line 220
    new-array v8, v4, [Z

    .line 221
    .line 222
    aput-boolean v2, v8, v1

    .line 223
    .line 224
    new-instance v2, Ljava/util/ArrayList;

    .line 225
    .line 226
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 227
    .line 228
    .line 229
    invoke-virtual {p1}, Lt3;->f()[Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v9

    .line 233
    invoke-static {p3, p1, v9, v8}, Lh3;->e(Lx2;Lt3;[Ljava/lang/String;[Z)[Lt2;

    .line 234
    .line 235
    .line 236
    move-result-object v10

    .line 237
    invoke-virtual {p3, v3, v7}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    .line 238
    .line 239
    .line 240
    move-result-object v3

    .line 241
    invoke-virtual {p3, v5, v7}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    .line 242
    .line 243
    .line 244
    move-result-object v5

    .line 245
    new-instance v7, Lt2;

    .line 246
    .line 247
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 248
    .line 249
    .line 250
    iget-object p0, p0, La3;->c:Ljava/lang/Object;

    .line 251
    .line 252
    check-cast p0, Ljava/lang/String;

    .line 253
    .line 254
    invoke-direct {v7, v6, p0, p3}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 255
    .line 256
    .line 257
    aget-object p0, v10, v1

    .line 258
    .line 259
    filled-new-array {v3, v5, v7, p2, p0}, [Lt2;

    .line 260
    .line 261
    .line 262
    move-result-object p0

    .line 263
    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 264
    .line 265
    .line 266
    move p0, v4

    .line 267
    :goto_6
    array-length p2, v10

    .line 268
    if-ge p0, p2, :cond_9

    .line 269
    .line 270
    aget-object p2, v10, p0

    .line 271
    .line 272
    filled-new-array {v0, v0, v0, v0, p2}, [Lt2;

    .line 273
    .line 274
    .line 275
    move-result-object p2

    .line 276
    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 277
    .line 278
    .line 279
    add-int/lit8 p0, p0, 0x1

    .line 280
    .line 281
    goto :goto_6

    .line 282
    :cond_9
    move p0, v4

    .line 283
    :goto_7
    array-length p2, v9

    .line 284
    if-ge p0, p2, :cond_b

    .line 285
    .line 286
    new-instance p2, Lt2;

    .line 287
    .line 288
    aget-object v3, v9, p0

    .line 289
    .line 290
    invoke-direct {p2, v6, v3, p3}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 291
    .line 292
    .line 293
    invoke-virtual {p2}, Lt2;->d()[Lt2;

    .line 294
    .line 295
    .line 296
    move-result-object p2

    .line 297
    array-length v3, p2

    .line 298
    move v5, v1

    .line 299
    :goto_8
    if-ge v5, v3, :cond_a

    .line 300
    .line 301
    aget-object v7, p2, v5

    .line 302
    .line 303
    filled-new-array {v0, v0, v0, v0, v7}, [Lt2;

    .line 304
    .line 305
    .line 306
    move-result-object v7

    .line 307
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 308
    .line 309
    .line 310
    add-int/lit8 v5, v5, 0x1

    .line 311
    .line 312
    goto :goto_8

    .line 313
    :cond_a
    add-int/lit8 p0, p0, 0x1

    .line 314
    .line 315
    goto :goto_7

    .line 316
    :cond_b
    aget-boolean p0, v8, v1

    .line 317
    .line 318
    if-eqz p0, :cond_c

    .line 319
    .line 320
    sget-object p0, Lu2;->d:Lt2;

    .line 321
    .line 322
    new-instance p2, Lt2;

    .line 323
    .line 324
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 325
    .line 326
    .line 327
    invoke-virtual {p1, v4}, Lt3;->c(Z)Ljava/lang/String;

    .line 328
    .line 329
    .line 330
    move-result-object p1

    .line 331
    const-string v0, "  Default: "

    .line 332
    .line 333
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 334
    .line 335
    .line 336
    move-result-object p1

    .line 337
    invoke-direct {p2, v6, p1, p3}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 338
    .line 339
    .line 340
    filled-new-array {p0, p0, p0, p0, p2}, [Lt2;

    .line 341
    .line 342
    .line 343
    move-result-object p0

    .line 344
    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 345
    .line 346
    .line 347
    :cond_c
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 348
    .line 349
    .line 350
    move-result p0

    .line 351
    new-array p0, p0, [[Lt2;

    .line 352
    .line 353
    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 354
    .line 355
    .line 356
    move-result-object p0

    .line 357
    check-cast p0, [[Lt2;

    .line 358
    .line 359
    return-object p0
.end method
