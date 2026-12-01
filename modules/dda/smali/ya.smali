.class public final Lya;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final a:I

.field public final b:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(ILjava/util/ArrayList;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lya;->a:I

    .line 5
    .line 6
    iput-object p2, p0, Lya;->b:Ljava/util/ArrayList;

    .line 7
    .line 8
    return-void
.end method

.method public static a(Ljava/util/ArrayList;)Lya;
    .locals 13

    .line 1
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    const/4 v0, 0x0

    .line 10
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    check-cast v1, Lya;

    .line 15
    .line 16
    const/4 v2, 0x1

    .line 17
    move v3, v2

    .line 18
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 19
    .line 20
    .line 21
    move-result v4

    .line 22
    if-ge v3, v4, :cond_a

    .line 23
    .line 24
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    check-cast v4, Lya;

    .line 29
    .line 30
    iget-object v5, v1, Lya;->b:Ljava/util/ArrayList;

    .line 31
    .line 32
    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    check-cast v5, Lmb;

    .line 37
    .line 38
    iget-object v5, v5, Lmb;->a:Lu7;

    .line 39
    .line 40
    iget-object v6, v4, Lya;->b:Ljava/util/ArrayList;

    .line 41
    .line 42
    move v7, v0

    .line 43
    :goto_1
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 44
    .line 45
    .line 46
    move-result v8

    .line 47
    if-ge v7, v8, :cond_2

    .line 48
    .line 49
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v8

    .line 53
    check-cast v8, Lmb;

    .line 54
    .line 55
    iget-object v8, v8, Lmb;->a:Lu7;

    .line 56
    .line 57
    invoke-virtual {v8, v5}, Lu7;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v8

    .line 61
    if-eqz v8, :cond_1

    .line 62
    .line 63
    move-object v5, v1

    .line 64
    move-object v6, v4

    .line 65
    goto :goto_2

    .line 66
    :cond_1
    add-int/lit8 v7, v7, 0x1

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_2
    move-object v6, v1

    .line 70
    move-object v5, v4

    .line 71
    :goto_2
    iget-object v6, v6, Lya;->b:Ljava/util/ArrayList;

    .line 72
    .line 73
    iget-object v5, v5, Lya;->b:Ljava/util/ArrayList;

    .line 74
    .line 75
    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v7

    .line 79
    check-cast v7, Lmb;

    .line 80
    .line 81
    new-instance v8, Ljava/util/ArrayList;

    .line 82
    .line 83
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 84
    .line 85
    .line 86
    move v9, v0

    .line 87
    :goto_3
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 88
    .line 89
    .line 90
    move-result v10

    .line 91
    if-ge v9, v10, :cond_4

    .line 92
    .line 93
    add-int/lit8 v10, v9, 0x1

    .line 94
    .line 95
    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v9

    .line 99
    check-cast v9, Lmb;

    .line 100
    .line 101
    iget-object v11, v9, Lmb;->a:Lu7;

    .line 102
    .line 103
    iget-object v12, v7, Lmb;->a:Lu7;

    .line 104
    .line 105
    invoke-virtual {v11, v12}, Lu7;->equals(Ljava/lang/Object;)Z

    .line 106
    .line 107
    .line 108
    move-result v11

    .line 109
    if-eqz v11, :cond_3

    .line 110
    .line 111
    move v9, v10

    .line 112
    goto :goto_4

    .line 113
    :cond_3
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    move v9, v10

    .line 117
    goto :goto_3

    .line 118
    :cond_4
    :goto_4
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 119
    .line 120
    .line 121
    move-result v10

    .line 122
    if-eq v9, v10, :cond_9

    .line 123
    .line 124
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 125
    .line 126
    .line 127
    move v7, v2

    .line 128
    :goto_5
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 129
    .line 130
    .line 131
    move-result v10

    .line 132
    if-ge v9, v10, :cond_6

    .line 133
    .line 134
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 135
    .line 136
    .line 137
    move-result v10

    .line 138
    if-ge v7, v10, :cond_6

    .line 139
    .line 140
    add-int/lit8 v10, v9, 0x1

    .line 141
    .line 142
    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object v9

    .line 146
    check-cast v9, Lmb;

    .line 147
    .line 148
    add-int/lit8 v11, v7, 0x1

    .line 149
    .line 150
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object v7

    .line 154
    check-cast v7, Lmb;

    .line 155
    .line 156
    iget-object v9, v9, Lmb;->a:Lu7;

    .line 157
    .line 158
    iget-object v12, v7, Lmb;->a:Lu7;

    .line 159
    .line 160
    invoke-virtual {v9, v12}, Lu7;->equals(Ljava/lang/Object;)Z

    .line 161
    .line 162
    .line 163
    move-result v9

    .line 164
    if-eqz v9, :cond_5

    .line 165
    .line 166
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    .line 168
    .line 169
    move v9, v10

    .line 170
    move v7, v11

    .line 171
    goto :goto_5

    .line 172
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 173
    .line 174
    const-string v0, "The provided lineage diverges from this lineage"

    .line 175
    .line 176
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 177
    .line 178
    .line 179
    throw p0

    .line 180
    :cond_6
    :goto_6
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 181
    .line 182
    .line 183
    move-result v10

    .line 184
    if-ge v9, v10, :cond_7

    .line 185
    .line 186
    add-int/lit8 v10, v9, 0x1

    .line 187
    .line 188
    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    move-result-object v9

    .line 192
    check-cast v9, Lmb;

    .line 193
    .line 194
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 195
    .line 196
    .line 197
    move v9, v10

    .line 198
    goto :goto_6

    .line 199
    :cond_7
    :goto_7
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 200
    .line 201
    .line 202
    move-result v6

    .line 203
    if-ge v7, v6, :cond_8

    .line 204
    .line 205
    add-int/lit8 v6, v7, 0x1

    .line 206
    .line 207
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 208
    .line 209
    .line 210
    move-result-object v7

    .line 211
    check-cast v7, Lmb;

    .line 212
    .line 213
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 214
    .line 215
    .line 216
    move v7, v6

    .line 217
    goto :goto_7

    .line 218
    :cond_8
    new-instance v5, Lya;

    .line 219
    .line 220
    iget v1, v1, Lya;->a:I

    .line 221
    .line 222
    iget v4, v4, Lya;->a:I

    .line 223
    .line 224
    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    .line 225
    .line 226
    .line 227
    move-result v1

    .line 228
    invoke-direct {v5, v1, v8}, Lya;-><init>(ILjava/util/ArrayList;)V

    .line 229
    .line 230
    .line 231
    add-int/lit8 v3, v3, 0x1

    .line 232
    .line 233
    move-object v1, v5

    .line 234
    goto/16 :goto_0

    .line 235
    .line 236
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 237
    .line 238
    const-string v0, "The provided lineage is not a descendant or an ancestor of this lineage"

    .line 239
    .line 240
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 241
    .line 242
    .line 243
    throw p0

    .line 244
    :cond_a
    return-object v1
.end method

.method public static c([B)Lya;
    .locals 18

    .line 1
    invoke-static/range {p0 .. p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const-string v2, " when parsing V3SigningCertificateLineage object"

    .line 12
    .line 13
    new-instance v3, Ljava/util/ArrayList;

    .line 14
    .line 15
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 16
    .line 17
    .line 18
    const/4 v5, 0x0

    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 22
    .line 23
    .line 24
    move-result v6

    .line 25
    if-nez v6, :cond_1

    .line 26
    .line 27
    :cond_0
    const/16 p0, 0x0

    .line 28
    .line 29
    goto/16 :goto_b

    .line 30
    .line 31
    :cond_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    .line 32
    .line 33
    .line 34
    move-result-object v6

    .line 35
    if-ne v6, v1, :cond_9

    .line 36
    .line 37
    :try_start_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    const/4 v6, 0x1

    .line 42
    if-ne v1, v6, :cond_8

    .line 43
    .line 44
    new-instance v1, Ljava/util/HashSet;

    .line 45
    .line 46
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V
    :try_end_0
    .catch Li; {:try_start_0 .. :try_end_0} :catch_19
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_19
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_13
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_12
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_0 .. :try_end_0} :catch_11
    .catch Ljava/security/SignatureException; {:try_start_0 .. :try_end_0} :catch_10
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_f

    .line 47
    .line 48
    .line 49
    move v6, v5

    .line 50
    move v7, v6

    .line 51
    const/4 v8, 0x0

    .line 52
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 53
    .line 54
    .line 55
    move-result v9

    .line 56
    if-eqz v9, :cond_a

    .line 57
    .line 58
    add-int/lit8 v6, v6, 0x1

    .line 59
    .line 60
    invoke-static {v0}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 61
    .line 62
    .line 63
    move-result-object v9

    .line 64
    invoke-static {v9}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 65
    .line 66
    .line 67
    move-result-object v10

    .line 68
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->getInt()I

    .line 69
    .line 70
    .line 71
    move-result v16

    .line 72
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->getInt()I

    .line 73
    .line 74
    .line 75
    move-result v17

    .line 76
    invoke-static {v7}, Lva;->a(I)Lva;

    .line 77
    .line 78
    .line 79
    move-result-object v11

    .line 80
    invoke-static {v9}, Lc5;->m(Ljava/nio/ByteBuffer;)[B

    .line 81
    .line 82
    .line 83
    move-result-object v15
    :try_end_1
    .catch Li; {:try_start_1 .. :try_end_1} :catch_19
    .catch Ljava/nio/BufferUnderflowException; {:try_start_1 .. :try_end_1} :catch_19
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_e
    .catch Ljava/security/InvalidKeyException; {:try_start_1 .. :try_end_1} :catch_d
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_1 .. :try_end_1} :catch_c
    .catch Ljava/security/SignatureException; {:try_start_1 .. :try_end_1} :catch_b
    .catch Ljava/security/cert/CertificateException; {:try_start_1 .. :try_end_1} :catch_a

    .line 84
    const-string v12, " when verifying V3SigningCertificateLineage object"

    .line 85
    .line 86
    if-eqz v8, :cond_4

    .line 87
    .line 88
    :try_start_2
    iget-object v11, v11, Lva;->d:Lfa;

    .line 89
    .line 90
    iget-object v13, v11, Lfa;->a:Ljava/lang/Object;

    .line 91
    .line 92
    check-cast v13, Ljava/lang/String;

    .line 93
    .line 94
    iget-object v11, v11, Lfa;->b:Ljava/lang/Object;

    .line 95
    .line 96
    check-cast v11, Ljava/security/spec/AlgorithmParameterSpec;
    :try_end_2
    .catch Li; {:try_start_2 .. :try_end_2} :catch_19
    .catch Ljava/nio/BufferUnderflowException; {:try_start_2 .. :try_end_2} :catch_19
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_2} :catch_e
    .catch Ljava/security/InvalidKeyException; {:try_start_2 .. :try_end_2} :catch_d
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_2 .. :try_end_2} :catch_c
    .catch Ljava/security/SignatureException; {:try_start_2 .. :try_end_2} :catch_b
    .catch Ljava/security/cert/CertificateException; {:try_start_2 .. :try_end_2} :catch_a

    .line 97
    .line 98
    :try_start_3
    iget-object v14, v8, Lu7;->a:Ljava/security/cert/X509Certificate;

    .line 99
    .line 100
    invoke-virtual {v14}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    .line 101
    .line 102
    .line 103
    move-result-object v14
    :try_end_3
    .catch Li; {:try_start_3 .. :try_end_3} :catch_19
    .catch Ljava/nio/BufferUnderflowException; {:try_start_3 .. :try_end_3} :catch_9
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3 .. :try_end_3} :catch_8
    .catch Ljava/security/InvalidKeyException; {:try_start_3 .. :try_end_3} :catch_7
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/security/SignatureException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/security/cert/CertificateException; {:try_start_3 .. :try_end_3} :catch_a

    .line 104
    const/16 p0, 0x0

    .line 105
    .line 106
    :try_start_4
    invoke-static {v13}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    .line 107
    .line 108
    .line 109
    move-result-object v4

    .line 110
    invoke-virtual {v4, v14}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    .line 111
    .line 112
    .line 113
    if-eqz v11, :cond_2

    .line 114
    .line 115
    invoke-virtual {v4, v11}, Ljava/security/Signature;->setParameter(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 116
    .line 117
    .line 118
    goto :goto_3

    .line 119
    :catch_0
    move-exception v0

    .line 120
    :goto_1
    move v5, v6

    .line 121
    goto/16 :goto_8

    .line 122
    .line 123
    :catch_1
    move-exception v0

    .line 124
    :goto_2
    move v5, v6

    .line 125
    goto/16 :goto_9

    .line 126
    .line 127
    :catch_2
    move-exception v0

    .line 128
    goto :goto_2

    .line 129
    :catch_3
    move-exception v0

    .line 130
    goto :goto_2

    .line 131
    :catch_4
    move-exception v0

    .line 132
    goto :goto_2

    .line 133
    :cond_2
    :goto_3
    invoke-virtual {v4, v10}, Ljava/security/Signature;->update(Ljava/nio/ByteBuffer;)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v4, v15}, Ljava/security/Signature;->verify([B)Z

    .line 137
    .line 138
    .line 139
    move-result v4

    .line 140
    if-eqz v4, :cond_3

    .line 141
    .line 142
    goto :goto_5

    .line 143
    :cond_3
    new-instance v0, Ljava/lang/SecurityException;

    .line 144
    .line 145
    new-instance v1, Ljava/lang/StringBuilder;

    .line 146
    .line 147
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 148
    .line 149
    .line 150
    const-string v3, "Unable to verify signature of certificate #"

    .line 151
    .line 152
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    .line 154
    .line 155
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    const-string v3, " using "

    .line 159
    .line 160
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    .line 162
    .line 163
    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    .line 165
    .line 166
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    .line 168
    .line 169
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object v1

    .line 173
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 174
    .line 175
    .line 176
    throw v0

    .line 177
    :catch_5
    move-exception v0

    .line 178
    goto :goto_4

    .line 179
    :catch_6
    move-exception v0

    .line 180
    goto :goto_4

    .line 181
    :catch_7
    move-exception v0

    .line 182
    goto :goto_4

    .line 183
    :catch_8
    move-exception v0

    .line 184
    goto :goto_4

    .line 185
    :catch_9
    move-exception v0

    .line 186
    goto/16 :goto_a

    .line 187
    .line 188
    :catch_a
    move-exception v0

    .line 189
    const/16 p0, 0x0

    .line 190
    .line 191
    goto :goto_1

    .line 192
    :catch_b
    move-exception v0

    .line 193
    :goto_4
    const/16 p0, 0x0

    .line 194
    .line 195
    goto :goto_2

    .line 196
    :catch_c
    move-exception v0

    .line 197
    goto :goto_4

    .line 198
    :catch_d
    move-exception v0

    .line 199
    goto :goto_4

    .line 200
    :catch_e
    move-exception v0

    .line 201
    goto :goto_4

    .line 202
    :cond_4
    const/16 p0, 0x0

    .line 203
    .line 204
    :goto_5
    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 205
    .line 206
    .line 207
    invoke-static {v10}, Lc5;->m(Ljava/nio/ByteBuffer;)[B

    .line 208
    .line 209
    .line 210
    move-result-object v4

    .line 211
    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->getInt()I

    .line 212
    .line 213
    .line 214
    move-result v10

    .line 215
    if-eqz v8, :cond_6

    .line 216
    .line 217
    if-ne v7, v10, :cond_5

    .line 218
    .line 219
    goto :goto_6

    .line 220
    :cond_5
    new-instance v0, Ljava/lang/SecurityException;

    .line 221
    .line 222
    new-instance v1, Ljava/lang/StringBuilder;

    .line 223
    .line 224
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 225
    .line 226
    .line 227
    const-string v3, "Signing algorithm ID mismatch for certificate #"

    .line 228
    .line 229
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    .line 231
    .line 232
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 233
    .line 234
    .line 235
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    .line 237
    .line 238
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 239
    .line 240
    .line 241
    move-result-object v1

    .line 242
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 243
    .line 244
    .line 245
    throw v0

    .line 246
    :cond_6
    :goto_6
    invoke-static {v4}, Lpb;->a([B)Ljava/security/cert/X509Certificate;

    .line 247
    .line 248
    .line 249
    move-result-object v7

    .line 250
    new-instance v12, Lu7;

    .line 251
    .line 252
    invoke-direct {v12, v7, v4}, Lu7;-><init>(Ljava/security/cert/X509Certificate;[B)V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v1, v12}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 256
    .line 257
    .line 258
    move-result v4

    .line 259
    if-nez v4, :cond_7

    .line 260
    .line 261
    invoke-virtual {v1, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 262
    .line 263
    .line 264
    new-instance v11, Lmb;

    .line 265
    .line 266
    invoke-static {v10}, Lva;->a(I)Lva;

    .line 267
    .line 268
    .line 269
    move-result-object v13

    .line 270
    invoke-static/range {v17 .. v17}, Lva;->a(I)Lva;

    .line 271
    .line 272
    .line 273
    move-result-object v14

    .line 274
    invoke-direct/range {v11 .. v16}, Lmb;-><init>(Lu7;Lva;Lva;[BI)V

    .line 275
    .line 276
    .line 277
    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 278
    .line 279
    .line 280
    move-object v8, v12

    .line 281
    move/from16 v7, v17

    .line 282
    .line 283
    goto/16 :goto_0

    .line 284
    .line 285
    :cond_7
    new-instance v0, Ljava/lang/SecurityException;

    .line 286
    .line 287
    new-instance v1, Ljava/lang/StringBuilder;

    .line 288
    .line 289
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 290
    .line 291
    .line 292
    const-string v3, "Encountered duplicate entries in SigningCertificateLineage at certificate #"

    .line 293
    .line 294
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    .line 296
    .line 297
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 298
    .line 299
    .line 300
    const-string v3, ".  All signing certificates should be unique"

    .line 301
    .line 302
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    .line 304
    .line 305
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 306
    .line 307
    .line 308
    move-result-object v1

    .line 309
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 310
    .line 311
    .line 312
    throw v0
    :try_end_4
    .catch Li; {:try_start_4 .. :try_end_4} :catch_19
    .catch Ljava/nio/BufferUnderflowException; {:try_start_4 .. :try_end_4} :catch_19
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/security/InvalidKeyException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/security/SignatureException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/security/cert/CertificateException; {:try_start_4 .. :try_end_4} :catch_0

    .line 313
    :catch_f
    move-exception v0

    .line 314
    const/16 p0, 0x0

    .line 315
    .line 316
    goto :goto_8

    .line 317
    :catch_10
    move-exception v0

    .line 318
    :goto_7
    const/16 p0, 0x0

    .line 319
    .line 320
    goto :goto_9

    .line 321
    :catch_11
    move-exception v0

    .line 322
    goto :goto_7

    .line 323
    :catch_12
    move-exception v0

    .line 324
    goto :goto_7

    .line 325
    :catch_13
    move-exception v0

    .line 326
    goto :goto_7

    .line 327
    :cond_8
    const/16 p0, 0x0

    .line 328
    .line 329
    :try_start_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 330
    .line 331
    const-string v1, "Encoded SigningCertificateLineage has a version different than any of which we are aware"

    .line 332
    .line 333
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 334
    .line 335
    .line 336
    throw v0
    :try_end_5
    .catch Li; {:try_start_5 .. :try_end_5} :catch_19
    .catch Ljava/nio/BufferUnderflowException; {:try_start_5 .. :try_end_5} :catch_19
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_5 .. :try_end_5} :catch_18
    .catch Ljava/security/InvalidKeyException; {:try_start_5 .. :try_end_5} :catch_17
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_5 .. :try_end_5} :catch_16
    .catch Ljava/security/SignatureException; {:try_start_5 .. :try_end_5} :catch_15
    .catch Ljava/security/cert/CertificateException; {:try_start_5 .. :try_end_5} :catch_14

    .line 337
    :catch_14
    move-exception v0

    .line 338
    goto :goto_8

    .line 339
    :catch_15
    move-exception v0

    .line 340
    goto :goto_9

    .line 341
    :catch_16
    move-exception v0

    .line 342
    goto :goto_9

    .line 343
    :catch_17
    move-exception v0

    .line 344
    goto :goto_9

    .line 345
    :catch_18
    move-exception v0

    .line 346
    goto :goto_9

    .line 347
    :goto_8
    const-string v1, "Failed to decode certificate #"

    .line 348
    .line 349
    invoke-static {v1, v5, v2, v0}, Lc;->f(Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Throwable;)V

    .line 350
    .line 351
    .line 352
    return-object p0

    .line 353
    :goto_9
    const-string v1, "Failed to verify signature over signed data for certificate #"

    .line 354
    .line 355
    invoke-static {v1, v5, v2, v0}, Lc;->f(Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Throwable;)V

    .line 356
    .line 357
    .line 358
    return-object p0

    .line 359
    :catch_19
    move-exception v0

    .line 360
    :goto_a
    new-instance v1, Ljava/io/IOException;

    .line 361
    .line 362
    const-string v2, "Failed to parse V3SigningCertificateLineage object"

    .line 363
    .line 364
    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 365
    .line 366
    .line 367
    throw v1

    .line 368
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 369
    .line 370
    const-string v1, "ByteBuffer byte order must be little endian"

    .line 371
    .line 372
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 373
    .line 374
    .line 375
    throw v0

    .line 376
    :goto_b
    move-object/from16 v3, p0

    .line 377
    .line 378
    :cond_a
    if-eqz v3, :cond_d

    .line 379
    .line 380
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 381
    .line 382
    .line 383
    move-result v0

    .line 384
    const/16 v1, 0x1c

    .line 385
    .line 386
    :cond_b
    :goto_c
    if-ge v5, v0, :cond_c

    .line 387
    .line 388
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 389
    .line 390
    .line 391
    move-result-object v2

    .line 392
    add-int/lit8 v5, v5, 0x1

    .line 393
    .line 394
    check-cast v2, Lmb;

    .line 395
    .line 396
    iget-object v2, v2, Lmb;->c:Lva;

    .line 397
    .line 398
    if-eqz v2, :cond_b

    .line 399
    .line 400
    iget-byte v2, v2, Lva;->e:B

    .line 401
    .line 402
    if-le v2, v1, :cond_b

    .line 403
    .line 404
    move v1, v2

    .line 405
    goto :goto_c

    .line 406
    :cond_c
    new-instance v0, Lya;

    .line 407
    .line 408
    invoke-direct {v0, v1, v3}, Lya;-><init>(ILjava/util/ArrayList;)V

    .line 409
    .line 410
    .line 411
    return-object v0

    .line 412
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 413
    .line 414
    const-string v1, "Can\'t calculate minimum SDK version of null nodes"

    .line 415
    .line 416
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 417
    .line 418
    .line 419
    throw v0
.end method


# virtual methods
.method public final b(Ljava/security/cert/X509Certificate;)Lya;
    .locals 4

    .line 1
    if-eqz p1, :cond_2

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    move v1, v0

    .line 5
    :goto_0
    iget-object v2, p0, Lya;->b:Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    if-ge v1, v3, :cond_1

    .line 12
    .line 13
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    check-cast v3, Lmb;

    .line 18
    .line 19
    iget-object v3, v3, Lmb;->a:Lu7;

    .line 20
    .line 21
    invoke-virtual {v3, p1}, Lu7;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    if-eqz v3, :cond_0

    .line 26
    .line 27
    new-instance p1, Lya;

    .line 28
    .line 29
    new-instance v3, Ljava/util/ArrayList;

    .line 30
    .line 31
    add-int/lit8 v1, v1, 0x1

    .line 32
    .line 33
    invoke-interface {v2, v0, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 38
    .line 39
    .line 40
    iget p0, p0, Lya;->a:I

    .line 41
    .line 42
    invoke-direct {p1, p0, v3}, Lya;-><init>(ILjava/util/ArrayList;)V

    .line 43
    .line 44
    .line 45
    return-object p1

    .line 46
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 50
    .line 51
    const-string p1, "Certificate not found in SigningCertificateLineage"

    .line 52
    .line 53
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    throw p0

    .line 57
    :cond_2
    new-instance p0, Ljava/lang/NullPointerException;

    .line 58
    .line 59
    const-string p1, "x509Certificate == null"

    .line 60
    .line 61
    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    throw p0
.end method
