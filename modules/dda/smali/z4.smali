.class public final Lz4;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static final H:[Ljava/lang/String;


# instance fields
.field public A:Ljava/util/Map;

.field public B:Ljava/lang/Integer;

.field public C:Ljava/lang/Integer;

.field public D:Ljava/lang/Integer;

.field public final E:Ls5;

.field public F:Li4;

.field public G:Ljava/lang/Boolean;

.field public a:Ll2;

.field public b:Ljava/util/List;

.field public c:Ljava/util/HashMap;

.field public d:[Ljava/lang/String;

.field public e:[Ljava/lang/String;

.field public f:[Ljava/lang/String;

.field public g:[Ljava/lang/String;

.field public h:Ljava/lang/Boolean;

.field public i:Ljava/lang/Boolean;

.field public j:Ljava/lang/Boolean;

.field public k:Ljava/lang/Boolean;

.field public l:Ljava/lang/Boolean;

.field public m:Ljava/lang/Boolean;

.field public n:Ljava/lang/Boolean;

.field public o:Ljava/lang/Boolean;

.field public p:Ljava/lang/Character;

.field public q:Ljava/lang/String;

.field public r:Ljava/lang/String;

.field public s:Ljava/lang/String;

.field public t:Ljava/lang/String;

.field public u:Ljava/lang/String;

.field public v:Ljava/lang/String;

.field public w:Ljava/lang/String;

.field public x:Ljava/lang/String;

.field public y:Ljava/lang/String;

.field public z:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    new-array v0, v0, [Ljava/lang/String;

    .line 3
    .line 4
    sput-object v0, Lz4;->H:[Ljava/lang/String;

    .line 5
    .line 6
    return-void
.end method

.method public constructor <init>(Ls5;)V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v17, "footerHeading"

    .line 7
    .line 8
    const-string v18, "footer"

    .line 9
    .line 10
    const-string v1, "headerHeading"

    .line 11
    .line 12
    const-string v2, "header"

    .line 13
    .line 14
    const-string v3, "synopsisHeading"

    .line 15
    .line 16
    const-string v4, "synopsis"

    .line 17
    .line 18
    const-string v5, "descriptionHeading"

    .line 19
    .line 20
    const-string v6, "description"

    .line 21
    .line 22
    const-string v7, "parameterListHeading"

    .line 23
    .line 24
    const-string v8, "atFileParameterList"

    .line 25
    .line 26
    const-string v9, "parameterList"

    .line 27
    .line 28
    const-string v10, "optionListHeading"

    .line 29
    .line 30
    const-string v11, "optionList"

    .line 31
    .line 32
    const-string v12, "endOfOptionsList"

    .line 33
    .line 34
    const-string v13, "commandListHeading"

    .line 35
    .line 36
    const-string v14, "commandList"

    .line 37
    .line 38
    const-string v15, "exitCodeListHeading"

    .line 39
    .line 40
    const-string v16, "exitCodeList"

    .line 41
    .line 42
    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    iput-object v1, v0, Lz4;->b:Ljava/util/List;

    .line 55
    .line 56
    new-instance v1, Ljava/util/HashMap;

    .line 57
    .line 58
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 59
    .line 60
    .line 61
    new-instance v2, Lx4;

    .line 62
    .line 63
    const/16 v3, 0xa

    .line 64
    .line 65
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 66
    .line 67
    .line 68
    const-string v3, "headerHeading"

    .line 69
    .line 70
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    new-instance v2, Lx4;

    .line 74
    .line 75
    const/16 v3, 0xb

    .line 76
    .line 77
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 78
    .line 79
    .line 80
    const-string v3, "header"

    .line 81
    .line 82
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    new-instance v2, Lx4;

    .line 86
    .line 87
    const/16 v3, 0xc

    .line 88
    .line 89
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 90
    .line 91
    .line 92
    const-string v3, "synopsisHeading"

    .line 93
    .line 94
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    new-instance v2, Lx4;

    .line 98
    .line 99
    const/16 v3, 0xd

    .line 100
    .line 101
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 102
    .line 103
    .line 104
    const-string v3, "synopsis"

    .line 105
    .line 106
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    new-instance v2, Lx4;

    .line 110
    .line 111
    const/16 v3, 0xe

    .line 112
    .line 113
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 114
    .line 115
    .line 116
    const-string v3, "descriptionHeading"

    .line 117
    .line 118
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    new-instance v2, Lx4;

    .line 122
    .line 123
    const/16 v3, 0xf

    .line 124
    .line 125
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 126
    .line 127
    .line 128
    const-string v3, "description"

    .line 129
    .line 130
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    new-instance v2, Lx4;

    .line 134
    .line 135
    const/16 v3, 0x10

    .line 136
    .line 137
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 138
    .line 139
    .line 140
    const-string v3, "parameterListHeading"

    .line 141
    .line 142
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    new-instance v2, Lx4;

    .line 146
    .line 147
    const/16 v3, 0x11

    .line 148
    .line 149
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 150
    .line 151
    .line 152
    const-string v3, "atFileParameterList"

    .line 153
    .line 154
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    new-instance v2, Lx4;

    .line 158
    .line 159
    const/4 v3, 0x0

    .line 160
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 161
    .line 162
    .line 163
    const-string v3, "parameterList"

    .line 164
    .line 165
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    new-instance v2, Lx4;

    .line 169
    .line 170
    const/4 v3, 0x1

    .line 171
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 172
    .line 173
    .line 174
    const-string v3, "optionListHeading"

    .line 175
    .line 176
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    .line 178
    .line 179
    new-instance v2, Lx4;

    .line 180
    .line 181
    const/4 v3, 0x2

    .line 182
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 183
    .line 184
    .line 185
    const-string v3, "optionList"

    .line 186
    .line 187
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    new-instance v2, Lx4;

    .line 191
    .line 192
    const/4 v3, 0x3

    .line 193
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 194
    .line 195
    .line 196
    const-string v3, "endOfOptionsList"

    .line 197
    .line 198
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    new-instance v2, Lx4;

    .line 202
    .line 203
    const/4 v3, 0x4

    .line 204
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 205
    .line 206
    .line 207
    const-string v3, "commandListHeading"

    .line 208
    .line 209
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    new-instance v2, Lx4;

    .line 213
    .line 214
    const/4 v3, 0x5

    .line 215
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 216
    .line 217
    .line 218
    const-string v3, "commandList"

    .line 219
    .line 220
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    new-instance v2, Lx4;

    .line 224
    .line 225
    const/4 v3, 0x6

    .line 226
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 227
    .line 228
    .line 229
    const-string v3, "exitCodeListHeading"

    .line 230
    .line 231
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    .line 233
    .line 234
    new-instance v2, Lx4;

    .line 235
    .line 236
    const/4 v3, 0x7

    .line 237
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 238
    .line 239
    .line 240
    const-string v3, "exitCodeList"

    .line 241
    .line 242
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    .line 244
    .line 245
    new-instance v2, Lx4;

    .line 246
    .line 247
    const/16 v3, 0x8

    .line 248
    .line 249
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 250
    .line 251
    .line 252
    const-string v3, "footerHeading"

    .line 253
    .line 254
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    .line 256
    .line 257
    new-instance v2, Lx4;

    .line 258
    .line 259
    const/16 v3, 0x9

    .line 260
    .line 261
    invoke-direct {v2, v3}, Lx4;-><init>(B)V

    .line 262
    .line 263
    .line 264
    const-string v3, "footer"

    .line 265
    .line 266
    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    .line 268
    .line 269
    iput-object v1, v0, Lz4;->c:Ljava/util/HashMap;

    .line 270
    .line 271
    move-object/from16 v1, p1

    .line 272
    .line 273
    iput-object v1, v0, Lz4;->E:Ls5;

    .line 274
    .line 275
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->G:Ljava/lang/Boolean;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 6
    .line 7
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method

.method public final b([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    goto :goto_0

    .line 4
    :cond_0
    if-eqz p2, :cond_1

    .line 5
    .line 6
    invoke-virtual {p2}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    check-cast p1, [Ljava/lang/String;

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_1
    move-object p1, p3

    .line 14
    :goto_0
    iget-object p0, p0, Lz4;->E:Ls5;

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Ls5;->d([Ljava/lang/String;)[Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0
.end method

.method public final c()Z
    .locals 4

    .line 1
    iget-object p0, p0, Lz4;->o:Ljava/lang/Boolean;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 6
    .line 7
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    const-string v0, "picocli.usage.width"

    .line 12
    .line 13
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const-string v1, "TERM"

    .line 18
    .line 19
    const-string v2, "TERMINAL"

    .line 20
    .line 21
    const-string v3, "AUTO"

    .line 22
    .line 23
    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 36
    .line 37
    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v1

    .line 45
    if-nez v1, :cond_2

    .line 46
    .line 47
    if-eqz p0, :cond_1

    .line 48
    .line 49
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 50
    .line 51
    .line 52
    :cond_1
    const/4 p0, 0x0

    .line 53
    return p0

    .line 54
    :catch_0
    :cond_2
    const/4 p0, 0x1

    .line 55
    return p0
.end method

.method public final d()[Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lz4;->F:Li4;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const-string v1, "usage.customSynopsis"

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Li4;->b(Ljava/lang/String;)[Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    :goto_0
    iget-object v1, p0, Lz4;->e:[Ljava/lang/String;

    .line 14
    .line 15
    sget-object v2, Lz4;->H:[Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {p0, v0, v1, v2}, Lz4;->b([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0
.end method

.method public final e()[Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lz4;->F:Li4;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const-string v1, "usage.description"

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Li4;->b(Ljava/lang/String;)[Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    :goto_0
    iget-object v1, p0, Lz4;->d:[Ljava/lang/String;

    .line 14
    .line 15
    sget-object v2, Lz4;->H:[Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {p0, v0, v1, v2}, Lz4;->b([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0
.end method

.method public final f()Ljava/lang/String;
    .locals 3

    .line 1
    const-string v0, "usage.descriptionHeading"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lz4;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lz4;->t:Ljava/lang/String;

    .line 8
    .line 9
    const-string v2, ""

    .line 10
    .line 11
    invoke-virtual {p0, v0, v1, v2}, Lz4;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final g()Ljava/util/Map;
    .locals 7

    .line 1
    iget-object v0, p0, Lz4;->F:Li4;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const-string v1, "usage.exitCodeList"

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Li4;->b(Ljava/lang/String;)[Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    :goto_0
    if-nez v0, :cond_1

    .line 14
    .line 15
    iget-object v1, p0, Lz4;->A:Ljava/util/Map;

    .line 16
    .line 17
    if-eqz v1, :cond_1

    .line 18
    .line 19
    return-object v1

    .line 20
    :cond_1
    iget-object v1, p0, Lz4;->z:[Ljava/lang/String;

    .line 21
    .line 22
    sget-object v2, Lz4;->H:[Ljava/lang/String;

    .line 23
    .line 24
    invoke-virtual {p0, v0, v1, v2}, Lz4;->b([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 29
    .line 30
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 31
    .line 32
    .line 33
    if-nez p0, :cond_2

    .line 34
    .line 35
    goto :goto_3

    .line 36
    :cond_2
    const/4 v1, 0x0

    .line 37
    move v2, v1

    .line 38
    :goto_1
    array-length v3, p0

    .line 39
    if-ge v2, v3, :cond_4

    .line 40
    .line 41
    aget-object v3, p0, v2

    .line 42
    .line 43
    const/16 v4, 0x3a

    .line 44
    .line 45
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    if-ltz v3, :cond_3

    .line 50
    .line 51
    aget-object v4, p0, v2

    .line 52
    .line 53
    invoke-virtual {v4, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    aget-object v5, p0, v2

    .line 58
    .line 59
    add-int/lit8 v3, v3, 0x1

    .line 60
    .line 61
    invoke-virtual {v5, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v3

    .line 65
    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    goto :goto_2

    .line 69
    :cond_3
    invoke-static {}, Lz5;->s()Ln5;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 74
    .line 75
    .line 76
    move-result-object v4

    .line 77
    aget-object v5, p0, v2

    .line 78
    .line 79
    filled-new-array {v4, v5}, [Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v4

    .line 83
    const/4 v5, 0x3

    .line 84
    const-string v6, "Ignoring line at index %d: cannot split \'%s\' into \'key:value\'"

    .line 85
    .line 86
    invoke-static {v5, v3, v6, v4}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_4
    :goto_3
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    return-object p0
.end method

.method public final h()[Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lz4;->F:Li4;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const-string v1, "usage.header"

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Li4;->b(Ljava/lang/String;)[Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    :goto_0
    iget-object v1, p0, Lz4;->f:[Ljava/lang/String;

    .line 14
    .line 15
    sget-object v2, Lz4;->H:[Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {p0, v0, v1, v2}, Lz4;->b([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0
.end method

.method public final i(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->F:Li4;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    return-object p0

    .line 7
    :cond_0
    invoke-virtual {p0, p1}, Li4;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final j()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lz4;->m:Ljava/lang/Boolean;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 6
    .line 7
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method

.method public final k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    goto :goto_0

    .line 4
    :cond_0
    if-eqz p2, :cond_1

    .line 5
    .line 6
    move-object p1, p2

    .line 7
    goto :goto_0

    .line 8
    :cond_1
    move-object p1, p3

    .line 9
    :goto_0
    iget-object p0, p0, Lz4;->E:Ls5;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Ls5;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final l()Ljava/lang/String;
    .locals 3

    .line 1
    const-string v0, "usage.synopsisHeading"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lz4;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lz4;->r:Ljava/lang/String;

    .line 8
    .line 9
    const-string v2, "Usage: "

    .line 10
    .line 11
    invoke-virtual {p0, v0, v1, v2}, Lz4;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final m()Ljava/lang/String;
    .locals 3

    .line 1
    const-string v0, "usage.synopsisSubcommandLabel"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lz4;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lz4;->s:Ljava/lang/String;

    .line 8
    .line 9
    const-string v2, "[COMMAND]"

    .line 10
    .line 11
    invoke-virtual {p0, v0, v1, v2}, Lz4;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final n()I
    .locals 15

    .line 1
    iget-object v0, p0, Lz4;->B:Ljava/lang/Integer;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/16 v0, 0x50

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    :goto_0
    invoke-virtual {p0}, Lz4;->c()Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    const/4 v2, 0x2

    .line 17
    const/16 v3, 0x37

    .line 18
    .line 19
    if-eqz v1, :cond_a

    .line 20
    .line 21
    iget-object v1, p0, Lz4;->D:Ljava/lang/Integer;

    .line 22
    .line 23
    if-nez v1, :cond_8

    .line 24
    .line 25
    invoke-static {}, Lu2;->d()Z

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    const/4 v4, -0x1

    .line 30
    if-nez v1, :cond_1

    .line 31
    .line 32
    invoke-static {}, Lu2;->c()Z

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    if-eqz v1, :cond_7

    .line 37
    .line 38
    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 39
    .line 40
    .line 41
    move-result-wide v5

    .line 42
    invoke-static {}, Lz5;->s()Ln5;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    new-instance v7, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 47
    .line 48
    invoke-direct {v7, v4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 49
    .line 50
    .line 51
    invoke-static {}, Lu2;->e()Z

    .line 52
    .line 53
    .line 54
    move-result v4

    .line 55
    const/4 v8, 0x4

    .line 56
    const/4 v9, 0x3

    .line 57
    const/4 v10, 0x1

    .line 58
    const/4 v11, 0x0

    .line 59
    if-eqz v4, :cond_2

    .line 60
    .line 61
    invoke-static {}, Lu2;->c()Z

    .line 62
    .line 63
    .line 64
    move-result v4

    .line 65
    if-nez v4, :cond_2

    .line 66
    .line 67
    new-array v4, v9, [Ljava/lang/String;

    .line 68
    .line 69
    const-string v9, "cmd.exe"

    .line 70
    .line 71
    aput-object v9, v4, v11

    .line 72
    .line 73
    const-string v9, "/c"

    .line 74
    .line 75
    aput-object v9, v4, v10

    .line 76
    .line 77
    const-string v9, "mode con"

    .line 78
    .line 79
    aput-object v9, v4, v2

    .line 80
    .line 81
    goto :goto_1

    .line 82
    :cond_2
    const-string v4, "os.name"

    .line 83
    .line 84
    invoke-static {v4}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v4

    .line 88
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v4

    .line 92
    const-string v12, "mac"

    .line 93
    .line 94
    invoke-virtual {v4, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 95
    .line 96
    .line 97
    move-result v4

    .line 98
    if-eqz v4, :cond_3

    .line 99
    .line 100
    new-array v4, v2, [Ljava/lang/String;

    .line 101
    .line 102
    const-string v2, "tput"

    .line 103
    .line 104
    aput-object v2, v4, v11

    .line 105
    .line 106
    const-string v2, "cols"

    .line 107
    .line 108
    aput-object v2, v4, v10

    .line 109
    .line 110
    goto :goto_1

    .line 111
    :cond_3
    new-array v4, v8, [Ljava/lang/String;

    .line 112
    .line 113
    const-string v12, "stty"

    .line 114
    .line 115
    aput-object v12, v4, v11

    .line 116
    .line 117
    const-string v11, "-a"

    .line 118
    .line 119
    aput-object v11, v4, v10

    .line 120
    .line 121
    const-string v10, "-F"

    .line 122
    .line 123
    aput-object v10, v4, v2

    .line 124
    .line 125
    const-string v2, "/dev/tty"

    .line 126
    .line 127
    aput-object v2, v4, v9

    .line 128
    .line 129
    :goto_1
    new-instance v2, Ljava/lang/Thread;

    .line 130
    .line 131
    new-instance v9, Ly4;

    .line 132
    .line 133
    invoke-direct {v9, v4, v1, v7}, Ly4;-><init>([Ljava/lang/String;Ln5;Ljava/util/concurrent/atomic/AtomicInteger;)V

    .line 134
    .line 135
    .line 136
    invoke-direct {v2, v9}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 137
    .line 138
    .line 139
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 140
    .line 141
    .line 142
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 143
    .line 144
    .line 145
    move-result-wide v9

    .line 146
    :cond_4
    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicInteger;->intValue()I

    .line 147
    .line 148
    .line 149
    move-result v4

    .line 150
    if-ltz v4, :cond_5

    .line 151
    .line 152
    goto :goto_2

    .line 153
    :cond_5
    const-wide/16 v11, 0x19

    .line 154
    .line 155
    :try_start_0
    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 156
    .line 157
    .line 158
    :catch_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 159
    .line 160
    .line 161
    move-result-wide v11

    .line 162
    const-wide/16 v13, 0x7d0

    .line 163
    .line 164
    add-long/2addr v13, v9

    .line 165
    cmp-long v4, v11, v13

    .line 166
    .line 167
    if-gez v4, :cond_6

    .line 168
    .line 169
    invoke-virtual {v2}, Ljava/lang/Thread;->isAlive()Z

    .line 170
    .line 171
    .line 172
    move-result v4

    .line 173
    if-nez v4, :cond_4

    .line 174
    .line 175
    :cond_6
    :goto_2
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 176
    .line 177
    .line 178
    move-result-wide v9

    .line 179
    sub-long/2addr v9, v5

    .line 180
    long-to-double v4, v9

    .line 181
    const-wide v9, 0x412e848000000000L    # 1000000.0

    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    div-double/2addr v4, v9

    .line 187
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 188
    .line 189
    .line 190
    move-result-object v2

    .line 191
    filled-new-array {v7, v2}, [Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    move-result-object v2

    .line 195
    const-string v4, "getTerminalWidth() returning: %s in %,.1fms"

    .line 196
    .line 197
    invoke-static {v8, v1, v4, v2}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 198
    .line 199
    .line 200
    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicInteger;->intValue()I

    .line 201
    .line 202
    .line 203
    move-result v4

    .line 204
    :cond_7
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 205
    .line 206
    .line 207
    move-result-object v1

    .line 208
    iput-object v1, p0, Lz4;->D:Ljava/lang/Integer;

    .line 209
    .line 210
    :cond_8
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 211
    .line 212
    .line 213
    move-result v1

    .line 214
    if-gez v1, :cond_9

    .line 215
    .line 216
    goto :goto_3

    .line 217
    :cond_9
    iget-object p0, p0, Lz4;->D:Ljava/lang/Integer;

    .line 218
    .line 219
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 220
    .line 221
    .line 222
    move-result p0

    .line 223
    invoke-static {p0, v3}, Ljava/lang/Math;->max(II)I

    .line 224
    .line 225
    .line 226
    move-result v0

    .line 227
    goto :goto_3

    .line 228
    :cond_a
    const-string p0, "picocli.usage.width"

    .line 229
    .line 230
    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object p0

    .line 234
    if-nez p0, :cond_b

    .line 235
    .line 236
    return v0

    .line 237
    :cond_b
    :try_start_1
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 238
    .line 239
    .line 240
    move-result v1

    .line 241
    if-ge v1, v3, :cond_c

    .line 242
    .line 243
    invoke-static {}, Lz5;->s()Ln5;

    .line 244
    .line 245
    .line 246
    move-result-object v4

    .line 247
    const-string v5, "Invalid picocli.usage.width value %d. Using minimum usage width %d."

    .line 248
    .line 249
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 250
    .line 251
    .line 252
    move-result-object v1

    .line 253
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 254
    .line 255
    .line 256
    move-result-object v6

    .line 257
    filled-new-array {v1, v6}, [Ljava/lang/Object;

    .line 258
    .line 259
    .line 260
    move-result-object v1

    .line 261
    invoke-static {v2, v4, v5, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 262
    .line 263
    .line 264
    return v3

    .line 265
    :cond_c
    return v1

    .line 266
    :catch_1
    invoke-static {}, Lz5;->s()Ln5;

    .line 267
    .line 268
    .line 269
    move-result-object v1

    .line 270
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 271
    .line 272
    .line 273
    move-result-object v3

    .line 274
    filled-new-array {p0, v3}, [Ljava/lang/Object;

    .line 275
    .line 276
    .line 277
    move-result-object p0

    .line 278
    const-string v3, "Invalid picocli.usage.width value \'%s\'. Using usage width %d."

    .line 279
    .line 280
    invoke-static {v2, v1, v3, p0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 281
    .line 282
    .line 283
    :goto_3
    return v0
.end method

.method public final o(I)V
    .locals 2

    .line 1
    const/16 v0, 0x37

    .line 2
    .line 3
    if-lt p1, v0, :cond_0

    .line 4
    .line 5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    iput-object p1, p0, Lz4;->B:Ljava/lang/Integer;

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    new-instance p0, Ll3;

    .line 13
    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    const-string v1, "Invalid usage message width "

    .line 17
    .line 18
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    const-string p1, ". Minimum value is 55"

    .line 25
    .line 26
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    throw p0
.end method
