.class public final Lt4;
.super Lt3;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public Q:Lr5;

.field public R:Lr5;

.field public final S:Lr5;


# direct methods
.method public constructor <init>(Ls4;)V
    .locals 1

    .line 1
    invoke-direct {p0, p1}, Lt3;-><init>(Ls3;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Ls4;->L:Lr5;

    .line 5
    .line 6
    if-nez v0, :cond_1

    .line 7
    .line 8
    iget-object v0, p0, Lt3;->t:Lu4;

    .line 9
    .line 10
    iget-object v0, v0, Lu4;->a:Ljava/lang/Class;

    .line 11
    .line 12
    invoke-static {v0}, Lz5;->i(Ljava/lang/Class;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-eqz v0, :cond_0

    .line 17
    .line 18
    const-string v0, "*"

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const-string v0, "0+"

    .line 22
    .line 23
    :goto_0
    invoke-static {v0}, Lr5;->l(Ljava/lang/String;)Lr5;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    iput-object v0, p0, Lt4;->Q:Lr5;

    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_1
    iput-object v0, p0, Lt4;->Q:Lr5;

    .line 31
    .line 32
    :goto_1
    iget-object p1, p1, Ls4;->K:Lr5;

    .line 33
    .line 34
    iput-object p1, p0, Lt4;->S:Lr5;

    .line 35
    .line 36
    if-nez p1, :cond_2

    .line 37
    .line 38
    iget-object p1, p0, Lt3;->K:Lr5;

    .line 39
    .line 40
    invoke-static {p1, v0}, Lr5;->g(Lr5;Lr5;)Lr5;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    :cond_2
    iput-object p1, p0, Lt4;->R:Lr5;

    .line 45
    .line 46
    iget-object p1, p0, Lt3;->N:Ljava/lang/String;

    .line 47
    .line 48
    if-nez p1, :cond_3

    .line 49
    .line 50
    new-instance p1, Ljava/lang/StringBuilder;

    .line 51
    .line 52
    const-string v0, "positional parameter["

    .line 53
    .line 54
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    iget-object v0, p0, Lt4;->Q:Lr5;

    .line 58
    .line 59
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    const-string v0, "]"

    .line 63
    .line 64
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    iput-object p1, p0, Lt3;->N:Ljava/lang/String;

    .line 72
    .line 73
    :cond_3
    return-void
.end method

.method public static v(Lv4;Lk2;)Ls4;
    .locals 6

    .line 1
    new-instance v0, Ls4;

    .line 2
    .line 3
    const-class v1, Li5;

    .line 4
    .line 5
    iget-object v2, p0, Lv4;->a:Ljava/lang/reflect/AccessibleObject;

    .line 6
    .line 7
    invoke-virtual {v2, v1}, Ljava/lang/reflect/AccessibleObject;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    check-cast v1, Li5;

    .line 12
    .line 13
    invoke-direct {v0, p0}, Ls3;-><init>(Lv4;)V

    .line 14
    .line 15
    .line 16
    invoke-static {p0}, Lr5;->f(Lv4;)Lr5;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    iput-object v2, v0, Ls3;->b:Lr5;

    .line 21
    .line 22
    iget v2, v2, Lr5;->a:I

    .line 23
    .line 24
    const/4 v3, 0x0

    .line 25
    if-lez v2, :cond_0

    .line 26
    .line 27
    const/4 v2, 0x1

    .line 28
    goto :goto_0

    .line 29
    :cond_0
    move v2, v3

    .line 30
    :goto_0
    iput-boolean v2, v0, Ls3;->e:Z

    .line 31
    .line 32
    const/4 v2, 0x0

    .line 33
    if-nez v1, :cond_1

    .line 34
    .line 35
    invoke-static {v2, p0}, Ls3;->a(Ljava/lang/String;Lv4;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    iput-object p1, v0, Ls3;->j:Ljava/lang/String;

    .line 40
    .line 41
    goto/16 :goto_5

    .line 42
    .line 43
    :cond_1
    invoke-interface {v1}, Li5;->paramLabel()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    invoke-static {v4, p0}, Ls3;->a(Ljava/lang/String;Lv4;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    iput-object v4, v0, Ls3;->j:Ljava/lang/String;

    .line 52
    .line 53
    invoke-interface {v1}, Li5;->hideParamSyntax()Z

    .line 54
    .line 55
    .line 56
    move-result v4

    .line 57
    iput-boolean v4, v0, Ls3;->k:Z

    .line 58
    .line 59
    invoke-interface {v1}, Li5;->interactive()Z

    .line 60
    .line 61
    .line 62
    move-result v4

    .line 63
    iput-boolean v4, v0, Ls3;->g:Z

    .line 64
    .line 65
    invoke-interface {v1}, Li5;->echo()Z

    .line 66
    .line 67
    .line 68
    move-result v4

    .line 69
    iput-boolean v4, v0, Ls3;->h:Z

    .line 70
    .line 71
    invoke-interface {v1}, Li5;->prompt()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v4

    .line 75
    iput-object v4, v0, Ls3;->i:Ljava/lang/String;

    .line 76
    .line 77
    invoke-interface {v1}, Li5;->description()[Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v4

    .line 81
    iput-object v4, v0, Ls3;->c:[Ljava/lang/String;

    .line 82
    .line 83
    invoke-interface {v1}, Li5;->descriptionKey()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v4

    .line 87
    iput-object v4, v0, Ls3;->d:Ljava/lang/String;

    .line 88
    .line 89
    invoke-interface {v1}, Li5;->split()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v4

    .line 93
    iput-object v4, v0, Ls3;->l:Ljava/lang/String;

    .line 94
    .line 95
    invoke-interface {v1}, Li5;->splitSynopsisLabel()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v4

    .line 99
    iput-object v4, v0, Ls3;->m:Ljava/lang/String;

    .line 100
    .line 101
    invoke-interface {v1}, Li5;->hidden()Z

    .line 102
    .line 103
    .line 104
    move-result v4

    .line 105
    iput-boolean v4, v0, Ls3;->n:Z

    .line 106
    .line 107
    invoke-interface {v1}, Li5;->defaultValue()Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v4

    .line 111
    const-string v5, "_NULL_"

    .line 112
    .line 113
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    move-result v4

    .line 117
    if-eqz v4, :cond_2

    .line 118
    .line 119
    move-object v4, v2

    .line 120
    goto :goto_1

    .line 121
    :cond_2
    invoke-interface {v1}, Li5;->defaultValue()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v4

    .line 125
    :goto_1
    iput-object v4, v0, Ls3;->u:Ljava/lang/String;

    .line 126
    .line 127
    invoke-interface {v1}, Li5;->mapFallbackValue()Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object v4

    .line 131
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    move-result v4

    .line 135
    if-eqz v4, :cond_3

    .line 136
    .line 137
    goto :goto_2

    .line 138
    :cond_3
    invoke-interface {v1}, Li5;->mapFallbackValue()Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v2

    .line 142
    :goto_2
    iput-object v2, v0, Ls3;->H:Ljava/lang/String;

    .line 143
    .line 144
    invoke-interface {v1}, Li5;->defaultValue()Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object v2

    .line 148
    iput-object v2, v0, Ls3;->I:Ljava/lang/String;

    .line 149
    .line 150
    invoke-interface {v1}, Li5;->mapFallbackValue()Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v2

    .line 154
    iput-object v2, v0, Ls3;->J:Ljava/lang/String;

    .line 155
    .line 156
    invoke-interface {v1}, Li5;->showDefaultValue()Lg3;

    .line 157
    .line 158
    .line 159
    move-result-object v2

    .line 160
    iput-object v2, v0, Ls3;->y:Lg3;

    .line 161
    .line 162
    invoke-interface {v1}, Li5;->scope()Lt5;

    .line 163
    .line 164
    .line 165
    move-result-object v2

    .line 166
    iput-object v2, v0, Ls3;->F:Lt5;

    .line 167
    .line 168
    iput-boolean v3, v0, Ls3;->p:Z

    .line 169
    .line 170
    if-eqz p1, :cond_8

    .line 171
    .line 172
    invoke-interface {v1}, Li5;->converter()[Ljava/lang/Class;

    .line 173
    .line 174
    .line 175
    move-result-object v2

    .line 176
    sget-object v4, Lk2;->a:Ljava/lang/Class;

    .line 177
    .line 178
    array-length v4, v2

    .line 179
    new-array v4, v4, [Lj3;

    .line 180
    .line 181
    :goto_3
    array-length v5, v2

    .line 182
    if-ge v3, v5, :cond_4

    .line 183
    .line 184
    aget-object v5, v2, v3

    .line 185
    .line 186
    invoke-static {p1, v5}, Lk2;->a(Lk2;Ljava/lang/Class;)Ljava/lang/Object;

    .line 187
    .line 188
    .line 189
    move-result-object v5

    .line 190
    check-cast v5, Lj3;

    .line 191
    .line 192
    aput-object v5, v4, v3

    .line 193
    .line 194
    add-int/lit8 v3, v3, 0x1

    .line 195
    .line 196
    goto :goto_3

    .line 197
    :cond_4
    iput-object v4, v0, Ls3;->t:[Lj3;

    .line 198
    .line 199
    const-class v2, La5;

    .line 200
    .line 201
    invoke-interface {v1}, Li5;->completionCandidates()Ljava/lang/Class;

    .line 202
    .line 203
    .line 204
    move-result-object v3

    .line 205
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 206
    .line 207
    .line 208
    move-result v2

    .line 209
    if-nez v2, :cond_5

    .line 210
    .line 211
    invoke-interface {v1}, Li5;->completionCandidates()Ljava/lang/Class;

    .line 212
    .line 213
    .line 214
    move-result-object v2

    .line 215
    invoke-static {p1, v2}, Lk2;->a(Lk2;Ljava/lang/Class;)Ljava/lang/Object;

    .line 216
    .line 217
    .line 218
    move-result-object v2

    .line 219
    check-cast v2, Ljava/lang/Iterable;

    .line 220
    .line 221
    iput-object v2, v0, Ls3;->z:Ljava/lang/Iterable;

    .line 222
    .line 223
    :cond_5
    const-class v2, Lf5;

    .line 224
    .line 225
    invoke-interface {v1}, Li5;->parameterConsumer()Ljava/lang/Class;

    .line 226
    .line 227
    .line 228
    move-result-object v3

    .line 229
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 230
    .line 231
    .line 232
    move-result v2

    .line 233
    if-nez v2, :cond_7

    .line 234
    .line 235
    invoke-interface {v1}, Li5;->parameterConsumer()Ljava/lang/Class;

    .line 236
    .line 237
    .line 238
    move-result-object v2

    .line 239
    invoke-static {p1, v2}, Lk2;->a(Lk2;Ljava/lang/Class;)Ljava/lang/Object;

    .line 240
    .line 241
    .line 242
    move-result-object v2

    .line 243
    if-nez v2, :cond_6

    .line 244
    .line 245
    goto :goto_4

    .line 246
    :cond_6
    new-instance p0, Ljava/lang/ClassCastException;

    .line 247
    .line 248
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 249
    .line 250
    .line 251
    throw p0

    .line 252
    :cond_7
    :goto_4
    const-class v2, Ld5;

    .line 253
    .line 254
    invoke-interface {v1}, Li5;->preprocessor()Ljava/lang/Class;

    .line 255
    .line 256
    .line 257
    move-result-object v3

    .line 258
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 259
    .line 260
    .line 261
    move-result v2

    .line 262
    if-nez v2, :cond_8

    .line 263
    .line 264
    invoke-interface {v1}, Li5;->preprocessor()Ljava/lang/Class;

    .line 265
    .line 266
    .line 267
    move-result-object v1

    .line 268
    invoke-static {p1, v1}, Lk2;->a(Lk2;Ljava/lang/Class;)Ljava/lang/Object;

    .line 269
    .line 270
    .line 271
    move-result-object p1

    .line 272
    check-cast p1, Ld5;

    .line 273
    .line 274
    iput-object p1, v0, Ls3;->A:Ld5;

    .line 275
    .line 276
    :cond_8
    :goto_5
    invoke-static {p0}, Lr5;->h(Lv4;)Lr5;

    .line 277
    .line 278
    .line 279
    move-result-object p1

    .line 280
    iput-object p1, v0, Ls4;->L:Lr5;

    .line 281
    .line 282
    invoke-static {p0}, Lr5;->f(Lv4;)Lr5;

    .line 283
    .line 284
    .line 285
    move-result-object p1

    .line 286
    iget-object v1, p0, Lv4;->c:Lu4;

    .line 287
    .line 288
    iget-object v1, v1, Lu4;->a:Ljava/lang/Class;

    .line 289
    .line 290
    invoke-static {v1}, Lz5;->i(Ljava/lang/Class;)Z

    .line 291
    .line 292
    .line 293
    move-result v1

    .line 294
    if-nez v1, :cond_9

    .line 295
    .line 296
    goto :goto_6

    .line 297
    :cond_9
    invoke-static {p0}, Lr5;->h(Lv4;)Lr5;

    .line 298
    .line 299
    .line 300
    move-result-object p0

    .line 301
    invoke-static {p1, p0}, Lr5;->g(Lr5;Lr5;)Lr5;

    .line 302
    .line 303
    .line 304
    move-result-object p1

    .line 305
    :goto_6
    iput-object p1, v0, Ls4;->K:Lr5;

    .line 306
    .line 307
    return-object v0
.end method


# virtual methods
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
    instance-of v1, p1, Lt4;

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
    check-cast p1, Lt4;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lt3;->g(Lt3;)Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_2

    .line 18
    .line 19
    iget-object v1, p0, Lt4;->R:Lr5;

    .line 20
    .line 21
    iget-object v3, p1, Lt4;->R:Lr5;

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
    iget-object p0, p0, Lt4;->Q:Lr5;

    .line 30
    .line 31
    iget-object p1, p1, Lt4;->Q:Lr5;

    .line 32
    .line 33
    invoke-static {p0, p1}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    if-eqz p0, :cond_2

    .line 38
    .line 39
    return v0

    .line 40
    :cond_2
    return v2
.end method

.method public final h()Ljava/util/Collection;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lt3;->d:Ljava/lang/String;

    .line 7
    .line 8
    invoke-virtual {p0, v1}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    const-string v1, "["

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lt4;->Q:Lr5;

    .line 21
    .line 22
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    const-string p0, "]"

    .line 26
    .line 27
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0
.end method

.method public final hashCode()I
    .locals 2

    .line 1
    invoke-virtual {p0}, Lt3;->k()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Lt4;->R:Lr5;

    .line 6
    .line 7
    invoke-static {v1}, Lc5;->k(Ljava/lang/Object;)I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    mul-int/lit8 v1, v1, 0x25

    .line 12
    .line 13
    add-int/2addr v1, v0

    .line 14
    iget-object p0, p0, Lt4;->Q:Lr5;

    .line 15
    .line 16
    invoke-static {p0}, Lc5;->k(Ljava/lang/Object;)I

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    mul-int/lit8 p0, p0, 0x25

    .line 21
    .line 22
    add-int/2addr p0, v1

    .line 23
    return p0
.end method

.method public final p()Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final q()Z
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method
