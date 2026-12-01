.class public final Lj8;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final a:Li8;

.field public final b:Ljava/lang/String;

.field public final c:J

.field public d:Lt9;

.field public e:Lt9;

.field public f:Ly7;

.field public g:I

.field public h:Z

.field public i:Z

.field public j:Z


# direct methods
.method public constructor <init>(Li8;Lt9;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lj8;->g:I

    .line 6
    .line 7
    iput-object p1, p0, Lj8;->a:Li8;

    .line 8
    .line 9
    iget-object p1, p2, Lt9;->a:Ljava/lang/String;

    .line 10
    .line 11
    iput-object p1, p0, Lj8;->b:Ljava/lang/String;

    .line 12
    .line 13
    iput-object p2, p0, Lj8;->d:Lt9;

    .line 14
    .line 15
    sget-object p1, Lk8;->c:Ljava/util/concurrent/atomic/AtomicLong;

    .line 16
    .line 17
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 18
    .line 19
    .line 20
    move-result-wide p1

    .line 21
    iput-wide p1, p0, Lj8;->c:J

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/String;Z)V
    .locals 6

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lj8;->f:Ly7;

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-void

    .line 8
    :catchall_0
    move-exception p1

    .line 9
    goto/16 :goto_1

    .line 10
    .line 11
    :cond_0
    const/4 v1, 0x1

    .line 12
    const/4 v2, 0x0

    .line 13
    if-eqz p1, :cond_5

    .line 14
    .line 15
    if-eq p1, v1, :cond_3

    .line 16
    .line 17
    const/4 p3, 0x2

    .line 18
    if-eq p1, p3, :cond_2

    .line 19
    .line 20
    const/4 p3, 0x4

    .line 21
    if-ne p1, p3, :cond_1

    .line 22
    .line 23
    iput-boolean v2, p0, Lj8;->j:Z

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 27
    .line 28
    new-instance p3, Ljava/lang/StringBuilder;

    .line 29
    .line 30
    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    .line 31
    .line 32
    .line 33
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 34
    .line 35
    const-wide v1, -0x4d40fffffc05L

    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    throw p2

    .line 58
    :cond_2
    iget-object p3, p0, Lj8;->e:Lt9;

    .line 59
    .line 60
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    iget-object p3, p3, Lt9;->g:Lp8;

    .line 64
    .line 65
    iget-object v1, p0, Lj8;->a:Li8;

    .line 66
    .line 67
    iget v3, v1, Li8;->a:I

    .line 68
    .line 69
    iget v1, v1, Li8;->b:I

    .line 70
    .line 71
    iget v4, p0, Lj8;->g:I

    .line 72
    .line 73
    invoke-virtual {p3, v3, v1, v4, v2}, Lp8;->b(IIIZ)V

    .line 74
    .line 75
    .line 76
    iput-boolean v2, p0, Lj8;->j:Z

    .line 77
    .line 78
    goto :goto_0

    .line 79
    :cond_3
    if-eqz p3, :cond_4

    .line 80
    .line 81
    iget-object v2, p0, Lj8;->e:Lt9;

    .line 82
    .line 83
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    iput-object v2, p0, Lj8;->d:Lt9;

    .line 87
    .line 88
    :cond_4
    iget-object v2, p0, Lj8;->e:Lt9;

    .line 89
    .line 90
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    iget-object v2, v2, Lt9;->g:Lp8;

    .line 94
    .line 95
    iget-object v3, p0, Lj8;->a:Li8;

    .line 96
    .line 97
    iget v4, v3, Li8;->a:I

    .line 98
    .line 99
    iget v3, v3, Li8;->b:I

    .line 100
    .line 101
    iget v5, p0, Lj8;->g:I

    .line 102
    .line 103
    invoke-virtual {v2, v4, v3, v5, p3}, Lp8;->b(IIIZ)V

    .line 104
    .line 105
    .line 106
    iput-boolean v1, p0, Lj8;->j:Z

    .line 107
    .line 108
    goto :goto_0

    .line 109
    :cond_5
    iget-object p3, p0, Lj8;->e:Lt9;

    .line 110
    .line 111
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    iput-object p3, p0, Lj8;->d:Lt9;

    .line 115
    .line 116
    iget-object p3, p3, Lt9;->g:Lp8;

    .line 117
    .line 118
    iget-object v3, p0, Lj8;->a:Li8;

    .line 119
    .line 120
    iget v4, v3, Li8;->a:I

    .line 121
    .line 122
    iget v3, v3, Li8;->b:I

    .line 123
    .line 124
    iget v5, p0, Lj8;->g:I

    .line 125
    .line 126
    invoke-virtual {p3, v4, v3, v5, v1}, Lp8;->b(IIIZ)V

    .line 127
    .line 128
    .line 129
    iput-boolean v2, p0, Lj8;->j:Z

    .line 130
    .line 131
    :goto_0
    const/4 p3, 0x0

    .line 132
    iput-object p3, p0, Lj8;->e:Lt9;

    .line 133
    .line 134
    iput-object p3, p0, Lj8;->f:Ly7;

    .line 135
    .line 136
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 137
    sget-object p0, Lk8;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 138
    .line 139
    :try_start_1
    invoke-interface {v0, p2, p1}, Ly7;->a(Ljava/lang/String;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 140
    .line 141
    .line 142
    :catch_0
    return-void

    .line 143
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 144
    throw p1
.end method

.method public final declared-synchronized b()I
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lj8;->d:Lt9;

    .line 3
    .line 4
    iget v0, v0, Lt9;->b:I

    .line 5
    .line 6
    iget-object v1, p0, Lj8;->a:Li8;

    .line 7
    .line 8
    iget v1, v1, Li8;->a:I

    .line 9
    .line 10
    const v2, 0x186a0

    .line 11
    .line 12
    .line 13
    div-int/2addr v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 14
    mul-int/2addr v1, v2

    .line 15
    add-int/2addr v1, v0

    .line 16
    monitor-exit p0

    .line 17
    return v1

    .line 18
    :catchall_0
    move-exception v0

    .line 19
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 20
    throw v0
.end method
