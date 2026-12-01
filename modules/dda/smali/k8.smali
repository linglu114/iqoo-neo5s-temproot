.class public final Lk8;
.super Landroid/os/Binder;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final a:Ljava/util/concurrent/ConcurrentHashMap;

.field public static final b:Ljava/util/concurrent/ConcurrentHashMap;

.field public static final c:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lk8;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 7
    .line 8
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lk8;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 14
    .line 15
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    .line 16
    .line 17
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 18
    .line 19
    .line 20
    move-result-wide v1

    .line 21
    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    .line 22
    .line 23
    .line 24
    sput-object v0, Lk8;->c:Ljava/util/concurrent/atomic/AtomicLong;

    .line 25
    .line 26
    return-void
.end method

.method public static b(Lj8;Lt9;Landroid/os/Bundle;Ly7;)V
    .locals 9

    .line 1
    iget-object v0, p0, Lj8;->a:Li8;

    .line 2
    .line 3
    iget-object v1, v0, Li8;->g:Lz7;

    .line 4
    .line 5
    monitor-enter p0

    .line 6
    :try_start_0
    iget-boolean v2, p0, Lj8;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 7
    .line 8
    monitor-exit p0

    .line 9
    const/4 v3, 0x4

    .line 10
    const/4 v4, 0x0

    .line 11
    if-nez v2, :cond_3

    .line 12
    .line 13
    iget-object v0, v0, Li8;->d:Landroid/os/IBinder;

    .line 14
    .line 15
    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_3

    .line 20
    .line 21
    if-nez v1, :cond_0

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_0
    monitor-enter p0

    .line 25
    :try_start_1
    iget-object v0, p0, Lj8;->f:Ly7;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 26
    .line 27
    if-eqz v0, :cond_1

    .line 28
    .line 29
    monitor-exit p0

    .line 30
    const/4 p0, 0x3

    .line 31
    :try_start_2
    invoke-interface {p3, v4, p0}, Ly7;->a(Ljava/lang/String;I)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_1

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :cond_1
    :try_start_3
    iput-object p1, p0, Lj8;->e:Lt9;

    .line 36
    .line 37
    iput-object p3, p0, Lj8;->f:Ly7;

    .line 38
    .line 39
    iget-object p3, p1, Lt9;->g:Lp8;

    .line 40
    .line 41
    iget-object p3, p3, Lp8;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 42
    .line 43
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 44
    .line 45
    .line 46
    move-result p3

    .line 47
    iput p3, p0, Lj8;->g:I

    .line 48
    .line 49
    const/4 p3, 0x0

    .line 50
    iput-boolean p3, p0, Lj8;->j:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 51
    .line 52
    monitor-exit p0

    .line 53
    sget-object v0, Lk8;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 54
    .line 55
    iget-wide v5, p0, Lj8;->c:J

    .line 56
    .line 57
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    invoke-virtual {v0, v2, p0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    :try_start_4
    iget-wide v5, p0, Lj8;->c:J

    .line 65
    .line 66
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 67
    .line 68
    .line 69
    move-result-object v0
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_0

    .line 70
    :try_start_5
    sget-object v2, Ln1;->f:[Ljava/lang/String;

    .line 71
    .line 72
    const-wide v7, -0x698fffffc05L

    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    const/4 v2, 0x1

    .line 85
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {p1, v0, p3}, Lt9;->writeToParcel(Landroid/os/Parcel;I)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v0, v5, v6}, Landroid/os/Parcel;->writeLong(J)V

    .line 92
    .line 93
    .line 94
    if-eqz p2, :cond_2

    .line 95
    .line 96
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 97
    .line 98
    .line 99
    invoke-virtual {p2, v0, p3}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 100
    .line 101
    .line 102
    goto :goto_0

    .line 103
    :cond_2
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 104
    .line 105
    .line 106
    :goto_0
    iget-object p1, v1, Lz7;->a:Landroid/os/IBinder;

    .line 107
    .line 108
    invoke-interface {p1, v2, v0, v4, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 109
    .line 110
    .line 111
    :try_start_6
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 112
    .line 113
    .line 114
    return-void

    .line 115
    :catchall_0
    move-exception p1

    .line 116
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 117
    .line 118
    .line 119
    throw p1
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_6} :catch_0

    .line 120
    :catch_0
    invoke-virtual {p0, v3, v4, p3}, Lj8;->a(ILjava/lang/String;Z)V

    .line 121
    .line 122
    .line 123
    return-void

    .line 124
    :catchall_1
    move-exception p1

    .line 125
    :try_start_7
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 126
    throw p1

    .line 127
    :cond_3
    :goto_1
    invoke-static {p0}, Lk8;->f(Lj8;)V

    .line 128
    .line 129
    .line 130
    :try_start_8
    invoke-interface {p3, v4, v3}, Ly7;->a(Ljava/lang/String;I)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_8} :catch_1

    .line 131
    .line 132
    .line 133
    :catch_1
    return-void

    .line 134
    :catchall_2
    move-exception p1

    .line 135
    :try_start_9
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 136
    throw p1
.end method

.method public static c(Ljava/io/PrintWriter;)V
    .locals 8

    .line 1
    sget-object v0, Lk8;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const/4 v1, 0x0

    .line 12
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 17
    .line 18
    if-eqz v2, :cond_2

    .line 19
    .line 20
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    check-cast v2, Li8;

    .line 25
    .line 26
    iget-object v4, v2, Li8;->h:Lp7;

    .line 27
    .line 28
    iget v5, v2, Li8;->b:I

    .line 29
    .line 30
    if-nez v4, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    const-wide v6, -0x8c81fffffc05L

    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, v5}, Ljava/io/PrintWriter;->print(I)V

    .line 46
    .line 47
    .line 48
    const-wide v6, -0x8c86fffffc05L

    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    iget v1, v2, Li8;->a:I

    .line 61
    .line 62
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->print(I)V

    .line 63
    .line 64
    .line 65
    const-wide v6, -0x8c8cfffffc05L

    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    iget-object v1, v2, Li8;->c:Ljava/lang/String;

    .line 78
    .line 79
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    iget-object v1, v2, Li8;->h:Lp7;

    .line 83
    .line 84
    iget-boolean v1, v1, Lp7;->d:Z

    .line 85
    .line 86
    if-eqz v1, :cond_1

    .line 87
    .line 88
    const-wide v6, -0x8c93fffffc05L

    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    :goto_1
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    goto :goto_2

    .line 98
    :cond_1
    const-wide v6, -0x8c9afffffc05L

    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    goto :goto_1

    .line 104
    :goto_2
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    const-wide v6, -0x8ca1fffffc05L

    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v1

    .line 116
    iget-object v3, v2, Li8;->h:Lp7;

    .line 117
    .line 118
    iget-wide v3, v3, Lp7;->a:J

    .line 119
    .line 120
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 121
    .line 122
    .line 123
    move-result-object v3

    .line 124
    iget-object v4, v2, Li8;->h:Lp7;

    .line 125
    .line 126
    iget v4, v4, Lp7;->b:I

    .line 127
    .line 128
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 129
    .line 130
    .line 131
    move-result-object v4

    .line 132
    iget-object v6, v2, Li8;->h:Lp7;

    .line 133
    .line 134
    iget v6, v6, Lp7;->c:I

    .line 135
    .line 136
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 137
    .line 138
    .line 139
    move-result-object v6

    .line 140
    filled-new-array {v3, v4, v6}, [Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v3

    .line 144
    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object v1

    .line 148
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 149
    .line 150
    .line 151
    :try_start_0
    new-instance v1, La3;

    .line 152
    .line 153
    iget-object v2, v2, Li8;->h:Lp7;

    .line 154
    .line 155
    iget-boolean v3, v2, Lp7;->d:Z

    .line 156
    .line 157
    invoke-direct {v1, v5, v3, v2}, La3;-><init>(IZLp7;)V

    .line 158
    .line 159
    .line 160
    invoke-virtual {v1, p0}, La3;->a(Ljava/io/PrintWriter;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 161
    .line 162
    .line 163
    goto :goto_3

    .line 164
    :catchall_0
    move-exception v1

    .line 165
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 166
    .line 167
    .line 168
    :goto_3
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 169
    .line 170
    .line 171
    const/4 v1, 0x1

    .line 172
    goto/16 :goto_0

    .line 173
    .line 174
    :cond_2
    if-nez v1, :cond_3

    .line 175
    .line 176
    const-wide v0, -0x8cd4fffffc05L

    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    invoke-static {v0, v1, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v0

    .line 185
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 186
    .line 187
    .line 188
    :cond_3
    return-void
.end method

.method public static d()Li8;
    .locals 8

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    new-instance v2, Landroid/util/Pair;

    .line 10
    .line 11
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 16
    .line 17
    .line 18
    move-result-object v4

    .line 19
    invoke-direct {v2, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    const/4 v3, 0x0

    .line 23
    sget-object v4, Lk8;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 24
    .line 25
    invoke-virtual {v4, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v3

    .line 29
    check-cast v3, Li8;

    .line 30
    .line 31
    if-eqz v3, :cond_0

    .line 32
    .line 33
    iget v5, v3, Li8;->a:I

    .line 34
    .line 35
    if-ne v0, v5, :cond_0

    .line 36
    .line 37
    iget v5, v3, Li8;->b:I

    .line 38
    .line 39
    if-ne v1, v5, :cond_0

    .line 40
    .line 41
    return-object v3

    .line 42
    :cond_0
    invoke-virtual {v4, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    const-wide v4, -0x8bb0fffffc05L

    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 51
    .line 52
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    new-instance v5, Ljava/lang/StringBuilder;

    .line 57
    .line 58
    const-wide v6, -0x8bbffffffc05L

    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v6

    .line 67
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    const-wide v6, -0x8bd5fffffc05L

    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v3

    .line 82
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    const-wide v6, -0x8bdbfffffc05L

    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 101
    .line 102
    .line 103
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    .line 109
    .line 110
    new-instance v0, Landroid/os/RemoteException;

    .line 111
    .line 112
    const-wide v3, -0x8be1fffffc05L

    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v1

    .line 121
    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    throw v0
.end method

.method public static e()Ljava/util/List;
    .locals 17

    .line 1
    invoke-static {}, Lk8;->d()Li8;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, v0, Li8;->c:Ljava/lang/String;

    .line 6
    .line 7
    iget v2, v0, Li8;->a:I

    .line 8
    .line 9
    const/16 v3, 0x3e8

    .line 10
    .line 11
    const/4 v4, 0x1

    .line 12
    if-ne v2, v3, :cond_5

    .line 13
    .line 14
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 15
    .line 16
    const-wide v5, -0x89f6fffffc05L

    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    invoke-static {v5, v6, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v5

    .line 25
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v5

    .line 29
    if-eqz v5, :cond_5

    .line 30
    .line 31
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    new-instance v2, Ljava/util/LinkedList;

    .line 39
    .line 40
    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 41
    .line 42
    .line 43
    iget-object v5, v1, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 44
    .line 45
    const-wide v6, -0x1009fffffc05L

    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v6

    .line 54
    const-wide v7, -0x1074fffffc05L

    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    invoke-static {v7, v8, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    const-wide v7, -0x1084fffffc05L

    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    invoke-static {v7, v8, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v7

    .line 72
    filled-new-array {v0, v7}, [Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v7

    .line 76
    const-wide v8, -0x108dfffffc05L

    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    invoke-static {v8, v9, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object v8

    .line 85
    const/4 v11, 0x0

    .line 86
    const/4 v12, 0x0

    .line 87
    const/4 v9, 0x0

    .line 88
    const/4 v10, 0x0

    .line 89
    invoke-virtual/range {v5 .. v12}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 90
    .line 91
    .line 92
    move-result-object v5

    .line 93
    const-wide v6, -0x10bffffffc05L

    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    :try_start_0
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    const-wide v6, -0x10c8fffffc05L

    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v6

    .line 115
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 116
    .line 117
    .line 118
    move-result v6

    .line 119
    new-instance v7, Ljava/util/ArrayList;

    .line 120
    .line 121
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 122
    .line 123
    .line 124
    :goto_0
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    .line 125
    .line 126
    .line 127
    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 128
    if-eqz v8, :cond_1

    .line 129
    .line 130
    :try_start_1
    invoke-interface {v5, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object v8

    .line 134
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v9

    .line 138
    iget-object v10, v1, Lk7;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 139
    .line 140
    invoke-virtual {v10, v9}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v9

    .line 144
    check-cast v9, Lt9;

    .line 145
    .line 146
    if-eqz v9, :cond_0

    .line 147
    .line 148
    invoke-virtual {v2, v9}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    goto :goto_0

    .line 152
    :catchall_0
    move-exception v0

    .line 153
    move-object v1, v0

    .line 154
    move-object v15, v5

    .line 155
    goto/16 :goto_7

    .line 156
    .line 157
    :cond_0
    new-instance v9, Ljava/io/File;

    .line 158
    .line 159
    invoke-direct {v9, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 160
    .line 161
    .line 162
    iget-object v8, v1, Lk7;->l:Lla;

    .line 163
    .line 164
    new-instance v10, Lja;

    .line 165
    .line 166
    iget-object v11, v8, Lla;->b:Ljava/util/concurrent/ExecutorService;

    .line 167
    .line 168
    new-instance v12, Lga;

    .line 169
    .line 170
    invoke-direct {v12, v8, v9}, Lga;-><init>(Lla;Ljava/io/File;)V

    .line 171
    .line 172
    .line 173
    invoke-interface {v11, v12}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 174
    .line 175
    .line 176
    move-result-object v8

    .line 177
    invoke-direct {v10, v9, v8}, Lja;-><init>(Ljava/io/File;Ljava/util/concurrent/Future;)V

    .line 178
    .line 179
    .line 180
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 181
    .line 182
    .line 183
    goto :goto_0

    .line 184
    :cond_1
    :try_start_2
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 185
    .line 186
    .line 187
    move-result v6

    .line 188
    const/4 v0, 0x0

    .line 189
    :goto_1
    if-ge v0, v6, :cond_3

    .line 190
    .line 191
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    move-result-object v8

    .line 195
    add-int/lit8 v9, v0, 0x1

    .line 196
    .line 197
    check-cast v8, Lja;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 198
    .line 199
    :try_start_3
    iget-object v0, v8, Lja;->b:Ljava/util/concurrent/Future;

    .line 200
    .line 201
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object v0

    .line 205
    move-object v10, v0

    .line 206
    check-cast v10, Lka;

    .line 207
    .line 208
    iget-object v0, v10, Lka;->d:Ljava/lang/Throwable;

    .line 209
    .line 210
    if-nez v0, :cond_2

    .line 211
    .line 212
    new-instance v11, Lt9;

    .line 213
    .line 214
    invoke-direct {v11}, Lt9;-><init>()V

    .line 215
    .line 216
    .line 217
    iget-object v0, v10, Lka;->c:Ljava/io/File;

    .line 218
    .line 219
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    iput-object v0, v11, Lt9;->d:Ljava/lang/String;

    .line 224
    .line 225
    iget-object v0, v10, Lka;->a:Landroid/content/pm/ApplicationInfo;

    .line 226
    .line 227
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 228
    .line 229
    iput-object v0, v11, Lt9;->a:Ljava/lang/String;

    .line 230
    .line 231
    new-instance v0, Ljava/lang/StringBuilder;

    .line 232
    .line 233
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 234
    .line 235
    .line 236
    const-wide v12, -0x10d8fffffc05L

    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    invoke-static {v12, v13, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object v12

    .line 245
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    .line 247
    .line 248
    iget-object v12, v11, Lt9;->a:Ljava/lang/String;

    .line 249
    .line 250
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    .line 252
    .line 253
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object v0

    .line 257
    invoke-static {v0}, Lua;->b(Ljava/lang/String;)Ljava/io/File;

    .line 258
    .line 259
    .line 260
    move-result-object v0

    .line 261
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 262
    .line 263
    .line 264
    move-result-object v12
    :try_end_3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 265
    :try_start_4
    invoke-static {v12}, Landroid/system/Os;->stat(Ljava/lang/String;)Landroid/system/StructStat;

    .line 266
    .line 267
    .line 268
    move-result-object v0

    .line 269
    iget v0, v0, Landroid/system/StructStat;->st_uid:I

    .line 270
    .line 271
    iput v0, v11, Lt9;->b:I
    :try_end_4
    .catch Landroid/system/ErrnoException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 272
    .line 273
    move-object v15, v5

    .line 274
    goto :goto_3

    .line 275
    :catch_0
    move-exception v0

    .line 276
    :goto_2
    move-object v15, v5

    .line 277
    goto/16 :goto_5

    .line 278
    .line 279
    :catch_1
    move-exception v0

    .line 280
    goto :goto_2

    .line 281
    :catch_2
    move-exception v0

    .line 282
    const-wide v13, -0x10e9fffffc05L

    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    :try_start_5
    invoke-static {v13, v14, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 288
    .line 289
    .line 290
    move-result-object v13

    .line 291
    new-instance v14, Ljava/lang/StringBuilder;

    .line 292
    .line 293
    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_5
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 294
    .line 295
    .line 296
    move-object v15, v5

    .line 297
    const-wide v4, -0x10f8fffffc05L

    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    :try_start_6
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 303
    .line 304
    .line 305
    move-result-object v4

    .line 306
    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    .line 308
    .line 309
    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 310
    .line 311
    .line 312
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 313
    .line 314
    .line 315
    move-result-object v4

    .line 316
    invoke-static {v13, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 317
    .line 318
    .line 319
    const/4 v0, -0x1

    .line 320
    iput v0, v11, Lt9;->b:I

    .line 321
    .line 322
    :goto_3
    iget-object v0, v10, Lka;->c:Ljava/io/File;

    .line 323
    .line 324
    iget-object v4, v10, Lka;->a:Landroid/content/pm/ApplicationInfo;

    .line 325
    .line 326
    iget-boolean v5, v10, Lka;->b:Z

    .line 327
    .line 328
    invoke-static {v0, v4, v5}, Lc5;->p(Ljava/io/File;Landroid/content/pm/ApplicationInfo;Z)V

    .line 329
    .line 330
    .line 331
    iget-object v0, v10, Lka;->a:Landroid/content/pm/ApplicationInfo;

    .line 332
    .line 333
    iput-object v0, v11, Lt9;->f:Landroid/content/pm/ApplicationInfo;

    .line 334
    .line 335
    new-instance v0, Lp8;

    .line 336
    .line 337
    iget-object v4, v11, Lt9;->a:Ljava/lang/String;

    .line 338
    .line 339
    invoke-direct {v0, v4}, Lp8;-><init>(Ljava/lang/String;)V

    .line 340
    .line 341
    .line 342
    iput-object v0, v11, Lt9;->g:Lp8;

    .line 343
    .line 344
    invoke-virtual {v2, v11}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 345
    .line 346
    .line 347
    goto :goto_6

    .line 348
    :catchall_1
    move-exception v0

    .line 349
    :goto_4
    move-object v1, v0

    .line 350
    goto/16 :goto_7

    .line 351
    .line 352
    :catch_3
    move-exception v0

    .line 353
    goto :goto_5

    .line 354
    :catch_4
    move-exception v0

    .line 355
    goto :goto_5

    .line 356
    :catchall_2
    move-exception v0

    .line 357
    move-object v15, v5

    .line 358
    goto :goto_4

    .line 359
    :cond_2
    move-object v15, v5

    .line 360
    const-wide v4, -0x1105fffffc05L

    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 366
    .line 367
    .line 368
    move-result-object v4

    .line 369
    new-instance v5, Ljava/lang/StringBuilder;

    .line 370
    .line 371
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 372
    .line 373
    .line 374
    const-wide v11, -0x1114fffffc05L

    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    invoke-static {v11, v12, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 380
    .line 381
    .line 382
    move-result-object v11

    .line 383
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    .line 385
    .line 386
    iget-object v10, v10, Lka;->c:Ljava/io/File;

    .line 387
    .line 388
    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 389
    .line 390
    .line 391
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 392
    .line 393
    .line 394
    move-result-object v5

    .line 395
    invoke-static {v4, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_6 .. :try_end_6} :catch_4
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 396
    .line 397
    .line 398
    goto :goto_6

    .line 399
    :goto_5
    const-wide v4, -0x1136fffffc05L

    .line 400
    .line 401
    .line 402
    .line 403
    .line 404
    :try_start_7
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 405
    .line 406
    .line 407
    move-result-object v4

    .line 408
    new-instance v5, Ljava/lang/StringBuilder;

    .line 409
    .line 410
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 411
    .line 412
    .line 413
    const-wide v10, -0x1145fffffc05L

    .line 414
    .line 415
    .line 416
    .line 417
    .line 418
    invoke-static {v10, v11, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 419
    .line 420
    .line 421
    move-result-object v10

    .line 422
    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 423
    .line 424
    .line 425
    iget-object v8, v8, Lja;->a:Ljava/io/File;

    .line 426
    .line 427
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 428
    .line 429
    .line 430
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 431
    .line 432
    .line 433
    move-result-object v5

    .line 434
    invoke-static {v4, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 435
    .line 436
    .line 437
    :goto_6
    move v0, v9

    .line 438
    move-object v5, v15

    .line 439
    const/4 v4, 0x1

    .line 440
    goto/16 :goto_1

    .line 441
    .line 442
    :cond_3
    move-object v15, v5

    .line 443
    invoke-interface {v15}, Landroid/database/Cursor;->close()V

    .line 444
    .line 445
    .line 446
    invoke-interface {v2}, Ljava/util/Collection;->parallelStream()Ljava/util/stream/Stream;

    .line 447
    .line 448
    .line 449
    move-result-object v0

    .line 450
    new-instance v2, Lu1;

    .line 451
    .line 452
    const/4 v3, 0x1

    .line 453
    invoke-direct {v2, v1, v3}, Lu1;-><init>(Ljava/lang/Object;B)V

    .line 454
    .line 455
    .line 456
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 457
    .line 458
    .line 459
    move-result-object v0

    .line 460
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 461
    .line 462
    .line 463
    move-result-object v1

    .line 464
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 465
    .line 466
    .line 467
    move-result-object v0

    .line 468
    check-cast v0, Ljava/util/List;

    .line 469
    .line 470
    return-object v0

    .line 471
    :goto_7
    if-eqz v15, :cond_4

    .line 472
    .line 473
    :try_start_8
    invoke-interface {v15}, Landroid/database/Cursor;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 474
    .line 475
    .line 476
    goto :goto_8

    .line 477
    :catchall_3
    move-exception v0

    .line 478
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 479
    .line 480
    .line 481
    :cond_4
    :goto_8
    throw v1

    .line 482
    :cond_5
    sget-object v3, Lua;->d:Lv8;

    .line 483
    .line 484
    iget v0, v0, Li8;->b:I

    .line 485
    .line 486
    sget v4, Lv8;->i:I

    .line 487
    .line 488
    iget-object v3, v3, Lv8;->b:Lu8;

    .line 489
    .line 490
    if-eqz v3, :cond_6

    .line 491
    .line 492
    iget-object v5, v3, Lu8;->a:Landroid/os/IBinder;

    .line 493
    .line 494
    invoke-interface {v5}, Landroid/os/IBinder;->isBinderAlive()Z

    .line 495
    .line 496
    .line 497
    move-result v5

    .line 498
    if-eqz v5, :cond_6

    .line 499
    .line 500
    goto :goto_9

    .line 501
    :cond_6
    const/4 v3, 0x0

    .line 502
    :goto_9
    if-ne v0, v4, :cond_7

    .line 503
    .line 504
    const/16 v4, 0x7d0

    .line 505
    .line 506
    if-eq v2, v4, :cond_8

    .line 507
    .line 508
    :cond_7
    if-eqz v3, :cond_9

    .line 509
    .line 510
    iget v4, v3, Lu8;->b:I

    .line 511
    .line 512
    if-ne v4, v0, :cond_9

    .line 513
    .line 514
    iget v0, v3, Lu8;->c:I

    .line 515
    .line 516
    if-ne v0, v2, :cond_9

    .line 517
    .line 518
    :cond_8
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 519
    .line 520
    return-object v0

    .line 521
    :cond_9
    const/16 v16, 0x1

    .line 522
    .line 523
    invoke-static/range {v16 .. v16}, Lk7;->t(Z)Lk7;

    .line 524
    .line 525
    .line 526
    move-result-object v0

    .line 527
    iget v3, v0, Lk7;->j:I

    .line 528
    .line 529
    if-ne v2, v3, :cond_a

    .line 530
    .line 531
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 532
    .line 533
    return-object v0

    .line 534
    :cond_a
    invoke-virtual {v0}, Lk7;->n()V

    .line 535
    .line 536
    .line 537
    iget-object v0, v0, Lk7;->s:Ljava/util/concurrent/ConcurrentHashMap;

    .line 538
    .line 539
    new-instance v3, Lh7;

    .line 540
    .line 541
    invoke-direct {v3, v1, v2}, Lh7;-><init>(Ljava/lang/String;I)V

    .line 542
    .line 543
    .line 544
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 545
    .line 546
    invoke-virtual {v0, v3, v1}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 547
    .line 548
    .line 549
    move-result-object v0

    .line 550
    check-cast v0, Ljava/util/List;

    .line 551
    .line 552
    return-object v0
.end method

.method public static f(Lj8;)V
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x1

    .line 3
    :try_start_0
    iput-boolean v0, p0, Lj8;->h:Z

    .line 4
    .line 5
    iget-object v1, p0, Lj8;->f:Ly7;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    iput-object v2, p0, Lj8;->e:Lt9;

    .line 9
    .line 10
    iput-object v2, p0, Lj8;->f:Ly7;

    .line 11
    .line 12
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    const/4 v3, 0x4

    .line 16
    :try_start_1
    invoke-interface {v1, v2, v3}, Ly7;->a(Ljava/lang/String;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 17
    .line 18
    .line 19
    :catch_0
    :cond_0
    monitor-enter p0

    .line 20
    :try_start_2
    iget-boolean v1, p0, Lj8;->i:Z

    .line 21
    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    invoke-virtual {p0}, Lj8;->b()I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    sget-object v2, Lz8;->e:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 29
    .line 30
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->contains(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 38
    if-eqz v1, :cond_1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :catchall_0
    move-exception v0

    .line 42
    goto :goto_1

    .line 43
    :cond_1
    const/4 v0, 0x0

    .line 44
    :goto_0
    monitor-exit p0

    .line 45
    if-nez v0, :cond_2

    .line 46
    .line 47
    sget-object v0, Lk8;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 48
    .line 49
    iget-wide v1, p0, Lj8;->c:J

    .line 50
    .line 51
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    invoke-virtual {v0, v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    :cond_2
    return-void

    .line 59
    :goto_1
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 60
    throw v0

    .line 61
    :catchall_1
    move-exception v0

    .line 62
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 63
    throw v0
.end method


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final g(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 18

    .line 1
    move/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    if-lt v0, v3, :cond_0

    .line 9
    .line 10
    const v4, 0xffffff

    .line 11
    .line 12
    .line 13
    if-gt v0, v4, :cond_0

    .line 14
    .line 15
    const-wide v4, -0xdd3fffffc05L

    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    sget-object v6, Ln1;->f:[Ljava/lang/String;

    .line 21
    .line 22
    invoke-static {v4, v5, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    invoke-virtual {v1, v4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    :cond_0
    const/4 v4, 0x0

    .line 30
    const/4 v5, 0x0

    .line 31
    packed-switch v0, :pswitch_data_0

    .line 32
    .line 33
    .line 34
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    return v0

    .line 39
    :pswitch_0
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    if-nez v0, :cond_1

    .line 44
    .line 45
    move-object v1, v5

    .line 46
    goto :goto_0

    .line 47
    :cond_1
    const-wide v6, -0xe34fffffc05L

    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    sget-object v1, Ln1;->f:[Ljava/lang/String;

    .line 53
    .line 54
    invoke-static {v6, v7, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    invoke-interface {v0, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    if-eqz v1, :cond_2

    .line 63
    .line 64
    instance-of v4, v1, Lz7;

    .line 65
    .line 66
    if-eqz v4, :cond_2

    .line 67
    .line 68
    check-cast v1, Lz7;

    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_2
    new-instance v1, Lz7;

    .line 72
    .line 73
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 74
    .line 75
    .line 76
    iput-object v0, v1, Lz7;->a:Landroid/os/IBinder;

    .line 77
    .line 78
    :goto_0
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 79
    .line 80
    const-wide v6, -0x8c5afffffc05L

    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    invoke-static {v6, v7, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v4

    .line 89
    invoke-static {v1, v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 93
    .line 94
    .line 95
    move-result v4

    .line 96
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 97
    .line 98
    .line 99
    move-result v6

    .line 100
    new-instance v7, Landroid/util/Pair;

    .line 101
    .line 102
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 103
    .line 104
    .line 105
    move-result-object v4

    .line 106
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 107
    .line 108
    .line 109
    move-result-object v6

    .line 110
    invoke-direct {v7, v4, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 111
    .line 112
    .line 113
    sget-object v4, Lk8;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 114
    .line 115
    invoke-virtual {v4, v7, v5}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v4

    .line 119
    check-cast v4, Li8;

    .line 120
    .line 121
    if-eqz v4, :cond_3

    .line 122
    .line 123
    iput-object v1, v4, Li8;->g:Lz7;

    .line 124
    .line 125
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    .line 126
    .line 127
    .line 128
    return v3

    .line 129
    :cond_3
    new-instance v1, Landroid/os/RemoteException;

    .line 130
    .line 131
    const-wide v2, -0x8c72fffffc05L

    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v0

    .line 140
    invoke-direct {v1, v0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    throw v1

    .line 144
    :pswitch_1
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 145
    .line 146
    .line 147
    move-result v0

    .line 148
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v1

    .line 152
    sget-object v4, Lab;->a:[Ljava/lang/String;

    .line 153
    .line 154
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 155
    .line 156
    .line 157
    move-result v6

    .line 158
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 159
    .line 160
    .line 161
    move-result v7

    .line 162
    new-instance v8, Landroid/util/Pair;

    .line 163
    .line 164
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 165
    .line 166
    .line 167
    move-result-object v6

    .line 168
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 169
    .line 170
    .line 171
    move-result-object v7

    .line 172
    invoke-direct {v8, v6, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 173
    .line 174
    .line 175
    sget-object v6, Lk8;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 176
    .line 177
    invoke-virtual {v6, v8, v5}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    move-result-object v5

    .line 181
    check-cast v5, Li8;

    .line 182
    .line 183
    if-eqz v5, :cond_4

    .line 184
    .line 185
    const-wide v6, -0x8c33fffffc05L

    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    invoke-static {v6, v7, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object v6

    .line 194
    const-wide v7, -0x8c44fffffc05L

    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    invoke-static {v7, v8, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object v4

    .line 203
    iget-object v5, v5, Li8;->c:Ljava/lang/String;

    .line 204
    .line 205
    filled-new-array {v5, v1}, [Ljava/lang/Object;

    .line 206
    .line 207
    .line 208
    move-result-object v1

    .line 209
    invoke-static {v4, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v1

    .line 213
    invoke-static {v0, v6, v1}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    .line 214
    .line 215
    .line 216
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    .line 217
    .line 218
    .line 219
    return v3

    .line 220
    :cond_4
    new-instance v0, Landroid/os/RemoteException;

    .line 221
    .line 222
    const-wide v1, -0x8c4bfffffc05L

    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    invoke-static {v1, v2, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 228
    .line 229
    .line 230
    move-result-object v1

    .line 231
    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 232
    .line 233
    .line 234
    throw v0

    .line 235
    :pswitch_2
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 236
    .line 237
    .line 238
    move-result-object v0

    .line 239
    iget-boolean v0, v0, Lk7;->e:Z

    .line 240
    .line 241
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    .line 242
    .line 243
    .line 244
    invoke-virtual {v2, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 245
    .line 246
    .line 247
    return v3

    .line 248
    :pswitch_3
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 249
    .line 250
    .line 251
    move-result-object v0

    .line 252
    invoke-static {}, Lk8;->d()Li8;

    .line 253
    .line 254
    .line 255
    move-result-object v1

    .line 256
    iget-object v5, v1, Li8;->c:Ljava/lang/String;

    .line 257
    .line 258
    iget v1, v1, Li8;->a:I

    .line 259
    .line 260
    sget-object v6, Lorg/lsposed/lspd/service/Dex2OatService;->d:Lorg/lsposed/lspd/service/Dex2OatService;

    .line 261
    .line 262
    if-nez v6, :cond_5

    .line 263
    .line 264
    goto/16 :goto_f

    .line 265
    .line 266
    :cond_5
    sget-object v7, Lab;->a:[Ljava/lang/String;

    .line 267
    .line 268
    const-wide v8, -0x39fefffffc05L

    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 274
    .line 275
    .line 276
    const-wide v8, -0x3a0dfffffc05L

    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    const-wide v8, -0x3a25fffffc05L

    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 290
    .line 291
    .line 292
    const-wide v8, -0x3a2bfffffc05L

    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 298
    .line 299
    .line 300
    iget-object v10, v6, Lorg/lsposed/lspd/service/Dex2OatService;->b:Landroid/database/sqlite/SQLiteDatabase;

    .line 301
    .line 302
    const-wide v8, -0x385dfffffc05L

    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 308
    .line 309
    .line 310
    move-result-object v11

    .line 311
    const-wide v8, -0x386afffffc05L

    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 317
    .line 318
    .line 319
    move-result-object v8

    .line 320
    const-wide v12, -0x3874fffffc05L

    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    invoke-static {v12, v13, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 326
    .line 327
    .line 328
    move-result-object v9

    .line 329
    filled-new-array {v8, v9}, [Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object v12

    .line 333
    const-wide v8, -0x387ffffffc05L

    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 339
    .line 340
    .line 341
    move-result-object v13

    .line 342
    filled-new-array {v0}, [Ljava/lang/String;

    .line 343
    .line 344
    .line 345
    move-result-object v14

    .line 346
    const/16 v16, 0x0

    .line 347
    .line 348
    const/16 v17, 0x0

    .line 349
    .line 350
    const/4 v15, 0x0

    .line 351
    invoke-virtual/range {v10 .. v17}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 352
    .line 353
    .line 354
    move-result-object v8

    .line 355
    const-wide v9, -0x388cfffffc05L

    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    :try_start_0
    invoke-static {v9, v10, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 361
    .line 362
    .line 363
    move-result-object v9

    .line 364
    invoke-interface {v8, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 365
    .line 366
    .line 367
    move-result v9

    .line 368
    const-wide v10, -0x3896fffffc05L

    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    invoke-static {v10, v11, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 374
    .line 375
    .line 376
    move-result-object v10

    .line 377
    invoke-interface {v8, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 378
    .line 379
    .line 380
    move-result v10

    .line 381
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    .line 382
    .line 383
    .line 384
    move-result v11

    .line 385
    if-eqz v11, :cond_6

    .line 386
    .line 387
    invoke-interface {v8, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 388
    .line 389
    .line 390
    move-result-object v9

    .line 391
    invoke-interface {v8, v10}, Landroid/database/Cursor;->getLong(I)J

    .line 392
    .line 393
    .line 394
    move-result-wide v10

    .line 395
    new-instance v12, Ljava/io/File;

    .line 396
    .line 397
    invoke-direct {v12, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 398
    .line 399
    .line 400
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    .line 401
    .line 402
    .line 403
    move-result v9

    .line 404
    if-nez v9, :cond_7

    .line 405
    .line 406
    const-wide v9, -0x38a1fffffc05L

    .line 407
    .line 408
    .line 409
    .line 410
    .line 411
    invoke-static {v9, v10, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 412
    .line 413
    .line 414
    const-wide v9, -0x38b0fffffc05L

    .line 415
    .line 416
    .line 417
    .line 418
    .line 419
    invoke-static {v9, v10, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 420
    .line 421
    .line 422
    :cond_6
    :goto_1
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 423
    .line 424
    .line 425
    goto :goto_2

    .line 426
    :catchall_0
    move-exception v0

    .line 427
    move-object v1, v0

    .line 428
    goto/16 :goto_10

    .line 429
    .line 430
    :cond_7
    :try_start_1
    invoke-virtual {v12}, Ljava/io/File;->lastModified()J

    .line 431
    .line 432
    .line 433
    move-result-wide v12

    .line 434
    cmp-long v9, v12, v10

    .line 435
    .line 436
    if-eqz v9, :cond_8

    .line 437
    .line 438
    const-wide v9, -0x38d9fffffc05L

    .line 439
    .line 440
    .line 441
    .line 442
    .line 443
    invoke-static {v9, v10, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 444
    .line 445
    .line 446
    const-wide v9, -0x38e8fffffc05L

    .line 447
    .line 448
    .line 449
    .line 450
    .line 451
    invoke-static {v9, v10, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 452
    .line 453
    .line 454
    const-wide v9, -0x391efffffc05L

    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    invoke-static {v9, v10, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 460
    .line 461
    .line 462
    goto :goto_1

    .line 463
    :cond_8
    const-wide v0, -0x3924fffffc05L

    .line 464
    .line 465
    .line 466
    .line 467
    .line 468
    invoke-static {v0, v1, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 469
    .line 470
    .line 471
    const-wide v0, -0x3933fffffc05L

    .line 472
    .line 473
    .line 474
    .line 475
    .line 476
    invoke-static {v0, v1, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 477
    .line 478
    .line 479
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 480
    .line 481
    .line 482
    const-wide v0, -0x3a31fffffc05L

    .line 483
    .line 484
    .line 485
    .line 486
    .line 487
    invoke-static {v0, v1, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 488
    .line 489
    .line 490
    const-wide v0, -0x3a40fffffc05L

    .line 491
    .line 492
    .line 493
    .line 494
    .line 495
    invoke-static {v0, v1, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 496
    .line 497
    .line 498
    goto/16 :goto_f

    .line 499
    .line 500
    :goto_2
    const-wide v8, -0x3a52fffffc05L

    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 506
    .line 507
    .line 508
    const-wide v8, -0x3a61fffffc05L

    .line 509
    .line 510
    .line 511
    .line 512
    .line 513
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 514
    .line 515
    .line 516
    sget-object v8, Lorg/lsposed/lspd/service/Dex2OatService;->g:[Ljava/lang/String;

    .line 517
    .line 518
    if-eqz v0, :cond_9

    .line 519
    .line 520
    const-wide v9, -0x3946fffffc05L

    .line 521
    .line 522
    .line 523
    .line 524
    .line 525
    invoke-static {v9, v10, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 526
    .line 527
    .line 528
    move-result-object v9

    .line 529
    invoke-virtual {v0, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 530
    .line 531
    .line 532
    move-result v9

    .line 533
    if-nez v9, :cond_9

    .line 534
    .line 535
    const-wide v9, -0x3949fffffc05L

    .line 536
    .line 537
    .line 538
    .line 539
    .line 540
    invoke-static {v9, v10, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 541
    .line 542
    .line 543
    move-result-object v9

    .line 544
    invoke-virtual {v0, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 545
    .line 546
    .line 547
    move-result v9

    .line 548
    if-nez v9, :cond_a

    .line 549
    .line 550
    :cond_9
    :goto_3
    move-object/from16 v16, v5

    .line 551
    .line 552
    goto/16 :goto_e

    .line 553
    .line 554
    :cond_a
    new-instance v9, Ljava/io/File;

    .line 555
    .line 556
    invoke-direct {v9, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 557
    .line 558
    .line 559
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    .line 560
    .line 561
    .line 562
    move-result v10

    .line 563
    if-eqz v10, :cond_9

    .line 564
    .line 565
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 566
    .line 567
    .line 568
    move-result-object v10

    .line 569
    const-wide v11, -0x394bfffffc05L

    .line 570
    .line 571
    .line 572
    .line 573
    .line 574
    invoke-static {v11, v12, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 575
    .line 576
    .line 577
    move-result-object v11

    .line 578
    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 579
    .line 580
    .line 581
    move-result v10

    .line 582
    if-nez v10, :cond_b

    .line 583
    .line 584
    goto :goto_3

    .line 585
    :cond_b
    invoke-virtual {v9}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 586
    .line 587
    .line 588
    move-result-object v9

    .line 589
    if-nez v9, :cond_c

    .line 590
    .line 591
    goto :goto_3

    .line 592
    :cond_c
    const-wide v10, -0x3950fffffc05L

    .line 593
    .line 594
    .line 595
    .line 596
    .line 597
    invoke-static {v10, v11, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 598
    .line 599
    .line 600
    move-result-object v10

    .line 601
    invoke-virtual {v0, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 602
    .line 603
    .line 604
    move-result v10

    .line 605
    if-eqz v10, :cond_12

    .line 606
    .line 607
    array-length v10, v8

    .line 608
    move v11, v4

    .line 609
    :goto_4
    if-ge v11, v10, :cond_12

    .line 610
    .line 611
    aget-object v12, v8, v11

    .line 612
    .line 613
    new-instance v13, Ljava/io/File;

    .line 614
    .line 615
    new-instance v14, Ljava/lang/StringBuilder;

    .line 616
    .line 617
    move v15, v4

    .line 618
    move-object/from16 v16, v5

    .line 619
    .line 620
    const-wide v4, -0x395bfffffc05L

    .line 621
    .line 622
    .line 623
    .line 624
    .line 625
    invoke-static {v4, v5, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 626
    .line 627
    .line 628
    move-result-object v4

    .line 629
    invoke-direct {v14, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 630
    .line 631
    .line 632
    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 633
    .line 634
    .line 635
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 636
    .line 637
    .line 638
    move-result-object v4

    .line 639
    invoke-direct {v13, v9, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 640
    .line 641
    .line 642
    invoke-virtual {v13}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 643
    .line 644
    .line 645
    move-result-object v4

    .line 646
    if-nez v4, :cond_e

    .line 647
    .line 648
    :cond_d
    move/from16 p0, v15

    .line 649
    .line 650
    goto :goto_8

    .line 651
    :cond_e
    array-length v5, v4

    .line 652
    move v12, v15

    .line 653
    :goto_5
    if-ge v12, v5, :cond_d

    .line 654
    .line 655
    aget-object v14, v4, v12

    .line 656
    .line 657
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    .line 658
    .line 659
    .line 660
    move-result v17

    .line 661
    if-eqz v17, :cond_10

    .line 662
    .line 663
    move/from16 p0, v15

    .line 664
    .line 665
    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 666
    .line 667
    .line 668
    move-result-object v15

    .line 669
    sget-object v3, Lorg/lsposed/lspd/service/Dex2OatService;->h:[Ljava/lang/String;

    .line 670
    .line 671
    move-object/from16 p1, v4

    .line 672
    .line 673
    array-length v4, v3

    .line 674
    move-object/from16 p2, v3

    .line 675
    .line 676
    move/from16 v3, p0

    .line 677
    .line 678
    :goto_6
    if-ge v3, v4, :cond_11

    .line 679
    .line 680
    move/from16 p4, v3

    .line 681
    .line 682
    aget-object v3, p2, p4

    .line 683
    .line 684
    invoke-virtual {v15, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 685
    .line 686
    .line 687
    move-result v3

    .line 688
    if-eqz v3, :cond_f

    .line 689
    .line 690
    const-wide v3, -0x3960fffffc05L

    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    invoke-static {v3, v4, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 696
    .line 697
    .line 698
    const-wide v3, -0x396ffffffc05L

    .line 699
    .line 700
    .line 701
    .line 702
    .line 703
    invoke-static {v3, v4, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 704
    .line 705
    .line 706
    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 707
    .line 708
    .line 709
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    .line 710
    .line 711
    .line 712
    goto :goto_7

    .line 713
    :cond_f
    add-int/lit8 v3, p4, 0x1

    .line 714
    .line 715
    goto :goto_6

    .line 716
    :cond_10
    move-object/from16 p1, v4

    .line 717
    .line 718
    move/from16 p0, v15

    .line 719
    .line 720
    :cond_11
    :goto_7
    add-int/lit8 v12, v12, 0x1

    .line 721
    .line 722
    move/from16 v15, p0

    .line 723
    .line 724
    move-object/from16 v4, p1

    .line 725
    .line 726
    const/4 v3, 0x1

    .line 727
    goto :goto_5

    .line 728
    :goto_8
    add-int/lit8 v11, v11, 0x1

    .line 729
    .line 730
    move/from16 v4, p0

    .line 731
    .line 732
    move-object/from16 v5, v16

    .line 733
    .line 734
    const/4 v3, 0x1

    .line 735
    goto :goto_4

    .line 736
    :cond_12
    move/from16 p0, v4

    .line 737
    .line 738
    move-object/from16 v16, v5

    .line 739
    .line 740
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 741
    .line 742
    .line 743
    move-result-object v3

    .line 744
    const/4 v4, 0x1

    .line 745
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 746
    .line 747
    .line 748
    move-result-object v3

    .line 749
    const/16 v4, 0x2f

    .line 750
    .line 751
    const/16 v5, 0x40

    .line 752
    .line 753
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 754
    .line 755
    .line 756
    move-result-object v3

    .line 757
    const/16 v4, 0x2e

    .line 758
    .line 759
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 760
    .line 761
    .line 762
    move-result-object v3

    .line 763
    array-length v4, v8

    .line 764
    move/from16 v15, p0

    .line 765
    .line 766
    :goto_9
    if-ge v15, v4, :cond_19

    .line 767
    .line 768
    aget-object v5, v8, v15

    .line 769
    .line 770
    new-instance v9, Ljava/io/File;

    .line 771
    .line 772
    const-wide v10, -0x3989fffffc05L

    .line 773
    .line 774
    .line 775
    .line 776
    .line 777
    invoke-static {v10, v11, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 778
    .line 779
    .line 780
    move-result-object v10

    .line 781
    invoke-direct {v9, v10, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 782
    .line 783
    .line 784
    invoke-virtual {v9}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 785
    .line 786
    .line 787
    move-result-object v10

    .line 788
    if-nez v10, :cond_14

    .line 789
    .line 790
    :cond_13
    move-object/from16 p1, v3

    .line 791
    .line 792
    move/from16 p2, v4

    .line 793
    .line 794
    goto/16 :goto_d

    .line 795
    .line 796
    :cond_14
    new-instance v11, Ljava/lang/StringBuilder;

    .line 797
    .line 798
    const-wide v12, -0x399dfffffc05L

    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    invoke-static {v12, v13, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 804
    .line 805
    .line 806
    move-result-object v12

    .line 807
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 808
    .line 809
    .line 810
    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 811
    .line 812
    .line 813
    const-wide v12, -0x39b1fffffc05L

    .line 814
    .line 815
    .line 816
    .line 817
    .line 818
    invoke-static {v12, v13, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 819
    .line 820
    .line 821
    move-result-object v5

    .line 822
    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 823
    .line 824
    .line 825
    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 826
    .line 827
    .line 828
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 829
    .line 830
    .line 831
    move-result-object v5

    .line 832
    const-wide v11, -0x39b3fffffc05L

    .line 833
    .line 834
    .line 835
    .line 836
    .line 837
    invoke-static {v11, v12, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 838
    .line 839
    .line 840
    const-wide v11, -0x39c2fffffc05L

    .line 841
    .line 842
    .line 843
    .line 844
    .line 845
    invoke-static {v11, v12, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 846
    .line 847
    .line 848
    const-wide v11, -0x39d3fffffc05L

    .line 849
    .line 850
    .line 851
    .line 852
    .line 853
    invoke-static {v11, v12, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 854
    .line 855
    .line 856
    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 857
    .line 858
    .line 859
    array-length v9, v10

    .line 860
    move/from16 v11, p0

    .line 861
    .line 862
    :goto_a
    if-ge v11, v9, :cond_13

    .line 863
    .line 864
    aget-object v12, v10, v11

    .line 865
    .line 866
    invoke-virtual {v12}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 867
    .line 868
    .line 869
    move-result-object v13

    .line 870
    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 871
    .line 872
    .line 873
    move-result v13

    .line 874
    if-nez v13, :cond_16

    .line 875
    .line 876
    :cond_15
    move-object/from16 p1, v3

    .line 877
    .line 878
    move/from16 p2, v4

    .line 879
    .line 880
    goto :goto_c

    .line 881
    :cond_16
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    .line 882
    .line 883
    .line 884
    move-result v13

    .line 885
    if-eqz v13, :cond_15

    .line 886
    .line 887
    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 888
    .line 889
    .line 890
    move-result-object v13

    .line 891
    sget-object v14, Lorg/lsposed/lspd/service/Dex2OatService;->h:[Ljava/lang/String;

    .line 892
    .line 893
    move-object/from16 p1, v3

    .line 894
    .line 895
    array-length v3, v14

    .line 896
    move/from16 p2, v4

    .line 897
    .line 898
    move/from16 v4, p0

    .line 899
    .line 900
    :goto_b
    if-ge v4, v3, :cond_18

    .line 901
    .line 902
    move/from16 p4, v3

    .line 903
    .line 904
    aget-object v3, v14, v4

    .line 905
    .line 906
    invoke-virtual {v13, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 907
    .line 908
    .line 909
    move-result v3

    .line 910
    if-eqz v3, :cond_17

    .line 911
    .line 912
    const-wide v3, -0x39d8fffffc05L

    .line 913
    .line 914
    .line 915
    .line 916
    .line 917
    invoke-static {v3, v4, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 918
    .line 919
    .line 920
    const-wide v3, -0x39e7fffffc05L

    .line 921
    .line 922
    .line 923
    .line 924
    .line 925
    invoke-static {v3, v4, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 926
    .line 927
    .line 928
    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 929
    .line 930
    .line 931
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 932
    .line 933
    .line 934
    goto :goto_c

    .line 935
    :cond_17
    add-int/lit8 v4, v4, 0x1

    .line 936
    .line 937
    move/from16 v3, p4

    .line 938
    .line 939
    goto :goto_b

    .line 940
    :cond_18
    :goto_c
    add-int/lit8 v11, v11, 0x1

    .line 941
    .line 942
    move-object/from16 v3, p1

    .line 943
    .line 944
    move/from16 v4, p2

    .line 945
    .line 946
    goto :goto_a

    .line 947
    :goto_d
    add-int/lit8 v15, v15, 0x1

    .line 948
    .line 949
    move-object/from16 v3, p1

    .line 950
    .line 951
    move/from16 v4, p2

    .line 952
    .line 953
    goto/16 :goto_9

    .line 954
    .line 955
    :cond_19
    :goto_e
    iget-object v3, v6, Lorg/lsposed/lspd/service/Dex2OatService;->a:Ljava/util/concurrent/ExecutorService;

    .line 956
    .line 957
    new-instance v4, Ln6;

    .line 958
    .line 959
    move-object/from16 v5, v16

    .line 960
    .line 961
    invoke-direct {v4, v6, v0, v5, v1}, Ln6;-><init>(Lorg/lsposed/lspd/service/Dex2OatService;Ljava/lang/String;Ljava/lang/String;I)V

    .line 962
    .line 963
    .line 964
    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 965
    .line 966
    .line 967
    :goto_f
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    .line 968
    .line 969
    .line 970
    const/16 v17, 0x1

    .line 971
    .line 972
    return v17

    .line 973
    :goto_10
    if-eqz v8, :cond_1a

    .line 974
    .line 975
    :try_start_2
    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 976
    .line 977
    .line 978
    goto :goto_11

    .line 979
    :catchall_1
    move-exception v0

    .line 980
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 981
    .line 982
    .line 983
    :cond_1a
    :goto_11
    throw v1

    .line 984
    :pswitch_4
    sget-object v0, Lp7;->e:Lq0;

    .line 985
    .line 986
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 987
    .line 988
    .line 989
    move-result v3

    .line 990
    if-eqz v3, :cond_1b

    .line 991
    .line 992
    invoke-virtual {v0, v1}, Lq0;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 993
    .line 994
    .line 995
    move-result-object v0

    .line 996
    goto :goto_12

    .line 997
    :cond_1b
    move-object v0, v5

    .line 998
    :goto_12
    check-cast v0, Lp7;

    .line 999
    .line 1000
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 1001
    .line 1002
    .line 1003
    move-result v1

    .line 1004
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 1005
    .line 1006
    .line 1007
    move-result v3

    .line 1008
    new-instance v4, Landroid/util/Pair;

    .line 1009
    .line 1010
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1011
    .line 1012
    .line 1013
    move-result-object v6

    .line 1014
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1015
    .line 1016
    .line 1017
    move-result-object v7

    .line 1018
    invoke-direct {v4, v6, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1019
    .line 1020
    .line 1021
    sget-object v6, Lk8;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1022
    .line 1023
    invoke-virtual {v6, v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1024
    .line 1025
    .line 1026
    move-result-object v4

    .line 1027
    check-cast v4, Li8;

    .line 1028
    .line 1029
    if-eqz v4, :cond_1c

    .line 1030
    .line 1031
    iput-object v0, v4, Li8;->h:Lp7;

    .line 1032
    .line 1033
    goto :goto_13

    .line 1034
    :cond_1c
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 1035
    .line 1036
    const-wide v4, -0x8bf0fffffc05L

    .line 1037
    .line 1038
    .line 1039
    .line 1040
    .line 1041
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1042
    .line 1043
    .line 1044
    move-result-object v4

    .line 1045
    new-instance v5, Ljava/lang/StringBuilder;

    .line 1046
    .line 1047
    const-wide v6, -0x8bfffffffc05L

    .line 1048
    .line 1049
    .line 1050
    .line 1051
    .line 1052
    invoke-static {v6, v7, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1053
    .line 1054
    .line 1055
    move-result-object v6

    .line 1056
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1057
    .line 1058
    .line 1059
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1060
    .line 1061
    .line 1062
    const-wide v6, -0x8c2dfffffc05L

    .line 1063
    .line 1064
    .line 1065
    .line 1066
    .line 1067
    invoke-static {v6, v7, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1068
    .line 1069
    .line 1070
    move-result-object v0

    .line 1071
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1072
    .line 1073
    .line 1074
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1075
    .line 1076
    .line 1077
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1078
    .line 1079
    .line 1080
    move-result-object v0

    .line 1081
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1082
    .line 1083
    .line 1084
    :goto_13
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    .line 1085
    .line 1086
    .line 1087
    const/16 v17, 0x1

    .line 1088
    .line 1089
    return v17

    .line 1090
    :pswitch_5
    move/from16 v17, v3

    .line 1091
    .line 1092
    move/from16 p0, v4

    .line 1093
    .line 1094
    invoke-static/range {p0 .. p0}, Lk7;->t(Z)Lk7;

    .line 1095
    .line 1096
    .line 1097
    move-result-object v0

    .line 1098
    iget-boolean v0, v0, Lk7;->d:Z

    .line 1099
    .line 1100
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    .line 1101
    .line 1102
    .line 1103
    invoke-virtual {v2, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1104
    .line 1105
    .line 1106
    return v17

    .line 1107
    :pswitch_6
    move/from16 v17, v3

    .line 1108
    .line 1109
    invoke-static/range {v17 .. v17}, Lk7;->t(Z)Lk7;

    .line 1110
    .line 1111
    .line 1112
    move-result-object v0

    .line 1113
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1114
    .line 1115
    .line 1116
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 1117
    .line 1118
    const-wide v3, -0x2185fffffc05L

    .line 1119
    .line 1120
    .line 1121
    .line 1122
    .line 1123
    :try_start_3
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1124
    .line 1125
    .line 1126
    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 1127
    goto :goto_14

    .line 1128
    :catchall_2
    move-exception v0

    .line 1129
    const-wide v3, -0x21b2fffffc05L

    .line 1130
    .line 1131
    .line 1132
    .line 1133
    .line 1134
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1135
    .line 1136
    .line 1137
    move-result-object v3

    .line 1138
    const-wide v6, -0x21c1fffffc05L

    .line 1139
    .line 1140
    .line 1141
    .line 1142
    .line 1143
    invoke-static {v6, v7, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1144
    .line 1145
    .line 1146
    move-result-object v1

    .line 1147
    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1148
    .line 1149
    .line 1150
    :goto_14
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    .line 1151
    .line 1152
    .line 1153
    invoke-virtual {v2, v5}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1154
    .line 1155
    .line 1156
    :goto_15
    const/16 v17, 0x1

    .line 1157
    .line 1158
    goto/16 :goto_1d

    .line 1159
    .line 1160
    :pswitch_7
    move/from16 p0, v4

    .line 1161
    .line 1162
    new-instance v1, Ljava/util/ArrayList;

    .line 1163
    .line 1164
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1165
    .line 1166
    .line 1167
    invoke-static {}, Lk8;->d()Li8;

    .line 1168
    .line 1169
    .line 1170
    move-result-object v0

    .line 1171
    sget-object v3, Lua;->d:Lv8;

    .line 1172
    .line 1173
    iget v4, v0, Li8;->b:I

    .line 1174
    .line 1175
    iget v6, v0, Li8;->a:I

    .line 1176
    .line 1177
    invoke-virtual {v3, v4, v6}, Lv8;->u(II)Z

    .line 1178
    .line 1179
    .line 1180
    move-result v3

    .line 1181
    if-nez v3, :cond_1e

    .line 1182
    .line 1183
    const/16 v17, 0x1

    .line 1184
    .line 1185
    invoke-static/range {v17 .. v17}, Lk7;->t(Z)Lk7;

    .line 1186
    .line 1187
    .line 1188
    move-result-object v3

    .line 1189
    iget v3, v3, Lk7;->j:I

    .line 1190
    .line 1191
    if-ne v6, v3, :cond_1d

    .line 1192
    .line 1193
    goto :goto_17

    .line 1194
    :cond_1d
    :goto_16
    const/16 v17, 0x1

    .line 1195
    .line 1196
    goto :goto_18

    .line 1197
    :cond_1e
    :goto_17
    sget-object v3, Lua;->d:Lv8;

    .line 1198
    .line 1199
    iget-object v0, v0, Li8;->d:Landroid/os/IBinder;

    .line 1200
    .line 1201
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1202
    .line 1203
    .line 1204
    new-instance v7, Lu8;

    .line 1205
    .line 1206
    invoke-direct {v7, v3, v0, v4, v6}, Lu8;-><init>(Lv8;Landroid/os/IBinder;II)V

    .line 1207
    .line 1208
    .line 1209
    invoke-virtual {v3, v4, v6}, Lv8;->u(II)Z

    .line 1210
    .line 1211
    .line 1212
    move-result v0

    .line 1213
    if-eqz v0, :cond_1f

    .line 1214
    .line 1215
    sput p0, Lv8;->i:I

    .line 1216
    .line 1217
    :cond_1f
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1218
    .line 1219
    .line 1220
    goto :goto_16

    .line 1221
    :goto_18
    invoke-static/range {v17 .. v17}, Lk7;->t(Z)Lk7;

    .line 1222
    .line 1223
    .line 1224
    move-result-object v0

    .line 1225
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1226
    .line 1227
    .line 1228
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 1229
    .line 1230
    :try_start_4
    invoke-static {}, Ld6;->g()Landroid/os/ParcelFileDescriptor;

    .line 1231
    .line 1232
    .line 1233
    move-result-object v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 1234
    goto :goto_19

    .line 1235
    :catchall_3
    move-exception v0

    .line 1236
    const-wide v6, -0x215bfffffc05L

    .line 1237
    .line 1238
    .line 1239
    .line 1240
    .line 1241
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1242
    .line 1243
    .line 1244
    move-result-object v4

    .line 1245
    const-wide v6, -0x216afffffc05L

    .line 1246
    .line 1247
    .line 1248
    .line 1249
    .line 1250
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1251
    .line 1252
    .line 1253
    move-result-object v3

    .line 1254
    invoke-static {v4, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1255
    .line 1256
    .line 1257
    :goto_19
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    .line 1258
    .line 1259
    .line 1260
    if-eqz v5, :cond_20

    .line 1261
    .line 1262
    const/4 v4, 0x1

    .line 1263
    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1264
    .line 1265
    .line 1266
    invoke-interface {v5, v2, v4}, Landroid/os/Parcelable;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1267
    .line 1268
    .line 1269
    goto :goto_1a

    .line 1270
    :cond_20
    move/from16 v15, p0

    .line 1271
    .line 1272
    const/4 v4, 0x1

    .line 1273
    invoke-virtual {v2, v15}, Landroid/os/Parcel;->writeInt(I)V

    .line 1274
    .line 1275
    .line 1276
    :goto_1a
    invoke-virtual {v2, v1}, Landroid/os/Parcel;->writeBinderList(Ljava/util/List;)V

    .line 1277
    .line 1278
    .line 1279
    move/from16 v17, v4

    .line 1280
    .line 1281
    goto/16 :goto_1d

    .line 1282
    .line 1283
    :pswitch_8
    move v4, v3

    .line 1284
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1285
    .line 1286
    .line 1287
    move-result-object v0

    .line 1288
    invoke-static {}, Lk8;->d()Li8;

    .line 1289
    .line 1290
    .line 1291
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 1292
    .line 1293
    .line 1294
    move-result-object v1

    .line 1295
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 1296
    .line 1297
    .line 1298
    move-result v3

    .line 1299
    const v4, 0x186a0

    .line 1300
    .line 1301
    .line 1302
    div-int v6, v3, v4

    .line 1303
    .line 1304
    iget-object v7, v1, Lk7;->i:Ljava/nio/file/Path;

    .line 1305
    .line 1306
    new-instance v8, Ljava/lang/StringBuilder;

    .line 1307
    .line 1308
    sget-object v9, Lab;->a:[Ljava/lang/String;

    .line 1309
    .line 1310
    const-wide v10, -0x21fefffffc05L

    .line 1311
    .line 1312
    .line 1313
    .line 1314
    .line 1315
    invoke-static {v10, v11, v9}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1316
    .line 1317
    .line 1318
    move-result-object v10

    .line 1319
    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1320
    .line 1321
    .line 1322
    if-nez v6, :cond_21

    .line 1323
    .line 1324
    const-wide v10, -0x2204fffffc05L

    .line 1325
    .line 1326
    .line 1327
    .line 1328
    .line 1329
    invoke-static {v10, v11, v9}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1330
    .line 1331
    .line 1332
    move-result-object v6

    .line 1333
    goto :goto_1b

    .line 1334
    :cond_21
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 1335
    .line 1336
    .line 1337
    move-result-object v6

    .line 1338
    :goto_1b
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1339
    .line 1340
    .line 1341
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1342
    .line 1343
    .line 1344
    move-result-object v6

    .line 1345
    invoke-interface {v7, v6}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 1346
    .line 1347
    .line 1348
    move-result-object v6

    .line 1349
    invoke-interface {v6, v0}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 1350
    .line 1351
    .line 1352
    move-result-object v7

    .line 1353
    iget-object v1, v1, Lk7;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1354
    .line 1355
    invoke-virtual {v1, v0, v5}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1356
    .line 1357
    .line 1358
    move-result-object v0

    .line 1359
    check-cast v0, Lt9;

    .line 1360
    .line 1361
    if-eqz v0, :cond_23

    .line 1362
    .line 1363
    iget v0, v0, Lt9;->b:I

    .line 1364
    .line 1365
    rem-int v1, v3, v4

    .line 1366
    .line 1367
    if-ne v0, v1, :cond_23

    .line 1368
    .line 1369
    const-wide v0, -0x2205fffffc05L

    .line 1370
    .line 1371
    .line 1372
    .line 1373
    .line 1374
    :try_start_5
    invoke-static {v0, v1, v9}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1375
    .line 1376
    .line 1377
    move-result-object v0

    .line 1378
    invoke-static {v0}, Ljava/nio/file/attribute/PosixFilePermissions;->fromString(Ljava/lang/String;)Ljava/util/Set;

    .line 1379
    .line 1380
    .line 1381
    move-result-object v0

    .line 1382
    const-wide v4, -0x220ffffffc05L

    .line 1383
    .line 1384
    .line 1385
    .line 1386
    .line 1387
    invoke-static {v4, v5, v9}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1388
    .line 1389
    .line 1390
    move-result-object v1

    .line 1391
    invoke-static {v1}, Ljava/nio/file/attribute/PosixFilePermissions;->fromString(Ljava/lang/String;)Ljava/util/Set;

    .line 1392
    .line 1393
    .line 1394
    move-result-object v1

    .line 1395
    const/4 v15, 0x0

    .line 1396
    new-array v4, v15, [Ljava/nio/file/attribute/FileAttribute;

    .line 1397
    .line 1398
    invoke-static {v7, v4}, Ljava/nio/file/Files;->createDirectories(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    .line 1399
    .line 1400
    .line 1401
    invoke-static {v6, v0}, Ljava/nio/file/Files;->setPosixFilePermissions(Ljava/nio/file/Path;Ljava/util/Set;)Ljava/nio/file/Path;

    .line 1402
    .line 1403
    .line 1404
    invoke-static {v7, v1}, Ljava/nio/file/Files;->setPosixFilePermissions(Ljava/nio/file/Path;Ljava/util/Set;)Ljava/nio/file/Path;

    .line 1405
    .line 1406
    .line 1407
    new-instance v0, Lu6;

    .line 1408
    .line 1409
    invoke-direct {v0, v3}, Lu6;-><init>(I)V

    .line 1410
    .line 1411
    .line 1412
    const/4 v15, 0x0

    .line 1413
    new-array v1, v15, [Ljava/nio/file/LinkOption;

    .line 1414
    .line 1415
    invoke-static {v7, v1}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    .line 1416
    .line 1417
    .line 1418
    move-result v1

    .line 1419
    if-eqz v1, :cond_22

    .line 1420
    .line 1421
    goto :goto_1c

    .line 1422
    :cond_22
    new-instance v1, Le7;

    .line 1423
    .line 1424
    invoke-direct {v1, v0}, Le7;-><init>(Ljava/util/function/Consumer;)V

    .line 1425
    .line 1426
    .line 1427
    invoke-static {v7, v1}, Ljava/nio/file/Files;->walkFileTree(Ljava/nio/file/Path;Ljava/nio/file/FileVisitor;)Ljava/nio/file/Path;
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 1428
    .line 1429
    .line 1430
    goto :goto_1c

    .line 1431
    :catch_0
    move-exception v0

    .line 1432
    const-wide v3, -0x2219fffffc05L

    .line 1433
    .line 1434
    .line 1435
    .line 1436
    .line 1437
    invoke-static {v3, v4, v9}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1438
    .line 1439
    .line 1440
    move-result-object v1

    .line 1441
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 1442
    .line 1443
    .line 1444
    move-result-object v0

    .line 1445
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1446
    .line 1447
    .line 1448
    :cond_23
    :goto_1c
    invoke-interface {v7}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    .line 1449
    .line 1450
    .line 1451
    move-result-object v0

    .line 1452
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    .line 1453
    .line 1454
    .line 1455
    invoke-virtual {v2, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1456
    .line 1457
    .line 1458
    goto/16 :goto_15

    .line 1459
    .line 1460
    :goto_1d
    return v17

    .line 1461
    :pswitch_9
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1462
    .line 1463
    .line 1464
    move-result-object v0

    .line 1465
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 1466
    .line 1467
    const-wide v3, -0x89fdfffffc05L

    .line 1468
    .line 1469
    .line 1470
    .line 1471
    .line 1472
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1473
    .line 1474
    .line 1475
    move-result-object v3

    .line 1476
    invoke-static {v0, v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1477
    .line 1478
    .line 1479
    invoke-static {}, Lk8;->d()Li8;

    .line 1480
    .line 1481
    .line 1482
    move-result-object v3

    .line 1483
    iget-object v4, v3, Li8;->e:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1484
    .line 1485
    invoke-virtual {v4, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1486
    .line 1487
    .line 1488
    move-result-object v4

    .line 1489
    check-cast v4, Lt9;

    .line 1490
    .line 1491
    if-eqz v4, :cond_24

    .line 1492
    .line 1493
    iget-object v1, v3, Li8;->f:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1494
    .line 1495
    new-instance v5, Lj7;

    .line 1496
    .line 1497
    const/4 v6, 0x1

    .line 1498
    invoke-direct {v5, v3, v4, v6}, Lj7;-><init>(Ljava/lang/Object;Landroid/os/Parcelable;B)V

    .line 1499
    .line 1500
    .line 1501
    invoke-virtual {v1, v0, v5}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 1502
    .line 1503
    .line 1504
    move-result-object v0

    .line 1505
    move-object v5, v0

    .line 1506
    check-cast v5, Lj8;

    .line 1507
    .line 1508
    monitor-enter v5

    .line 1509
    :try_start_6
    iput-object v4, v5, Lj8;->d:Lt9;

    .line 1510
    .line 1511
    const/4 v15, 0x0

    .line 1512
    iput-boolean v15, v5, Lj8;->j:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 1513
    .line 1514
    monitor-exit v5

    .line 1515
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    .line 1516
    .line 1517
    .line 1518
    return v6

    .line 1519
    :catchall_4
    move-exception v0

    .line 1520
    :try_start_7
    monitor-exit v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 1521
    throw v0

    .line 1522
    :cond_24
    new-instance v2, Landroid/os/RemoteException;

    .line 1523
    .line 1524
    const-wide v4, -0x3d20fffffc05L

    .line 1525
    .line 1526
    .line 1527
    .line 1528
    .line 1529
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1530
    .line 1531
    .line 1532
    move-result-object v4

    .line 1533
    const-wide v5, -0x3d28fffffc05L

    .line 1534
    .line 1535
    .line 1536
    .line 1537
    .line 1538
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 1539
    .line 1540
    .line 1541
    move-result-object v1

    .line 1542
    new-instance v5, Ljava/lang/StringBuilder;

    .line 1543
    .line 1544
    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1545
    .line 1546
    .line 1547
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1548
    .line 1549
    .line 1550
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1551
    .line 1552
    .line 1553
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1554
    .line 1555
    .line 1556
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1557
    .line 1558
    .line 1559
    move-result-object v0

    .line 1560
    invoke-direct {v2, v0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 1561
    .line 1562
    .line 1563
    throw v2

    .line 1564
    :pswitch_a
    invoke-static {}, Lk8;->e()Ljava/util/List;

    .line 1565
    .line 1566
    .line 1567
    move-result-object v0

    .line 1568
    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 1569
    .line 1570
    .line 1571
    move-result-object v0

    .line 1572
    new-instance v1, Lr1;

    .line 1573
    .line 1574
    const/4 v3, 0x2

    .line 1575
    invoke-direct {v1, v3}, Lr1;-><init>(B)V

    .line 1576
    .line 1577
    .line 1578
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 1579
    .line 1580
    .line 1581
    move-result-object v0

    .line 1582
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 1583
    .line 1584
    .line 1585
    move-result-object v1

    .line 1586
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 1587
    .line 1588
    .line 1589
    move-result-object v0

    .line 1590
    check-cast v0, Ljava/util/List;

    .line 1591
    .line 1592
    invoke-static {}, Lk8;->d()Li8;

    .line 1593
    .line 1594
    .line 1595
    move-result-object v1

    .line 1596
    iget-object v1, v1, Li8;->e:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1597
    .line 1598
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 1599
    .line 1600
    .line 1601
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 1602
    .line 1603
    .line 1604
    move-result-object v3

    .line 1605
    :goto_1e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 1606
    .line 1607
    .line 1608
    move-result v4

    .line 1609
    if-eqz v4, :cond_25

    .line 1610
    .line 1611
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1612
    .line 1613
    .line 1614
    move-result-object v4

    .line 1615
    check-cast v4, Lt9;

    .line 1616
    .line 1617
    iget-object v5, v4, Lt9;->a:Ljava/lang/String;

    .line 1618
    .line 1619
    invoke-virtual {v1, v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1620
    .line 1621
    .line 1622
    goto :goto_1e

    .line 1623
    :cond_25
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    .line 1624
    .line 1625
    .line 1626
    invoke-static {v2, v0}, Ln1;->l(Landroid/os/Parcel;Ljava/util/List;)V

    .line 1627
    .line 1628
    .line 1629
    const/4 v4, 0x1

    .line 1630
    return v4

    .line 1631
    :pswitch_b
    move v4, v3

    .line 1632
    invoke-static {}, Lk8;->e()Ljava/util/List;

    .line 1633
    .line 1634
    .line 1635
    move-result-object v0

    .line 1636
    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 1637
    .line 1638
    .line 1639
    move-result-object v0

    .line 1640
    new-instance v1, Lr1;

    .line 1641
    .line 1642
    invoke-direct {v1, v4}, Lr1;-><init>(B)V

    .line 1643
    .line 1644
    .line 1645
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 1646
    .line 1647
    .line 1648
    move-result-object v0

    .line 1649
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 1650
    .line 1651
    .line 1652
    move-result-object v1

    .line 1653
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 1654
    .line 1655
    .line 1656
    move-result-object v0

    .line 1657
    check-cast v0, Ljava/util/List;

    .line 1658
    .line 1659
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    .line 1660
    .line 1661
    .line 1662
    invoke-static {v2, v0}, Ln1;->l(Landroid/os/Parcel;Ljava/util/List;)V

    .line 1663
    .line 1664
    .line 1665
    return v4

    .line 1666
    nop

    .line 1667
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3

    .line 1
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    const-wide v1, -0x89bffffffc05L

    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    const-wide v1, -0x89cefffffc05L

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    const v0, 0x28757b2

    .line 20
    .line 21
    .line 22
    const/4 v1, 0x0

    .line 23
    const/4 v2, 0x1

    .line 24
    if-eq p1, v0, :cond_5

    .line 25
    .line 26
    const v0, 0x2b2f81e4

    .line 27
    .line 28
    .line 29
    if-eq p1, v0, :cond_2

    .line 30
    .line 31
    const v0, 0x4e167ab4    # 6.31156E8f

    .line 32
    .line 33
    .line 34
    if-eq p1, v0, :cond_0

    .line 35
    .line 36
    invoke-virtual {p0, p1, p2, p3, p4}, Lk8;->g(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    return p0

    .line 41
    :cond_0
    invoke-static {v2}, Lk7;->t(Z)Lk7;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    monitor-enter p0

    .line 46
    :try_start_0
    invoke-virtual {p0}, Lk7;->e()Z

    .line 47
    .line 48
    .line 49
    move-result p1

    .line 50
    invoke-static {p1}, Ld6;->i(Z)Landroid/os/SharedMemory;

    .line 51
    .line 52
    .line 53
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    monitor-exit p0

    .line 55
    if-nez p1, :cond_1

    .line 56
    .line 57
    return v1

    .line 58
    :cond_1
    invoke-virtual {p1, p3, v1}, Landroid/os/SharedMemory;->writeToParcel(Landroid/os/Parcel;I)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {p1}, Landroid/os/SharedMemory;->getSize()I

    .line 62
    .line 63
    .line 64
    move-result p0

    .line 65
    int-to-long p0, p0

    .line 66
    invoke-virtual {p3, p0, p1}, Landroid/os/Parcel;->writeLong(J)V

    .line 67
    .line 68
    .line 69
    return v2

    .line 70
    :catchall_0
    move-exception p1

    .line 71
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 72
    throw p1

    .line 73
    :cond_2
    invoke-static {v2}, Lk7;->t(Z)Lk7;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    invoke-virtual {p0}, Lk7;->e()Z

    .line 78
    .line 79
    .line 80
    move-result p0

    .line 81
    invoke-static {}, Lorg/lsposed/lspd/service/ObfuscationManager;->getSignatures()Ljava/util/HashMap;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    .line 86
    .line 87
    .line 88
    move-result p2

    .line 89
    mul-int/lit8 p2, p2, 0x2

    .line 90
    .line 91
    invoke-virtual {p3, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 103
    .line 104
    .line 105
    move-result p2

    .line 106
    if-eqz p2, :cond_4

    .line 107
    .line 108
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object p2

    .line 112
    check-cast p2, Ljava/util/Map$Entry;

    .line 113
    .line 114
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object p4

    .line 118
    check-cast p4, Ljava/lang/String;

    .line 119
    .line 120
    invoke-virtual {p3, p4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    if-eqz p0, :cond_3

    .line 124
    .line 125
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object p2

    .line 129
    :goto_1
    check-cast p2, Ljava/lang/String;

    .line 130
    .line 131
    goto :goto_2

    .line 132
    :cond_3
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object p2

    .line 136
    goto :goto_1

    .line 137
    :goto_2
    invoke-virtual {p3, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    goto :goto_0

    .line 141
    :cond_4
    return v2

    .line 142
    :cond_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object p0

    .line 146
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 147
    .line 148
    .line 149
    move-result p1

    .line 150
    invoke-static {v2}, Lk7;->t(Z)Lk7;

    .line 151
    .line 152
    .line 153
    move-result-object p2

    .line 154
    iget p4, p2, Lk7;->j:I

    .line 155
    .line 156
    if-ne p1, p4, :cond_6

    .line 157
    .line 158
    goto :goto_3

    .line 159
    :cond_6
    sget-object p4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 160
    .line 161
    iget-object p2, p2, Lk7;->y:Ljava/util/concurrent/ConcurrentHashMap;

    .line 162
    .line 163
    new-instance v0, Lh7;

    .line 164
    .line 165
    invoke-direct {v0, p0, p1}, Lh7;-><init>(Ljava/lang/String;I)V

    .line 166
    .line 167
    .line 168
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 169
    .line 170
    invoke-virtual {p2, v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    move-result-object p0

    .line 174
    invoke-virtual {p4, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    move-result p0

    .line 178
    if-eqz p0, :cond_7

    .line 179
    .line 180
    move v1, v2

    .line 181
    :cond_7
    :goto_3
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 182
    .line 183
    .line 184
    return v2
.end method
