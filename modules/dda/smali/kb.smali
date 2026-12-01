.class public abstract Lkb;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static final a:[Ljava/lang/String;

.field public static final b:Ljava/util/HashMap;

.field public static final c:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    const-string v0, "SHA-512"

    .line 2
    .line 3
    const-string v1, "SHA-384"

    .line 4
    .line 5
    const-string v2, "SHA-256"

    .line 6
    .line 7
    const-string v3, "SHA-1"

    .line 8
    .line 9
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v4

    .line 13
    sput-object v4, Lkb;->a:[Ljava/lang/String;

    .line 14
    .line 15
    new-instance v4, Ljava/util/HashMap;

    .line 16
    .line 17
    const/16 v5, 0x8

    .line 18
    .line 19
    invoke-direct {v4, v5}, Ljava/util/HashMap;-><init>(I)V

    .line 20
    .line 21
    .line 22
    sput-object v4, Lkb;->b:Ljava/util/HashMap;

    .line 23
    .line 24
    const-string v5, "MD5"

    .line 25
    .line 26
    invoke-virtual {v4, v5, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    const-string v6, "SHA"

    .line 30
    .line 31
    invoke-virtual {v4, v6, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    const-string v6, "SHA1"

    .line 35
    .line 36
    invoke-virtual {v4, v6, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v4, v3, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v4, v2, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v4, v1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v4, v0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    new-instance v4, Ljava/util/HashMap;

    .line 52
    .line 53
    const/4 v6, 0x5

    .line 54
    invoke-direct {v4, v6}, Ljava/util/HashMap;-><init>(I)V

    .line 55
    .line 56
    .line 57
    sput-object v4, Lkb;->c:Ljava/util/HashMap;

    .line 58
    .line 59
    const/4 v6, 0x0

    .line 60
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 61
    .line 62
    .line 63
    move-result-object v6

    .line 64
    invoke-virtual {v4, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v4, v3, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    invoke-virtual {v4, v2, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    const/16 v2, 0x9

    .line 74
    .line 75
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    invoke-virtual {v4, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    invoke-virtual {v4, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    return-void
.end method

.method public static a(Lq9;Ljava/lang/String;I)Ljava/util/ArrayList;
    .locals 7

    .line 1
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Ljava/util/ArrayList;

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 9
    .line 10
    .line 11
    const/16 v2, 0x12

    .line 12
    .line 13
    if-ge p2, v2, :cond_6

    .line 14
    .line 15
    const-string v2, "Digest-Algorithms"

    .line 16
    .line 17
    invoke-virtual {p0, v2}, Lq9;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    if-nez v2, :cond_0

    .line 22
    .line 23
    const-string v2, "SHA SHA1"

    .line 24
    .line 25
    :cond_0
    new-instance v3, Ljava/util/StringTokenizer;

    .line 26
    .line 27
    invoke-direct {v3, v2}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    :cond_1
    :goto_0
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    if-eqz v2, :cond_5

    .line 35
    .line 36
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    new-instance v4, Ljava/lang/StringBuilder;

    .line 41
    .line 42
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    invoke-virtual {p0, v4}, Lq9;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v4

    .line 59
    if-nez v4, :cond_2

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_2
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 63
    .line 64
    invoke-virtual {v2, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v2

    .line 68
    sget-object v6, Lkb;->b:Ljava/util/HashMap;

    .line 69
    .line 70
    invoke-virtual {v6, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    check-cast v2, Ljava/lang/String;

    .line 75
    .line 76
    if-eqz v2, :cond_1

    .line 77
    .line 78
    sget-object v6, Lkb;->c:Ljava/util/HashMap;

    .line 79
    .line 80
    invoke-virtual {v2, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v5

    .line 84
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v5

    .line 88
    check-cast v5, Ljava/lang/Integer;

    .line 89
    .line 90
    if-eqz v5, :cond_3

    .line 91
    .line 92
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 93
    .line 94
    .line 95
    move-result v5

    .line 96
    goto :goto_1

    .line 97
    :cond_3
    const v5, 0x7fffffff

    .line 98
    .line 99
    .line 100
    :goto_1
    if-le v5, p2, :cond_4

    .line 101
    .line 102
    goto :goto_0

    .line 103
    :cond_4
    new-instance p2, Lgb;

    .line 104
    .line 105
    invoke-virtual {v0, v4}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    .line 106
    .line 107
    .line 108
    move-result-object v3

    .line 109
    invoke-direct {p2, v2, v3}, Lgb;-><init>(Ljava/lang/String;[B)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 116
    .line 117
    .line 118
    move-result p2

    .line 119
    if-eqz p2, :cond_6

    .line 120
    .line 121
    goto :goto_5

    .line 122
    :cond_6
    const/4 p2, 0x0

    .line 123
    move v2, p2

    .line 124
    :goto_2
    const/4 v3, 0x4

    .line 125
    if-ge v2, v3, :cond_c

    .line 126
    .line 127
    sget-object v3, Lkb;->a:[Ljava/lang/String;

    .line 128
    .line 129
    aget-object v3, v3, v2

    .line 130
    .line 131
    const-string v4, "SHA-1"

    .line 132
    .line 133
    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 134
    .line 135
    .line 136
    move-result v4

    .line 137
    if-eqz v4, :cond_7

    .line 138
    .line 139
    const-string v4, "SHA1"

    .line 140
    .line 141
    invoke-virtual {v4, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v4

    .line 145
    goto :goto_3

    .line 146
    :cond_7
    new-instance v4, Ljava/lang/StringBuilder;

    .line 147
    .line 148
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    .line 153
    .line 154
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    .line 156
    .line 157
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v4

    .line 161
    :goto_3
    invoke-virtual {p0, v4}, Lq9;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v4

    .line 165
    if-nez v4, :cond_8

    .line 166
    .line 167
    add-int/lit8 v2, v2, 0x1

    .line 168
    .line 169
    goto :goto_2

    .line 170
    :cond_8
    invoke-virtual {v0, v4}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    .line 171
    .line 172
    .line 173
    move-result-object p0

    .line 174
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 175
    .line 176
    .line 177
    move-result p1

    .line 178
    :cond_9
    if-ge p2, p1, :cond_a

    .line 179
    .line 180
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    move-result-object v0

    .line 184
    add-int/lit8 p2, p2, 0x1

    .line 185
    .line 186
    check-cast v0, Lgb;

    .line 187
    .line 188
    iget-object v2, v0, Lgb;->a:Ljava/lang/String;

    .line 189
    .line 190
    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 191
    .line 192
    .line 193
    move-result v2

    .line 194
    if-eqz v2, :cond_9

    .line 195
    .line 196
    iget-object p1, v0, Lgb;->b:[B

    .line 197
    .line 198
    goto :goto_4

    .line 199
    :cond_a
    const/4 p1, 0x0

    .line 200
    :goto_4
    if-eqz p1, :cond_b

    .line 201
    .line 202
    invoke-static {p1, p0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 203
    .line 204
    .line 205
    move-result p1

    .line 206
    if-nez p1, :cond_c

    .line 207
    .line 208
    :cond_b
    new-instance p1, Lgb;

    .line 209
    .line 210
    invoke-direct {p1, v3, p0}, Lgb;-><init>(Ljava/lang/String;[B)V

    .line 211
    .line 212
    .line 213
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 214
    .line 215
    .line 216
    :cond_c
    :goto_5
    return-object v1
.end method

.method public static b(Ljava/util/ArrayList;)Ljava/util/List;
    .locals 4

    .line 1
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    const/4 v2, 0x0

    .line 24
    :goto_0
    if-ge v2, v1, :cond_1

    .line 25
    .line 26
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    add-int/lit8 v2, v2, 0x1

    .line 31
    .line 32
    check-cast v3, Ljb;

    .line 33
    .line 34
    iget-object v3, v3, Ljb;->a:Ljava/lang/String;

    .line 35
    .line 36
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    return-object v0
.end method

.method public static c(Lt7;Lz;Ljava/util/Map;Ljava/util/HashSet;I)Lib;
    .locals 45

    move-object/from16 v1, p0

    move/from16 v2, p4

    .line 1
    const-string v3, "Malformed ZIP entry: "

    const v0, 0x7fffffff

    if-gt v2, v0, :cond_52

    .line 2
    new-instance v4, Lib;

    invoke-direct {v4}, Lib;-><init>()V

    .line 3
    invoke-static/range {p0 .. p1}, Lab;->r(Lt7;Lz;)Ljava/util/ArrayList;

    move-result-object v5

    .line 4
    new-instance v0, Ljava/util/HashSet;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-direct {v0, v6}, Ljava/util/HashSet;-><init>(I)V

    .line 5
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v9, 0x0

    const/4 v10, 0x0

    :cond_0
    :goto_0
    if-ge v10, v6, :cond_2

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Lm1;

    .line 6
    iget-object v11, v11, Lm1;->g:Ljava/lang/String;

    .line 7
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_0

    if-nez v9, :cond_1

    .line 8
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 9
    :cond_1
    invoke-interface {v9, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    .line 10
    sget-object v12, Lf0;->e:Lf0;

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    .line 11
    invoke-virtual {v4, v12, v11}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    goto :goto_0

    .line 12
    :cond_2
    invoke-virtual {v4}, Lib;->b()Z

    move-result v6

    if-eqz v6, :cond_3

    :goto_1
    move-object v5, v4

    goto/16 :goto_33

    :cond_3
    move-object/from16 v6, p1

    .line 13
    iget-wide v9, v6, Lz;->a:J

    .line 14
    new-instance v6, Ljava/util/HashMap;

    const/4 v11, 0x1

    invoke-direct {v6, v11}, Ljava/util/HashMap;-><init>(I)V

    .line 15
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 16
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_2
    const-string v7, ".SF"

    move/from16 p1, v11

    const-string v11, "META-INF/MANIFEST.MF"

    const-string v8, "META-INF/"

    if-ge v15, v13, :cond_9

    invoke-virtual {v5, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    add-int/lit8 v15, v15, 0x1

    move/from16 v19, v13

    move-object/from16 v13, v18

    check-cast v13, Lm1;

    move/from16 v18, v15

    .line 17
    iget-object v15, v13, Lm1;->g:Ljava/lang/String;

    .line 18
    invoke-virtual {v15, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_4

    goto :goto_4

    :cond_4
    if-nez v14, :cond_5

    .line 19
    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    move/from16 v11, p1

    move-object v14, v13

    :goto_3
    move/from16 v15, v18

    move/from16 v13, v19

    goto :goto_2

    .line 20
    :cond_5
    invoke-virtual {v15, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 21
    invoke-virtual {v6, v15, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 22
    :cond_6
    const-string v7, ".RSA"

    invoke-virtual {v15, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, ".DSA"

    .line 23
    invoke-virtual {v15, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, ".EC"

    .line 24
    invoke-virtual {v15, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 25
    :cond_7
    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    :goto_4
    move/from16 v11, p1

    goto :goto_3

    :cond_9
    if-nez v14, :cond_a

    .line 26
    sget-object v0, Lf0;->i:Lf0;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    .line 27
    invoke-virtual {v4, v0, v1}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    return-object v4

    .line 28
    :cond_a
    :try_start_0
    invoke-static {v1, v14, v9, v10}, Lm9;->a(Lo7;Lm1;J)[B

    move-result-object v13
    :try_end_0
    .catch Lqb; {:try_start_0 .. :try_end_0} :catch_6

    .line 29
    new-instance v15, Lr9;

    invoke-direct {v15, v13}, Lr9;-><init>([B)V

    move-object/from16 v18, v15

    .line 30
    invoke-virtual/range {v18 .. v18}, Lr9;->d()Lq9;

    move-result-object v15

    move-object/from16 v19, v14

    .line 31
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v20, v3

    .line 32
    :goto_5
    invoke-virtual/range {v18 .. v18}, Lr9;->d()Lq9;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 33
    invoke-virtual {v14, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 34
    :cond_b
    new-instance v3, Ljava/util/HashMap;

    .line 35
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v3, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 36
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    move-wide/from16 v21, v9

    const/4 v9, 0x0

    const/16 v18, 0x0

    :goto_6
    if-ge v9, v1, :cond_f

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Lq9;

    add-int/lit8 v18, v18, 0x1

    move/from16 v23, v1

    .line 37
    iget-object v1, v10, Lq9;->c:Ljava/lang/String;

    if-nez v1, :cond_c

    .line 38
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 39
    sget-object v10, Lf0;->g:Lf0;

    invoke-virtual {v4, v10, v1}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    goto :goto_7

    .line 40
    :cond_c
    invoke-virtual {v3, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_d

    .line 41
    sget-object v10, Lf0;->f:Lf0;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 42
    invoke-virtual {v4, v10, v1}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    goto :goto_7

    .line 43
    :cond_d
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_e

    .line 44
    sget-object v10, Lf0;->j:Lf0;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 45
    invoke-virtual {v4, v10, v1}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    :cond_e
    :goto_7
    move/from16 v1, v23

    goto :goto_6

    .line 46
    :cond_f
    invoke-virtual {v4}, Lib;->b()Z

    move-result v0

    if-eqz v0, :cond_10

    goto/16 :goto_1

    .line 47
    :cond_10
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 48
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v9, 0x0

    :goto_8
    iget-object v10, v4, Lib;->d:Ljava/util/ArrayList;

    if-ge v9, v0, :cond_13

    invoke-virtual {v12, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v14, v18

    check-cast v14, Lm1;

    move/from16 v18, v0

    .line 49
    iget-object v0, v14, Lm1;->g:Ljava/lang/String;

    move/from16 v24, v9

    const/16 v9, 0x2e

    .line 50
    invoke-virtual {v0, v9}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v9

    move-object/from16 v25, v12

    const/4 v12, -0x1

    if-eq v9, v12, :cond_12

    const/4 v12, 0x0

    .line 51
    invoke-virtual {v0, v12, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 52
    invoke-virtual {v6, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lm1;

    if-nez v12, :cond_11

    .line 53
    filled-new-array {v0, v9}, [Ljava/lang/Object;

    move-result-object v0

    .line 54
    new-instance v9, Lg0;

    sget-object v12, Lf0;->t:Lf0;

    invoke-direct {v9, v12, v0}, Lg0;-><init>(Lf0;[Ljava/lang/Object;)V

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v0, v18

    :goto_9
    move/from16 v9, v24

    move-object/from16 v12, v25

    goto :goto_8

    :cond_11
    const/16 v9, 0x9

    .line 55
    invoke-virtual {v0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 56
    new-instance v10, Lhb;

    move-object/from16 v23, v6

    .line 57
    iget-object v6, v12, Lm1;->g:Ljava/lang/String;

    .line 58
    invoke-direct {v10, v9, v0, v6}, Lhb;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    new-instance v0, Ljb;

    .line 60
    invoke-direct {v0, v9, v14, v12, v10}, Ljb;-><init>(Ljava/lang/String;Lm1;Lm1;Lhb;)V

    .line 61
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v0, v18

    move-object/from16 v6, v23

    goto :goto_9

    .line 62
    :cond_12
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Signature block file name does not contain extension: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 63
    :cond_13
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    sget-object v6, Lf0;->b:Lf0;

    if-eqz v0, :cond_14

    const/4 v12, 0x0

    .line 64
    new-array v0, v12, [Ljava/lang/Object;

    .line 65
    invoke-virtual {v4, v6, v0}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    return-object v4

    .line 66
    :cond_14
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v7, 0xa

    if-le v0, v7, :cond_15

    .line 67
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 68
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 69
    sget-object v1, Lf0;->c:Lf0;

    invoke-virtual {v4, v1, v0}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    return-object v4

    .line 70
    :cond_15
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v0, 0x0

    :goto_a
    iget-object v12, v4, Lib;->b:Ljava/util/ArrayList;

    if-lt v0, v9, :cond_4f

    .line 71
    invoke-virtual {v4}, Lib;->b()Z

    move-result v0

    if-eqz v0, :cond_16

    goto/16 :goto_1

    .line 72
    :cond_16
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v9

    invoke-direct {v0, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 73
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v14, 0x0

    :goto_b
    sget-object v7, Lf0;->o:Lf0;

    move-object/from16 v24, v10

    const-string v10, "-Digest"

    move-object/from16 v25, v8

    iget-object v8, v4, Lib;->c:Ljava/util/ArrayList;

    if-ge v14, v9, :cond_38

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v26

    add-int/lit8 v14, v14, 0x1

    move/from16 v27, v9

    move-object/from16 v9, v26

    check-cast v9, Ljb;

    move/from16 v26, v14

    .line 74
    iget-object v14, v9, Ljb;->c:Lm1;

    iget-object v14, v14, Lm1;->g:Ljava/lang/String;

    move-object/from16 v28, v1

    iget-object v1, v9, Ljb;->b:Lhb;

    move-object/from16 v29, v5

    .line 75
    new-instance v5, Lr9;

    move-object/from16 v30, v4

    iget-object v4, v9, Ljb;->f:[B

    invoke-direct {v5, v4}, Lr9;-><init>([B)V

    .line 76
    invoke-virtual {v5}, Lr9;->d()Lq9;

    move-result-object v4

    .line 77
    sget-object v31, Ljava/util/jar/Attributes$Name;->SIGNATURE_VERSION:Ljava/util/jar/Attributes$Name;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v32, v5

    .line 78
    invoke-virtual/range {v31 .. v31}, Ljava/util/jar/Attributes$Name;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lq9;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_17

    .line 79
    sget-object v4, Lf0;->w:Lf0;

    .line 80
    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v5

    .line 81
    invoke-virtual {v1, v4, v5}, Lhb;->a(Lf0;[Ljava/lang/Object;)V

    move/from16 v4, p1

    .line 82
    iput-boolean v4, v9, Ljb;->e:Z

    move-object/from16 v33, v0

    move-object/from16 v31, v6

    move-object/from16 v35, v8

    move-object/from16 v34, v12

    goto/16 :goto_1e

    .line 83
    :cond_17
    const-string v5, "X-Android-APK-Signed"

    .line 84
    invoke-virtual {v4, v5}, Lq9;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_19

    .line 85
    invoke-virtual/range {p3 .. p3}, Ljava/util/HashSet;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_18

    .line 86
    sget-object v5, Lf0;->s:Lf0;

    move-object/from16 v31, v6

    .line 87
    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v6

    .line 88
    invoke-virtual {v1, v5, v6}, Lhb;->b(Lf0;[Ljava/lang/Object;)V

    :goto_c
    move-object/from16 v6, p3

    move-object/from16 v33, v0

    move-object/from16 v35, v8

    move-object/from16 v34, v12

    move-object/from16 v8, p2

    goto/16 :goto_10

    :cond_18
    move-object/from16 v31, v6

    goto :goto_c

    :cond_19
    move-object/from16 v31, v6

    .line 89
    invoke-interface/range {p2 .. p2}, Ljava/util/Map;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1a

    goto :goto_c

    .line 90
    :cond_1a
    invoke-interface/range {p2 .. p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v6

    move-object/from16 v33, v0

    .line 91
    new-instance v0, Ljava/util/HashSet;

    move-object/from16 v34, v12

    const/4 v12, 0x1

    invoke-direct {v0, v12}, Ljava/util/HashSet;-><init>(I)V

    .line 92
    new-instance v12, Ljava/util/StringTokenizer;

    move-object/from16 v35, v8

    const-string v8, ","

    invoke-direct {v12, v5, v8}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    :catch_0
    :goto_d
    invoke-virtual {v12}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v5

    if-eqz v5, :cond_1d

    .line 94
    invoke-virtual {v12}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 95
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1b

    goto :goto_d

    .line 96
    :cond_1b
    :try_start_1
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 97
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1c

    .line 98
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 99
    :cond_1c
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v14, v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 100
    sget-object v8, Lf0;->x:Lf0;

    invoke-virtual {v1, v8, v5}, Lhb;->b(Lf0;[Ljava/lang/Object;)V

    goto :goto_d

    .line 101
    :cond_1d
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v6, p3

    .line 102
    invoke-virtual {v6, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1e

    move-object/from16 v8, p2

    .line 103
    invoke-interface {v8, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    move-object/from16 v36, v0

    .line 104
    sget-object v0, Lf0;->y:Lf0;

    .line 105
    filled-new-array {v14, v5, v12}, [Ljava/lang/Object;

    move-result-object v5

    .line 106
    invoke-virtual {v1, v0, v5}, Lhb;->a(Lf0;[Ljava/lang/Object;)V

    goto :goto_f

    :cond_1e
    move-object/from16 v8, p2

    move-object/from16 v36, v0

    :goto_f
    move-object/from16 v0, v36

    goto :goto_e

    :cond_1f
    move-object/from16 v8, p2

    move-object/from16 v6, p3

    .line 107
    :goto_10
    invoke-virtual {v1}, Lhb;->c()Z

    move-result v0

    if-eqz v0, :cond_20

    goto/16 :goto_1e

    .line 108
    :cond_20
    const-string v0, "Created-By"

    invoke-virtual {v4, v0}, Lq9;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 109
    const-string v5, "signtool"

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v12, -0x1

    if-eq v0, v12, :cond_22

    const/4 v0, 0x1

    goto :goto_11

    :cond_21
    const/4 v12, -0x1

    :cond_22
    const/4 v0, 0x0

    :goto_11
    if-eqz v0, :cond_23

    move-object v5, v10

    goto :goto_12

    .line 110
    :cond_23
    const-string v5, "-Digest-Manifest"

    .line 111
    :goto_12
    invoke-static {v4, v5, v2}, Lkb;->a(Lq9;Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object v5

    .line 112
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v23

    if-eqz v23, :cond_24

    .line 113
    sget-object v5, Lf0;->r:Lf0;

    .line 114
    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v7

    .line 115
    invoke-virtual {v1, v5, v7}, Lhb;->b(Lf0;[Ljava/lang/Object;)V

    move/from16 v37, v0

    const/16 v36, 0x0

    goto :goto_14

    .line 116
    :cond_24
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v12

    move/from16 v37, v0

    const/4 v0, 0x0

    const/16 v36, 0x1

    :goto_13
    if-ge v0, v12, :cond_26

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v38

    add-int/lit8 v0, v0, 0x1

    move/from16 v39, v0

    move-object/from16 v0, v38

    check-cast v0, Lgb;

    move-object/from16 v38, v5

    .line 117
    iget-object v5, v0, Lgb;->a:Ljava/lang/String;

    .line 118
    invoke-static {v5}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v6

    .line 119
    invoke-virtual {v6, v13}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v6

    .line 120
    iget-object v0, v0, Lgb;->b:[B

    .line 121
    invoke-static {v0, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v40

    if-nez v40, :cond_25

    .line 122
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v6

    .line 123
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v11, v5, v14, v6, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 124
    invoke-virtual {v1, v7, v0}, Lhb;->b(Lf0;[Ljava/lang/Object;)V

    const/16 v36, 0x0

    :cond_25
    move-object/from16 v8, p2

    move-object/from16 v6, p3

    move-object/from16 v5, v38

    move/from16 v0, v39

    goto :goto_13

    :cond_26
    :goto_14
    if-nez v37, :cond_29

    .line 125
    const-string v0, "-Digest-Manifest-Main-Attributes"

    .line 126
    invoke-static {v4, v0, v2}, Lkb;->a(Lq9;Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object v0

    .line 127
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_27

    goto :goto_16

    .line 128
    :cond_27
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_15
    if-ge v5, v4, :cond_29

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lgb;

    .line 129
    iget-object v7, v6, Lgb;->a:Ljava/lang/String;

    .line 130
    iget v8, v15, Lq9;->a:I

    .line 131
    iget v12, v15, Lq9;->b:I

    move-object/from16 v38, v0

    .line 132
    invoke-static {v7}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 133
    invoke-virtual {v0, v13, v8, v12}, Ljava/security/MessageDigest;->update([BII)V

    .line 134
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    .line 135
    iget-object v6, v6, Lgb;->b:[B

    .line 136
    invoke-static {v6, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v8

    if-nez v8, :cond_28

    .line 137
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v0

    .line 138
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v7, v14, v0, v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 139
    sget-object v6, Lf0;->p:Lf0;

    invoke-virtual {v1, v6, v0}, Lhb;->a(Lf0;[Ljava/lang/Object;)V

    :cond_28
    move-object/from16 v0, v38

    goto :goto_15

    .line 140
    :cond_29
    :goto_16
    invoke-virtual {v1}, Lhb;->c()Z

    move-result v0

    if-eqz v0, :cond_2a

    goto/16 :goto_1e

    .line 141
    :cond_2a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 142
    :goto_17
    invoke-virtual/range {v32 .. v32}, Lr9;->d()Lq9;

    move-result-object v4

    if-eqz v4, :cond_2b

    .line 143
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_17

    .line 144
    :cond_2b
    new-instance v4, Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/HashSet;-><init>(I)V

    .line 145
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_18
    if-ge v7, v5, :cond_35

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Lq9;

    const/4 v12, 0x1

    add-int/2addr v6, v12

    .line 146
    iget-object v12, v8, Lq9;->c:Ljava/lang/String;

    if-nez v12, :cond_2c

    .line 147
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v14, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 148
    sget-object v4, Lf0;->h:Lf0;

    invoke-virtual {v1, v4, v0}, Lhb;->a(Lf0;[Ljava/lang/Object;)V

    const/4 v4, 0x1

    .line 149
    iput-boolean v4, v9, Ljb;->e:Z

    goto/16 :goto_1e

    :cond_2c
    move/from16 v32, v5

    const/4 v5, 0x1

    .line 150
    invoke-virtual {v4, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v38

    if-nez v38, :cond_2d

    .line 151
    sget-object v0, Lf0;->v:Lf0;

    .line 152
    filled-new-array {v14, v12}, [Ljava/lang/Object;

    move-result-object v4

    .line 153
    invoke-virtual {v1, v0, v4}, Lhb;->a(Lf0;[Ljava/lang/Object;)V

    .line 154
    iput-boolean v5, v9, Ljb;->e:Z

    goto/16 :goto_1e

    :cond_2d
    if-eqz v36, :cond_2e

    move-object/from16 v38, v0

    :goto_19
    move/from16 v40, v6

    move/from16 v39, v7

    goto/16 :goto_1d

    .line 155
    :cond_2e
    invoke-virtual {v3, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v38

    move-object/from16 v5, v38

    check-cast v5, Lq9;

    move-object/from16 v38, v0

    .line 156
    sget-object v0, Lf0;->l:Lf0;

    if-nez v5, :cond_2f

    .line 157
    filled-new-array {v12, v14}, [Ljava/lang/Object;

    move-result-object v5

    .line 158
    invoke-virtual {v1, v0, v5}, Lhb;->a(Lf0;[Ljava/lang/Object;)V

    const/4 v12, 0x1

    .line 159
    iput-boolean v12, v9, Ljb;->e:Z

    goto :goto_19

    .line 160
    :cond_2f
    iget-object v12, v8, Lq9;->c:Ljava/lang/String;

    .line 161
    invoke-static {v8, v10, v2}, Lkb;->a(Lq9;Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object v8

    .line 162
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v39

    if-eqz v39, :cond_30

    .line 163
    filled-new-array {v12, v14}, [Ljava/lang/Object;

    move-result-object v5

    .line 164
    invoke-virtual {v1, v0, v5}, Lhb;->a(Lf0;[Ljava/lang/Object;)V

    goto :goto_19

    .line 165
    :cond_30
    iget v0, v5, Lq9;->a:I

    .line 166
    iget v5, v5, Lq9;->b:I

    if-eqz v37, :cond_31

    add-int v39, v0, v5

    add-int/lit8 v40, v39, -0x1

    move/from16 v41, v5

    .line 167
    aget-byte v5, v13, v40

    move/from16 v40, v6

    const/16 v6, 0xa

    if-ne v5, v6, :cond_32

    add-int/lit8 v39, v39, -0x2

    aget-byte v5, v13, v39

    if-ne v5, v6, :cond_32

    add-int/lit8 v5, v41, -0x1

    goto :goto_1a

    :cond_31
    move/from16 v41, v5

    move/from16 v40, v6

    const/16 v6, 0xa

    :cond_32
    move/from16 v5, v41

    .line 168
    :goto_1a
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v6

    move/from16 v39, v7

    const/4 v7, 0x0

    :goto_1b
    if-ge v7, v6, :cond_34

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v41

    add-int/lit8 v7, v7, 0x1

    move/from16 v42, v6

    move-object/from16 v6, v41

    check-cast v6, Lgb;

    move/from16 v41, v7

    .line 169
    iget-object v7, v6, Lgb;->a:Ljava/lang/String;

    move-object/from16 v43, v8

    .line 170
    invoke-static {v7}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v8

    .line 171
    invoke-virtual {v8, v13, v0, v5}, Ljava/security/MessageDigest;->update([BII)V

    .line 172
    invoke-virtual {v8}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v8

    .line 173
    iget-object v6, v6, Lgb;->b:[B

    .line 174
    invoke-static {v6, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v44

    if-nez v44, :cond_33

    move/from16 v44, v0

    .line 175
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v0

    .line 176
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v12, v7, v14, v0, v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 177
    sget-object v6, Lf0;->q:Lf0;

    invoke-virtual {v1, v6, v0}, Lhb;->a(Lf0;[Ljava/lang/Object;)V

    goto :goto_1c

    :cond_33
    move/from16 v44, v0

    :goto_1c
    move/from16 v7, v41

    move/from16 v6, v42

    move-object/from16 v8, v43

    move/from16 v0, v44

    goto :goto_1b

    :cond_34
    :goto_1d
    move/from16 v5, v32

    move-object/from16 v0, v38

    move/from16 v7, v39

    move/from16 v6, v40

    goto/16 :goto_18

    .line 178
    :cond_35
    iput-object v4, v9, Ljb;->g:Ljava/util/HashSet;

    .line 179
    :goto_1e
    iget-boolean v0, v9, Ljb;->e:Z

    if-eqz v0, :cond_36

    move-object/from16 v0, v35

    .line 180
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v33

    move-object/from16 v4, v34

    goto :goto_1f

    .line 181
    :cond_36
    invoke-virtual {v1}, Lhb;->c()Z

    move-result v0

    if-eqz v0, :cond_37

    move-object/from16 v4, v34

    .line 182
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v33

    goto :goto_1f

    :cond_37
    move-object/from16 v1, v33

    move-object/from16 v4, v34

    .line 183
    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1f
    move-object v0, v1

    move-object v12, v4

    move-object/from16 v10, v24

    move-object/from16 v8, v25

    move/from16 v14, v26

    move/from16 v9, v27

    move-object/from16 v1, v28

    move-object/from16 v5, v29

    move-object/from16 v4, v30

    move-object/from16 v6, v31

    const/16 p1, 0x1

    goto/16 :goto_b

    :cond_38
    move-object v1, v0

    move-object/from16 v30, v4

    move-object/from16 v29, v5

    move-object/from16 v31, v6

    move-object v0, v8

    move-object v4, v12

    .line 184
    invoke-virtual/range {v30 .. v30}, Lib;->b()Z

    move-result v5

    if-eqz v5, :cond_39

    move-object/from16 v5, v30

    goto/16 :goto_33

    .line 185
    :cond_39
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3a

    const/4 v12, 0x0

    .line 186
    new-array v0, v12, [Ljava/lang/Object;

    move-object/from16 v5, v30

    move-object/from16 v1, v31

    .line 187
    invoke-virtual {v5, v1, v0}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    goto/16 :goto_33

    :cond_3a
    move-object/from16 v5, v30

    .line 188
    new-instance v6, Ljava/util/ArrayList;

    move-object/from16 v8, v29

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 189
    sget-object v9, Lm1;->i:Lx0;

    invoke-static {v6, v9}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 190
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    move-object/from16 v13, v16

    move-object v14, v13

    const/4 v12, 0x0

    :goto_20
    const-string v15, "/"

    if-ge v12, v9, :cond_47

    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v12, v12, 0x1

    move-object/from16 p2, v6

    move-object/from16 v6, v16

    check-cast v6, Lm1;

    move/from16 p3, v9

    .line 191
    iget-object v9, v6, Lm1;->g:Ljava/lang/String;

    move/from16 v16, v12

    move-object/from16 v12, v25

    .line 192
    invoke-virtual {v9, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v18

    if-eqz v18, :cond_3b

    const/4 v15, 0x0

    goto :goto_21

    .line 193
    :cond_3b
    invoke-virtual {v9, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    const/16 v18, 0x1

    xor-int/lit8 v15, v15, 0x1

    :goto_21
    if-nez v15, :cond_3c

    move-object/from16 v35, v0

    move-object/from16 v25, v3

    :goto_22
    move-object/from16 v34, v4

    move-object/from16 v26, v12

    goto/16 :goto_24

    .line 194
    :cond_3c
    invoke-virtual {v3, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lq9;

    move-object/from16 v25, v3

    .line 195
    sget-object v3, Lf0;->k:Lf0;

    if-nez v15, :cond_3d

    .line 196
    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v6

    .line 197
    invoke-virtual {v5, v3, v6}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    move-object/from16 v35, v0

    goto :goto_22

    :cond_3d
    move-object/from16 v35, v0

    .line 198
    new-instance v0, Ljava/util/ArrayList;

    move-object/from16 v34, v4

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 199
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    move-object/from16 v26, v12

    const/4 v12, 0x0

    :goto_23
    if-ge v12, v4, :cond_3f

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    add-int/lit8 v12, v12, 0x1

    move/from16 v23, v4

    move-object/from16 v4, v18

    check-cast v4, Ljb;

    move/from16 v18, v12

    .line 200
    iget-object v12, v4, Ljb;->g:Ljava/util/HashSet;

    .line 201
    invoke-virtual {v12, v9}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3e

    .line 202
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3e
    move/from16 v12, v18

    move/from16 v4, v23

    goto :goto_23

    .line 203
    :cond_3f
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_40

    .line 204
    sget-object v0, Lf0;->m:Lf0;

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v3

    .line 205
    invoke-virtual {v5, v0, v3}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    goto :goto_24

    :cond_40
    if-nez v13, :cond_41

    move-object v13, v0

    move-object v14, v9

    goto :goto_26

    .line 206
    :cond_41
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_42

    .line 207
    invoke-static {v13}, Lkb;->b(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object v3

    .line 208
    invoke-static {v0}, Lkb;->b(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object v0

    filled-new-array {v14, v3, v9, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 209
    sget-object v3, Lf0;->n:Lf0;

    invoke-virtual {v5, v3, v0}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    :goto_24
    move-object/from16 v6, p2

    move/from16 v9, p3

    move/from16 v12, v16

    :goto_25
    move-object/from16 v3, v25

    move-object/from16 v25, v26

    move-object/from16 v4, v34

    move-object/from16 v0, v35

    goto/16 :goto_20

    .line 210
    :cond_42
    :goto_26
    new-instance v0, Ljava/util/ArrayList;

    .line 211
    invoke-static {v15, v10, v2}, Lkb;->a(Lq9;Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 212
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_43

    .line 213
    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v0

    .line 214
    invoke-virtual {v5, v3, v0}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    move-object/from16 v12, p0

    move-object v15, v13

    move-object/from16 v18, v14

    move-wide/from16 v13, v21

    goto/16 :goto_2a

    .line 215
    :cond_43
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v3, v3, [Ljava/security/MessageDigest;

    const/4 v4, 0x0

    .line 216
    :goto_27
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v4, v12, :cond_44

    .line 217
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lgb;

    iget-object v12, v12, Lgb;->a:Ljava/lang/String;

    .line 218
    invoke-static {v12}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v12

    .line 219
    aput-object v12, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_27

    .line 220
    :cond_44
    :try_start_2
    new-instance v4, Li0;

    invoke-direct {v4, v3}, Li0;-><init>([Ljava/security/MessageDigest;)V

    move-object/from16 v12, p0

    move-object v15, v13

    move-object/from16 v18, v14

    move-wide/from16 v13, v21

    .line 221
    invoke-static {v12, v6, v13, v14, v4}, Lm9;->b(Lo7;Lm1;JLn7;)V
    :try_end_2
    .catch Lqb; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    const/4 v4, 0x0

    .line 222
    :goto_28
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_46

    .line 223
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lgb;

    .line 224
    aget-object v21, v3, v4

    move-object/from16 v22, v0

    invoke-virtual/range {v21 .. v21}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    move-object/from16 v21, v3

    .line 225
    iget-object v3, v6, Lgb;->b:[B

    invoke-static {v3, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_45

    .line 226
    iget-object v3, v6, Lgb;->a:Ljava/lang/String;

    move/from16 v23, v4

    .line 227
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v0

    .line 228
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v4

    iget-object v6, v6, Lgb;->b:[B

    invoke-virtual {v4, v6}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v9, v3, v11, v0, v4}, [Ljava/lang/Object;

    move-result-object v0

    .line 229
    invoke-virtual {v5, v7, v0}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    goto :goto_29

    :cond_45
    move/from16 v23, v4

    :goto_29
    add-int/lit8 v4, v23, 0x1

    move-object/from16 v3, v21

    move-object/from16 v0, v22

    goto :goto_28

    :cond_46
    :goto_2a
    move-object/from16 v6, p2

    move/from16 v9, p3

    move-wide/from16 v21, v13

    move-object v13, v15

    move/from16 v12, v16

    move-object/from16 v14, v18

    goto/16 :goto_25

    :catch_1
    move-exception v0

    goto :goto_2b

    :catch_2
    move-exception v0

    goto :goto_2c

    .line 230
    :goto_2b
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Failed to read entry: "

    invoke-virtual {v2, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 231
    :goto_2c
    new-instance v1, Li;

    move-object/from16 v3, v20

    invoke-virtual {v3, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 232
    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 233
    throw v1

    :cond_47
    move-object/from16 v35, v0

    move-object/from16 v34, v4

    move-object/from16 v26, v25

    if-nez v13, :cond_48

    .line 234
    sget-object v0, Lf0;->d:Lf0;

    const/4 v4, 0x0

    new-array v2, v4, [Ljava/lang/Object;

    .line 235
    invoke-virtual {v5, v0, v2}, Lib;->a(Lf0;[Ljava/lang/Object;)V

    .line 236
    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    goto :goto_2d

    :cond_48
    const/4 v4, 0x0

    .line 237
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, v13}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 238
    :goto_2d
    invoke-virtual {v5}, Lib;->b()Z

    move-result v2

    if-eqz v2, :cond_49

    goto/16 :goto_33

    .line 239
    :cond_49
    new-instance v2, Ljava/util/HashSet;

    invoke-virtual/range {v34 .. v34}, Ljava/util/ArrayList;->size()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    const/4 v12, 0x1

    add-int/2addr v3, v12

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(I)V

    move-object/from16 v7, v19

    .line 240
    iget-object v3, v7, Lm1;->g:Ljava/lang/String;

    .line 241
    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 242
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljb;

    .line 243
    iget-object v7, v6, Ljb;->d:Lm1;

    .line 244
    iget-object v7, v7, Lm1;->g:Ljava/lang/String;

    .line 245
    invoke-virtual {v2, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 246
    iget-object v6, v6, Ljb;->c:Lm1;

    .line 247
    iget-object v6, v6, Lm1;->g:Ljava/lang/String;

    .line 248
    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_2e

    .line 249
    :cond_4a
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v6, v4

    :goto_2f
    if-ge v6, v3, :cond_4c

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lm1;

    .line 250
    iget-object v7, v7, Lm1;->g:Ljava/lang/String;

    move-object/from16 v10, v26

    .line 251
    invoke-virtual {v7, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4b

    .line 252
    invoke-virtual {v7, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_4b

    .line 253
    invoke-virtual {v2, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4b

    .line 254
    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 255
    new-instance v9, Lg0;

    sget-object v11, Lf0;->z:Lf0;

    invoke-direct {v9, v11, v7}, Lg0;-><init>(Lf0;[Ljava/lang/Object;)V

    move-object/from16 v7, v24

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_30

    :cond_4b
    move-object/from16 v7, v24

    :goto_30
    move-object/from16 v24, v7

    move-object/from16 v26, v10

    goto :goto_2f

    .line 256
    :cond_4c
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v8, v4

    :goto_31
    if-ge v8, v2, :cond_4e

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v8, v8, 0x1

    check-cast v3, Ljb;

    .line 257
    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4d

    .line 258
    iget-object v3, v3, Ljb;->b:Lhb;

    move-object/from16 v6, v34

    .line 259
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v4, v35

    goto :goto_32

    :cond_4d
    move-object/from16 v6, v34

    .line 260
    iget-object v3, v3, Ljb;->b:Lhb;

    move-object/from16 v4, v35

    .line 261
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_32
    move-object/from16 v35, v4

    move-object/from16 v34, v6

    goto :goto_31

    :cond_4e
    const/4 v3, 0x1

    .line 262
    iput-boolean v3, v5, Lib;->a:Z

    :goto_33
    return-object v5

    :cond_4f
    move-object/from16 v25, v3

    move-object/from16 v24, v10

    move-object/from16 v17, v13

    move-object/from16 v7, v19

    move-object/from16 v3, v20

    move-wide/from16 v13, v21

    move/from16 v20, p1

    move-object v10, v8

    move-object v8, v5

    move-object v5, v4

    move-object v4, v1

    move-object v1, v6

    move-object v6, v12

    move-object/from16 v12, p0

    .line 263
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    add-int/lit8 v22, v0, 0x1

    move-object/from16 v0, v21

    check-cast v0, Ljb;

    move-object/from16 v31, v1

    .line 264
    iget-object v1, v0, Ljb;->c:Lm1;

    move-object/from16 v28, v4

    iget-object v4, v0, Ljb;->b:Lhb;

    move-object/from16 v30, v5

    .line 265
    iget-object v5, v0, Ljb;->d:Lm1;

    move-object/from16 v29, v8

    iget-object v8, v5, Lm1;->g:Ljava/lang/String;

    .line 266
    :try_start_3
    invoke-static {v12, v5, v13, v14}, Lm9;->a(Lo7;Lm1;J)[B

    move-result-object v5
    :try_end_3
    .catch Lqb; {:try_start_3 .. :try_end_3} :catch_5

    move-object/from16 p1, v5

    .line 267
    :try_start_4
    invoke-static {v12, v1, v13, v14}, Lm9;->a(Lo7;Lm1;J)[B

    move-result-object v5

    iput-object v5, v0, Ljb;->f:[B
    :try_end_4
    .catch Lqb; {:try_start_4 .. :try_end_4} :catch_4

    .line 268
    :try_start_5
    invoke-static/range {p1 .. p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    const-class v1, Lm7;

    invoke-static {v0, v1}, Lb5;->k(Ljava/nio/ByteBuffer;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catch Lv0; {:try_start_5 .. :try_end_5} :catch_3

    if-nez v0, :cond_50

    .line 269
    throw v16

    .line 270
    :cond_50
    :try_start_6
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0
    :try_end_6
    .catch Lv0; {:try_start_6 .. :try_end_6} :catch_3

    :catch_3
    move-exception v0

    .line 271
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 272
    sget-object v1, Lf0;->u:Lf0;

    .line 273
    filled-new-array {v8, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 274
    invoke-virtual {v4, v1, v0}, Lhb;->a(Lf0;[Ljava/lang/Object;)V

    .line 275
    invoke-virtual {v4}, Lhb;->c()Z

    move-result v0

    if-eqz v0, :cond_51

    .line 276
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_51
    move-object/from16 v19, v7

    move-object v8, v10

    move/from16 p1, v20

    move/from16 v0, v22

    move-object/from16 v10, v24

    move-object/from16 v1, v28

    move-object/from16 v5, v29

    move-object/from16 v4, v30

    move-object/from16 v6, v31

    const/16 v7, 0xa

    move-object/from16 v20, v3

    move-wide/from16 v21, v13

    move-object/from16 v13, v17

    move-object/from16 v3, v25

    goto/16 :goto_a

    :catch_4
    move-exception v0

    .line 277
    new-instance v2, Li;

    .line 278
    iget-object v1, v1, Lm1;->g:Ljava/lang/String;

    .line 279
    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 280
    invoke-direct {v2, v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 281
    throw v2

    :catch_5
    move-exception v0

    .line 282
    new-instance v1, Li;

    .line 283
    invoke-virtual {v3, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 284
    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 285
    throw v1

    :catch_6
    move-exception v0

    move-object v7, v14

    .line 286
    new-instance v1, Li;

    .line 287
    iget-object v2, v7, Lm1;->g:Ljava/lang/String;

    .line 288
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 289
    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 290
    throw v1

    .line 291
    :cond_52
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "minSdkVersion ("

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") > maxSdkVersion (2147483647)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
