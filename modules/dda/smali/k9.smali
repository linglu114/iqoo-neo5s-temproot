.class public final Lk9;
.super Landroid/os/Binder;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Landroid/os/IInterface;


# instance fields
.field public volatile a:Z

.field public b:J

.field public final c:Landroid/os/Handler;


# direct methods
.method private static constructor <clinit>()V
    .locals 2

    .line 1
    const-wide v0, -0x4b8efffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 7
    .line 8
    .line 9
    const-wide v0, -0x4baffffffc05L

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 15
    .line 16
    .line 17
    const-wide v0, -0x4bd2fffffc05L

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 23
    .line 24
    .line 25
    const-wide v0, -0x4bfafffffc05L

    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 31
    .line 32
    .line 33
    const-wide v0, -0x4c1bfffffc05L

    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 2
    .line 3
    .line 4
    const-wide v0, -0xa6bfffffc05L

    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    sget-object v2, Ln1;->f:[Ljava/lang/String;

    .line 10
    .line 11
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lk9;->a:Z

    .line 20
    .line 21
    const-wide/16 v0, 0x0

    .line 22
    .line 23
    iput-wide v0, p0, Lk9;->b:J

    .line 24
    .line 25
    new-instance v0, Landroid/os/Handler;

    .line 26
    .line 27
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 32
    .line 33
    .line 34
    iput-object v0, p0, Lk9;->c:Landroid/os/Handler;

    .line 35
    .line 36
    return-void
.end method

.method public static d(Ljava/util/List;ILjava/util/function/Consumer;)V
    .locals 3

    .line 1
    const-wide v0, -0x47aafffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 7
    .line 8
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    const/4 v1, 0x4

    .line 13
    invoke-static {p0, v0, p1, p2, v1}, Lk9;->e(Ljava/util/List;Ljava/lang/String;ILjava/util/function/Consumer;I)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public static e(Ljava/util/List;Ljava/lang/String;ILjava/util/function/Consumer;I)V
    .locals 7

    .line 1
    new-instance v0, Lf9;

    .line 2
    .line 3
    invoke-direct {v0, p3}, Lf9;-><init>(Ljava/util/function/Consumer;)V

    .line 4
    .line 5
    .line 6
    if-eqz p0, :cond_1

    .line 7
    .line 8
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 9
    .line 10
    .line 11
    move-result p3

    .line 12
    if-eqz p3, :cond_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    new-instance v2, Lh9;

    .line 16
    .line 17
    invoke-direct {v2, v0}, Lh9;-><init>(Lf9;)V

    .line 18
    .line 19
    .line 20
    :try_start_0
    sget-object v1, Lua;->g:Lc8;

    .line 21
    .line 22
    move-object v3, p0

    .line 23
    move-object v5, p1

    .line 24
    move v4, p2

    .line 25
    move v6, p4

    .line 26
    invoke-virtual/range {v1 .. v6}, Lc8;->f(Lh9;Ljava/util/List;ILjava/lang/String;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :catch_0
    move-exception v0

    .line 31
    move-object p0, v0

    .line 32
    const-wide p1, -0x47dcfffffc05L

    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    sget-object p3, Lab;->a:[Ljava/lang/String;

    .line 38
    .line 39
    invoke-static {p1, p2, p3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    const-wide v0, -0x47ebfffffc05L

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    invoke-static {v0, v1, p3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p2

    .line 52
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    .line 54
    .line 55
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final declared-synchronized b(J)V
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-wide v0, p0, Lk9;->b:J

    .line 3
    .line 4
    cmp-long v0, p1, v0

    .line 5
    .line 6
    if-nez v0, :cond_2

    .line 7
    .line 8
    iget-boolean v0, p0, Lk9;->a:Z

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    goto :goto_1

    .line 13
    :cond_0
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 14
    .line 15
    const-wide v1, -0x4a40fffffc05L

    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    const-wide v2, -0x4a42fffffc05L

    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    if-eqz v1, :cond_1

    .line 42
    .line 43
    const-wide v1, -0x4a55fffffc05L

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    const-wide v2, -0x4a5dfffffc05L

    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result v0

    .line 69
    if-eqz v0, :cond_1

    .line 70
    .line 71
    sget-object v0, Lua;->k:Ljava/util/concurrent/ExecutorService;

    .line 72
    .line 73
    new-instance v1, Le9;

    .line 74
    .line 75
    const/4 v2, 0x1

    .line 76
    invoke-direct {v1, p0, p1, p2, v2}, Le9;-><init>(Lk9;JB)V

    .line 77
    .line 78
    .line 79
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 80
    .line 81
    .line 82
    goto :goto_0

    .line 83
    :catchall_0
    move-exception p1

    .line 84
    goto :goto_2

    .line 85
    :cond_1
    iget-object v0, p0, Lk9;->c:Landroid/os/Handler;

    .line 86
    .line 87
    new-instance v1, Le9;

    .line 88
    .line 89
    const/4 v2, 0x0

    .line 90
    invoke-direct {v1, p0, p1, p2, v2}, Le9;-><init>(Lk9;JB)V

    .line 91
    .line 92
    .line 93
    const-wide/16 p1, 0x3e8

    .line 94
    .line 95
    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    .line 97
    .line 98
    :goto_0
    monitor-exit p0

    .line 99
    return-void

    .line 100
    :cond_2
    :goto_1
    monitor-exit p0

    .line 101
    return-void

    .line 102
    :goto_2
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 103
    throw p1
.end method

.method public final declared-synchronized c(J)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-wide v0, p0, Lk9;->b:J

    .line 3
    .line 4
    cmp-long p1, p1, v0

    .line 5
    .line 6
    if-nez p1, :cond_3

    .line 7
    .line 8
    iget-boolean p1, p0, Lk9;->a:Z

    .line 9
    .line 10
    if-eqz p1, :cond_0

    .line 11
    .line 12
    goto :goto_1

    .line 13
    :cond_0
    const/4 p1, 0x1

    .line 14
    iput-boolean p1, p0, Lk9;->a:Z

    .line 15
    .line 16
    invoke-static {}, Ld6;->p()V

    .line 17
    .line 18
    .line 19
    sget-object p2, Lqa;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 20
    .line 21
    const/4 v0, 0x0

    .line 22
    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 23
    .line 24
    .line 25
    sget-object p2, Lqa;->b:Ljava/util/concurrent/atomic/AtomicLong;

    .line 26
    .line 27
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 28
    .line 29
    .line 30
    move-result-wide v1

    .line 31
    invoke-virtual {p2, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 32
    .line 33
    .line 34
    sget-object p2, Lab;->a:[Ljava/lang/String;

    .line 35
    .line 36
    const-wide v1, -0x7bb4fffffc05L

    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    invoke-static {v1, v2, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    const-wide v1, -0x7bccfffffc05L

    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    invoke-static {v1, v2, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    sget-boolean p2, Lqa;->a:Z

    .line 53
    .line 54
    if-eqz p2, :cond_1

    .line 55
    .line 56
    invoke-static {}, Lb9;->n()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    .line 58
    .line 59
    monitor-exit p0

    .line 60
    return-void

    .line 61
    :catchall_0
    move-exception p1

    .line 62
    goto :goto_2

    .line 63
    :cond_1
    :try_start_1
    invoke-static {p1}, Lk7;->t(Z)Lk7;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    iget-boolean p1, p1, Lk7;->f:Z

    .line 68
    .line 69
    if-eqz p1, :cond_2

    .line 70
    .line 71
    invoke-static {}, Lb9;->o()V

    .line 72
    .line 73
    .line 74
    goto :goto_0

    .line 75
    :cond_2
    invoke-static {}, Lb9;->c()V

    .line 76
    .line 77
    .line 78
    :goto_0
    sget-object p1, Laa;->h:Laa;

    .line 79
    .line 80
    iput-boolean v0, p1, Laa;->e:Z

    .line 81
    .line 82
    iget-object p1, p1, Laa;->b:Lz9;

    .line 83
    .line 84
    invoke-static {p1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 89
    .line 90
    .line 91
    monitor-exit p0

    .line 92
    return-void

    .line 93
    :cond_3
    :goto_1
    monitor-exit p0

    .line 94
    return-void

    .line 95
    :goto_2
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 96
    throw p1
.end method

.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 9

    .line 1
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-lt p1, v1, :cond_0

    .line 5
    .line 6
    const v2, 0xffffff

    .line 7
    .line 8
    .line 9
    if-gt p1, v2, :cond_0

    .line 10
    .line 11
    const-wide v2, -0xabdfffffc05L

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    sget-object v4, Ln1;->f:[Ljava/lang/String;

    .line 17
    .line 18
    invoke-static {v2, v3, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    :cond_0
    const/16 v2, 0x3e8

    .line 26
    .line 27
    const/4 v3, 0x0

    .line 28
    if-eq p1, v1, :cond_9

    .line 29
    .line 30
    const/4 v4, 0x2

    .line 31
    if-eq p1, v4, :cond_1

    .line 32
    .line 33
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    return p0

    .line 38
    :cond_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 43
    .line 44
    .line 45
    move-result-object p3

    .line 46
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 47
    .line 48
    .line 49
    move-result-object p2

    .line 50
    if-nez p2, :cond_2

    .line 51
    .line 52
    move-object p4, v3

    .line 53
    goto :goto_0

    .line 54
    :cond_2
    const-wide v5, -0x6ffffffc05L

    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    sget-object p4, Ln1;->f:[Ljava/lang/String;

    .line 60
    .line 61
    invoke-static {v5, v6, p4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p4

    .line 65
    invoke-interface {p2, p4}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 66
    .line 67
    .line 68
    move-result-object p4

    .line 69
    if-eqz p4, :cond_3

    .line 70
    .line 71
    instance-of v5, p4, Lc8;

    .line 72
    .line 73
    if-eqz v5, :cond_3

    .line 74
    .line 75
    check-cast p4, Lc8;

    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_3
    new-instance p4, Lc8;

    .line 79
    .line 80
    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    .line 81
    .line 82
    .line 83
    iput-object p2, p4, Lc8;->a:Landroid/os/IBinder;

    .line 84
    .line 85
    :goto_0
    const-wide v5, -0x4b5ffffffc05L

    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    const-wide v5, -0x4b6efffffc05L

    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    const-wide v5, -0x4b86fffffc05L

    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    :try_start_0
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object p2

    .line 110
    invoke-virtual {p4, p2}, Lc8;->e(Ljava/lang/String;)Landroid/os/IBinder;

    .line 111
    .line 112
    .line 113
    move-result-object p2

    .line 114
    invoke-static {p2}, Landroid/content/pm/IPackageManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/content/pm/IPackageManager;

    .line 115
    .line 116
    .line 117
    move-result-object p2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_2

    .line 118
    monitor-enter p0

    .line 119
    :try_start_1
    iget-object v5, p4, Lc8;->a:Landroid/os/IBinder;

    .line 120
    .line 121
    invoke-interface {v5}, Landroid/os/IBinder;->isBinderAlive()Z

    .line 122
    .line 123
    .line 124
    move-result v5

    .line 125
    if-nez v5, :cond_4

    .line 126
    .line 127
    monitor-exit p0

    .line 128
    goto/16 :goto_7

    .line 129
    .line 130
    :catchall_0
    move-exception p1

    .line 131
    goto/16 :goto_5

    .line 132
    .line 133
    :cond_4
    iget-wide v5, p0, Lk9;->b:J

    .line 134
    .line 135
    const-wide/16 v7, 0x1

    .line 136
    .line 137
    add-long/2addr v5, v7

    .line 138
    iput-wide v5, p0, Lk9;->b:J

    .line 139
    .line 140
    const/4 v7, 0x0

    .line 141
    iput-boolean v7, p0, Lk9;->a:Z

    .line 142
    .line 143
    sput-object p4, Lua;->g:Lc8;

    .line 144
    .line 145
    sput-object p2, Lf5;->d:Landroid/content/pm/IPackageManager;

    .line 146
    .line 147
    invoke-static {p1}, Landroid/app/IApplicationThread$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/IApplicationThread;

    .line 148
    .line 149
    .line 150
    move-result-object p1

    .line 151
    sput-object p1, Ln1;->c:Landroid/app/IApplicationThread;

    .line 152
    .line 153
    sput-object p3, Ln1;->d:Landroid/os/IBinder;

    .line 154
    .line 155
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 156
    new-instance p1, Landroid/content/IntentFilter;

    .line 157
    .line 158
    const-wide p2, -0x49c7fffffc05L

    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    invoke-static {p2, p3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object p2

    .line 167
    invoke-direct {p1, p2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 168
    .line 169
    .line 170
    const-wide p2, -0x49f3fffffc05L

    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    invoke-static {p2, p3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object p2

    .line 179
    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 180
    .line 181
    .line 182
    invoke-virtual {p1, v2}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 183
    .line 184
    .line 185
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 186
    .line 187
    .line 188
    move-result-object p1

    .line 189
    new-instance p2, Ljava/util/ArrayList;

    .line 190
    .line 191
    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 192
    .line 193
    .line 194
    aget-object p1, p1, v7

    .line 195
    .line 196
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    .line 198
    .line 199
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 200
    .line 201
    .line 202
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 203
    .line 204
    .line 205
    move-result-object p1

    .line 206
    new-instance p2, Lg9;

    .line 207
    .line 208
    invoke-direct {p2, p0, v5, v6}, Lg9;-><init>(Lk9;J)V

    .line 209
    .line 210
    .line 211
    invoke-static {p1, v7, p2}, Lk9;->d(Ljava/util/List;ILjava/util/function/Consumer;)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {p0, v5, v6}, Lk9;->b(J)V

    .line 215
    .line 216
    .line 217
    const-wide p1, -0x4a18fffffc05L

    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    const-wide p1, -0x4a27fffffc05L

    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    new-instance p1, Landroid/content/IntentFilter;

    .line 234
    .line 235
    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    .line 236
    .line 237
    .line 238
    const-wide p2, -0x47fdfffffc05L

    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    invoke-static {p2, p3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 244
    .line 245
    .line 246
    move-result-object p2

    .line 247
    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 248
    .line 249
    .line 250
    const-wide p2, -0x4821fffffc05L

    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    invoke-static {p2, p3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object p2

    .line 259
    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 260
    .line 261
    .line 262
    const-wide p2, -0x4847fffffc05L

    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    invoke-static {p2, p3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object p2

    .line 271
    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 272
    .line 273
    .line 274
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 275
    .line 276
    .line 277
    move-result-object p1

    .line 278
    new-instance p2, Ljava/util/ArrayList;

    .line 279
    .line 280
    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 281
    .line 282
    .line 283
    aget-object p1, p1, v7

    .line 284
    .line 285
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    .line 287
    .line 288
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 289
    .line 290
    .line 291
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 292
    .line 293
    .line 294
    move-result-object p1

    .line 295
    new-instance p2, Le6;

    .line 296
    .line 297
    const/16 p3, 0xb

    .line 298
    .line 299
    invoke-direct {p2, p0, p3}, Le6;-><init>(Lk9;B)V

    .line 300
    .line 301
    .line 302
    const/4 p3, -0x1

    .line 303
    invoke-static {p1, p3, p2}, Lk9;->d(Ljava/util/List;ILjava/util/function/Consumer;)V

    .line 304
    .line 305
    .line 306
    const-wide p1, -0x484ffffffc05L

    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    const-wide p1, -0x485efffffc05L

    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 320
    .line 321
    .line 322
    new-instance p1, Landroid/content/IntentFilter;

    .line 323
    .line 324
    const-wide p2, -0x487afffffc05L

    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    invoke-static {p2, p3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object p2

    .line 333
    invoke-direct {p1, p2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 334
    .line 335
    .line 336
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 337
    .line 338
    .line 339
    move-result-object p1

    .line 340
    new-instance p2, Ljava/util/ArrayList;

    .line 341
    .line 342
    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 343
    .line 344
    .line 345
    aget-object p1, p1, v7

    .line 346
    .line 347
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    .line 349
    .line 350
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 351
    .line 352
    .line 353
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 354
    .line 355
    .line 356
    move-result-object p1

    .line 357
    new-instance p2, Ls1;

    .line 358
    .line 359
    invoke-direct {p2, p0, v1}, Ls1;-><init>(Ljava/lang/Object;B)V

    .line 360
    .line 361
    .line 362
    invoke-static {p1, v7, p2}, Lk9;->d(Ljava/util/List;ILjava/util/function/Consumer;)V

    .line 363
    .line 364
    .line 365
    const-wide p1, -0x48a6fffffc05L

    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 371
    .line 372
    .line 373
    const-wide p1, -0x48b5fffffc05L

    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 379
    .line 380
    .line 381
    new-instance p1, Landroid/content/IntentFilter;

    .line 382
    .line 383
    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    .line 384
    .line 385
    .line 386
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 387
    .line 388
    const/16 p3, 0x1d

    .line 389
    .line 390
    if-lt p2, p3, :cond_5

    .line 391
    .line 392
    const-wide p2, -0x4903fffffc05L

    .line 393
    .line 394
    .line 395
    .line 396
    .line 397
    invoke-static {p2, p3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 398
    .line 399
    .line 400
    move-result-object p2

    .line 401
    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 402
    .line 403
    .line 404
    goto :goto_1

    .line 405
    :cond_5
    const-wide p2, -0x4928fffffc05L

    .line 406
    .line 407
    .line 408
    .line 409
    .line 410
    invoke-static {p2, p3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 411
    .line 412
    .line 413
    move-result-object p2

    .line 414
    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 415
    .line 416
    .line 417
    :goto_1
    const-wide p2, -0x494ffffffc05L

    .line 418
    .line 419
    .line 420
    .line 421
    .line 422
    invoke-static {p2, p3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 423
    .line 424
    .line 425
    move-result-object p2

    .line 426
    invoke-virtual {p1, p2, v3}, Landroid/content/IntentFilter;->addDataAuthority(Ljava/lang/String;Ljava/lang/String;)V

    .line 427
    .line 428
    .line 429
    const-wide p2, -0x4957fffffc05L

    .line 430
    .line 431
    .line 432
    .line 433
    .line 434
    invoke-static {p2, p3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 435
    .line 436
    .line 437
    move-result-object p2

    .line 438
    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 439
    .line 440
    .line 441
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 442
    .line 443
    .line 444
    move-result-object p1

    .line 445
    new-instance p2, Ljava/util/ArrayList;

    .line 446
    .line 447
    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 448
    .line 449
    .line 450
    aget-object p1, p1, v7

    .line 451
    .line 452
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 453
    .line 454
    .line 455
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 456
    .line 457
    .line 458
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 459
    .line 460
    .line 461
    move-result-object p1

    .line 462
    const-wide p2, -0x496bfffffc05L

    .line 463
    .line 464
    .line 465
    .line 466
    .line 467
    invoke-static {p2, p3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 468
    .line 469
    .line 470
    move-result-object p2

    .line 471
    new-instance p3, Le6;

    .line 472
    .line 473
    const/4 p4, 0x7

    .line 474
    invoke-direct {p3, p0, p4}, Le6;-><init>(Lk9;B)V

    .line 475
    .line 476
    .line 477
    invoke-static {p1, p2, v7, p3, v4}, Lk9;->e(Ljava/util/List;Ljava/lang/String;ILjava/util/function/Consumer;I)V

    .line 478
    .line 479
    .line 480
    const-wide p1, -0x4998fffffc05L

    .line 481
    .line 482
    .line 483
    .line 484
    .line 485
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 486
    .line 487
    .line 488
    const-wide p1, -0x49a7fffffc05L

    .line 489
    .line 490
    .line 491
    .line 492
    .line 493
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 494
    .line 495
    .line 496
    new-instance p1, Landroid/content/IntentFilter;

    .line 497
    .line 498
    sget-object p2, Lb9;->f:Ljava/lang/String;

    .line 499
    .line 500
    invoke-direct {p1, p2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 501
    .line 502
    .line 503
    new-instance p2, Landroid/content/IntentFilter;

    .line 504
    .line 505
    invoke-direct {p2, p1}, Landroid/content/IntentFilter;-><init>(Landroid/content/IntentFilter;)V

    .line 506
    .line 507
    .line 508
    const-wide p3, -0x4a6ffffffc05L

    .line 509
    .line 510
    .line 511
    .line 512
    .line 513
    invoke-static {p3, p4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 514
    .line 515
    .line 516
    move-result-object p3

    .line 517
    invoke-virtual {p2, p3}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 518
    .line 519
    .line 520
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 521
    .line 522
    .line 523
    move-result-object p1

    .line 524
    new-instance p2, Ljava/util/ArrayList;

    .line 525
    .line 526
    invoke-direct {p2, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 527
    .line 528
    .line 529
    move p3, v7

    .line 530
    :goto_2
    if-ge p3, v4, :cond_6

    .line 531
    .line 532
    aget-object p4, p1, p3

    .line 533
    .line 534
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 535
    .line 536
    .line 537
    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 538
    .line 539
    .line 540
    add-int/lit8 p3, p3, 0x1

    .line 541
    .line 542
    goto :goto_2

    .line 543
    :cond_6
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 544
    .line 545
    .line 546
    move-result-object p1

    .line 547
    new-instance p2, Le6;

    .line 548
    .line 549
    const/16 p3, 0x8

    .line 550
    .line 551
    invoke-direct {p2, p0, p3}, Le6;-><init>(Lk9;B)V

    .line 552
    .line 553
    .line 554
    invoke-static {p1, v7, p2}, Lk9;->d(Ljava/util/List;ILjava/util/function/Consumer;)V

    .line 555
    .line 556
    .line 557
    const-wide p1, -0x4a76fffffc05L

    .line 558
    .line 559
    .line 560
    .line 561
    .line 562
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 563
    .line 564
    .line 565
    const-wide p1, -0x4a85fffffc05L

    .line 566
    .line 567
    .line 568
    .line 569
    .line 570
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 571
    .line 572
    .line 573
    new-instance p1, Landroid/content/IntentFilter;

    .line 574
    .line 575
    sget-object p2, Lb9;->g:Ljava/lang/String;

    .line 576
    .line 577
    invoke-direct {p1, p2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 578
    .line 579
    .line 580
    sget-object p2, Lab;->a:[Ljava/lang/String;

    .line 581
    .line 582
    const-wide p3, -0x4aa6fffffc05L

    .line 583
    .line 584
    .line 585
    .line 586
    .line 587
    invoke-static {p3, p4, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 588
    .line 589
    .line 590
    move-result-object p3

    .line 591
    invoke-virtual {p1, p3}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 592
    .line 593
    .line 594
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 595
    .line 596
    .line 597
    move-result-object p1

    .line 598
    new-instance p3, Ljava/util/ArrayList;

    .line 599
    .line 600
    invoke-direct {p3, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 601
    .line 602
    .line 603
    aget-object p1, p1, v7

    .line 604
    .line 605
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 606
    .line 607
    .line 608
    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 609
    .line 610
    .line 611
    invoke-static {p3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 612
    .line 613
    .line 614
    move-result-object p1

    .line 615
    new-instance p3, Le6;

    .line 616
    .line 617
    const/16 p4, 0x9

    .line 618
    .line 619
    invoke-direct {p3, p0, p4}, Le6;-><init>(Lk9;B)V

    .line 620
    .line 621
    .line 622
    invoke-static {p1, v7, p3}, Lk9;->d(Ljava/util/List;ILjava/util/function/Consumer;)V

    .line 623
    .line 624
    .line 625
    const-wide p3, -0x4aadfffffc05L

    .line 626
    .line 627
    .line 628
    .line 629
    .line 630
    invoke-static {p3, p4, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 631
    .line 632
    .line 633
    const-wide p3, -0x4abcfffffc05L

    .line 634
    .line 635
    .line 636
    .line 637
    .line 638
    invoke-static {p3, p4, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 639
    .line 640
    .line 641
    new-instance p1, Landroid/content/IntentFilter;

    .line 642
    .line 643
    sget-object p3, Lb9;->h:Ljava/lang/String;

    .line 644
    .line 645
    invoke-direct {p1, p3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 646
    .line 647
    .line 648
    const-wide p3, -0x4adefffffc05L

    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    invoke-static {p3, p4, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 654
    .line 655
    .line 656
    move-result-object p3

    .line 657
    invoke-virtual {p1, p3}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 658
    .line 659
    .line 660
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 661
    .line 662
    .line 663
    move-result-object p1

    .line 664
    new-instance p3, Ljava/util/ArrayList;

    .line 665
    .line 666
    invoke-direct {p3, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 667
    .line 668
    .line 669
    aget-object p1, p1, v7

    .line 670
    .line 671
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 672
    .line 673
    .line 674
    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 675
    .line 676
    .line 677
    invoke-static {p3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 678
    .line 679
    .line 680
    move-result-object p1

    .line 681
    new-instance p3, Le6;

    .line 682
    .line 683
    const/16 p4, 0xa

    .line 684
    .line 685
    invoke-direct {p3, p0, p4}, Le6;-><init>(Lk9;B)V

    .line 686
    .line 687
    .line 688
    invoke-static {p1, v7, p3}, Lk9;->d(Ljava/util/List;ILjava/util/function/Consumer;)V

    .line 689
    .line 690
    .line 691
    const-wide p3, -0x4ae5fffffc05L

    .line 692
    .line 693
    .line 694
    .line 695
    .line 696
    invoke-static {p3, p4, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 697
    .line 698
    .line 699
    const-wide p3, -0x4af4fffffc05L

    .line 700
    .line 701
    .line 702
    .line 703
    .line 704
    invoke-static {p3, p4, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 705
    .line 706
    .line 707
    :try_start_2
    invoke-static {}, Lv7;->b()I

    .line 708
    .line 709
    .line 710
    move-result p1

    .line 711
    invoke-static {}, Lv7;->d()I

    .line 712
    .line 713
    .line 714
    move-result p2

    .line 715
    or-int/2addr p1, p2

    .line 716
    invoke-static {}, Lv7;->e()I

    .line 717
    .line 718
    .line 719
    move-result p2

    .line 720
    or-int/2addr p1, p2

    .line 721
    invoke-static {}, Lv7;->c()I

    .line 722
    .line 723
    .line 724
    move-result p2

    .line 725
    or-int/2addr p1, p2

    .line 726
    sget-object p2, Lz8;->e:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 727
    .line 728
    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 729
    .line 730
    .line 731
    sget-object p2, Lz8;->f:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 732
    .line 733
    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 734
    .line 735
    .line 736
    sget-object p2, Lz8;->g:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 737
    .line 738
    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 739
    .line 740
    .line 741
    sget-object p2, Lz8;->h:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 742
    .line 743
    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 744
    .line 745
    .line 746
    new-instance p2, Li9;

    .line 747
    .line 748
    invoke-direct {p2}, Landroid/app/IUidObserver$Stub;-><init>()V

    .line 749
    .line 750
    .line 751
    invoke-static {}, Lv7;->a()I

    .line 752
    .line 753
    .line 754
    move-result p3

    .line 755
    invoke-static {}, Ln1;->b()Landroid/app/IActivityManager;

    .line 756
    .line 757
    .line 758
    move-result-object p4

    .line 759
    if-nez p4, :cond_7

    .line 760
    .line 761
    goto :goto_3

    .line 762
    :cond_7
    invoke-interface {p4, p2, p1, p3, v3}, Landroid/app/IActivityManager;->registerUidObserver(Landroid/app/IUidObserver;IILjava/lang/String;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    .line 763
    .line 764
    .line 765
    goto :goto_3

    .line 766
    :catch_0
    move-exception p1

    .line 767
    sget-object p2, Lab;->a:[Ljava/lang/String;

    .line 768
    .line 769
    const-wide p3, -0x4b15fffffc05L

    .line 770
    .line 771
    .line 772
    .line 773
    .line 774
    invoke-static {p3, p4, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 775
    .line 776
    .line 777
    move-result-object p3

    .line 778
    const-wide v2, -0x4b24fffffc05L

    .line 779
    .line 780
    .line 781
    .line 782
    .line 783
    invoke-static {v2, v3, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 784
    .line 785
    .line 786
    move-result-object p2

    .line 787
    invoke-static {p3, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 788
    .line 789
    .line 790
    :goto_3
    :try_start_3
    new-instance p1, Lj9;

    .line 791
    .line 792
    invoke-direct {p1}, Landroid/app/IProcessObserver$Stub;-><init>()V

    .line 793
    .line 794
    .line 795
    invoke-static {}, Ln1;->b()Landroid/app/IActivityManager;

    .line 796
    .line 797
    .line 798
    move-result-object p2

    .line 799
    if-nez p2, :cond_8

    .line 800
    .line 801
    goto :goto_4

    .line 802
    :cond_8
    invoke-interface {p2, p1}, Landroid/app/IActivityManager;->registerProcessObserver(Landroid/app/IProcessObserver;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_1

    .line 803
    .line 804
    .line 805
    goto :goto_4

    .line 806
    :catch_1
    move-exception p1

    .line 807
    sget-object p2, Lab;->a:[Ljava/lang/String;

    .line 808
    .line 809
    const-wide p3, -0x4b38fffffc05L

    .line 810
    .line 811
    .line 812
    .line 813
    .line 814
    invoke-static {p3, p4, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 815
    .line 816
    .line 817
    move-result-object p3

    .line 818
    const-wide v2, -0x4b47fffffc05L

    .line 819
    .line 820
    .line 821
    .line 822
    .line 823
    invoke-static {v2, v3, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 824
    .line 825
    .line 826
    move-result-object p2

    .line 827
    invoke-static {p3, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 828
    .line 829
    .line 830
    :goto_4
    new-instance p1, Landroid/content/IntentFilter;

    .line 831
    .line 832
    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    .line 833
    .line 834
    .line 835
    sget-object p2, Lqa;->h:Ljava/lang/String;

    .line 836
    .line 837
    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 838
    .line 839
    .line 840
    sget-object p2, Lqa;->j:Ljava/lang/String;

    .line 841
    .line 842
    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 843
    .line 844
    .line 845
    sget-object p2, Lqa;->g:Ljava/lang/String;

    .line 846
    .line 847
    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 848
    .line 849
    .line 850
    sget-object p2, Lqa;->i:Ljava/lang/String;

    .line 851
    .line 852
    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 853
    .line 854
    .line 855
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 856
    .line 857
    .line 858
    move-result-object p1

    .line 859
    new-instance p2, Ljava/util/ArrayList;

    .line 860
    .line 861
    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 862
    .line 863
    .line 864
    aget-object p1, p1, v7

    .line 865
    .line 866
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 867
    .line 868
    .line 869
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 870
    .line 871
    .line 872
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 873
    .line 874
    .line 875
    move-result-object p1

    .line 876
    new-instance p2, Le6;

    .line 877
    .line 878
    const/4 p3, 0x6

    .line 879
    invoke-direct {p2, p0, p3}, Le6;-><init>(Lk9;B)V

    .line 880
    .line 881
    .line 882
    invoke-static {p1, v7, p2}, Lk9;->d(Ljava/util/List;ILjava/util/function/Consumer;)V

    .line 883
    .line 884
    .line 885
    const-wide p0, -0x48d7fffffc05L

    .line 886
    .line 887
    .line 888
    .line 889
    .line 890
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 891
    .line 892
    .line 893
    const-wide p0, -0x48e6fffffc05L

    .line 894
    .line 895
    .line 896
    .line 897
    .line 898
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 899
    .line 900
    .line 901
    goto/16 :goto_7

    .line 902
    .line 903
    :goto_5
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 904
    throw p1

    .line 905
    :catch_2
    move-exception p0

    .line 906
    new-instance p1, Ljava/lang/RuntimeException;

    .line 907
    .line 908
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 909
    .line 910
    .line 911
    throw p1

    .line 912
    :cond_9
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 913
    .line 914
    .line 915
    move-result p0

    .line 916
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 917
    .line 918
    .line 919
    move-result p1

    .line 920
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 921
    .line 922
    .line 923
    move-result-object p4

    .line 924
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 925
    .line 926
    .line 927
    move-result-object p2

    .line 928
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 929
    .line 930
    .line 931
    move-result v4

    .line 932
    if-eq v4, v2, :cond_a

    .line 933
    .line 934
    const-wide p0, -0x45d4fffffc05L

    .line 935
    .line 936
    .line 937
    .line 938
    .line 939
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 940
    .line 941
    .line 942
    move-result-object p0

    .line 943
    const-wide p1, -0x45e3fffffc05L

    .line 944
    .line 945
    .line 946
    .line 947
    .line 948
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 949
    .line 950
    .line 951
    move-result-object p1

    .line 952
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 953
    .line 954
    .line 955
    goto/16 :goto_6

    .line 956
    .line 957
    :cond_a
    sget-object v2, Lua;->c:Lk8;

    .line 958
    .line 959
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 960
    .line 961
    .line 962
    sget-object v2, Lk8;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 963
    .line 964
    new-instance v4, Landroid/util/Pair;

    .line 965
    .line 966
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 967
    .line 968
    .line 969
    move-result-object v5

    .line 970
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 971
    .line 972
    .line 973
    move-result-object v6

    .line 974
    invoke-direct {v4, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 975
    .line 976
    .line 977
    invoke-virtual {v2, v4}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 978
    .line 979
    .line 980
    move-result v2

    .line 981
    if-eqz v2, :cond_b

    .line 982
    .line 983
    const-wide p0, -0x4600fffffc05L

    .line 984
    .line 985
    .line 986
    .line 987
    .line 988
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 989
    .line 990
    .line 991
    const-wide p0, -0x460ffffffc05L

    .line 992
    .line 993
    .line 994
    .line 995
    .line 996
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 997
    .line 998
    .line 999
    const-wide p0, -0x4633fffffc05L

    .line 1000
    .line 1001
    .line 1002
    .line 1003
    .line 1004
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1005
    .line 1006
    .line 1007
    goto :goto_6

    .line 1008
    :cond_b
    sget-object v2, Lua;->d:Lv8;

    .line 1009
    .line 1010
    invoke-virtual {v2, p1, p0, p4}, Lv8;->v(IILjava/lang/String;)Z

    .line 1011
    .line 1012
    .line 1013
    move-result v2

    .line 1014
    if-nez v2, :cond_c

    .line 1015
    .line 1016
    sget-object v2, Lua;->d:Lv8;

    .line 1017
    .line 1018
    invoke-virtual {v2, p1, p0}, Lv8;->u(II)Z

    .line 1019
    .line 1020
    .line 1021
    move-result v2

    .line 1022
    if-nez v2, :cond_c

    .line 1023
    .line 1024
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 1025
    .line 1026
    .line 1027
    move-result-object v2

    .line 1028
    new-instance v4, Lh7;

    .line 1029
    .line 1030
    invoke-direct {v4, p4, p0}, Lh7;-><init>(Ljava/lang/String;I)V

    .line 1031
    .line 1032
    .line 1033
    invoke-virtual {v2, v4, p2}, Lk7;->G(Lh7;Landroid/os/IBinder;)Z

    .line 1034
    .line 1035
    .line 1036
    move-result v2

    .line 1037
    if-eqz v2, :cond_c

    .line 1038
    .line 1039
    const-wide p0, -0x4639fffffc05L

    .line 1040
    .line 1041
    .line 1042
    .line 1043
    .line 1044
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1045
    .line 1046
    .line 1047
    const-wide p0, -0x4648fffffc05L

    .line 1048
    .line 1049
    .line 1050
    .line 1051
    .line 1052
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1053
    .line 1054
    .line 1055
    const-wide p0, -0x4651fffffc05L

    .line 1056
    .line 1057
    .line 1058
    .line 1059
    .line 1060
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1061
    .line 1062
    .line 1063
    goto :goto_6

    .line 1064
    :cond_c
    const-wide v4, -0x4653fffffc05L

    .line 1065
    .line 1066
    .line 1067
    .line 1068
    .line 1069
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1070
    .line 1071
    .line 1072
    const-wide v4, -0x4662fffffc05L

    .line 1073
    .line 1074
    .line 1075
    .line 1076
    .line 1077
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1078
    .line 1079
    .line 1080
    sget-object v0, Lua;->c:Lk8;

    .line 1081
    .line 1082
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1083
    .line 1084
    .line 1085
    :try_start_5
    new-instance v0, Li8;

    .line 1086
    .line 1087
    invoke-direct {v0, p0, p1, p4, p2}, Li8;-><init>(IILjava/lang/String;Landroid/os/IBinder;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_5} :catch_3

    .line 1088
    .line 1089
    .line 1090
    sget-object v3, Lua;->c:Lk8;

    .line 1091
    .line 1092
    :catch_3
    :goto_6
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1093
    .line 1094
    .line 1095
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 1096
    .line 1097
    .line 1098
    :goto_7
    return v1
.end method
