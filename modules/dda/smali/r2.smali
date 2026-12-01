.class public final enum Lr2;
.super Ljava/lang/Enum;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Lp2;


# static fields
.field public static final enum c:Lr2;

.field public static final enum d:Lr2;

.field public static final enum e:Lr2;

.field public static final enum f:Lr2;

.field public static final enum g:Lr2;

.field public static final synthetic h:[Lr2;


# instance fields
.field public final a:B

.field public final b:B


# direct methods
.method static constructor <clinit>()V
    .locals 28

    .line 1
    new-instance v1, Lr2;

    .line 2
    .line 3
    const-string v0, "reset"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v1, v0, v2, v2, v2}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 7
    .line 8
    .line 9
    sput-object v1, Lr2;->c:Lr2;

    .line 10
    .line 11
    new-instance v2, Lr2;

    .line 12
    .line 13
    const-string v0, "bold"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    const/16 v4, 0x15

    .line 17
    .line 18
    invoke-direct {v2, v0, v3, v3, v4}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 19
    .line 20
    .line 21
    sput-object v2, Lr2;->d:Lr2;

    .line 22
    .line 23
    new-instance v3, Lr2;

    .line 24
    .line 25
    const-string v0, "faint"

    .line 26
    .line 27
    const/4 v5, 0x2

    .line 28
    const/16 v6, 0x16

    .line 29
    .line 30
    invoke-direct {v3, v0, v5, v5, v6}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 31
    .line 32
    .line 33
    new-instance v0, Lr2;

    .line 34
    .line 35
    const/4 v5, 0x3

    .line 36
    const/16 v7, 0x17

    .line 37
    .line 38
    const-string v8, "italic"

    .line 39
    .line 40
    invoke-direct {v0, v8, v5, v5, v7}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 41
    .line 42
    .line 43
    sput-object v0, Lr2;->e:Lr2;

    .line 44
    .line 45
    new-instance v5, Lr2;

    .line 46
    .line 47
    const/4 v7, 0x4

    .line 48
    const/16 v8, 0x18

    .line 49
    .line 50
    const-string v9, "underline"

    .line 51
    .line 52
    invoke-direct {v5, v9, v7, v7, v8}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 53
    .line 54
    .line 55
    new-instance v7, Lr2;

    .line 56
    .line 57
    const/4 v8, 0x5

    .line 58
    const/16 v9, 0x19

    .line 59
    .line 60
    const-string v10, "blink"

    .line 61
    .line 62
    invoke-direct {v7, v10, v8, v8, v9}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 63
    .line 64
    .line 65
    move-object v8, v7

    .line 66
    new-instance v7, Lr2;

    .line 67
    .line 68
    const/16 v9, 0x1b

    .line 69
    .line 70
    const-string v10, "reverse"

    .line 71
    .line 72
    const/4 v11, 0x6

    .line 73
    const/4 v12, 0x7

    .line 74
    invoke-direct {v7, v10, v11, v12, v9}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 75
    .line 76
    .line 77
    move-object v9, v8

    .line 78
    new-instance v8, Lr2;

    .line 79
    .line 80
    const-string v10, "fg_black"

    .line 81
    .line 82
    const/16 v11, 0x1e

    .line 83
    .line 84
    const/16 v13, 0x27

    .line 85
    .line 86
    invoke-direct {v8, v10, v12, v11, v13}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 87
    .line 88
    .line 89
    move-object v10, v9

    .line 90
    new-instance v9, Lr2;

    .line 91
    .line 92
    const/16 v11, 0x8

    .line 93
    .line 94
    const/16 v12, 0x1f

    .line 95
    .line 96
    const-string v14, "fg_red"

    .line 97
    .line 98
    invoke-direct {v9, v14, v11, v12, v13}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 99
    .line 100
    .line 101
    sput-object v9, Lr2;->f:Lr2;

    .line 102
    .line 103
    move-object v11, v10

    .line 104
    new-instance v10, Lr2;

    .line 105
    .line 106
    const/16 v12, 0x9

    .line 107
    .line 108
    const/16 v14, 0x20

    .line 109
    .line 110
    const-string v15, "fg_green"

    .line 111
    .line 112
    invoke-direct {v10, v15, v12, v14, v13}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 113
    .line 114
    .line 115
    move-object v12, v11

    .line 116
    new-instance v11, Lr2;

    .line 117
    .line 118
    const/16 v14, 0xa

    .line 119
    .line 120
    const/16 v15, 0x21

    .line 121
    .line 122
    const-string v6, "fg_yellow"

    .line 123
    .line 124
    invoke-direct {v11, v6, v14, v15, v13}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 125
    .line 126
    .line 127
    sput-object v11, Lr2;->g:Lr2;

    .line 128
    .line 129
    move-object v6, v12

    .line 130
    new-instance v12, Lr2;

    .line 131
    .line 132
    const/16 v14, 0xb

    .line 133
    .line 134
    const/16 v15, 0x22

    .line 135
    .line 136
    const-string v4, "fg_blue"

    .line 137
    .line 138
    invoke-direct {v12, v4, v14, v15, v13}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 139
    .line 140
    .line 141
    new-instance v4, Lr2;

    .line 142
    .line 143
    const/16 v14, 0xc

    .line 144
    .line 145
    const/16 v15, 0x23

    .line 146
    .line 147
    move-object/from16 v18, v0

    .line 148
    .line 149
    const-string v0, "fg_magenta"

    .line 150
    .line 151
    invoke-direct {v4, v0, v14, v15, v13}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 152
    .line 153
    .line 154
    new-instance v14, Lr2;

    .line 155
    .line 156
    const/16 v0, 0xd

    .line 157
    .line 158
    const/16 v15, 0x24

    .line 159
    .line 160
    move-object/from16 v19, v1

    .line 161
    .line 162
    const-string v1, "fg_cyan"

    .line 163
    .line 164
    invoke-direct {v14, v1, v0, v15, v13}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 165
    .line 166
    .line 167
    new-instance v15, Lr2;

    .line 168
    .line 169
    const/16 v0, 0xe

    .line 170
    .line 171
    const/16 v1, 0x25

    .line 172
    .line 173
    move-object/from16 v20, v2

    .line 174
    .line 175
    const-string v2, "fg_white"

    .line 176
    .line 177
    invoke-direct {v15, v2, v0, v1, v13}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 178
    .line 179
    .line 180
    new-instance v0, Lr2;

    .line 181
    .line 182
    const-string v1, "bg_black"

    .line 183
    .line 184
    const/16 v2, 0xf

    .line 185
    .line 186
    const/16 v13, 0x28

    .line 187
    .line 188
    move-object/from16 v21, v3

    .line 189
    .line 190
    const/16 v3, 0x31

    .line 191
    .line 192
    invoke-direct {v0, v1, v2, v13, v3}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 193
    .line 194
    .line 195
    new-instance v1, Lr2;

    .line 196
    .line 197
    const/16 v2, 0x10

    .line 198
    .line 199
    const/16 v13, 0x29

    .line 200
    .line 201
    move-object/from16 v22, v0

    .line 202
    .line 203
    const-string v0, "bg_red"

    .line 204
    .line 205
    invoke-direct {v1, v0, v2, v13, v3}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 206
    .line 207
    .line 208
    new-instance v0, Lr2;

    .line 209
    .line 210
    const/16 v2, 0x11

    .line 211
    .line 212
    const/16 v13, 0x2a

    .line 213
    .line 214
    move-object/from16 v23, v1

    .line 215
    .line 216
    const-string v1, "bg_green"

    .line 217
    .line 218
    invoke-direct {v0, v1, v2, v13, v3}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 219
    .line 220
    .line 221
    new-instance v1, Lr2;

    .line 222
    .line 223
    const/16 v2, 0x12

    .line 224
    .line 225
    const/16 v13, 0x2b

    .line 226
    .line 227
    move-object/from16 v24, v0

    .line 228
    .line 229
    const-string v0, "bg_yellow"

    .line 230
    .line 231
    invoke-direct {v1, v0, v2, v13, v3}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 232
    .line 233
    .line 234
    new-instance v0, Lr2;

    .line 235
    .line 236
    const/16 v2, 0x13

    .line 237
    .line 238
    const/16 v13, 0x2c

    .line 239
    .line 240
    move-object/from16 v25, v1

    .line 241
    .line 242
    const-string v1, "bg_blue"

    .line 243
    .line 244
    invoke-direct {v0, v1, v2, v13, v3}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 245
    .line 246
    .line 247
    new-instance v1, Lr2;

    .line 248
    .line 249
    const/16 v2, 0x14

    .line 250
    .line 251
    const/16 v13, 0x2d

    .line 252
    .line 253
    move-object/from16 v26, v0

    .line 254
    .line 255
    const-string v0, "bg_magenta"

    .line 256
    .line 257
    invoke-direct {v1, v0, v2, v13, v3}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 258
    .line 259
    .line 260
    new-instance v0, Lr2;

    .line 261
    .line 262
    const-string v2, "bg_cyan"

    .line 263
    .line 264
    const/16 v13, 0x2e

    .line 265
    .line 266
    move-object/from16 v27, v1

    .line 267
    .line 268
    const/16 v1, 0x15

    .line 269
    .line 270
    invoke-direct {v0, v2, v1, v13, v3}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 271
    .line 272
    .line 273
    new-instance v1, Lr2;

    .line 274
    .line 275
    const-string v2, "bg_white"

    .line 276
    .line 277
    const/16 v13, 0x2f

    .line 278
    .line 279
    move-object/from16 v17, v0

    .line 280
    .line 281
    const/16 v0, 0x16

    .line 282
    .line 283
    invoke-direct {v1, v2, v0, v13, v3}, Lr2;-><init>(Ljava/lang/String;III)V

    .line 284
    .line 285
    .line 286
    move-object v13, v4

    .line 287
    move-object/from16 v4, v18

    .line 288
    .line 289
    move-object/from16 v2, v20

    .line 290
    .line 291
    move-object/from16 v3, v21

    .line 292
    .line 293
    move-object/from16 v16, v22

    .line 294
    .line 295
    move-object/from16 v18, v24

    .line 296
    .line 297
    move-object/from16 v20, v26

    .line 298
    .line 299
    move-object/from16 v21, v27

    .line 300
    .line 301
    move-object/from16 v22, v17

    .line 302
    .line 303
    move-object/from16 v17, v23

    .line 304
    .line 305
    move-object/from16 v23, v1

    .line 306
    .line 307
    move-object/from16 v1, v19

    .line 308
    .line 309
    move-object/from16 v19, v25

    .line 310
    .line 311
    filled-new-array/range {v1 .. v23}, [Lr2;

    .line 312
    .line 313
    .line 314
    move-result-object v0

    .line 315
    sput-object v0, Lr2;->h:[Lr2;

    .line 316
    .line 317
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;III)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput-byte p3, p0, Lr2;->a:B

    .line 5
    .line 6
    iput-byte p4, p0, Lr2;->b:B

    .line 7
    .line 8
    return-void
.end method

.method public static c(Ljava/lang/String;)Lp2;
    .locals 3

    .line 1
    const-class v0, Lr2;

    .line 2
    .line 3
    const-string v1, "fg_"

    .line 4
    .line 5
    :try_start_0
    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 6
    .line 7
    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    invoke-static {v0, v2}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    check-cast v2, Lr2;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 16
    .line 17
    return-object v2

    .line 18
    :catch_0
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    .line 19
    .line 20
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 24
    .line 25
    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-static {v0, v1}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    check-cast v0, Lr2;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 41
    .line 42
    return-object v0

    .line 43
    :catch_1
    new-instance v0, Lq2;

    .line 44
    .line 45
    const/4 v1, 0x1

    .line 46
    invoke-direct {v0, p0, v1}, Lq2;-><init>(Ljava/lang/String;Z)V

    .line 47
    .line 48
    .line 49
    return-object v0
.end method

.method public static d(Ljava/lang/String;)[Lp2;
    .locals 9

    .line 1
    const-class v0, Lr2;

    .line 2
    .line 3
    const-string v1, ","

    .line 4
    .line 5
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    array-length v1, p0

    .line 10
    new-array v1, v1, [Lp2;

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    move v3, v2

    .line 14
    :goto_0
    array-length v4, p0

    .line 15
    if-ge v3, v4, :cond_4

    .line 16
    .line 17
    aget-object v4, p0, v3

    .line 18
    .line 19
    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 20
    .line 21
    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    const-string v6, "fg("

    .line 26
    .line 27
    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    const/4 v6, 0x3

    .line 32
    const/16 v7, 0x29

    .line 33
    .line 34
    if-eqz v4, :cond_1

    .line 35
    .line 36
    aget-object v4, p0, v3

    .line 37
    .line 38
    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(I)I

    .line 39
    .line 40
    .line 41
    move-result v4

    .line 42
    aget-object v5, p0, v3

    .line 43
    .line 44
    if-gez v4, :cond_0

    .line 45
    .line 46
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 47
    .line 48
    .line 49
    move-result v4

    .line 50
    :cond_0
    invoke-virtual {v5, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    invoke-static {v4}, Lr2;->c(Ljava/lang/String;)Lp2;

    .line 55
    .line 56
    .line 57
    move-result-object v4

    .line 58
    aput-object v4, v1, v3

    .line 59
    .line 60
    goto :goto_2

    .line 61
    :cond_1
    aget-object v4, p0, v3

    .line 62
    .line 63
    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v4

    .line 67
    const-string v8, "bg("

    .line 68
    .line 69
    invoke-virtual {v4, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 70
    .line 71
    .line 72
    move-result v4

    .line 73
    if-eqz v4, :cond_3

    .line 74
    .line 75
    aget-object v4, p0, v3

    .line 76
    .line 77
    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(I)I

    .line 78
    .line 79
    .line 80
    move-result v4

    .line 81
    aget-object v7, p0, v3

    .line 82
    .line 83
    if-gez v4, :cond_2

    .line 84
    .line 85
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 86
    .line 87
    .line 88
    move-result v4

    .line 89
    :cond_2
    invoke-virtual {v7, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v4

    .line 93
    const-string v6, "bg_"

    .line 94
    .line 95
    :try_start_0
    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v5

    .line 99
    invoke-static {v0, v5}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 100
    .line 101
    .line 102
    move-result-object v5

    .line 103
    check-cast v5, Lr2;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    .line 105
    goto :goto_1

    .line 106
    :catch_0
    :try_start_1
    new-instance v5, Ljava/lang/StringBuilder;

    .line 107
    .line 108
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    sget-object v6, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 112
    .line 113
    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v6

    .line 117
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    .line 119
    .line 120
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v5

    .line 124
    invoke-static {v0, v5}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 125
    .line 126
    .line 127
    move-result-object v5

    .line 128
    check-cast v5, Lr2;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 129
    .line 130
    goto :goto_1

    .line 131
    :catch_1
    new-instance v5, Lq2;

    .line 132
    .line 133
    invoke-direct {v5, v4, v2}, Lq2;-><init>(Ljava/lang/String;Z)V

    .line 134
    .line 135
    .line 136
    :goto_1
    aput-object v5, v1, v3

    .line 137
    .line 138
    goto :goto_2

    .line 139
    :cond_3
    aget-object v4, p0, v3

    .line 140
    .line 141
    invoke-static {v4}, Lr2;->c(Ljava/lang/String;)Lp2;

    .line 142
    .line 143
    .line 144
    move-result-object v4

    .line 145
    aput-object v4, v1, v3

    .line 146
    .line 147
    :goto_2
    add-int/lit8 v3, v3, 0x1

    .line 148
    .line 149
    goto/16 :goto_0

    .line 150
    .line 151
    :cond_4
    return-object v1
.end method

.method public static values()[Lr2;
    .locals 1

    .line 1
    sget-object v0, Lr2;->h:[Lr2;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lr2;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lr2;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "\u001b["

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-byte p0, p0, Lr2;->b:B

    .line 9
    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string p0, "m"

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0
.end method

.method public final b()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "\u001b["

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-byte p0, p0, Lr2;->a:B

    .line 9
    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string p0, "m"

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0
.end method
