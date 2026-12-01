.class public final Lp0;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Ljava/util/HashSet;

    .line 2
    .line 3
    sget-object v1, Lf0;->x0:Lf0;

    .line 4
    .line 5
    sget-object v2, Lf0;->z0:Lf0;

    .line 6
    .line 7
    sget-object v3, Lf0;->y0:Lf0;

    .line 8
    .line 9
    sget-object v4, Lf0;->C0:Lf0;

    .line 10
    .line 11
    filled-new-array {v3, v4, v1, v2}, [Lf0;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 20
    .line 21
    .line 22
    new-instance v0, Ljava/util/HashMap;

    .line 23
    .line 24
    const/4 v1, 0x2

    .line 25
    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 26
    .line 27
    .line 28
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    const-string v2, "APK Signature Scheme v2"

    .line 33
    .line 34
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    const/4 v1, 0x3

    .line 38
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    const-string v2, "APK Signature Scheme v3"

    .line 43
    .line 44
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    sput-object v0, Lp0;->a:Ljava/util/HashMap;

    .line 48
    .line 49
    return-void
.end method

.method public static a(Ljava/util/ArrayList;Ljava/util/ArrayList;Lo0;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    check-cast p0, Ljava/security/cert/X509Certificate;

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    check-cast p1, Ljava/security/cert/X509Certificate;

    .line 17
    .line 18
    invoke-virtual {p1}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-static {p1, p0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    if-nez p0, :cond_0

    .line 27
    .line 28
    sget-object p0, Lf0;->K0:Lf0;

    .line 29
    .line 30
    new-array p1, v0, [Ljava/lang/Object;

    .line 31
    .line 32
    invoke-virtual {p2, p0, p1}, Lo0;->a(Lf0;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    .line 34
    .line 35
    :cond_0
    return-void

    .line 36
    :catch_0
    move-exception p0

    .line 37
    new-instance p1, Ljava/lang/RuntimeException;

    .line 38
    .line 39
    const-string p2, "Failed to encode APK signer cert"

    .line 40
    .line 41
    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 42
    .line 43
    .line 44
    throw p1
.end method

.method public static b(Ljava/util/ArrayList;Ljava/util/ArrayList;[BLo0;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    const/4 v2, 0x0

    .line 7
    if-eq v0, v1, :cond_0

    .line 8
    .line 9
    sget-object v0, Lf0;->I0:Lf0;

    .line 10
    .line 11
    new-array v1, v2, [Ljava/lang/Object;

    .line 12
    .line 13
    invoke-virtual {p3, v0, v1}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    :cond_0
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    check-cast v0, Lm0;

    .line 21
    .line 22
    iget-object v0, v0, Lm0;->a:Ljava/util/ArrayList;

    .line 23
    .line 24
    invoke-static {p1, v0, p3}, Lp0;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Lo0;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Lm0;

    .line 32
    .line 33
    iget-object p0, p0, Lm0;->c:Ljava/util/ArrayList;

    .line 34
    .line 35
    invoke-static {p0}, Lp0;->e(Ljava/util/ArrayList;)[B

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-static {p2, p0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 40
    .line 41
    .line 42
    move-result p1

    .line 43
    if-nez p1, :cond_1

    .line 44
    .line 45
    const/4 p1, 0x3

    .line 46
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    invoke-static {p0}, Lc5;->s([B)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-static {p2}, Lc5;->s([B)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    filled-new-array {p1, p0, p2}, [Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    sget-object p1, Lf0;->L0:Lf0;

    .line 63
    .line 64
    invoke-virtual {p3, p1, p0}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    :cond_1
    return-void
.end method

.method public static c(Ljava/util/ArrayList;Ljava/util/HashMap;)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    :goto_0
    if-ge v1, v0, :cond_1

    .line 7
    .line 8
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    add-int/lit8 v1, v1, 0x1

    .line 13
    .line 14
    check-cast v2, Lr;

    .line 15
    .line 16
    iget v3, v2, Lr;->a:I

    .line 17
    .line 18
    invoke-static {v3}, Lva;->a(I)Lva;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    if-nez v3, :cond_0

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    iget-object v3, v3, Lva;->c:Ll7;

    .line 26
    .line 27
    iget-object v2, v2, Lr;->b:[B

    .line 28
    .line 29
    invoke-virtual {p1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    return-void
.end method

.method public static d(Lu;)Ljava/util/HashMap;
    .locals 4

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lu;->g:Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    const/4 v2, 0x0

    .line 13
    :goto_0
    if-ge v2, v1, :cond_0

    .line 14
    .line 15
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    add-int/lit8 v2, v2, 0x1

    .line 20
    .line 21
    check-cast v3, Lt;

    .line 22
    .line 23
    iget-object v3, v3, Lt;->g:Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-static {v3, v0}, Lp0;->c(Ljava/util/ArrayList;Ljava/util/HashMap;)V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    return-object v0
.end method

.method public static e(Ljava/util/ArrayList;)[B
    .locals 4

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {p0, v0}, Lp0;->c(Ljava/util/ArrayList;Ljava/util/HashMap;)V

    .line 7
    .line 8
    .line 9
    sget-object p0, Lb5;->a:[Ll7;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    :goto_0
    const/4 v2, 0x3

    .line 13
    if-ge v1, v2, :cond_1

    .line 14
    .line 15
    aget-object v2, p0, v1

    .line 16
    .line 17
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-eqz v3, :cond_0

    .line 22
    .line 23
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, [B

    .line 28
    .line 29
    return-object p0

    .line 30
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    const/4 p0, 0x0

    .line 34
    return-object p0
.end method


# virtual methods
.method public final f(Lt7;)Lo0;
    .locals 22

    .line 1
    const/4 v8, 0x3

    .line 2
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3
    .line 4
    .line 5
    move-result-object v9

    .line 6
    const/16 v0, 0x1f

    .line 7
    .line 8
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 9
    .line 10
    .line 11
    move-result-object v10

    .line 12
    const/4 v11, 0x2

    .line 13
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 14
    .line 15
    .line 16
    move-result-object v12

    .line 17
    :try_start_0
    invoke-static/range {p1 .. p1}, Lab;->d(Lt7;)Lz;

    .line 18
    .line 19
    .line 20
    move-result-object v2
    :try_end_0
    .catch Lqb; {:try_start_0 .. :try_end_0} :catch_17

    .line 21
    iget-wide v13, v2, Lz;->a:J

    .line 22
    .line 23
    new-instance v15, Lo0;

    .line 24
    .line 25
    invoke-direct {v15}, Lo0;-><init>()V

    .line 26
    .line 27
    .line 28
    new-instance v1, Ljava/util/HashMap;

    .line 29
    .line 30
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 31
    .line 32
    .line 33
    new-instance v3, Ljava/util/HashSet;

    .line 34
    .line 35
    invoke-direct {v3, v11}, Ljava/util/HashSet;-><init>(I)V

    .line 36
    .line 37
    .line 38
    sget v4, Loa;->a:I

    .line 39
    .line 40
    const/4 v4, 0x1

    .line 41
    const/4 v5, 0x0

    .line 42
    move v6, v5

    .line 43
    :try_start_1
    invoke-static {}, Ljava/util/OptionalInt;->empty()Ljava/util/OptionalInt;

    .line 44
    .line 45
    .line 46
    move-result-object v7
    :try_end_1
    .catch Lv; {:try_start_1 .. :try_end_1} :catch_4

    .line 47
    :try_start_2
    new-instance v5, Lu;

    .line 48
    .line 49
    invoke-direct {v5, v0}, Lu;-><init>(I)V
    :try_end_2
    .catch Lv; {:try_start_2 .. :try_end_2} :catch_3

    .line 50
    .line 51
    .line 52
    move-object v0, v3

    .line 53
    :try_start_3
    new-instance v3, Ljava/util/HashSet;

    .line 54
    .line 55
    invoke-direct {v3, v4}, Ljava/util/HashSet;-><init>(I)V
    :try_end_3
    .catch Lv; {:try_start_3 .. :try_end_3} :catch_2

    .line 56
    .line 57
    .line 58
    move-object/from16 v16, v0

    .line 59
    .line 60
    :try_start_4
    new-instance v0, Llb;
    :try_end_4
    .catch Lv; {:try_start_4 .. :try_end_4} :catch_1

    .line 61
    .line 62
    move/from16 v17, v6

    .line 63
    .line 64
    const v6, 0x1b93ad61

    .line 65
    .line 66
    .line 67
    move-object v8, v1

    .line 68
    move-object v4, v5

    .line 69
    move-object/from16 v11, v16

    .line 70
    .line 71
    const v5, 0x7fffffff

    .line 72
    .line 73
    .line 74
    move-object/from16 v1, p1

    .line 75
    .line 76
    :try_start_5
    invoke-direct/range {v0 .. v7}, Llb;-><init>(Lt7;Lz;Ljava/util/Set;Lu;IILjava/util/OptionalInt;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v0}, Llb;->b()Lu;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    invoke-virtual {v11, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    iget-object v1, v0, Lu;->g:Ljava/util/ArrayList;

    .line 87
    .line 88
    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    new-instance v3, Lc0;

    .line 93
    .line 94
    const/4 v6, 0x0

    .line 95
    invoke-direct {v3, v6}, Lc0;-><init>(B)V

    .line 96
    .line 97
    .line 98
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    invoke-interface {v1}, Ljava/util/stream/IntStream;->min()Ljava/util/OptionalInt;

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    invoke-virtual {v1, v6}, Ljava/util/OptionalInt;->orElse(I)I

    .line 107
    .line 108
    .line 109
    move-result v1
    :try_end_5
    .catch Lv; {:try_start_5 .. :try_end_5} :catch_0

    .line 110
    :try_start_6
    invoke-virtual {v15, v0}, Lo0;->d(Lu;)V

    .line 111
    .line 112
    .line 113
    invoke-static {v0}, Lp0;->d(Lu;)Ljava/util/HashMap;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    invoke-virtual {v8, v10, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catch Lv; {:try_start_6 .. :try_end_6} :catch_5

    .line 118
    .line 119
    .line 120
    goto :goto_2

    .line 121
    :catch_0
    :goto_0
    const/4 v1, 0x0

    .line 122
    goto :goto_2

    .line 123
    :catch_1
    move-object v8, v1

    .line 124
    move-object/from16 v11, v16

    .line 125
    .line 126
    goto :goto_1

    .line 127
    :catch_2
    move-object v11, v0

    .line 128
    move-object v8, v1

    .line 129
    goto :goto_1

    .line 130
    :catch_3
    move-object v8, v1

    .line 131
    move-object v11, v3

    .line 132
    goto :goto_1

    .line 133
    :catch_4
    move-object v8, v1

    .line 134
    move-object v11, v3

    .line 135
    :goto_1
    const v5, 0x7fffffff

    .line 136
    .line 137
    .line 138
    goto :goto_0

    .line 139
    :catch_5
    :goto_2
    invoke-virtual {v15}, Lo0;->b()Z

    .line 140
    .line 141
    .line 142
    move-result v0

    .line 143
    if-eqz v0, :cond_0

    .line 144
    .line 145
    goto/16 :goto_2f

    .line 146
    .line 147
    :cond_0
    const/16 v0, 0x1c

    .line 148
    .line 149
    :try_start_7
    invoke-static {v0, v0}, Ljava/lang/Math;->max(II)I

    .line 150
    .line 151
    .line 152
    move-result v3

    .line 153
    sget v4, Loa;->a:I

    .line 154
    .line 155
    invoke-static {}, Ljava/util/OptionalInt;->empty()Ljava/util/OptionalInt;

    .line 156
    .line 157
    .line 158
    move-result-object v4

    .line 159
    if-lez v1, :cond_1

    .line 160
    .line 161
    invoke-static {v1}, Ljava/util/OptionalInt;->of(I)Ljava/util/OptionalInt;

    .line 162
    .line 163
    .line 164
    move-result-object v4

    .line 165
    :cond_1
    move-object v7, v4

    .line 166
    goto :goto_3

    .line 167
    :catch_6
    move-object/from16 v1, p1

    .line 168
    .line 169
    move-wide/from16 v19, v13

    .line 170
    .line 171
    move v13, v0

    .line 172
    move v14, v5

    .line 173
    goto :goto_4

    .line 174
    :goto_3
    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    .line 175
    .line 176
    .line 177
    move-result v1

    .line 178
    new-instance v4, Lu;

    .line 179
    .line 180
    const/4 v3, 0x3

    .line 181
    invoke-direct {v4, v3}, Lu;-><init>(I)V

    .line 182
    .line 183
    .line 184
    new-instance v3, Ljava/util/HashSet;

    .line 185
    .line 186
    const/4 v6, 0x1

    .line 187
    invoke-direct {v3, v6}, Ljava/util/HashSet;-><init>(I)V
    :try_end_7
    .catch Lv; {:try_start_7 .. :try_end_7} :catch_6

    .line 188
    .line 189
    .line 190
    move v6, v0

    .line 191
    :try_start_8
    new-instance v0, Llb;
    :try_end_8
    .catch Lv; {:try_start_8 .. :try_end_8} :catch_7

    .line 192
    .line 193
    move/from16 v18, v6

    .line 194
    .line 195
    const v6, -0xfac9740

    .line 196
    .line 197
    .line 198
    move-wide/from16 v19, v13

    .line 199
    .line 200
    move/from16 v13, v18

    .line 201
    .line 202
    move v14, v5

    .line 203
    move v5, v1

    .line 204
    move-object/from16 v1, p1

    .line 205
    .line 206
    :try_start_9
    invoke-direct/range {v0 .. v7}, Llb;-><init>(Lt7;Lz;Ljava/util/Set;Lu;IILjava/util/OptionalInt;)V

    .line 207
    .line 208
    .line 209
    invoke-virtual {v0}, Llb;->b()Lu;

    .line 210
    .line 211
    .line 212
    move-result-object v0

    .line 213
    invoke-virtual {v11, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 214
    .line 215
    .line 216
    invoke-virtual {v15, v0}, Lo0;->d(Lu;)V

    .line 217
    .line 218
    .line 219
    invoke-static {v0}, Lp0;->d(Lu;)Ljava/util/HashMap;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    invoke-virtual {v8, v9, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catch Lv; {:try_start_9 .. :try_end_9} :catch_8

    .line 224
    .line 225
    .line 226
    goto :goto_5

    .line 227
    :catch_7
    move-object/from16 v1, p1

    .line 228
    .line 229
    move-wide/from16 v19, v13

    .line 230
    .line 231
    move v14, v5

    .line 232
    move v13, v6

    .line 233
    :catch_8
    :goto_4
    invoke-virtual {v11, v10}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 234
    .line 235
    .line 236
    move-result v0

    .line 237
    if-eqz v0, :cond_2

    .line 238
    .line 239
    sget-object v0, Lf0;->G0:Lf0;

    .line 240
    .line 241
    const/4 v6, 0x0

    .line 242
    new-array v3, v6, [Ljava/lang/Object;

    .line 243
    .line 244
    invoke-virtual {v15, v0, v3}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 245
    .line 246
    .line 247
    :cond_2
    :goto_5
    invoke-virtual {v15}, Lo0;->b()Z

    .line 248
    .line 249
    .line 250
    move-result v0

    .line 251
    if-eqz v0, :cond_3

    .line 252
    .line 253
    goto/16 :goto_2f

    .line 254
    .line 255
    :cond_3
    invoke-virtual {v11}, Ljava/util/HashSet;->isEmpty()Z

    .line 256
    .line 257
    .line 258
    move-result v0

    .line 259
    sget-object v3, Lp0;->a:Ljava/util/HashMap;

    .line 260
    .line 261
    if-eqz v0, :cond_4

    .line 262
    .line 263
    const/16 v0, 0x18

    .line 264
    .line 265
    :try_start_a
    invoke-static {v13, v0}, Ljava/lang/Math;->max(II)I

    .line 266
    .line 267
    .line 268
    move-result v0

    .line 269
    invoke-static {v1, v2, v3, v11, v0}, Lf5;->A(Lt7;Lz;Ljava/util/Map;Ljava/util/HashSet;I)Lu;

    .line 270
    .line 271
    .line 272
    move-result-object v0

    .line 273
    invoke-virtual {v11, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 274
    .line 275
    .line 276
    invoke-virtual {v15, v0}, Lo0;->d(Lu;)V

    .line 277
    .line 278
    .line 279
    invoke-static {v0}, Lp0;->d(Lu;)Ljava/util/HashMap;

    .line 280
    .line 281
    .line 282
    move-result-object v0

    .line 283
    invoke-virtual {v8, v12, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catch Lv; {:try_start_a .. :try_end_a} :catch_9

    .line 284
    .line 285
    .line 286
    :catch_9
    invoke-virtual {v15}, Lo0;->b()Z

    .line 287
    .line 288
    .line 289
    move-result v0

    .line 290
    if-eqz v0, :cond_4

    .line 291
    .line 292
    goto/16 :goto_2f

    .line 293
    .line 294
    :cond_4
    sget-object v0, Lkb;->a:[Ljava/lang/String;

    .line 295
    .line 296
    invoke-static {v1, v2}, Lab;->r(Lt7;Lz;)Ljava/util/ArrayList;

    .line 297
    .line 298
    .line 299
    move-result-object v0

    .line 300
    :try_start_b
    iget-wide v4, v2, Lz;->a:J

    .line 301
    .line 302
    const-wide/16 v6, 0x0

    .line 303
    .line 304
    invoke-virtual {v1, v6, v7, v4, v5}, Lt7;->e(JJ)Lo7;

    .line 305
    .line 306
    .line 307
    move-result-object v4

    .line 308
    const-string v5, "AndroidManifest.xml"

    .line 309
    .line 310
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 311
    .line 312
    .line 313
    move-result v6

    .line 314
    const/4 v7, 0x0

    .line 315
    :cond_5
    if-ge v7, v6, :cond_6

    .line 316
    .line 317
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 318
    .line 319
    .line 320
    move-result-object v10

    .line 321
    add-int/lit8 v7, v7, 0x1

    .line 322
    .line 323
    check-cast v10, Lm1;

    .line 324
    .line 325
    iget-object v9, v10, Lm1;->g:Ljava/lang/String;

    .line 326
    .line 327
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 328
    .line 329
    .line 330
    move-result v9

    .line 331
    if-eqz v9, :cond_5

    .line 332
    .line 333
    goto :goto_6

    .line 334
    :cond_6
    const/4 v10, 0x0

    .line 335
    :goto_6
    if-eqz v10, :cond_3c

    .line 336
    .line 337
    move-object v0, v4

    .line 338
    check-cast v0, Lt7;

    .line 339
    .line 340
    invoke-virtual {v0}, Lt7;->size()J

    .line 341
    .line 342
    .line 343
    move-result-wide v5

    .line 344
    invoke-static {v4, v10, v5, v6}, Lm9;->a(Lo7;Lm1;J)[B

    .line 345
    .line 346
    .line 347
    move-result-object v0

    .line 348
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 349
    .line 350
    .line 351
    move-result-object v0
    :try_end_b
    .catch Lqb; {:try_start_b .. :try_end_b} :catch_16

    .line 352
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 353
    .line 354
    .line 355
    move-result-object v4

    .line 356
    :try_start_c
    const-string v5, "manifest"

    .line 357
    .line 358
    const v6, 0x101054c

    .line 359
    .line 360
    .line 361
    invoke-static {v4, v5, v6}, Lab;->e(Ljava/nio/ByteBuffer;Ljava/lang/String;I)I

    .line 362
    .line 363
    .line 364
    move-result v4
    :try_end_c
    .catch Li; {:try_start_c .. :try_end_c} :catch_a

    .line 365
    :goto_7
    const/4 v6, 0x1

    .line 366
    goto :goto_8

    .line 367
    :catch_a
    const/4 v4, 0x1

    .line 368
    goto :goto_7

    .line 369
    :goto_8
    if-le v4, v6, :cond_7

    .line 370
    .line 371
    invoke-virtual {v11}, Ljava/util/HashSet;->isEmpty()Z

    .line 372
    .line 373
    .line 374
    move-result v5

    .line 375
    if-eqz v5, :cond_7

    .line 376
    .line 377
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 378
    .line 379
    .line 380
    move-result-object v4

    .line 381
    filled-new-array {v4}, [Ljava/lang/Object;

    .line 382
    .line 383
    .line 384
    move-result-object v4

    .line 385
    sget-object v5, Lf0;->B:Lf0;

    .line 386
    .line 387
    invoke-virtual {v15, v5, v4}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 388
    .line 389
    .line 390
    :cond_7
    sget-object v4, Lkb;->a:[Ljava/lang/String;

    .line 391
    .line 392
    invoke-static {v1, v2}, Lab;->r(Lt7;Lz;)Ljava/util/ArrayList;

    .line 393
    .line 394
    .line 395
    move-result-object v4

    .line 396
    invoke-virtual {v11}, Ljava/util/HashSet;->isEmpty()Z

    .line 397
    .line 398
    .line 399
    move-result v5

    .line 400
    const-string v6, "Failed to read APK"

    .line 401
    .line 402
    iget-object v7, v15, Lo0;->b:Ljava/util/ArrayList;

    .line 403
    .line 404
    iget-object v9, v15, Lo0;->d:Ljava/util/ArrayList;

    .line 405
    .line 406
    if-eqz v5, :cond_d

    .line 407
    .line 408
    invoke-static {v1, v2, v3, v11, v13}, Lkb;->c(Lt7;Lz;Ljava/util/Map;Ljava/util/HashSet;I)Lib;

    .line 409
    .line 410
    .line 411
    move-result-object v3

    .line 412
    iget-boolean v5, v3, Lib;->a:Z

    .line 413
    .line 414
    iput-boolean v5, v15, Lo0;->l:Z

    .line 415
    .line 416
    iget-object v5, v15, Lo0;->a:Ljava/util/ArrayList;

    .line 417
    .line 418
    iget-object v10, v3, Lib;->e:Ljava/util/ArrayList;

    .line 419
    .line 420
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 421
    .line 422
    .line 423
    iget-object v5, v3, Lib;->d:Ljava/util/ArrayList;

    .line 424
    .line 425
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 426
    .line 427
    .line 428
    iget-object v5, v3, Lib;->b:Ljava/util/ArrayList;

    .line 429
    .line 430
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 431
    .line 432
    .line 433
    move-result v10

    .line 434
    const/4 v11, 0x0

    .line 435
    :goto_9
    if-ge v11, v10, :cond_8

    .line 436
    .line 437
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 438
    .line 439
    .line 440
    move-result-object v18

    .line 441
    add-int/lit8 v11, v11, 0x1

    .line 442
    .line 443
    move-object/from16 v14, v18

    .line 444
    .line 445
    check-cast v14, Lhb;

    .line 446
    .line 447
    new-instance v13, Lj0;

    .line 448
    .line 449
    invoke-direct {v13, v14}, Lj0;-><init>(Lhb;)V

    .line 450
    .line 451
    .line 452
    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 453
    .line 454
    .line 455
    const/16 v13, 0x1c

    .line 456
    .line 457
    const v14, 0x7fffffff

    .line 458
    .line 459
    .line 460
    goto :goto_9

    .line 461
    :cond_8
    iget-object v3, v3, Lib;->c:Ljava/util/ArrayList;

    .line 462
    .line 463
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 464
    .line 465
    .line 466
    move-result v5

    .line 467
    const/4 v10, 0x0

    .line 468
    :goto_a
    if-ge v10, v5, :cond_9

    .line 469
    .line 470
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 471
    .line 472
    .line 473
    move-result-object v11

    .line 474
    add-int/lit8 v10, v10, 0x1

    .line 475
    .line 476
    check-cast v11, Lhb;

    .line 477
    .line 478
    new-instance v13, Lj0;

    .line 479
    .line 480
    invoke-direct {v13, v11}, Lj0;-><init>(Lhb;)V

    .line 481
    .line 482
    .line 483
    iget-object v11, v15, Lo0;->e:Ljava/util/ArrayList;

    .line 484
    .line 485
    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 486
    .line 487
    .line 488
    goto :goto_a

    .line 489
    :cond_9
    const/16 v16, 0x1

    .line 490
    .line 491
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 492
    .line 493
    .line 494
    move-result-object v3

    .line 495
    new-instance v5, Ljava/util/EnumMap;

    .line 496
    .line 497
    const-class v10, Ll7;

    .line 498
    .line 499
    invoke-direct {v5, v10}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 500
    .line 501
    .line 502
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 503
    .line 504
    .line 505
    move-result v10

    .line 506
    const/4 v11, 0x0

    .line 507
    :goto_b
    if-ge v11, v10, :cond_b

    .line 508
    .line 509
    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 510
    .line 511
    .line 512
    move-result-object v13

    .line 513
    add-int/lit8 v11, v11, 0x1

    .line 514
    .line 515
    check-cast v13, Lm1;

    .line 516
    .line 517
    const-string v14, "META-INF/MANIFEST.MF"

    .line 518
    .line 519
    move-object/from16 v21, v0

    .line 520
    .line 521
    iget-object v0, v13, Lm1;->g:Ljava/lang/String;

    .line 522
    .line 523
    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 524
    .line 525
    .line 526
    move-result v0

    .line 527
    if-eqz v0, :cond_a

    .line 528
    .line 529
    goto :goto_c

    .line 530
    :cond_a
    move-object/from16 v0, v21

    .line 531
    .line 532
    goto :goto_b

    .line 533
    :cond_b
    move-object/from16 v21, v0

    .line 534
    .line 535
    const/4 v13, 0x0

    .line 536
    :goto_c
    if-nez v13, :cond_c

    .line 537
    .line 538
    move-wide/from16 v10, v19

    .line 539
    .line 540
    goto :goto_d

    .line 541
    :cond_c
    move-wide/from16 v10, v19

    .line 542
    .line 543
    :try_start_d
    invoke-static {v1, v13, v10, v11}, Lm9;->a(Lo7;Lm1;J)[B

    .line 544
    .line 545
    .line 546
    move-result-object v0

    .line 547
    sget-object v13, Ll7;->g:Ll7;
    :try_end_d
    .catch Lqb; {:try_start_d .. :try_end_d} :catch_b

    .line 548
    .line 549
    :try_start_e
    const-string v14, "SHA-256"

    .line 550
    .line 551
    invoke-static {v14}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 552
    .line 553
    .line 554
    move-result-object v14
    :try_end_e
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_e .. :try_end_e} :catch_c
    .catch Lqb; {:try_start_e .. :try_end_e} :catch_b

    .line 555
    :try_start_f
    invoke-virtual {v14, v0}, Ljava/security/MessageDigest;->update([B)V

    .line 556
    .line 557
    .line 558
    invoke-virtual {v14}, Ljava/security/MessageDigest;->digest()[B

    .line 559
    .line 560
    .line 561
    move-result-object v0

    .line 562
    invoke-virtual {v5, v13, v0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f
    .catch Lqb; {:try_start_f .. :try_end_f} :catch_b

    .line 563
    .line 564
    .line 565
    :goto_d
    invoke-virtual {v8, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 566
    .line 567
    .line 568
    goto :goto_f

    .line 569
    :catch_b
    move-exception v0

    .line 570
    goto :goto_e

    .line 571
    :catch_c
    move-exception v0

    .line 572
    :try_start_10
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 573
    .line 574
    const-string v2, "SHA-256 is not found"

    .line 575
    .line 576
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 577
    .line 578
    .line 579
    throw v1
    :try_end_10
    .catch Lqb; {:try_start_10 .. :try_end_10} :catch_b

    .line 580
    :goto_e
    new-instance v1, Li;

    .line 581
    .line 582
    invoke-direct {v1, v6, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 583
    .line 584
    .line 585
    throw v1

    .line 586
    :cond_d
    move-object/from16 v21, v0

    .line 587
    .line 588
    move-wide/from16 v10, v19

    .line 589
    .line 590
    :goto_f
    invoke-virtual {v15}, Lo0;->b()Z

    .line 591
    .line 592
    .line 593
    move-result v0

    .line 594
    if-eqz v0, :cond_e

    .line 595
    .line 596
    goto/16 :goto_2f

    .line 597
    .line 598
    :cond_e
    :try_start_11
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 599
    .line 600
    .line 601
    move-result v3

    .line 602
    const/4 v5, 0x0

    .line 603
    :cond_f
    if-ge v5, v3, :cond_10

    .line 604
    .line 605
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 606
    .line 607
    .line 608
    move-result-object v13

    .line 609
    add-int/lit8 v5, v5, 0x1

    .line 610
    .line 611
    check-cast v13, Lm1;

    .line 612
    .line 613
    const-string v14, "stamp-cert-sha256"

    .line 614
    .line 615
    iget-object v0, v13, Lm1;->g:Ljava/lang/String;

    .line 616
    .line 617
    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 618
    .line 619
    .line 620
    move-result v0

    .line 621
    if-eqz v0, :cond_f

    .line 622
    .line 623
    goto :goto_10

    .line 624
    :catch_d
    move-exception v0

    .line 625
    goto :goto_11

    .line 626
    :catch_e
    const/4 v6, 0x0

    .line 627
    goto :goto_12

    .line 628
    :cond_10
    const/4 v13, 0x0

    .line 629
    :goto_10
    if-eqz v13, :cond_11

    .line 630
    .line 631
    invoke-static {v1, v13, v10, v11}, Lm9;->a(Lo7;Lm1;J)[B

    .line 632
    .line 633
    .line 634
    move-result-object v0

    .line 635
    const/16 v3, 0x1e

    .line 636
    .line 637
    const/16 v13, 0x1c

    .line 638
    .line 639
    invoke-static {v13, v3}, Ljava/lang/Math;->max(II)I

    .line 640
    .line 641
    .line 642
    move-result v4

    .line 643
    invoke-static {v1, v2, v0, v8, v4}, Lm7;->l(Lt7;Lz;[BLjava/util/HashMap;I)Lf;

    .line 644
    .line 645
    .line 646
    move-result-object v0

    .line 647
    invoke-virtual {v15, v0}, Lo0;->c(Lf;)V
    :try_end_11
    .catch Lxa; {:try_start_11 .. :try_end_11} :catch_e
    .catch Lqb; {:try_start_11 .. :try_end_11} :catch_d

    .line 648
    .line 649
    .line 650
    goto :goto_13

    .line 651
    :goto_11
    new-instance v1, Li;

    .line 652
    .line 653
    invoke-direct {v1, v6, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 654
    .line 655
    .line 656
    throw v1

    .line 657
    :goto_12
    new-array v0, v6, [Ljava/lang/Object;

    .line 658
    .line 659
    new-instance v1, Lg0;

    .line 660
    .line 661
    sget-object v2, Lf0;->O0:Lf0;

    .line 662
    .line 663
    invoke-direct {v1, v2, v0}, Lg0;-><init>(Lf0;[Ljava/lang/Object;)V

    .line 664
    .line 665
    .line 666
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 667
    .line 668
    .line 669
    :cond_11
    :goto_13
    invoke-virtual {v15}, Lo0;->b()Z

    .line 670
    .line 671
    .line 672
    move-result v0

    .line 673
    if-eqz v0, :cond_12

    .line 674
    .line 675
    goto/16 :goto_2f

    .line 676
    .line 677
    :cond_12
    iget-boolean v0, v15, Lo0;->l:Z

    .line 678
    .line 679
    iget-object v1, v15, Lo0;->f:Ljava/util/ArrayList;

    .line 680
    .line 681
    if-eqz v0, :cond_1a

    .line 682
    .line 683
    iget-boolean v0, v15, Lo0;->m:Z

    .line 684
    .line 685
    if-eqz v0, :cond_1a

    .line 686
    .line 687
    new-instance v0, Ljava/util/ArrayList;

    .line 688
    .line 689
    invoke-direct {v0, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 690
    .line 691
    .line 692
    new-instance v2, Ljava/util/ArrayList;

    .line 693
    .line 694
    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 695
    .line 696
    .line 697
    new-instance v3, Ljava/util/ArrayList;

    .line 698
    .line 699
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 700
    .line 701
    .line 702
    new-instance v4, Ljava/util/ArrayList;

    .line 703
    .line 704
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 705
    .line 706
    .line 707
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 708
    .line 709
    .line 710
    move-result v5

    .line 711
    const/4 v6, 0x0

    .line 712
    :goto_14
    if-ge v6, v5, :cond_14

    .line 713
    .line 714
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 715
    .line 716
    .line 717
    move-result-object v7

    .line 718
    add-int/lit8 v6, v6, 0x1

    .line 719
    .line 720
    check-cast v7, Lj0;

    .line 721
    .line 722
    :try_start_12
    new-instance v8, Le0;

    .line 723
    .line 724
    iget-object v10, v7, Lj0;->b:Ljava/util/ArrayList;

    .line 725
    .line 726
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    .line 727
    .line 728
    .line 729
    move-result v11

    .line 730
    if-eqz v11, :cond_13

    .line 731
    .line 732
    const/4 v10, 0x0

    .line 733
    goto :goto_15

    .line 734
    :cond_13
    const/4 v11, 0x0

    .line 735
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 736
    .line 737
    .line 738
    move-result-object v10

    .line 739
    check-cast v10, Ljava/security/cert/X509Certificate;

    .line 740
    .line 741
    :goto_15
    invoke-virtual {v10}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 742
    .line 743
    .line 744
    move-result-object v10

    .line 745
    invoke-direct {v8, v10}, Le0;-><init>([B)V

    .line 746
    .line 747
    .line 748
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_12
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_12 .. :try_end_12} :catch_f

    .line 749
    .line 750
    .line 751
    goto :goto_14

    .line 752
    :catch_f
    move-exception v0

    .line 753
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 754
    .line 755
    iget-object v2, v7, Lj0;->a:Ljava/lang/String;

    .line 756
    .line 757
    new-instance v3, Ljava/lang/StringBuilder;

    .line 758
    .line 759
    const-string v4, "Failed to encode JAR signer "

    .line 760
    .line 761
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 762
    .line 763
    .line 764
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 765
    .line 766
    .line 767
    const-string v2, " certs"

    .line 768
    .line 769
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 770
    .line 771
    .line 772
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 773
    .line 774
    .line 775
    move-result-object v2

    .line 776
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 777
    .line 778
    .line 779
    throw v1

    .line 780
    :cond_14
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 781
    .line 782
    .line 783
    move-result v5

    .line 784
    const/4 v6, 0x0

    .line 785
    :goto_16
    if-ge v6, v5, :cond_16

    .line 786
    .line 787
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 788
    .line 789
    .line 790
    move-result-object v7

    .line 791
    add-int/lit8 v6, v6, 0x1

    .line 792
    .line 793
    check-cast v7, Lk0;

    .line 794
    .line 795
    :try_start_13
    new-instance v8, Le0;

    .line 796
    .line 797
    iget-object v10, v7, Lk0;->b:Ljava/util/ArrayList;

    .line 798
    .line 799
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    .line 800
    .line 801
    .line 802
    move-result v11

    .line 803
    if-eqz v11, :cond_15

    .line 804
    .line 805
    const/4 v10, 0x0

    .line 806
    goto :goto_17

    .line 807
    :cond_15
    const/4 v11, 0x0

    .line 808
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 809
    .line 810
    .line 811
    move-result-object v10

    .line 812
    check-cast v10, Ljava/security/cert/X509Certificate;

    .line 813
    .line 814
    :goto_17
    invoke-virtual {v10}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 815
    .line 816
    .line 817
    move-result-object v10

    .line 818
    invoke-direct {v8, v10}, Le0;-><init>([B)V

    .line 819
    .line 820
    .line 821
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_13
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_13 .. :try_end_13} :catch_10

    .line 822
    .line 823
    .line 824
    goto :goto_16

    .line 825
    :catch_10
    move-exception v0

    .line 826
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 827
    .line 828
    iget v2, v7, Lk0;->a:I

    .line 829
    .line 830
    new-instance v3, Ljava/lang/StringBuilder;

    .line 831
    .line 832
    const-string v4, "Failed to encode APK Signature Scheme v2 signer (index: "

    .line 833
    .line 834
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 835
    .line 836
    .line 837
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 838
    .line 839
    .line 840
    const-string v2, ") certs"

    .line 841
    .line 842
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 843
    .line 844
    .line 845
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 846
    .line 847
    .line 848
    move-result-object v2

    .line 849
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 850
    .line 851
    .line 852
    throw v1

    .line 853
    :cond_16
    const/4 v5, 0x0

    .line 854
    :goto_18
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 855
    .line 856
    .line 857
    move-result v6

    .line 858
    if-ge v5, v6, :cond_18

    .line 859
    .line 860
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 861
    .line 862
    .line 863
    move-result-object v6

    .line 864
    check-cast v6, Le0;

    .line 865
    .line 866
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 867
    .line 868
    .line 869
    move-result v6

    .line 870
    if-nez v6, :cond_17

    .line 871
    .line 872
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 873
    .line 874
    .line 875
    move-result-object v0

    .line 876
    check-cast v0, Lj0;

    .line 877
    .line 878
    const/4 v6, 0x0

    .line 879
    new-array v5, v6, [Ljava/lang/Object;

    .line 880
    .line 881
    iget-object v0, v0, Lj0;->c:Ljava/util/ArrayList;

    .line 882
    .line 883
    new-instance v6, Lg0;

    .line 884
    .line 885
    sget-object v7, Lf0;->D:Lf0;

    .line 886
    .line 887
    invoke-direct {v6, v7, v5}, Lg0;-><init>(Lf0;[Ljava/lang/Object;)V

    .line 888
    .line 889
    .line 890
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 891
    .line 892
    .line 893
    goto :goto_19

    .line 894
    :cond_17
    add-int/lit8 v5, v5, 0x1

    .line 895
    .line 896
    goto :goto_18

    .line 897
    :cond_18
    :goto_19
    const/4 v5, 0x0

    .line 898
    :goto_1a
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 899
    .line 900
    .line 901
    move-result v0

    .line 902
    if-ge v5, v0, :cond_1a

    .line 903
    .line 904
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 905
    .line 906
    .line 907
    move-result-object v0

    .line 908
    check-cast v0, Le0;

    .line 909
    .line 910
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 911
    .line 912
    .line 913
    move-result v0

    .line 914
    if-nez v0, :cond_19

    .line 915
    .line 916
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 917
    .line 918
    .line 919
    move-result-object v0

    .line 920
    check-cast v0, Lk0;

    .line 921
    .line 922
    const/4 v6, 0x0

    .line 923
    new-array v2, v6, [Ljava/lang/Object;

    .line 924
    .line 925
    iget-object v0, v0, Lk0;->c:Ljava/util/ArrayList;

    .line 926
    .line 927
    new-instance v3, Lg0;

    .line 928
    .line 929
    sget-object v4, Lf0;->A:Lf0;

    .line 930
    .line 931
    invoke-direct {v3, v4, v2}, Lg0;-><init>(Lf0;[Ljava/lang/Object;)V

    .line 932
    .line 933
    .line 934
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 935
    .line 936
    .line 937
    goto :goto_1b

    .line 938
    :cond_19
    add-int/lit8 v5, v5, 0x1

    .line 939
    .line 940
    goto :goto_1a

    .line 941
    :cond_1a
    :goto_1b
    iget-boolean v0, v15, Lo0;->n:Z

    .line 942
    .line 943
    iget-object v2, v15, Lo0;->g:Ljava/util/ArrayList;

    .line 944
    .line 945
    if-eqz v0, :cond_1b

    .line 946
    .line 947
    iget-boolean v0, v15, Lo0;->l:Z

    .line 948
    .line 949
    if-nez v0, :cond_1c

    .line 950
    .line 951
    iget-boolean v3, v15, Lo0;->m:Z

    .line 952
    .line 953
    if-eqz v3, :cond_1b

    .line 954
    .line 955
    goto :goto_1d

    .line 956
    :cond_1b
    :goto_1c
    const/4 v6, 0x0

    .line 957
    goto/16 :goto_20

    .line 958
    .line 959
    :cond_1c
    :goto_1d
    iget-object v3, v15, Lo0;->q:Lya;

    .line 960
    .line 961
    sget-object v4, Lf0;->i0:Lf0;

    .line 962
    .line 963
    if-eqz v0, :cond_1e

    .line 964
    .line 965
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 966
    .line 967
    .line 968
    move-result v0

    .line 969
    const/4 v6, 0x1

    .line 970
    if-eq v0, v6, :cond_1d

    .line 971
    .line 972
    const/4 v6, 0x0

    .line 973
    new-array v0, v6, [Ljava/lang/Object;

    .line 974
    .line 975
    invoke-virtual {v15, v4, v0}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 976
    .line 977
    .line 978
    goto :goto_1e

    .line 979
    :cond_1d
    const/4 v6, 0x0

    .line 980
    :goto_1e
    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 981
    .line 982
    .line 983
    move-result-object v0

    .line 984
    check-cast v0, Lj0;

    .line 985
    .line 986
    iget-object v0, v0, Lj0;->b:Ljava/util/ArrayList;

    .line 987
    .line 988
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 989
    .line 990
    .line 991
    move-result-object v0

    .line 992
    check-cast v0, Ljava/security/cert/X509Certificate;

    .line 993
    .line 994
    goto :goto_1f

    .line 995
    :cond_1e
    const/4 v6, 0x0

    .line 996
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 997
    .line 998
    .line 999
    move-result v0

    .line 1000
    const/4 v5, 0x1

    .line 1001
    if-eq v0, v5, :cond_1f

    .line 1002
    .line 1003
    new-array v0, v6, [Ljava/lang/Object;

    .line 1004
    .line 1005
    invoke-virtual {v15, v4, v0}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 1006
    .line 1007
    .line 1008
    :cond_1f
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1009
    .line 1010
    .line 1011
    move-result-object v0

    .line 1012
    check-cast v0, Lk0;

    .line 1013
    .line 1014
    iget-object v0, v0, Lk0;->b:Ljava/util/ArrayList;

    .line 1015
    .line 1016
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1017
    .line 1018
    .line 1019
    move-result-object v0

    .line 1020
    check-cast v0, Ljava/security/cert/X509Certificate;

    .line 1021
    .line 1022
    :goto_1f
    sget-object v4, Lf0;->j0:Lf0;

    .line 1023
    .line 1024
    if-nez v3, :cond_21

    .line 1025
    .line 1026
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 1027
    .line 1028
    .line 1029
    move-result v3

    .line 1030
    const/4 v5, 0x1

    .line 1031
    if-eq v3, v5, :cond_20

    .line 1032
    .line 1033
    sget-object v3, Lf0;->h0:Lf0;

    .line 1034
    .line 1035
    new-array v5, v6, [Ljava/lang/Object;

    .line 1036
    .line 1037
    invoke-virtual {v15, v3, v5}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 1038
    .line 1039
    .line 1040
    :cond_20
    :try_start_14
    invoke-virtual {v0}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 1041
    .line 1042
    .line 1043
    move-result-object v0

    .line 1044
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1045
    .line 1046
    .line 1047
    move-result-object v3

    .line 1048
    check-cast v3, Lm0;

    .line 1049
    .line 1050
    iget-object v3, v3, Lm0;->a:Ljava/util/ArrayList;

    .line 1051
    .line 1052
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1053
    .line 1054
    .line 1055
    move-result-object v3

    .line 1056
    check-cast v3, Ljava/security/cert/X509Certificate;

    .line 1057
    .line 1058
    invoke-virtual {v3}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 1059
    .line 1060
    .line 1061
    move-result-object v3

    .line 1062
    invoke-static {v0, v3}, Ljava/util/Arrays;->equals([B[B)Z

    .line 1063
    .line 1064
    .line 1065
    move-result v0

    .line 1066
    if-nez v0, :cond_1b

    .line 1067
    .line 1068
    new-array v0, v6, [Ljava/lang/Object;

    .line 1069
    .line 1070
    invoke-virtual {v15, v4, v0}, Lo0;->a(Lf0;[Ljava/lang/Object;)V
    :try_end_14
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_14 .. :try_end_14} :catch_11

    .line 1071
    .line 1072
    .line 1073
    goto :goto_1c

    .line 1074
    :catch_11
    move-exception v0

    .line 1075
    new-instance v1, Ljava/lang/RuntimeException;

    .line 1076
    .line 1077
    const-string v2, "Failed to encode APK Signature Scheme v3 signer cert"

    .line 1078
    .line 1079
    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1080
    .line 1081
    .line 1082
    throw v1

    .line 1083
    :cond_21
    :try_start_15
    invoke-virtual {v3, v0}, Lya;->b(Ljava/security/cert/X509Certificate;)Lya;

    .line 1084
    .line 1085
    .line 1086
    move-result-object v0

    .line 1087
    iget-object v0, v0, Lya;->b:Ljava/util/ArrayList;

    .line 1088
    .line 1089
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 1090
    .line 1091
    .line 1092
    move-result v0
    :try_end_15
    .catch Ljava/lang/IllegalArgumentException; {:try_start_15 .. :try_end_15} :catch_12

    .line 1093
    const/4 v6, 0x1

    .line 1094
    if-eq v0, v6, :cond_1b

    .line 1095
    .line 1096
    const/4 v6, 0x0

    .line 1097
    :try_start_16
    new-array v0, v6, [Ljava/lang/Object;
    :try_end_16
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_16} :catch_13

    .line 1098
    .line 1099
    :try_start_17
    invoke-virtual {v15, v4, v0}, Lo0;->a(Lf0;[Ljava/lang/Object;)V
    :try_end_17
    .catch Ljava/lang/IllegalArgumentException; {:try_start_17 .. :try_end_17} :catch_12

    .line 1100
    .line 1101
    .line 1102
    goto/16 :goto_1c

    .line 1103
    .line 1104
    :catch_12
    const/4 v6, 0x0

    .line 1105
    :catch_13
    new-array v0, v6, [Ljava/lang/Object;

    .line 1106
    .line 1107
    invoke-virtual {v15, v4, v0}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 1108
    .line 1109
    .line 1110
    :goto_20
    iget-boolean v0, v15, Lo0;->p:Z

    .line 1111
    .line 1112
    iget-object v3, v15, Lo0;->h:Ljava/util/ArrayList;

    .line 1113
    .line 1114
    if-eqz v0, :cond_2c

    .line 1115
    .line 1116
    iget-object v0, v15, Lo0;->i:Ljava/util/ArrayList;

    .line 1117
    .line 1118
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1119
    .line 1120
    .line 1121
    move-result-object v4

    .line 1122
    check-cast v4, Ln0;

    .line 1123
    .line 1124
    iget-object v4, v4, Ln0;->b:Ljava/util/ArrayList;

    .line 1125
    .line 1126
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1127
    .line 1128
    .line 1129
    move-result v5

    .line 1130
    sget-object v6, Lf0;->M0:Lf0;

    .line 1131
    .line 1132
    const/4 v7, 0x1

    .line 1133
    if-eq v5, v7, :cond_22

    .line 1134
    .line 1135
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1136
    .line 1137
    .line 1138
    move-result v5

    .line 1139
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1140
    .line 1141
    .line 1142
    move-result-object v5

    .line 1143
    filled-new-array {v5}, [Ljava/lang/Object;

    .line 1144
    .line 1145
    .line 1146
    move-result-object v5

    .line 1147
    invoke-virtual {v15, v6, v5}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 1148
    .line 1149
    .line 1150
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1151
    .line 1152
    .line 1153
    move-result v5

    .line 1154
    if-eqz v5, :cond_22

    .line 1155
    .line 1156
    goto/16 :goto_2f

    .line 1157
    .line 1158
    :cond_22
    const/4 v11, 0x0

    .line 1159
    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1160
    .line 1161
    .line 1162
    move-result-object v4

    .line 1163
    check-cast v4, Lr;

    .line 1164
    .line 1165
    iget-object v4, v4, Lr;->b:[B

    .line 1166
    .line 1167
    iget-boolean v5, v15, Lo0;->n:Z

    .line 1168
    .line 1169
    sget-object v7, Lf0;->I0:Lf0;

    .line 1170
    .line 1171
    if-eqz v5, :cond_28

    .line 1172
    .line 1173
    iget-boolean v5, v15, Lo0;->o:Z

    .line 1174
    .line 1175
    if-eqz v5, :cond_23

    .line 1176
    .line 1177
    const/4 v8, 0x2

    .line 1178
    goto :goto_21

    .line 1179
    :cond_23
    const/4 v8, 0x1

    .line 1180
    :goto_21
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 1181
    .line 1182
    .line 1183
    move-result v10

    .line 1184
    if-eq v10, v8, :cond_25

    .line 1185
    .line 1186
    if-eqz v5, :cond_24

    .line 1187
    .line 1188
    sget-object v7, Lf0;->J0:Lf0;

    .line 1189
    .line 1190
    :cond_24
    const/4 v11, 0x0

    .line 1191
    new-array v0, v11, [Ljava/lang/Object;

    .line 1192
    .line 1193
    invoke-virtual {v15, v7, v0}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 1194
    .line 1195
    .line 1196
    return-object v15

    .line 1197
    :cond_25
    const/4 v11, 0x0

    .line 1198
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1199
    .line 1200
    .line 1201
    move-result-object v7

    .line 1202
    check-cast v7, Ln0;

    .line 1203
    .line 1204
    iget-object v7, v7, Ln0;->a:Ljava/util/ArrayList;

    .line 1205
    .line 1206
    invoke-static {v2, v7, v4, v15}, Lp0;->b(Ljava/util/ArrayList;Ljava/util/ArrayList;[BLo0;)V

    .line 1207
    .line 1208
    .line 1209
    if-eqz v5, :cond_27

    .line 1210
    .line 1211
    const/4 v5, 0x1

    .line 1212
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1213
    .line 1214
    .line 1215
    move-result-object v4

    .line 1216
    check-cast v4, Ln0;

    .line 1217
    .line 1218
    iget-object v4, v4, Ln0;->b:Ljava/util/ArrayList;

    .line 1219
    .line 1220
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1221
    .line 1222
    .line 1223
    move-result v7

    .line 1224
    if-eq v7, v5, :cond_26

    .line 1225
    .line 1226
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1227
    .line 1228
    .line 1229
    move-result v5

    .line 1230
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1231
    .line 1232
    .line 1233
    move-result-object v5

    .line 1234
    filled-new-array {v5}, [Ljava/lang/Object;

    .line 1235
    .line 1236
    .line 1237
    move-result-object v5

    .line 1238
    invoke-virtual {v15, v6, v5}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 1239
    .line 1240
    .line 1241
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1242
    .line 1243
    .line 1244
    move-result v5

    .line 1245
    if-eqz v5, :cond_26

    .line 1246
    .line 1247
    goto/16 :goto_2f

    .line 1248
    .line 1249
    :cond_26
    const/4 v6, 0x0

    .line 1250
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1251
    .line 1252
    .line 1253
    move-result-object v4

    .line 1254
    check-cast v4, Lr;

    .line 1255
    .line 1256
    iget-object v4, v4, Lr;->b:[B

    .line 1257
    .line 1258
    const/4 v6, 0x1

    .line 1259
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1260
    .line 1261
    .line 1262
    move-result-object v0

    .line 1263
    check-cast v0, Ln0;

    .line 1264
    .line 1265
    iget-object v0, v0, Ln0;->a:Ljava/util/ArrayList;

    .line 1266
    .line 1267
    invoke-static {v3, v0, v4, v15}, Lp0;->b(Ljava/util/ArrayList;Ljava/util/ArrayList;[BLo0;)V

    .line 1268
    .line 1269
    .line 1270
    goto :goto_22

    .line 1271
    :cond_27
    const/4 v6, 0x1

    .line 1272
    goto :goto_22

    .line 1273
    :cond_28
    const/4 v6, 0x1

    .line 1274
    iget-boolean v5, v15, Lo0;->m:Z

    .line 1275
    .line 1276
    if-eqz v5, :cond_2b

    .line 1277
    .line 1278
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 1279
    .line 1280
    .line 1281
    move-result v5

    .line 1282
    const/4 v11, 0x0

    .line 1283
    if-eq v5, v6, :cond_29

    .line 1284
    .line 1285
    new-array v5, v11, [Ljava/lang/Object;

    .line 1286
    .line 1287
    invoke-virtual {v15, v7, v5}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 1288
    .line 1289
    .line 1290
    :cond_29
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 1291
    .line 1292
    .line 1293
    move-result v5

    .line 1294
    if-eq v5, v6, :cond_2a

    .line 1295
    .line 1296
    new-array v5, v11, [Ljava/lang/Object;

    .line 1297
    .line 1298
    invoke-virtual {v15, v7, v5}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 1299
    .line 1300
    .line 1301
    :cond_2a
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1302
    .line 1303
    .line 1304
    move-result-object v0

    .line 1305
    check-cast v0, Ln0;

    .line 1306
    .line 1307
    iget-object v0, v0, Ln0;->a:Ljava/util/ArrayList;

    .line 1308
    .line 1309
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1310
    .line 1311
    .line 1312
    move-result-object v5

    .line 1313
    check-cast v5, Lk0;

    .line 1314
    .line 1315
    iget-object v5, v5, Lk0;->b:Ljava/util/ArrayList;

    .line 1316
    .line 1317
    invoke-static {v0, v5, v15}, Lp0;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Lo0;)V

    .line 1318
    .line 1319
    .line 1320
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1321
    .line 1322
    .line 1323
    move-result-object v0

    .line 1324
    check-cast v0, Lk0;

    .line 1325
    .line 1326
    iget-object v0, v0, Lk0;->d:Ljava/util/ArrayList;

    .line 1327
    .line 1328
    invoke-static {v0}, Lp0;->e(Ljava/util/ArrayList;)[B

    .line 1329
    .line 1330
    .line 1331
    move-result-object v0

    .line 1332
    invoke-static {v4, v0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 1333
    .line 1334
    .line 1335
    move-result v5

    .line 1336
    if-nez v5, :cond_2c

    .line 1337
    .line 1338
    invoke-static {v0}, Lc5;->s([B)Ljava/lang/String;

    .line 1339
    .line 1340
    .line 1341
    move-result-object v0

    .line 1342
    invoke-static {v4}, Lc5;->s([B)Ljava/lang/String;

    .line 1343
    .line 1344
    .line 1345
    move-result-object v4

    .line 1346
    filled-new-array {v12, v0, v4}, [Ljava/lang/Object;

    .line 1347
    .line 1348
    .line 1349
    move-result-object v0

    .line 1350
    sget-object v4, Lf0;->L0:Lf0;

    .line 1351
    .line 1352
    invoke-virtual {v15, v4, v0}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 1353
    .line 1354
    .line 1355
    goto :goto_22

    .line 1356
    :cond_2b
    new-instance v0, Ljava/lang/RuntimeException;

    .line 1357
    .line 1358
    const-string v1, "V4 signature must be also verified with V2/V3"

    .line 1359
    .line 1360
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 1361
    .line 1362
    .line 1363
    throw v0

    .line 1364
    :cond_2c
    :goto_22
    invoke-virtual/range {v21 .. v21}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 1365
    .line 1366
    .line 1367
    move-result-object v0

    .line 1368
    :try_start_18
    const-string v4, "uses-sdk"

    .line 1369
    .line 1370
    const v5, 0x1010270

    .line 1371
    .line 1372
    .line 1373
    invoke-static {v0, v4, v5}, Lab;->e(Ljava/nio/ByteBuffer;Ljava/lang/String;I)I

    .line 1374
    .line 1375
    .line 1376
    move-result v0
    :try_end_18
    .catch Li; {:try_start_18 .. :try_end_18} :catch_14

    .line 1377
    :goto_23
    const/16 v4, 0x1e

    .line 1378
    .line 1379
    goto :goto_25

    .line 1380
    :catch_14
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 1381
    .line 1382
    .line 1383
    :try_start_19
    invoke-static {v0}, Lab;->g(Ljava/nio/ByteBuffer;)I

    .line 1384
    .line 1385
    .line 1386
    move-result v4
    :try_end_19
    .catch Li; {:try_start_19 .. :try_end_19} :catch_15

    .line 1387
    goto :goto_24

    .line 1388
    :catch_15
    const/4 v4, 0x1

    .line 1389
    :goto_24
    move v0, v4

    .line 1390
    goto :goto_23

    .line 1391
    :goto_25
    if-lt v0, v4, :cond_2d

    .line 1392
    .line 1393
    const/4 v4, 0x2

    .line 1394
    :goto_26
    const/4 v6, 0x1

    .line 1395
    goto :goto_27

    .line 1396
    :cond_2d
    const/4 v4, 0x1

    .line 1397
    goto :goto_26

    .line 1398
    :goto_27
    if-le v4, v6, :cond_31

    .line 1399
    .line 1400
    const v5, 0x7fffffff

    .line 1401
    .line 1402
    .line 1403
    if-lt v5, v0, :cond_31

    .line 1404
    .line 1405
    const/4 v5, 0x2

    .line 1406
    if-eq v4, v5, :cond_2e

    .line 1407
    .line 1408
    goto :goto_28

    .line 1409
    :cond_2e
    iget-boolean v5, v15, Lo0;->m:Z

    .line 1410
    .line 1411
    if-eqz v5, :cond_2f

    .line 1412
    .line 1413
    goto :goto_28

    .line 1414
    :cond_2f
    iget-boolean v5, v15, Lo0;->n:Z

    .line 1415
    .line 1416
    if-nez v5, :cond_31

    .line 1417
    .line 1418
    iget-boolean v5, v15, Lo0;->o:Z

    .line 1419
    .line 1420
    if-eqz v5, :cond_30

    .line 1421
    .line 1422
    goto :goto_28

    .line 1423
    :cond_30
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1424
    .line 1425
    .line 1426
    move-result-object v0

    .line 1427
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1428
    .line 1429
    .line 1430
    move-result-object v4

    .line 1431
    filled-new-array {v0, v4}, [Ljava/lang/Object;

    .line 1432
    .line 1433
    .line 1434
    move-result-object v0

    .line 1435
    sget-object v4, Lf0;->C:Lf0;

    .line 1436
    .line 1437
    invoke-virtual {v15, v4, v0}, Lo0;->a(Lf0;[Ljava/lang/Object;)V

    .line 1438
    .line 1439
    .line 1440
    :cond_31
    :goto_28
    invoke-virtual {v15}, Lo0;->b()Z

    .line 1441
    .line 1442
    .line 1443
    move-result v0

    .line 1444
    if-eqz v0, :cond_32

    .line 1445
    .line 1446
    goto/16 :goto_2f

    .line 1447
    .line 1448
    :cond_32
    const/4 v6, 0x1

    .line 1449
    iput-boolean v6, v15, Lo0;->k:Z

    .line 1450
    .line 1451
    iget-boolean v0, v15, Lo0;->o:Z

    .line 1452
    .line 1453
    iget-object v4, v15, Lo0;->c:Ljava/util/ArrayList;

    .line 1454
    .line 1455
    if-eqz v0, :cond_34

    .line 1456
    .line 1457
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 1458
    .line 1459
    .line 1460
    move-result v0

    .line 1461
    sub-int/2addr v0, v6

    .line 1462
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1463
    .line 1464
    .line 1465
    move-result-object v0

    .line 1466
    check-cast v0, Lm0;

    .line 1467
    .line 1468
    iget-object v0, v0, Lm0;->a:Ljava/util/ArrayList;

    .line 1469
    .line 1470
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1471
    .line 1472
    .line 1473
    move-result v1

    .line 1474
    if-eqz v1, :cond_33

    .line 1475
    .line 1476
    const/4 v9, 0x0

    .line 1477
    goto :goto_29

    .line 1478
    :cond_33
    const/4 v6, 0x0

    .line 1479
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1480
    .line 1481
    .line 1482
    move-result-object v0

    .line 1483
    move-object v9, v0

    .line 1484
    check-cast v9, Ljava/security/cert/X509Certificate;

    .line 1485
    .line 1486
    :goto_29
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1487
    .line 1488
    .line 1489
    goto/16 :goto_2f

    .line 1490
    .line 1491
    :cond_34
    iget-boolean v0, v15, Lo0;->n:Z

    .line 1492
    .line 1493
    if-eqz v0, :cond_36

    .line 1494
    .line 1495
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 1496
    .line 1497
    .line 1498
    move-result v0

    .line 1499
    const/16 v16, 0x1

    .line 1500
    .line 1501
    add-int/lit8 v0, v0, -0x1

    .line 1502
    .line 1503
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1504
    .line 1505
    .line 1506
    move-result-object v0

    .line 1507
    check-cast v0, Lm0;

    .line 1508
    .line 1509
    iget-object v0, v0, Lm0;->a:Ljava/util/ArrayList;

    .line 1510
    .line 1511
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1512
    .line 1513
    .line 1514
    move-result v1

    .line 1515
    if-eqz v1, :cond_35

    .line 1516
    .line 1517
    const/4 v9, 0x0

    .line 1518
    goto :goto_2a

    .line 1519
    :cond_35
    const/4 v6, 0x0

    .line 1520
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1521
    .line 1522
    .line 1523
    move-result-object v0

    .line 1524
    move-object v9, v0

    .line 1525
    check-cast v9, Ljava/security/cert/X509Certificate;

    .line 1526
    .line 1527
    :goto_2a
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1528
    .line 1529
    .line 1530
    goto :goto_2f

    .line 1531
    :cond_36
    iget-boolean v0, v15, Lo0;->m:Z

    .line 1532
    .line 1533
    if-eqz v0, :cond_38

    .line 1534
    .line 1535
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 1536
    .line 1537
    .line 1538
    move-result v0

    .line 1539
    const/4 v5, 0x0

    .line 1540
    :goto_2b
    if-ge v5, v0, :cond_3a

    .line 1541
    .line 1542
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1543
    .line 1544
    .line 1545
    move-result-object v2

    .line 1546
    add-int/lit8 v5, v5, 0x1

    .line 1547
    .line 1548
    check-cast v2, Lk0;

    .line 1549
    .line 1550
    iget-object v2, v2, Lk0;->b:Ljava/util/ArrayList;

    .line 1551
    .line 1552
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1553
    .line 1554
    .line 1555
    move-result v3

    .line 1556
    if-eqz v3, :cond_37

    .line 1557
    .line 1558
    const/4 v2, 0x0

    .line 1559
    goto :goto_2c

    .line 1560
    :cond_37
    const/4 v6, 0x0

    .line 1561
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1562
    .line 1563
    .line 1564
    move-result-object v2

    .line 1565
    check-cast v2, Ljava/security/cert/X509Certificate;

    .line 1566
    .line 1567
    :goto_2c
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1568
    .line 1569
    .line 1570
    goto :goto_2b

    .line 1571
    :cond_38
    iget-boolean v0, v15, Lo0;->l:Z

    .line 1572
    .line 1573
    if-eqz v0, :cond_3b

    .line 1574
    .line 1575
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 1576
    .line 1577
    .line 1578
    move-result v0

    .line 1579
    const/4 v5, 0x0

    .line 1580
    :goto_2d
    if-ge v5, v0, :cond_3a

    .line 1581
    .line 1582
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1583
    .line 1584
    .line 1585
    move-result-object v1

    .line 1586
    add-int/lit8 v5, v5, 0x1

    .line 1587
    .line 1588
    check-cast v1, Lj0;

    .line 1589
    .line 1590
    iget-object v1, v1, Lj0;->b:Ljava/util/ArrayList;

    .line 1591
    .line 1592
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1593
    .line 1594
    .line 1595
    move-result v2

    .line 1596
    if-eqz v2, :cond_39

    .line 1597
    .line 1598
    const/4 v1, 0x0

    .line 1599
    const/4 v6, 0x0

    .line 1600
    goto :goto_2e

    .line 1601
    :cond_39
    const/4 v6, 0x0

    .line 1602
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1603
    .line 1604
    .line 1605
    move-result-object v1

    .line 1606
    check-cast v1, Ljava/security/cert/X509Certificate;

    .line 1607
    .line 1608
    :goto_2e
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1609
    .line 1610
    .line 1611
    goto :goto_2d

    .line 1612
    :cond_3a
    :goto_2f
    return-object v15

    .line 1613
    :cond_3b
    new-instance v0, Ljava/lang/RuntimeException;

    .line 1614
    .line 1615
    const-string v1, "APK verified, but has not verified using any of v1, v2 or v3 schemes"

    .line 1616
    .line 1617
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 1618
    .line 1619
    .line 1620
    throw v0

    .line 1621
    :cond_3c
    :try_start_1a
    new-instance v0, Li;

    .line 1622
    .line 1623
    const-string v1, "Missing AndroidManifest.xml"

    .line 1624
    .line 1625
    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 1626
    .line 1627
    .line 1628
    throw v0
    :try_end_1a
    .catch Lqb; {:try_start_1a .. :try_end_1a} :catch_16

    .line 1629
    :catch_16
    move-exception v0

    .line 1630
    new-instance v1, Li;

    .line 1631
    .line 1632
    const-string v2, "Failed to read AndroidManifest.xml"

    .line 1633
    .line 1634
    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1635
    .line 1636
    .line 1637
    throw v1

    .line 1638
    :catch_17
    move-exception v0

    .line 1639
    new-instance v1, Li;

    .line 1640
    .line 1641
    const-string v2, "Malformed APK: not a ZIP archive"

    .line 1642
    .line 1643
    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1644
    .line 1645
    .line 1646
    throw v1
.end method
