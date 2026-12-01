.class public final synthetic Lw8;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;IB)V
    .locals 0

    .line 1
    iput-byte p3, p0, Lw8;->a:B

    .line 2
    .line 3
    iput-object p1, p0, Lw8;->b:Ljava/lang/Object;

    .line 4
    .line 5
    iput p2, p0, Lw8;->c:I

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 1
    iget-byte v0, p0, Lw8;->a:B

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lw8;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Ljava/lang/String;

    .line 9
    .line 10
    iget p0, p0, Lw8;->c:I

    .line 11
    .line 12
    sget-object v1, Lz8;->e:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 13
    .line 14
    const/4 v1, 0x1

    .line 15
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    iget-object v1, v1, Lk7;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 20
    .line 21
    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    check-cast v1, Lt9;

    .line 26
    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    iget-object v2, v1, Lt9;->e:Lna;

    .line 30
    .line 31
    if-eqz v2, :cond_1

    .line 32
    .line 33
    iget v2, v2, Lna;->d:I

    .line 34
    .line 35
    invoke-static {v2}, Lorg/lsposed/lspd/models/ModuleInfo;->b(I)Z

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    if-eqz v2, :cond_0

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    iget v2, v1, Lt9;->b:I

    .line 43
    .line 44
    const v3, 0x186a0

    .line 45
    .line 46
    .line 47
    mul-int/2addr p0, v3

    .line 48
    add-int/2addr p0, v2

    .line 49
    new-instance v2, Lx8;

    .line 50
    .line 51
    invoke-direct {v2, v0, p0}, Lx8;-><init>(Ljava/lang/String;I)V

    .line 52
    .line 53
    .line 54
    sget-object v0, Lz8;->e:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 55
    .line 56
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->contains(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    if-eqz v0, :cond_1

    .line 65
    .line 66
    sget-object v0, Lz8;->g:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 67
    .line 68
    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->contains(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    move-result v0

    .line 72
    if-nez v0, :cond_1

    .line 73
    .line 74
    sget-object v0, Lz8;->h:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 75
    .line 76
    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    if-eqz v0, :cond_1

    .line 81
    .line 82
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 83
    .line 84
    const-wide v2, -0x872bfffffc05L

    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    const-wide v2, -0x8740fffffc05L

    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    const-wide v2, -0x8748fffffc05L

    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    const-wide v2, -0x8764fffffc05L

    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    sget-object v0, Lz8;->i:Ljava/util/Map;

    .line 117
    .line 118
    monitor-enter v0

    .line 119
    :try_start_0
    new-instance v2, Lq1;

    .line 120
    .line 121
    const/16 v3, 0x9

    .line 122
    .line 123
    invoke-direct {v2, v3}, Lq1;-><init>(B)V

    .line 124
    .line 125
    .line 126
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    check-cast v1, Lz8;

    .line 131
    .line 132
    sget-object v2, Lua;->k:Ljava/util/concurrent/ExecutorService;

    .line 133
    .line 134
    new-instance v3, Lw8;

    .line 135
    .line 136
    const/4 v4, 0x2

    .line 137
    invoke-direct {v3, v1, p0, v4}, Lw8;-><init>(Ljava/lang/Object;IB)V

    .line 138
    .line 139
    .line 140
    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 141
    .line 142
    .line 143
    monitor-exit v0

    .line 144
    goto :goto_0

    .line 145
    :catchall_0
    move-exception p0

    .line 146
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 147
    throw p0

    .line 148
    :cond_1
    :goto_0
    return-void

    .line 149
    :pswitch_0
    iget-object v0, p0, Lw8;->b:Ljava/lang/Object;

    .line 150
    .line 151
    check-cast v0, Lz8;

    .line 152
    .line 153
    iget p0, p0, Lw8;->c:I

    .line 154
    .line 155
    invoke-virtual {v0, p0}, Lz8;->s(I)V

    .line 156
    .line 157
    .line 158
    return-void

    .line 159
    :pswitch_1
    iget-object v0, p0, Lw8;->b:Ljava/lang/Object;

    .line 160
    .line 161
    check-cast v0, Lz8;

    .line 162
    .line 163
    iget p0, p0, Lw8;->c:I

    .line 164
    .line 165
    invoke-virtual {v0, p0}, Lz8;->s(I)V

    .line 166
    .line 167
    .line 168
    return-void

    .line 169
    :pswitch_2
    iget-object v0, p0, Lw8;->b:Ljava/lang/Object;

    .line 170
    .line 171
    check-cast v0, Lz8;

    .line 172
    .line 173
    iget p0, p0, Lw8;->c:I

    .line 174
    .line 175
    invoke-virtual {v0, p0}, Lz8;->s(I)V

    .line 176
    .line 177
    .line 178
    return-void

    .line 179
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
