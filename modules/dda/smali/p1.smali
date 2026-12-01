.class public final Lp1;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Lo7;


# instance fields
.field public final a:[Lo7;

.field public final b:J


# direct methods
.method public varargs constructor <init>([Lo7;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lp1;->a:[Lo7;

    .line 5
    .line 6
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    new-instance v0, Lo1;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 13
    .line 14
    .line 15
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->mapToLong(Ljava/util/function/ToLongFunction;)Ljava/util/stream/LongStream;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-interface {p1}, Ljava/util/stream/LongStream;->sum()J

    .line 20
    .line 21
    .line 22
    move-result-wide v0

    .line 23
    iput-wide v0, p0, Lp1;->b:J

    .line 24
    .line 25
    return-void
.end method


# virtual methods
.method public final a(JI)Ljava/nio/ByteBuffer;
    .locals 10

    .line 1
    int-to-long v0, p3

    .line 2
    add-long v2, p1, v0

    .line 3
    .line 4
    iget-wide v4, p0, Lp1;->b:J

    .line 5
    .line 6
    cmp-long v2, v2, v4

    .line 7
    .line 8
    if-gtz v2, :cond_4

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    move-wide v6, p1

    .line 12
    :goto_0
    iget-object v3, p0, Lp1;->a:[Lo7;

    .line 13
    .line 14
    array-length v8, v3

    .line 15
    if-ge v2, v8, :cond_3

    .line 16
    .line 17
    aget-object v8, v3, v2

    .line 18
    .line 19
    invoke-interface {v8}, Lo7;->size()J

    .line 20
    .line 21
    .line 22
    move-result-wide v8

    .line 23
    cmp-long v8, v6, v8

    .line 24
    .line 25
    if-gez v8, :cond_2

    .line 26
    .line 27
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    new-instance p2, Lfa;

    .line 36
    .line 37
    invoke-direct {p2, p0, p1}, Lfa;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    iget-object p0, p2, Lfa;->a:Ljava/lang/Object;

    .line 41
    .line 42
    check-cast p0, Ljava/lang/Integer;

    .line 43
    .line 44
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 45
    .line 46
    .line 47
    move-result p0

    .line 48
    iget-object p1, p2, Lfa;->b:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast p1, Ljava/lang/Long;

    .line 51
    .line 52
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 53
    .line 54
    .line 55
    move-result-wide p1

    .line 56
    add-long/2addr v0, p1

    .line 57
    aget-object v2, v3, p0

    .line 58
    .line 59
    invoke-interface {v2}, Lo7;->size()J

    .line 60
    .line 61
    .line 62
    move-result-wide v4

    .line 63
    cmp-long v0, v0, v4

    .line 64
    .line 65
    if-gtz v0, :cond_0

    .line 66
    .line 67
    aget-object p0, v3, p0

    .line 68
    .line 69
    invoke-interface {p0, p1, p2, p3}, Lo7;->a(JI)Ljava/nio/ByteBuffer;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    return-object p0

    .line 74
    :cond_0
    invoke-static {p3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 75
    .line 76
    .line 77
    move-result-object p3

    .line 78
    :goto_1
    array-length v0, v3

    .line 79
    if-ge p0, v0, :cond_1

    .line 80
    .line 81
    invoke-virtual {p3}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 82
    .line 83
    .line 84
    move-result v0

    .line 85
    if-eqz v0, :cond_1

    .line 86
    .line 87
    aget-object v0, v3, p0

    .line 88
    .line 89
    invoke-interface {v0}, Lo7;->size()J

    .line 90
    .line 91
    .line 92
    move-result-wide v0

    .line 93
    sub-long/2addr v0, p1

    .line 94
    invoke-virtual {p3}, Ljava/nio/Buffer;->remaining()I

    .line 95
    .line 96
    .line 97
    move-result v2

    .line 98
    int-to-long v4, v2

    .line 99
    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    .line 100
    .line 101
    .line 102
    move-result-wide v0

    .line 103
    aget-object v2, v3, p0

    .line 104
    .line 105
    invoke-static {v0, v1}, Ljava/lang/Math;->toIntExact(J)I

    .line 106
    .line 107
    .line 108
    move-result v0

    .line 109
    invoke-interface {v2, p1, p2, v0, p3}, Lo7;->c(JILjava/nio/ByteBuffer;)V

    .line 110
    .line 111
    .line 112
    add-int/lit8 p0, p0, 0x1

    .line 113
    .line 114
    const-wide/16 p1, 0x0

    .line 115
    .line 116
    goto :goto_1

    .line 117
    :cond_1
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 118
    .line 119
    .line 120
    return-object p3

    .line 121
    :cond_2
    aget-object v3, v3, v2

    .line 122
    .line 123
    invoke-interface {v3}, Lo7;->size()J

    .line 124
    .line 125
    .line 126
    move-result-wide v8

    .line 127
    sub-long/2addr v6, v8

    .line 128
    add-int/lit8 v2, v2, 0x1

    .line 129
    .line 130
    goto :goto_0

    .line 131
    :cond_3
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    .line 132
    .line 133
    new-instance p3, Ljava/lang/StringBuilder;

    .line 134
    .line 135
    const-string v0, "Access is out of bound, offset: "

    .line 136
    .line 137
    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 141
    .line 142
    .line 143
    const-string p1, ", totalSize: "

    .line 144
    .line 145
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    .line 147
    .line 148
    invoke-virtual {p3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 149
    .line 150
    .line 151
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    throw p0

    .line 159
    :cond_4
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    .line 160
    .line 161
    const-string p1, "Requested more than available"

    .line 162
    .line 163
    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    throw p0
.end method

.method public final b(JJLn7;)V
    .locals 8

    .line 1
    add-long v0, p1, p3

    .line 2
    .line 3
    iget-wide v2, p0, Lp1;->b:J

    .line 4
    .line 5
    cmp-long v0, v0, v2

    .line 6
    .line 7
    if-gtz v0, :cond_3

    .line 8
    .line 9
    iget-object p0, p0, Lp1;->a:[Lo7;

    .line 10
    .line 11
    array-length v0, p0

    .line 12
    const/4 v1, 0x0

    .line 13
    move-wide v3, p1

    .line 14
    move-wide v5, p3

    .line 15
    :goto_0
    if-ge v1, v0, :cond_2

    .line 16
    .line 17
    aget-object v2, p0, v1

    .line 18
    .line 19
    invoke-interface {v2}, Lo7;->size()J

    .line 20
    .line 21
    .line 22
    move-result-wide p1

    .line 23
    cmp-long p1, v3, p1

    .line 24
    .line 25
    if-ltz p1, :cond_0

    .line 26
    .line 27
    invoke-interface {v2}, Lo7;->size()J

    .line 28
    .line 29
    .line 30
    move-result-wide p1

    .line 31
    sub-long/2addr v3, p1

    .line 32
    move-object v7, p5

    .line 33
    goto :goto_1

    .line 34
    :cond_0
    invoke-interface {v2}, Lo7;->size()J

    .line 35
    .line 36
    .line 37
    move-result-wide p1

    .line 38
    sub-long/2addr p1, v3

    .line 39
    cmp-long p3, p1, v5

    .line 40
    .line 41
    if-ltz p3, :cond_1

    .line 42
    .line 43
    move-object v7, p5

    .line 44
    invoke-interface/range {v2 .. v7}, Lo7;->b(JJLn7;)V

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :cond_1
    move-object v7, p5

    .line 49
    move-wide p3, v5

    .line 50
    move-wide v5, p1

    .line 51
    invoke-interface/range {v2 .. v7}, Lo7;->b(JJLn7;)V

    .line 52
    .line 53
    .line 54
    sub-long v5, p3, v5

    .line 55
    .line 56
    const-wide/16 p1, 0x0

    .line 57
    .line 58
    move-wide v3, p1

    .line 59
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 60
    .line 61
    move-object p5, v7

    .line 62
    goto :goto_0

    .line 63
    :cond_2
    return-void

    .line 64
    :cond_3
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    .line 65
    .line 66
    const-string p1, "Requested more than available"

    .line 67
    .line 68
    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    throw p0
.end method

.method public final c(JILjava/nio/ByteBuffer;)V
    .locals 6

    .line 1
    int-to-long v3, p3

    .line 2
    new-instance v5, Lk1;

    .line 3
    .line 4
    const/4 p3, 0x1

    .line 5
    invoke-direct {v5, p4, p3}, Lk1;-><init>(Ljava/nio/ByteBuffer;B)V

    .line 6
    .line 7
    .line 8
    move-object v0, p0

    .line 9
    move-wide v1, p1

    .line 10
    invoke-virtual/range {v0 .. v5}, Lp1;->b(JJLn7;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final size()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lp1;->b:J

    .line 2
    .line 3
    return-wide v0
.end method
