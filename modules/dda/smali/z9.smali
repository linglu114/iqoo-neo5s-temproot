.class public final Lz9;
.super Landroid/os/Handler;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final synthetic a:Laa;


# direct methods
.method public constructor <init>(Laa;Landroid/os/Looper;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lz9;->a:Laa;

    .line 2
    .line 3
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 8

    .line 1
    iget-object v0, p0, Lz9;->a:Laa;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Lz9;->a:Laa;

    .line 5
    .line 6
    const-wide/16 v2, 0x0

    .line 7
    .line 8
    iput-wide v2, v1, Laa;->f:J

    .line 9
    .line 10
    iput-wide v2, v1, Laa;->g:J

    .line 11
    .line 12
    iget v2, p1, Landroid/os/Message;->what:I

    .line 13
    .line 14
    if-eqz v2, :cond_4

    .line 15
    .line 16
    const/4 v3, 0x0

    .line 17
    const/4 v4, 0x2

    .line 18
    const/4 v5, 0x1

    .line 19
    if-eq v2, v5, :cond_2

    .line 20
    .line 21
    if-eq v2, v4, :cond_2

    .line 22
    .line 23
    const/4 v4, 0x3

    .line 24
    const/4 v6, 0x4

    .line 25
    if-eq v2, v4, :cond_0

    .line 26
    .line 27
    if-eq v2, v6, :cond_0

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v4, Ljava/lang/String;

    .line 33
    .line 34
    iget v7, p1, Landroid/os/Message;->arg1:I

    .line 35
    .line 36
    if-ne v2, v6, :cond_1

    .line 37
    .line 38
    move v3, v5

    .line 39
    :cond_1
    iget p1, p1, Landroid/os/Message;->arg2:I

    .line 40
    .line 41
    invoke-virtual {v1, v4, v7, v3, p1}, Laa;->e(Ljava/lang/String;IZI)V

    .line 42
    .line 43
    .line 44
    goto :goto_0

    .line 45
    :catchall_0
    move-exception p0

    .line 46
    goto :goto_1

    .line 47
    :cond_2
    iget-object v6, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast v6, Ljava/lang/String;

    .line 50
    .line 51
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 52
    .line 53
    if-ne v2, v4, :cond_3

    .line 54
    .line 55
    move v3, v5

    .line 56
    :cond_3
    invoke-virtual {v1, v6, p1, v3, v5}, Laa;->i(Ljava/lang/String;IZZ)V

    .line 57
    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_4
    invoke-virtual {v1}, Laa;->f()V

    .line 61
    .line 62
    .line 63
    :goto_0
    sget-object p1, Lab;->a:[Ljava/lang/String;

    .line 64
    .line 65
    const-wide v1, -0xea3fffffc05L

    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    invoke-static {v1, v2, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    const-wide v1, -0xec0fffffc05L

    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    invoke-static {v1, v2, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    const-wide v1, -0xee3fffffc05L

    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    invoke-static {v1, v2, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    const-wide v1, -0xeecfffffc05L

    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    invoke-static {v1, v2, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    const-wide v1, -0xef5fffffc05L

    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    invoke-static {v1, v2, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    iget-object p0, p0, Lz9;->a:Laa;

    .line 106
    .line 107
    iget-object p0, p0, Laa;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 108
    .line 109
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    .line 110
    .line 111
    .line 112
    monitor-exit v0

    .line 113
    return-void

    .line 114
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 115
    throw p0
.end method
