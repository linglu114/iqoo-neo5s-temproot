.class public final Ll;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Lo;

.field public final b:Ljava/util/ArrayList;

.field public final c:Ljava/util/ArrayList;

.field public final d:Li0;


# direct methods
.method public constructor <init>(Lo;Ljava/util/ArrayList;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ll;->a:Lo;

    .line 5
    .line 6
    iput-object p2, p0, Ll;->b:Ljava/util/ArrayList;

    .line 7
    .line 8
    new-instance p1, Ljava/util/ArrayList;

    .line 9
    .line 10
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p1, p0, Ll;->c:Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    const/4 v0, 0x0

    .line 24
    move v1, v0

    .line 25
    :goto_0
    if-ge v1, p1, :cond_0

    .line 26
    .line 27
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    add-int/lit8 v1, v1, 0x1

    .line 32
    .line 33
    check-cast v2, Lm;

    .line 34
    .line 35
    :try_start_0
    iget-object v3, p0, Ll;->c:Ljava/util/ArrayList;

    .line 36
    .line 37
    iget-object v2, v2, Lm;->a:Ll7;

    .line 38
    .line 39
    iget-object v2, v2, Ll7;->b:Ljava/lang/String;

    .line 40
    .line 41
    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    .line 47
    .line 48
    goto :goto_0

    .line 49
    :catch_0
    move-exception p0

    .line 50
    new-instance p1, Ljava/lang/RuntimeException;

    .line 51
    .line 52
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 53
    .line 54
    .line 55
    throw p1

    .line 56
    :cond_0
    iget-object p1, p0, Ll;->c:Ljava/util/ArrayList;

    .line 57
    .line 58
    new-array p2, v0, [Ljava/security/MessageDigest;

    .line 59
    .line 60
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    check-cast p1, [Ljava/security/MessageDigest;

    .line 65
    .line 66
    new-instance p2, Li0;

    .line 67
    .line 68
    invoke-direct {p2, p1}, Li0;-><init>([Ljava/security/MessageDigest;)V

    .line 69
    .line 70
    .line 71
    iput-object p2, p0, Ll;->d:Li0;

    .line 72
    .line 73
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 13

    .line 1
    iget-object v0, p0, Ll;->b:Ljava/util/ArrayList;

    .line 2
    .line 3
    iget-object v1, p0, Ll;->d:Li0;

    .line 4
    .line 5
    iget-object v2, p0, Ll;->a:Lo;

    .line 6
    .line 7
    const/4 v3, 0x5

    .line 8
    new-array v4, v3, [B

    .line 9
    .line 10
    const/16 v5, -0x5b

    .line 11
    .line 12
    const/4 v6, 0x0

    .line 13
    aput-byte v5, v4, v6

    .line 14
    .line 15
    :try_start_0
    invoke-virtual {v2}, Lo;->a()Ln;

    .line 16
    .line 17
    .line 18
    move-result-object v5

    .line 19
    :goto_0
    if-eqz v5, :cond_3

    .line 20
    .line 21
    iget v7, v5, Ln;->c:I

    .line 22
    .line 23
    int-to-long v8, v7

    .line 24
    const-wide/32 v10, 0x100000

    .line 25
    .line 26
    .line 27
    cmp-long v8, v8, v10

    .line 28
    .line 29
    if-gtz v8, :cond_2

    .line 30
    .line 31
    invoke-static {v7, v4}, Lb5;->q(I[B)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v1, v4, v6, v3}, Li0;->a([BII)V

    .line 35
    .line 36
    .line 37
    iget-object v7, v5, Ln;->b:Ljava/nio/ByteBuffer;

    .line 38
    .line 39
    invoke-virtual {v1, v7}, Li0;->b(Ljava/nio/ByteBuffer;)V

    .line 40
    .line 41
    .line 42
    move v7, v6

    .line 43
    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 44
    .line 45
    .line 46
    move-result v8

    .line 47
    if-ge v7, v8, :cond_1

    .line 48
    .line 49
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v8

    .line 53
    check-cast v8, Lm;

    .line 54
    .line 55
    iget-object v9, p0, Ll;->c:Ljava/util/ArrayList;

    .line 56
    .line 57
    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v9

    .line 61
    check-cast v9, Ljava/security/MessageDigest;

    .line 62
    .line 63
    iget-object v10, v8, Lm;->c:[B
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/DigestException; {:try_start_0 .. :try_end_0} :catch_1

    .line 64
    .line 65
    :try_start_1
    iget-byte v11, v8, Lm;->b:B

    .line 66
    .line 67
    iget v12, v5, Ln;->a:I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/security/DigestException; {:try_start_1 .. :try_end_1} :catch_0

    .line 68
    .line 69
    mul-int/2addr v12, v11

    .line 70
    add-int/2addr v12, v3

    .line 71
    :try_start_2
    invoke-virtual {v9, v10, v12, v11}, Ljava/security/MessageDigest;->digest([BII)I

    .line 72
    .line 73
    .line 74
    move-result v9

    .line 75
    if-ne v9, v11, :cond_0

    .line 76
    .line 77
    add-int/lit8 v7, v7, 0x1

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    .line 81
    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    .line 83
    .line 84
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 85
    .line 86
    .line 87
    const-string v1, "Unexpected output size of "

    .line 88
    .line 89
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    iget-object v1, v8, Lm;->a:Ll7;

    .line 93
    .line 94
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    const-string v1, " digest: "

    .line 98
    .line 99
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    throw p0

    .line 113
    :catch_0
    move-exception p0

    .line 114
    goto :goto_2

    .line 115
    :cond_1
    invoke-virtual {v2}, Lo;->a()Ln;

    .line 116
    .line 117
    .line 118
    move-result-object v5

    .line 119
    goto :goto_0

    .line 120
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    .line 121
    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    .line 123
    .line 124
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 125
    .line 126
    .line 127
    const-string v1, "Chunk size greater than expected: "

    .line 128
    .line 129
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 133
    .line 134
    .line 135
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    throw p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/security/DigestException; {:try_start_2 .. :try_end_2} :catch_1

    .line 143
    :cond_3
    return-void

    .line 144
    :catch_1
    move-exception p0

    .line 145
    :goto_2
    new-instance v0, Ljava/lang/RuntimeException;

    .line 146
    .line 147
    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 148
    .line 149
    .line 150
    throw v0
.end method
