.class public final Lz8;
.super Lb8;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static final e:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

.field public static final f:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

.field public static final g:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

.field public static final h:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

.field public static final i:Ljava/util/Map;


# instance fields
.field public final b:I

.field public final c:Ljava/lang/String;

.field public final d:Lp8;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const-wide v0, -0x8987fffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 7
    .line 8
    .line 9
    const-wide v0, -0x899cfffffc05L

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 15
    .line 16
    .line 17
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    sput-object v0, Lz8;->e:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 22
    .line 23
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    sput-object v0, Lz8;->f:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 28
    .line 29
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    sput-object v0, Lz8;->g:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 34
    .line 35
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    sput-object v0, Lz8;->h:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 40
    .line 41
    new-instance v0, Ljava/util/WeakHashMap;

    .line 42
    .line 43
    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 44
    .line 45
    .line 46
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    sput-object v0, Lz8;->i:Ljava/util/Map;

    .line 51
    .line 52
    return-void
.end method

.method public constructor <init>(Lt9;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lb8;-><init>(B)V

    .line 3
    .line 4
    .line 5
    const-string v0, "io.github.libxposed.service.IXposedService"

    .line 6
    .line 7
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iget v0, p1, Lt9;->b:I

    .line 11
    .line 12
    iput v0, p0, Lz8;->b:I

    .line 13
    .line 14
    iget-object v0, p1, Lt9;->a:Ljava/lang/String;

    .line 15
    .line 16
    iput-object v0, p0, Lz8;->c:Ljava/lang/String;

    .line 17
    .line 18
    iget-object p1, p1, Lt9;->g:Lp8;

    .line 19
    .line 20
    iput-object p1, p0, Lz8;->d:Lp8;

    .line 21
    .line 22
    return-void
.end method

.method public static p()V
    .locals 8

    .line 1
    sget-object v0, Lz8;->e:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_4

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    check-cast v1, Ljava/lang/Integer;

    .line 18
    .line 19
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    const/4 v2, 0x1

    .line 24
    invoke-static {v2}, Lk7;->t(Z)Lk7;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    invoke-virtual {v3, v1}, Lk7;->y(I)Ljava/util/List;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 37
    .line 38
    .line 39
    move-result v4

    .line 40
    if-eqz v4, :cond_0

    .line 41
    .line 42
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v4

    .line 46
    check-cast v4, Lt9;

    .line 47
    .line 48
    iget-object v5, v4, Lt9;->e:Lna;

    .line 49
    .line 50
    if-eqz v5, :cond_1

    .line 51
    .line 52
    iget v5, v5, Lna;->d:I

    .line 53
    .line 54
    invoke-static {v5}, Lorg/lsposed/lspd/models/ModuleInfo;->b(I)Z

    .line 55
    .line 56
    .line 57
    move-result v5

    .line 58
    if-eqz v5, :cond_2

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_2
    new-instance v5, Lx8;

    .line 62
    .line 63
    iget-object v6, v4, Lt9;->a:Ljava/lang/String;

    .line 64
    .line 65
    invoke-direct {v5, v6, v1}, Lx8;-><init>(Ljava/lang/String;I)V

    .line 66
    .line 67
    .line 68
    sget-object v6, Lz8;->g:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 69
    .line 70
    invoke-virtual {v6, v5}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->contains(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    move-result v6

    .line 74
    if-eqz v6, :cond_3

    .line 75
    .line 76
    goto :goto_0

    .line 77
    :cond_3
    sget-object v6, Lz8;->h:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 78
    .line 79
    invoke-virtual {v6, v5}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result v5

    .line 83
    if-eqz v5, :cond_1

    .line 84
    .line 85
    sget-object v5, Lab;->a:[Ljava/lang/String;

    .line 86
    .line 87
    const-wide v6, -0x8775fffffc05L

    .line 88
    .line 89
    .line 90
    .line 91
    .line 92
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    const-wide v6, -0x878afffffc05L

    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    const-wide v6, -0x87befffffc05L

    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    sget-object v5, Lz8;->i:Ljava/util/Map;

    .line 112
    .line 113
    monitor-enter v5

    .line 114
    :try_start_0
    new-instance v6, Lq1;

    .line 115
    .line 116
    const/16 v7, 0x9

    .line 117
    .line 118
    invoke-direct {v6, v7}, Lq1;-><init>(B)V

    .line 119
    .line 120
    .line 121
    invoke-interface {v5, v4, v6}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object v4

    .line 125
    check-cast v4, Lz8;

    .line 126
    .line 127
    sget-object v6, Lua;->k:Ljava/util/concurrent/ExecutorService;

    .line 128
    .line 129
    new-instance v7, Lw8;

    .line 130
    .line 131
    invoke-direct {v7, v4, v1, v2}, Lw8;-><init>(Ljava/lang/Object;IB)V

    .line 132
    .line 133
    .line 134
    invoke-interface {v6, v7}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 135
    .line 136
    .line 137
    monitor-exit v5

    .line 138
    goto :goto_0

    .line 139
    :catchall_0
    move-exception v0

    .line 140
    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    throw v0

    .line 142
    :cond_4
    return-void
.end method

.method public static q(II)V
    .locals 2

    .line 1
    sget-object v0, Lz8;->e:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 2
    .line 3
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    new-instance v0, Ly8;

    .line 11
    .line 12
    invoke-direct {v0, p0, p1}, Ly8;-><init>(II)V

    .line 13
    .line 14
    .line 15
    sget-object p1, Lz8;->f:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 16
    .line 17
    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    if-eqz p1, :cond_0

    .line 22
    .line 23
    const/4 p1, 0x1

    .line 24
    invoke-static {p0, p1}, Lz8;->r(IZ)V

    .line 25
    .line 26
    .line 27
    :cond_0
    return-void
.end method

.method public static r(IZ)V
    .locals 6

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-static {v0}, Lk7;->t(Z)Lk7;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    invoke-virtual {v0, p0}, Lk7;->y(I)Ljava/util/List;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_4

    .line 19
    .line 20
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    check-cast v1, Lt9;

    .line 25
    .line 26
    iget-object v2, v1, Lt9;->e:Lna;

    .line 27
    .line 28
    if-eqz v2, :cond_0

    .line 29
    .line 30
    iget v2, v2, Lna;->d:I

    .line 31
    .line 32
    invoke-static {v2}, Lorg/lsposed/lspd/models/ModuleInfo;->b(I)Z

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    if-eqz v2, :cond_1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    new-instance v2, Lx8;

    .line 40
    .line 41
    iget-object v3, v1, Lt9;->a:Ljava/lang/String;

    .line 42
    .line 43
    invoke-direct {v2, v3, p0}, Lx8;-><init>(Ljava/lang/String;I)V

    .line 44
    .line 45
    .line 46
    if-nez p1, :cond_2

    .line 47
    .line 48
    sget-object v3, Lz8;->g:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 49
    .line 50
    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->contains(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result v3

    .line 54
    if-eqz v3, :cond_2

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_2
    sget-object v3, Lz8;->i:Ljava/util/Map;

    .line 58
    .line 59
    monitor-enter v3

    .line 60
    :try_start_0
    new-instance v4, Lq1;

    .line 61
    .line 62
    const/16 v5, 0x9

    .line 63
    .line 64
    invoke-direct {v4, v5}, Lq1;-><init>(B)V

    .line 65
    .line 66
    .line 67
    invoke-interface {v3, v1, v4}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    check-cast v1, Lz8;

    .line 72
    .line 73
    sget-object v4, Lz8;->h:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 74
    .line 75
    invoke-virtual {v4, v2}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result v2

    .line 79
    if-eqz v2, :cond_3

    .line 80
    .line 81
    sget-object v2, Lua;->k:Ljava/util/concurrent/ExecutorService;

    .line 82
    .line 83
    new-instance v4, Lw8;

    .line 84
    .line 85
    const/4 v5, 0x0

    .line 86
    invoke-direct {v4, v1, p0, v5}, Lw8;-><init>(Ljava/lang/Object;IB)V

    .line 87
    .line 88
    .line 89
    invoke-interface {v2, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 90
    .line 91
    .line 92
    goto :goto_1

    .line 93
    :catchall_0
    move-exception p0

    .line 94
    goto :goto_2

    .line 95
    :cond_3
    :goto_1
    monitor-exit v3

    .line 96
    goto :goto_0

    .line 97
    :goto_2
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    throw p0

    .line 99
    :cond_4
    return-void
.end method

.method public static t(I)V
    .locals 2

    .line 1
    sget-object v0, Lz8;->e:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 2
    .line 3
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-static {p0, v0}, Lz8;->r(IZ)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method


# virtual methods
.method public final o()I
    .locals 6

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const v1, 0x186a0

    .line 6
    .line 7
    .line 8
    rem-int/2addr v0, v1

    .line 9
    iget v2, p0, Lz8;->b:I

    .line 10
    .line 11
    if-ne v0, v2, :cond_0

    .line 12
    .line 13
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    div-int/2addr p0, v1

    .line 18
    return p0

    .line 19
    :cond_0
    new-instance v0, Landroid/os/RemoteException;

    .line 20
    .line 21
    const-wide v1, -0x87c4fffffc05L

    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 27
    .line 28
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    const-wide v4, -0x87ccfffffc05L

    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    new-instance v4, Ljava/lang/StringBuilder;

    .line 46
    .line 47
    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    iget-object p0, p0, Lz8;->c:Ljava/lang/String;

    .line 51
    .line 52
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-direct {v0, p0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    throw v0
.end method

.method public final s(I)V
    .locals 17

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move/from16 v2, p1

    .line 4
    .line 5
    sget-object v3, Lz8;->h:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 6
    .line 7
    sget-object v4, Lab;->a:[Ljava/lang/String;

    .line 8
    .line 9
    new-instance v5, Lx8;

    .line 10
    .line 11
    iget-object v6, v1, Lz8;->c:Ljava/lang/String;

    .line 12
    .line 13
    invoke-direct {v5, v6, v2}, Lx8;-><init>(Ljava/lang/String;I)V

    .line 14
    .line 15
    .line 16
    const v0, 0x186a0

    .line 17
    .line 18
    .line 19
    div-int v7, v2, v0

    .line 20
    .line 21
    const/4 v0, 0x1

    .line 22
    :try_start_0
    invoke-static {v0}, Lk7;->t(Z)Lk7;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual {v0, v6, v7}, Lk7;->z(Ljava/lang/String;I)Z

    .line 27
    .line 28
    .line 29
    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 30
    if-nez v0, :cond_0

    .line 31
    .line 32
    invoke-virtual {v3, v5}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_0
    :try_start_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 37
    .line 38
    const/16 v8, 0x1e

    .line 39
    .line 40
    if-lt v0, v8, :cond_1

    .line 41
    .line 42
    const-wide v9, -0x847dfffffc05L

    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    :try_start_2
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    invoke-static {v7, v6, v0}, Lb5;->a(ILjava/lang/String;Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    const-wide v9, -0x8483fffffc05L

    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    const-wide v9, -0x8498fffffc05L

    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    const-wide v9, -0x849dfffffc05L

    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    const-wide v9, -0x849ffffffc05L

    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 84
    .line 85
    .line 86
    const-wide/16 v9, 0x190

    .line 87
    .line 88
    :try_start_3
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 89
    .line 90
    .line 91
    goto :goto_1

    .line 92
    :catchall_0
    move-exception v0

    .line 93
    goto :goto_0

    .line 94
    :catch_0
    const-wide v9, -0x84c5fffffc05L

    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    :try_start_4
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    const-wide v9, -0x84dafffffc05L

    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 108
    .line 109
    .line 110
    goto :goto_1

    .line 111
    :goto_0
    const-wide v9, -0x851efffffc05L

    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    :try_start_5
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v9

    .line 120
    new-instance v10, Ljava/lang/StringBuilder;

    .line 121
    .line 122
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 123
    .line 124
    .line 125
    const-wide v11, -0x8533fffffc05L

    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    invoke-static {v11, v12, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object v11

    .line 134
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 138
    .line 139
    .line 140
    const-wide v11, -0x8542fffffc05L

    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    invoke-static {v11, v12, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v11

    .line 149
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    .line 154
    .line 155
    const-wide v11, -0x8544fffffc05L

    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    invoke-static {v11, v12, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v11

    .line 164
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v10

    .line 171
    invoke-static {v9, v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 172
    .line 173
    .line 174
    goto :goto_1

    .line 175
    :catchall_1
    move-exception v0

    .line 176
    goto/16 :goto_a

    .line 177
    .line 178
    :cond_1
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 179
    .line 180
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 181
    .line 182
    .line 183
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    .line 185
    .line 186
    const-wide v9, -0x8562fffffc05L

    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 192
    .line 193
    .line 194
    move-result-object v9

    .line 195
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 199
    .line 200
    .line 201
    move-result-object v12
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 202
    const/4 v0, 0x0

    .line 203
    move v10, v0

    .line 204
    const/4 v11, 0x0

    .line 205
    :goto_2
    const/4 v0, 0x3

    .line 206
    if-ge v10, v0, :cond_3

    .line 207
    .line 208
    if-lez v10, :cond_2

    .line 209
    .line 210
    const-wide/16 v13, 0x3e8

    .line 211
    .line 212
    :try_start_6
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 213
    .line 214
    .line 215
    :cond_2
    move/from16 v16, v10

    .line 216
    .line 217
    goto :goto_3

    .line 218
    :catchall_2
    move-exception v0

    .line 219
    goto/16 :goto_9

    .line 220
    .line 221
    :catch_1
    move-exception v0

    .line 222
    const-wide v13, -0x8571fffffc05L

    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    :try_start_7
    invoke-static {v13, v14, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 228
    .line 229
    .line 230
    move-result-object v13

    .line 231
    new-instance v14, Ljava/lang/StringBuilder;

    .line 232
    .line 233
    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    .line 234
    .line 235
    .line 236
    move/from16 v16, v10

    .line 237
    .line 238
    const-wide v9, -0x8586fffffc05L

    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 244
    .line 245
    .line 246
    move-result-object v9

    .line 247
    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    .line 249
    .line 250
    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    .line 252
    .line 253
    const-wide v9, -0x85b5fffffc05L

    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object v9

    .line 262
    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    .line 264
    .line 265
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 266
    .line 267
    .line 268
    move-result-object v9

    .line 269
    invoke-static {v13, v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 270
    .line 271
    .line 272
    :goto_3
    invoke-static {v12, v7}, Ln1;->c(Ljava/lang/String;I)Landroid/content/IContentProvider;

    .line 273
    .line 274
    .line 275
    move-result-object v11

    .line 276
    if-eqz v11, :cond_4

    .line 277
    .line 278
    :cond_3
    move-object v10, v11

    .line 279
    goto :goto_4

    .line 280
    :cond_4
    const-wide v9, -0x85c2fffffc05L

    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 286
    .line 287
    .line 288
    const-wide v9, -0x85d7fffffc05L

    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    const-wide v9, -0x85f0fffffc05L

    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    invoke-static {v9, v10, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 302
    .line 303
    .line 304
    add-int/lit8 v10, v16, 0x1

    .line 305
    .line 306
    goto :goto_2

    .line 307
    :goto_4
    if-nez v10, :cond_6

    .line 308
    .line 309
    const-wide v0, -0x85fbfffffc05L

    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    :try_start_8
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 315
    .line 316
    .line 317
    const-wide v0, -0x8610fffffc05L

    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 323
    .line 324
    .line 325
    const-wide v0, -0x8629fffffc05L

    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 331
    .line 332
    .line 333
    if-eqz v10, :cond_5

    .line 334
    .line 335
    :try_start_9
    invoke-static {v12, v7}, Ln1;->g(Ljava/lang/String;I)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 336
    .line 337
    .line 338
    :cond_5
    invoke-virtual {v3, v5}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    .line 339
    .line 340
    .line 341
    return-void

    .line 342
    :catchall_3
    move-exception v0

    .line 343
    :goto_5
    move-object v11, v10

    .line 344
    goto/16 :goto_9

    .line 345
    .line 346
    :cond_6
    const/4 v9, 0x0

    .line 347
    :try_start_a
    new-instance v15, Landroid/os/Bundle;

    .line 348
    .line 349
    invoke-direct {v15}, Landroid/os/Bundle;-><init>()V

    .line 350
    .line 351
    .line 352
    const-wide v13, -0x863bfffffc05L

    .line 353
    .line 354
    .line 355
    .line 356
    .line 357
    invoke-static {v13, v14, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 358
    .line 359
    .line 360
    move-result-object v0

    .line 361
    invoke-virtual {v15, v0, v1}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 362
    .line 363
    .line 364
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 365
    .line 366
    const/16 v1, 0x1f

    .line 367
    .line 368
    if-lt v0, v1, :cond_7

    .line 369
    .line 370
    invoke-static {}, Lq8;->a()V

    .line 371
    .line 372
    .line 373
    new-instance v0, Landroid/content/AttributionSource$Builder;

    .line 374
    .line 375
    const/16 v1, 0x3e8

    .line 376
    .line 377
    invoke-direct {v0, v1}, Landroid/content/AttributionSource$Builder;-><init>(I)V

    .line 378
    .line 379
    .line 380
    const-wide v8, -0x8642fffffc05L

    .line 381
    .line 382
    .line 383
    .line 384
    .line 385
    invoke-static {v8, v9, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 386
    .line 387
    .line 388
    move-result-object v1

    .line 389
    invoke-virtual {v0, v1}, Landroid/content/AttributionSource$Builder;->setPackageName(Ljava/lang/String;)Landroid/content/AttributionSource$Builder;

    .line 390
    .line 391
    .line 392
    move-result-object v0

    .line 393
    invoke-virtual {v0}, Landroid/content/AttributionSource$Builder;->build()Landroid/content/AttributionSource;

    .line 394
    .line 395
    .line 396
    move-result-object v11

    .line 397
    const-wide v0, -0x864afffffc05L

    .line 398
    .line 399
    .line 400
    .line 401
    .line 402
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 403
    .line 404
    .line 405
    move-result-object v13

    .line 406
    const/4 v14, 0x0

    .line 407
    invoke-interface/range {v10 .. v15}, Landroid/content/IContentProvider;->call(Landroid/content/AttributionSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 408
    .line 409
    .line 410
    move-result-object v0

    .line 411
    goto :goto_6

    .line 412
    :cond_7
    if-ne v0, v8, :cond_8

    .line 413
    .line 414
    const-wide v0, -0x8655fffffc05L

    .line 415
    .line 416
    .line 417
    .line 418
    .line 419
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 420
    .line 421
    .line 422
    move-result-object v11

    .line 423
    const-wide v0, -0x865dfffffc05L

    .line 424
    .line 425
    .line 426
    .line 427
    .line 428
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 429
    .line 430
    .line 431
    move-result-object v14
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 432
    move-object/from16 v16, v15

    .line 433
    .line 434
    const/4 v15, 0x0

    .line 435
    move-object v13, v12

    .line 436
    const/4 v12, 0x0

    .line 437
    :try_start_b
    invoke-interface/range {v10 .. v16}, Landroid/content/IContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 438
    .line 439
    .line 440
    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 441
    move-object v12, v13

    .line 442
    goto :goto_6

    .line 443
    :catchall_4
    move-exception v0

    .line 444
    move-object v12, v13

    .line 445
    goto :goto_5

    .line 446
    :cond_8
    const/16 v1, 0x1d

    .line 447
    .line 448
    if-ne v0, v1, :cond_9

    .line 449
    .line 450
    const-wide v0, -0x8668fffffc05L

    .line 451
    .line 452
    .line 453
    .line 454
    .line 455
    :try_start_c
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 456
    .line 457
    .line 458
    move-result-object v11

    .line 459
    const-wide v0, -0x8670fffffc05L

    .line 460
    .line 461
    .line 462
    .line 463
    .line 464
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 465
    .line 466
    .line 467
    move-result-object v13

    .line 468
    const/4 v14, 0x0

    .line 469
    invoke-interface/range {v10 .. v15}, Landroid/content/IContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 470
    .line 471
    .line 472
    move-result-object v0

    .line 473
    goto :goto_6

    .line 474
    :cond_9
    const-wide v0, -0x867bfffffc05L

    .line 475
    .line 476
    .line 477
    .line 478
    .line 479
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 480
    .line 481
    .line 482
    move-result-object v0

    .line 483
    const-wide v13, -0x8683fffffc05L

    .line 484
    .line 485
    .line 486
    .line 487
    .line 488
    invoke-static {v13, v14, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 489
    .line 490
    .line 491
    move-result-object v1

    .line 492
    invoke-interface {v10, v0, v1, v9, v15}, Landroid/content/IContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 493
    .line 494
    .line 495
    move-result-object v0

    .line 496
    :goto_6
    if-eqz v0, :cond_a

    .line 497
    .line 498
    const-wide v0, -0x868efffffc05L

    .line 499
    .line 500
    .line 501
    .line 502
    .line 503
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 504
    .line 505
    .line 506
    const-wide v0, -0x86a3fffffc05L

    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 512
    .line 513
    .line 514
    sget-object v0, Lz8;->g:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 515
    .line 516
    invoke-virtual {v0, v5}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    .line 517
    .line 518
    .line 519
    goto :goto_7

    .line 520
    :cond_a
    const-wide v0, -0x86bafffffc05L

    .line 521
    .line 522
    .line 523
    .line 524
    .line 525
    invoke-static {v0, v1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 526
    .line 527
    .line 528
    move-result-object v0

    .line 529
    new-instance v1, Ljava/lang/StringBuilder;

    .line 530
    .line 531
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 532
    .line 533
    .line 534
    const-wide v8, -0x86cffffffc05L

    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    invoke-static {v8, v9, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 540
    .line 541
    .line 542
    move-result-object v8

    .line 543
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 544
    .line 545
    .line 546
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 547
    .line 548
    .line 549
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 550
    .line 551
    .line 552
    move-result-object v1

    .line 553
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 554
    .line 555
    .line 556
    :goto_7
    :try_start_d
    invoke-static {v12, v7}, Ln1;->g(Ljava/lang/String;I)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    .line 557
    .line 558
    .line 559
    :goto_8
    invoke-virtual {v3, v5}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    .line 560
    .line 561
    .line 562
    goto :goto_b

    .line 563
    :goto_9
    if-eqz v11, :cond_b

    .line 564
    .line 565
    :try_start_e
    invoke-static {v12, v7}, Ln1;->g(Ljava/lang/String;I)V

    .line 566
    .line 567
    .line 568
    :cond_b
    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 569
    :goto_a
    const-wide v6, -0x86f0fffffc05L

    .line 570
    .line 571
    .line 572
    .line 573
    .line 574
    :try_start_f
    invoke-static {v6, v7, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 575
    .line 576
    .line 577
    move-result-object v1

    .line 578
    new-instance v6, Ljava/lang/StringBuilder;

    .line 579
    .line 580
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 581
    .line 582
    .line 583
    const-wide v7, -0x8705fffffc05L

    .line 584
    .line 585
    .line 586
    .line 587
    .line 588
    invoke-static {v7, v8, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 589
    .line 590
    .line 591
    move-result-object v4

    .line 592
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 593
    .line 594
    .line 595
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 596
    .line 597
    .line 598
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 599
    .line 600
    .line 601
    move-result-object v2

    .line 602
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 603
    .line 604
    .line 605
    goto :goto_8

    .line 606
    :goto_b
    return-void

    .line 607
    :catchall_5
    move-exception v0

    .line 608
    invoke-virtual {v3, v5}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    .line 609
    .line 610
    .line 611
    throw v0
.end method
