.class public abstract Lb9;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static final a:Ljava/lang/String;

.field public static final b:Ljava/util/concurrent/ConcurrentHashMap;

.field public static final c:Ljava/util/concurrent/ConcurrentHashMap;

.field public static final d:Ljava/lang/Object;

.field public static e:I

.field public static final f:Ljava/lang/String;

.field public static final g:Ljava/lang/String;

.field public static final h:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    const-wide v0, -0x6fd3fffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 7
    .line 8
    .line 9
    const-wide v0, -0x6feafffffc05L

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 15
    .line 16
    .line 17
    const-wide v0, -0x6ffffffffc05L

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 23
    .line 24
    .line 25
    const-wide v0, -0x700efffffc05L

    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 31
    .line 32
    .line 33
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 34
    .line 35
    const/16 v1, 0x1d

    .line 36
    .line 37
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 38
    .line 39
    if-lt v0, v1, :cond_0

    .line 40
    .line 41
    const-wide v0, -0x7020fffffc05L

    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    :goto_0
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    goto :goto_1

    .line 51
    :cond_0
    const-wide v0, -0x7028fffffc05L

    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    goto :goto_0

    .line 57
    :goto_1
    sput-object v0, Lb9;->a:Ljava/lang/String;

    .line 58
    .line 59
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 60
    .line 61
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 62
    .line 63
    .line 64
    sput-object v0, Lb9;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 65
    .line 66
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 67
    .line 68
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 69
    .line 70
    .line 71
    sput-object v0, Lb9;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 72
    .line 73
    new-instance v0, Ljava/lang/Object;

    .line 74
    .line 75
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 76
    .line 77
    .line 78
    sput-object v0, Lb9;->d:Ljava/lang/Object;

    .line 79
    .line 80
    const/16 v0, 0x7d0

    .line 81
    .line 82
    sput v0, Lb9;->e:I

    .line 83
    .line 84
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    sput-object v0, Lb9;->f:Ljava/lang/String;

    .line 93
    .line 94
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    sput-object v0, Lb9;->g:Ljava/lang/String;

    .line 103
    .line 104
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    sput-object v0, Lb9;->h:Ljava/lang/String;

    .line 113
    .line 114
    const-wide v0, -0x703dfffffc05L

    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    :try_start_0
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    const/4 v1, 0x0

    .line 124
    const/4 v3, 0x1

    .line 125
    invoke-static {v0, v3, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    const-wide v4, -0x7061fffffc05L

    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v4

    .line 138
    invoke-virtual {v0, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 139
    .line 140
    .line 141
    move-result-object v0

    .line 142
    invoke-virtual {v0, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 143
    .line 144
    .line 145
    const-wide v3, -0x7070fffffc05L

    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v2

    .line 154
    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 155
    .line 156
    .line 157
    :catchall_0
    return-void
.end method

.method public static a(Ljava/lang/String;I)V
    .locals 5

    .line 1
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    const-wide v1, -0x6f76fffffc05L

    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-static {p1, v1, p0}, Lb9;->j(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    sget-object v2, Lb9;->d:Ljava/lang/Object;

    .line 17
    .line 18
    monitor-enter v2

    .line 19
    :try_start_0
    sget-object v3, Lb9;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 20
    .line 21
    invoke-virtual {v3, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-nez v1, :cond_0

    .line 26
    .line 27
    const-wide v3, -0x6f8bfffffc05L

    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    invoke-static {p1, v0, p0}, Lb9;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :catchall_0
    move-exception p0

    .line 41
    goto :goto_1

    .line 42
    :cond_0
    :goto_0
    monitor-exit v2

    .line 43
    return-void

    .line 44
    :goto_1
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    throw p0
.end method

.method public static b(ILjava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 1
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    :try_start_0
    invoke-static {p0, p1, p2}, Lb9;->j(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    sget-object p1, Lb9;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 8
    .line 9
    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    check-cast v1, Ljava/lang/Integer;

    .line 14
    .line 15
    if-nez v1, :cond_0

    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    sget-object v2, Lua;->g:Lc8;

    .line 19
    .line 20
    const-wide v3, -0x6fa0fffffc05L

    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v3

    .line 29
    const-wide v4, -0x6fa8fffffc05L

    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v4

    .line 38
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    invoke-virtual {v2, v3, v4, p2, v1}, Lc8;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    .line 47
    .line 48
    return-void

    .line 49
    :catchall_0
    move-exception p0

    .line 50
    const-wide p1, -0x6fb0fffffc05L

    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    const-wide v1, -0x6fbffffffc05L

    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    .line 70
    .line 71
    return-void
.end method

.method public static c()V
    .locals 6

    .line 1
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    :try_start_0
    invoke-static {}, Lb9;->d()V

    .line 4
    .line 5
    .line 6
    sget-object v1, Lua;->g:Lc8;

    .line 7
    .line 8
    const-wide v2, -0x6ca9fffffc05L

    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    const-wide v3, -0x6cb1fffffc05L

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    const/4 v4, 0x0

    .line 27
    const/16 v5, 0x7d0

    .line 28
    .line 29
    invoke-virtual {v1, v2, v3, v4, v5}, Lc8;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :catchall_0
    move-exception v1

    .line 34
    const-wide v2, -0x6cb9fffffc05L

    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    const-wide v3, -0x6cc8fffffc05L

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    invoke-static {v2, v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    .line 54
    .line 55
    return-void
.end method

.method public static d()V
    .locals 10

    .line 1
    new-instance v0, Ls7;

    .line 2
    .line 3
    invoke-direct {v0}, Ls7;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    .line 11
    new-instance v2, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    new-instance v3, Lv9;

    .line 17
    .line 18
    const-wide v4, -0x68fafffffc05L

    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    sget-object v6, Lab;->a:[Ljava/lang/String;

    .line 24
    .line 25
    invoke-static {v4, v5, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v4

    .line 29
    const v5, 0x7f03000a

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    const/4 v7, 0x4

    .line 37
    invoke-direct {v3, v7, v4, v5}, Lv9;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    const/4 v4, 0x0

    .line 41
    iput-boolean v4, v3, Lv9;->d:Z

    .line 42
    .line 43
    const-wide v8, -0x6911fffffc05L

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v5

    .line 52
    invoke-static {v5}, Lb9;->k(Ljava/lang/String;)Z

    .line 53
    .line 54
    .line 55
    move-result v5

    .line 56
    if-eqz v5, :cond_0

    .line 57
    .line 58
    const-wide v8, -0x6928fffffc05L

    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    const-wide v8, -0x6937fffffc05L

    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_0
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    :goto_0
    new-instance v3, Lv9;

    .line 82
    .line 83
    const-wide v8, -0x696bfffffc05L

    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v5

    .line 92
    const v8, 0x7f030014

    .line 93
    .line 94
    .line 95
    invoke-virtual {v0, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v8

    .line 99
    const/4 v9, 0x1

    .line 100
    invoke-direct {v3, v9, v5, v8}, Lv9;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    iput-boolean v4, v3, Lv9;->d:Z

    .line 104
    .line 105
    iput-boolean v9, v3, Lv9;->e:Z

    .line 106
    .line 107
    const-wide v8, -0x697afffffc05L

    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v5

    .line 116
    invoke-static {v5}, Lb9;->k(Ljava/lang/String;)Z

    .line 117
    .line 118
    .line 119
    move-result v5

    .line 120
    if-eqz v5, :cond_1

    .line 121
    .line 122
    const-wide v8, -0x6989fffffc05L

    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    const-wide v8, -0x6998fffffc05L

    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    goto :goto_1

    .line 142
    :cond_1
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    .line 144
    .line 145
    :goto_1
    new-instance v3, Lv9;

    .line 146
    .line 147
    const-wide v8, -0x69c4fffffc05L

    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v5

    .line 156
    const v8, 0x7f030012

    .line 157
    .line 158
    .line 159
    invoke-virtual {v0, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v8

    .line 163
    invoke-direct {v3, v7, v5, v8}, Lv9;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    iput-boolean v4, v3, Lv9;->d:Z

    .line 167
    .line 168
    const-wide v8, -0x69d9fffffc05L

    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v5

    .line 177
    invoke-static {v5}, Lb9;->k(Ljava/lang/String;)Z

    .line 178
    .line 179
    .line 180
    move-result v5

    .line 181
    if-eqz v5, :cond_2

    .line 182
    .line 183
    const-wide v8, -0x69eefffffc05L

    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    const-wide v8, -0x69fdfffffc05L

    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 200
    .line 201
    .line 202
    goto :goto_2

    .line 203
    :cond_2
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 204
    .line 205
    .line 206
    :goto_2
    new-instance v3, Lv9;

    .line 207
    .line 208
    const-wide v8, -0x6a2ffffffc05L

    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 214
    .line 215
    .line 216
    move-result-object v5

    .line 217
    const v8, 0x7f03000d

    .line 218
    .line 219
    .line 220
    invoke-virtual {v0, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    invoke-direct {v3, v7, v5, v0}, Lv9;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 225
    .line 226
    .line 227
    iput-boolean v4, v3, Lv9;->d:Z

    .line 228
    .line 229
    const-wide v7, -0x6a41fffffc05L

    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 235
    .line 236
    .line 237
    move-result-object v0

    .line 238
    invoke-static {v0}, Lb9;->k(Ljava/lang/String;)Z

    .line 239
    .line 240
    .line 241
    move-result v0

    .line 242
    if-eqz v0, :cond_3

    .line 243
    .line 244
    const-wide v7, -0x6a53fffffc05L

    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 250
    .line 251
    .line 252
    const-wide v7, -0x6a62fffffc05L

    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 261
    .line 262
    .line 263
    goto :goto_3

    .line 264
    :cond_3
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 265
    .line 266
    .line 267
    :goto_3
    const-wide v7, -0x6a91fffffc05L

    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 273
    .line 274
    .line 275
    const-wide v7, -0x6aa0fffffc05L

    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 281
    .line 282
    .line 283
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    sget-object v0, Lua;->g:Lc8;

    .line 287
    .line 288
    const-wide v7, -0x6acbfffffc05L

    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object v3

    .line 297
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 298
    .line 299
    .line 300
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 301
    .line 302
    .line 303
    move-result-object v5

    .line 304
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 305
    .line 306
    .line 307
    move-result-object v6

    .line 308
    :try_start_0
    sget-object v7, Ln1;->f:[Ljava/lang/String;

    .line 309
    .line 310
    const-wide v8, -0x22bfffffc05L

    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 316
    .line 317
    .line 318
    move-result-object v7

    .line 319
    invoke-virtual {v5, v7}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 320
    .line 321
    .line 322
    invoke-virtual {v5, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 323
    .line 324
    .line 325
    const/16 v3, 0x3e8

    .line 326
    .line 327
    invoke-virtual {v5, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 328
    .line 329
    .line 330
    invoke-static {v5, v1}, Lc5;->t(Landroid/os/Parcel;Ljava/util/List;)V

    .line 331
    .line 332
    .line 333
    invoke-static {v5, v2}, Lc5;->t(Landroid/os/Parcel;Ljava/util/List;)V

    .line 334
    .line 335
    .line 336
    iget-object v0, v0, Lc8;->a:Landroid/os/IBinder;

    .line 337
    .line 338
    const/4 v1, 0x6

    .line 339
    invoke-interface {v0, v1, v5, v6, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 340
    .line 341
    .line 342
    invoke-virtual {v6}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 343
    .line 344
    .line 345
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 346
    .line 347
    .line 348
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 349
    .line 350
    .line 351
    return-void

    .line 352
    :catchall_0
    move-exception v0

    .line 353
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 354
    .line 355
    .line 356
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 357
    .line 358
    .line 359
    throw v0
.end method

.method public static e(Ljava/lang/String;I)Landroid/app/PendingIntent;
    .locals 6

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    sget-object v1, Lb9;->g:Ljava/lang/String;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-wide v1, -0x6d15fffffc05L

    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 14
    .line 15
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 20
    .line 21
    .line 22
    new-instance v1, Landroid/net/Uri$Builder;

    .line 23
    .line 24
    invoke-direct {v1}, Landroid/net/Uri$Builder;-><init>()V

    .line 25
    .line 26
    .line 27
    const-wide v4, -0x6d1dfffffc05L

    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    new-instance v2, Ljava/lang/StringBuilder;

    .line 41
    .line 42
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    const-wide v4, -0x6d24fffffc05L

    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-virtual {v1, p0}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-virtual {p0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-virtual {v0, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 76
    .line 77
    .line 78
    new-instance p0, Ls7;

    .line 79
    .line 80
    invoke-direct {p0}, Ls7;-><init>()V

    .line 81
    .line 82
    .line 83
    const/4 p1, 0x5

    .line 84
    const/high16 v1, 0xc000000

    .line 85
    .line 86
    invoke-static {p0, p1, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    return-object p0
.end method

.method public static f(Ljava/lang/String;I)Landroid/app/PendingIntent;
    .locals 6

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    sget-object v1, Lb9;->f:Ljava/lang/String;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-wide v1, -0x6ce3fffffc05L

    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 14
    .line 15
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 20
    .line 21
    .line 22
    new-instance v1, Landroid/net/Uri$Builder;

    .line 23
    .line 24
    invoke-direct {v1}, Landroid/net/Uri$Builder;-><init>()V

    .line 25
    .line 26
    .line 27
    const-wide v4, -0x6cebfffffc05L

    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    new-instance v2, Ljava/lang/StringBuilder;

    .line 41
    .line 42
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    const-wide v4, -0x6cf2fffffc05L

    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-virtual {v1, p0}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-virtual {p0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-virtual {v0, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 76
    .line 77
    .line 78
    new-instance p0, Ls7;

    .line 79
    .line 80
    invoke-direct {p0}, Ls7;-><init>()V

    .line 81
    .line 82
    .line 83
    const/4 p1, 0x3

    .line 84
    const/high16 v1, 0xc000000

    .line 85
    .line 86
    invoke-static {p0, p1, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    return-object p0
.end method

.method public static g(Ljava/lang/String;ILjava/util/ArrayList;Ljava/lang/String;Lg8;)Landroid/app/PendingIntent;
    .locals 6

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    sget-object v1, Lb9;->h:Ljava/lang/String;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-wide v1, -0x6cf4fffffc05L

    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 14
    .line 15
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 20
    .line 21
    .line 22
    new-instance v1, Landroid/net/Uri$Builder;

    .line 23
    .line 24
    invoke-direct {v1}, Landroid/net/Uri$Builder;-><init>()V

    .line 25
    .line 26
    .line 27
    const-wide v4, -0x6cfcfffffc05L

    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    new-instance v2, Ljava/lang/StringBuilder;

    .line 41
    .line 42
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    const-wide v4, -0x6d03fffffc05L

    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-virtual {v1, p0}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 72
    .line 73
    .line 74
    move-result p1

    .line 75
    const/4 v1, 0x0

    .line 76
    :goto_0
    if-ge v1, p1, :cond_0

    .line 77
    .line 78
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v2

    .line 82
    add-int/lit8 v1, v1, 0x1

    .line 83
    .line 84
    check-cast v2, Ljava/lang/String;

    .line 85
    .line 86
    invoke-virtual {p0, v2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 87
    .line 88
    .line 89
    goto :goto_0

    .line 90
    :cond_0
    const-wide p1, -0x6d05fffffc05L

    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    invoke-static {p1, p2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object p1

    .line 99
    invoke-virtual {p0, p1, p3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {p0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 103
    .line 104
    .line 105
    move-result-object p0

    .line 106
    invoke-virtual {v0, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 107
    .line 108
    .line 109
    new-instance p0, Landroid/os/Bundle;

    .line 110
    .line 111
    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 112
    .line 113
    .line 114
    const-wide p1, -0x6d0cfffffc05L

    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    invoke-static {p1, p2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    check-cast p4, Le8;

    .line 124
    .line 125
    iget-object p2, p4, Le8;->a:Landroid/os/IBinder;

    .line 126
    .line 127
    invoke-virtual {p0, p1, p2}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {v0, p0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 131
    .line 132
    .line 133
    new-instance p0, Ls7;

    .line 134
    .line 135
    invoke-direct {p0}, Ls7;-><init>()V

    .line 136
    .line 137
    .line 138
    const/4 p1, 0x4

    .line 139
    const/high16 p2, 0xc000000

    .line 140
    .line 141
    invoke-static {p0, p1, v0, p2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    return-object p0
.end method

.method public static h(Ls7;Ljava/lang/String;III)Ljava/lang/String;
    .locals 4

    .line 1
    new-instance v0, Ljava/util/StringJoiner;

    .line 2
    .line 3
    const/high16 v1, 0x7f030000

    .line 4
    .line 5
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 10
    .line 11
    .line 12
    if-lez p2, :cond_0

    .line 13
    .line 14
    invoke-static {}, Ld6;->k()V

    .line 15
    .line 16
    .line 17
    sget-object v1, Ld6;->o:Landroid/content/res/Resources;

    .line 18
    .line 19
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    const v3, 0x7f020003

    .line 28
    .line 29
    .line 30
    invoke-virtual {v1, v3, p2, v2}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p2

    .line 34
    invoke-virtual {v0, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 35
    .line 36
    .line 37
    :cond_0
    if-lez p3, :cond_1

    .line 38
    .line 39
    invoke-static {}, Ld6;->k()V

    .line 40
    .line 41
    .line 42
    sget-object p2, Ld6;->o:Landroid/content/res/Resources;

    .line 43
    .line 44
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    const v2, 0x7f020004

    .line 53
    .line 54
    .line 55
    invoke-virtual {p2, v2, p3, v1}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p2

    .line 59
    invoke-virtual {v0, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 60
    .line 61
    .line 62
    :cond_1
    if-lez p4, :cond_2

    .line 63
    .line 64
    invoke-static {}, Ld6;->k()V

    .line 65
    .line 66
    .line 67
    sget-object p2, Ld6;->o:Landroid/content/res/Resources;

    .line 68
    .line 69
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 70
    .line 71
    .line 72
    move-result-object p3

    .line 73
    filled-new-array {p3}, [Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object p3

    .line 77
    const v1, 0x7f020002

    .line 78
    .line 79
    .line 80
    invoke-virtual {p2, v1, p4, p3}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p2

    .line 84
    invoke-virtual {v0, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 85
    .line 86
    .line 87
    :cond_2
    invoke-static {}, Ld6;->k()V

    .line 88
    .line 89
    .line 90
    sget-object p2, Ld6;->o:Landroid/content/res/Resources;

    .line 91
    .line 92
    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 93
    .line 94
    .line 95
    move-result-object p2

    .line 96
    invoke-virtual {p2}, Landroid/content/res/Configuration;->getLayoutDirection()I

    .line 97
    .line 98
    .line 99
    move-result p2

    .line 100
    const/4 p3, 0x1

    .line 101
    if-ne p2, p3, :cond_3

    .line 102
    .line 103
    goto :goto_0

    .line 104
    :cond_3
    const/4 p3, 0x0

    .line 105
    :goto_0
    invoke-static {p3}, Landroid/text/BidiFormatter;->getInstance(Z)Landroid/text/BidiFormatter;

    .line 106
    .line 107
    .line 108
    move-result-object p2

    .line 109
    invoke-virtual {p2, p1}, Landroid/text/BidiFormatter;->unicodeWrap(Ljava/lang/String;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object p1

    .line 113
    invoke-virtual {v0}, Ljava/util/StringJoiner;->toString()Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object p2

    .line 117
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    .line 118
    .line 119
    .line 120
    move-result p3

    .line 121
    if-eqz p3, :cond_4

    .line 122
    .line 123
    const p2, 0x7f03001e

    .line 124
    .line 125
    .line 126
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object p1

    .line 130
    invoke-virtual {p0, p2, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    return-object p0

    .line 135
    :cond_4
    const p3, 0x7f03001d

    .line 136
    .line 137
    .line 138
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    move-result-object p1

    .line 142
    invoke-virtual {p0, p3, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object p0

    .line 146
    return-object p0
.end method

.method public static i()Landroid/graphics/drawable/Icon;
    .locals 6

    .line 1
    invoke-static {}, Ld6;->k()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Ld6;->o:Landroid/content/res/Resources;

    .line 5
    .line 6
    invoke-virtual {v0}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const v2, 0x7f010005

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, v2, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    instance-of v1, v0, Landroid/graphics/drawable/BitmapDrawable;

    .line 18
    .line 19
    if-eqz v1, :cond_0

    .line 20
    .line 21
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    .line 22
    .line 23
    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    goto :goto_0

    .line 28
    :cond_0
    instance-of v1, v0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    .line 29
    .line 30
    if-eqz v1, :cond_1

    .line 31
    .line 32
    check-cast v0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    .line 33
    .line 34
    invoke-virtual {v0}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getBackground()Landroid/graphics/drawable/Drawable;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    invoke-virtual {v0}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getForeground()Landroid/graphics/drawable/Drawable;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    filled-new-array {v1, v0}, [Landroid/graphics/drawable/Drawable;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    new-instance v1, Landroid/graphics/drawable/LayerDrawable;

    .line 47
    .line 48
    invoke-direct {v1, v0}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 49
    .line 50
    .line 51
    move-object v0, v1

    .line 52
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 61
    .line 62
    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    new-instance v2, Landroid/graphics/Canvas;

    .line 67
    .line 68
    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {v2}, Landroid/graphics/Canvas;->getWidth()I

    .line 72
    .line 73
    .line 74
    move-result v3

    .line 75
    invoke-virtual {v2}, Landroid/graphics/Canvas;->getHeight()I

    .line 76
    .line 77
    .line 78
    move-result v4

    .line 79
    const/4 v5, 0x0

    .line 80
    invoke-virtual {v0, v5, v5, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 84
    .line 85
    .line 86
    move-object v0, v1

    .line 87
    :goto_0
    invoke-static {v0}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    return-object v0
.end method

.method public static j(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-wide v1, -0x6d26fffffc05L

    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    sget-object p1, Lab;->a:[Ljava/lang/String;

    .line 12
    .line 13
    invoke-static {v1, v2, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-wide v1, -0x6d28fffffc05L

    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    invoke-static {v1, v2, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0
.end method

.method public static k(Ljava/lang/String;)Z
    .locals 8

    .line 1
    sget-object v0, Lua;->g:Lc8;

    .line 2
    .line 3
    const-wide v1, -0x68c1fffffc05L

    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    :try_start_0
    sget-object v5, Ln1;->f:[Ljava/lang/String;

    .line 26
    .line 27
    const-wide v6, -0x258fffffc05L

    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    invoke-virtual {v2, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v2, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    const/16 v1, 0x3e8

    .line 43
    .line 44
    invoke-virtual {v2, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v2, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    iget-object p0, v0, Lc8;->a:Landroid/os/IBinder;

    .line 51
    .line 52
    const/4 v0, 0x7

    .line 53
    const/4 v1, 0x0

    .line 54
    invoke-interface {p0, v0, v2, v4, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 55
    .line 56
    .line 57
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v4}, Landroid/os/Parcel;->readInt()I

    .line 61
    .line 62
    .line 63
    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    if-eqz p0, :cond_0

    .line 65
    .line 66
    const/4 v1, 0x1

    .line 67
    :cond_0
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 71
    .line 72
    .line 73
    if-eqz v1, :cond_1

    .line 74
    .line 75
    const-wide v4, -0x68c9fffffc05L

    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    const-wide v4, -0x68d8fffffc05L

    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    :cond_1
    return v1

    .line 92
    :catchall_0
    move-exception p0

    .line 93
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 97
    .line 98
    .line 99
    throw p0
.end method

.method public static l(Ljava/lang/String;IZZZ)V
    .locals 10

    .line 1
    sget-object v6, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    :try_start_0
    new-instance v1, Ls7;

    .line 4
    .line 5
    invoke-direct {v1}, Ls7;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Ld6;->k()V

    .line 9
    .line 10
    .line 11
    sget-object v2, Ld6;->o:Landroid/content/res/Resources;

    .line 12
    .line 13
    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-virtual {v2}, Landroid/content/res/Configuration;->getLayoutDirection()I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    const/4 v4, 0x1

    .line 22
    if-ne v2, v4, :cond_0

    .line 23
    .line 24
    move v2, v4

    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const/4 v2, 0x0

    .line 27
    :goto_0
    invoke-static {v2}, Landroid/text/BidiFormatter;->getInstance(Z)Landroid/text/BidiFormatter;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    invoke-virtual {v2, p0}, Landroid/text/BidiFormatter;->unicodeWrap(Ljava/lang/String;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    :try_start_1
    invoke-static {}, Lm7;->d()Landroid/os/IUserManager;

    .line 36
    .line 37
    .line 38
    move-result-object v7

    .line 39
    if-nez v7, :cond_1

    .line 40
    .line 41
    const/4 v7, 0x0

    .line 42
    goto :goto_1

    .line 43
    :cond_1
    invoke-interface {v7, p1}, Landroid/os/IUserManager;->getUserInfo(I)Landroid/content/pm/UserInfo;

    .line 44
    .line 45
    .line 46
    move-result-object v7

    .line 47
    :goto_1
    if-eqz v7, :cond_2

    .line 48
    .line 49
    iget-object v7, v7, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 50
    .line 51
    goto :goto_2

    .line 52
    :catch_0
    :cond_2
    :try_start_2
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v7

    .line 56
    :goto_2
    invoke-virtual {v2, v7}, Landroid/text/BidiFormatter;->unicodeWrap(Ljava/lang/String;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    if-eqz p2, :cond_4

    .line 61
    .line 62
    if-eqz p3, :cond_3

    .line 63
    .line 64
    const v7, 0x7f030020

    .line 65
    .line 66
    .line 67
    goto :goto_3

    .line 68
    :cond_3
    const v7, 0x7f03001f

    .line 69
    .line 70
    .line 71
    goto :goto_3

    .line 72
    :cond_4
    const v7, 0x7f030007

    .line 73
    .line 74
    .line 75
    :goto_3
    invoke-virtual {v1, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v7

    .line 79
    if-eqz p2, :cond_6

    .line 80
    .line 81
    if-eqz p3, :cond_5

    .line 82
    .line 83
    const v8, 0x7f03001c

    .line 84
    .line 85
    .line 86
    goto :goto_4

    .line 87
    :cond_5
    const v8, 0x7f03001b

    .line 88
    .line 89
    .line 90
    goto :goto_4

    .line 91
    :cond_6
    if-nez p1, :cond_7

    .line 92
    .line 93
    const v8, 0x7f030008

    .line 94
    .line 95
    .line 96
    goto :goto_4

    .line 97
    :cond_7
    const v8, 0x7f030009

    .line 98
    .line 99
    .line 100
    :goto_4
    filled-new-array {v5, v2}, [Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    invoke-virtual {v1, v8, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v2

    .line 108
    new-instance v5, Lw9;

    .line 109
    .line 110
    const-wide v8, -0x6d2afffffc05L

    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    invoke-static {v8, v9, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v8

    .line 119
    invoke-direct {v5, v8}, Lw9;-><init>(Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    iput-object v7, v5, Lw9;->b:Ljava/lang/CharSequence;

    .line 123
    .line 124
    iput-object v2, v5, Lw9;->c:Ljava/lang/CharSequence;

    .line 125
    .line 126
    invoke-static {}, Lb9;->i()Landroid/graphics/drawable/Icon;

    .line 127
    .line 128
    .line 129
    move-result-object v7

    .line 130
    iput-object v7, v5, Lw9;->d:Landroid/graphics/drawable/Icon;

    .line 131
    .line 132
    invoke-static/range {p0 .. p1}, Lb9;->f(Ljava/lang/String;I)Landroid/app/PendingIntent;

    .line 133
    .line 134
    .line 135
    move-result-object v7

    .line 136
    iput-object v7, v5, Lw9;->e:Landroid/app/PendingIntent;

    .line 137
    .line 138
    const/4 v7, -0x1

    .line 139
    iput v7, v5, Lw9;->f:I

    .line 140
    .line 141
    const v7, -0xb704f

    .line 142
    .line 143
    .line 144
    iput v7, v5, Lw9;->g:I

    .line 145
    .line 146
    iput-boolean v4, v5, Lw9;->h:Z

    .line 147
    .line 148
    iput-object v2, v5, Lw9;->l:Ljava/lang/CharSequence;

    .line 149
    .line 150
    if-nez p2, :cond_8

    .line 151
    .line 152
    if-nez p4, :cond_8

    .line 153
    .line 154
    new-instance v2, Landroid/app/Notification$Action$Builder;

    .line 155
    .line 156
    const v4, 0x7f010001

    .line 157
    .line 158
    .line 159
    invoke-static {v1, v4}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 160
    .line 161
    .line 162
    move-result-object v4

    .line 163
    const v7, 0x7f03001a

    .line 164
    .line 165
    .line 166
    invoke-virtual {v1, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v1

    .line 170
    invoke-static/range {p0 .. p1}, Lb9;->e(Ljava/lang/String;I)Landroid/app/PendingIntent;

    .line 171
    .line 172
    .line 173
    move-result-object v7

    .line 174
    invoke-direct {v2, v4, v1, v7}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 175
    .line 176
    .line 177
    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 178
    .line 179
    .line 180
    move-result-object v1

    .line 181
    filled-new-array {v1}, [Landroid/app/Notification$Action;

    .line 182
    .line 183
    .line 184
    move-result-object v1

    .line 185
    iput-object v1, v5, Lw9;->k:[Landroid/app/Notification$Action;

    .line 186
    .line 187
    goto :goto_5

    .line 188
    :catchall_0
    move-exception v0

    .line 189
    goto :goto_6

    .line 190
    :cond_8
    :goto_5
    iget-object v1, v5, Lw9;->j:Landroid/os/Bundle;

    .line 191
    .line 192
    const-wide v7, -0x6d41fffffc05L

    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 198
    .line 199
    .line 200
    move-result-object v2

    .line 201
    const-wide v7, -0x6d53fffffc05L

    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object v4

    .line 210
    invoke-virtual {v1, v2, v4}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    .line 212
    .line 213
    sget-object v1, Lua;->g:Lc8;

    .line 214
    .line 215
    const-wide v7, -0x6d5bfffffc05L

    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v2

    .line 224
    move-object v4, v1

    .line 225
    move-object v1, v2

    .line 226
    sget-object v2, Lb9;->a:Ljava/lang/String;

    .line 227
    .line 228
    const-wide v7, -0x6d63fffffc05L

    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    invoke-static {v7, v8, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 234
    .line 235
    .line 236
    move-result-object v7

    .line 237
    invoke-static {p1, v7, p0}, Lb9;->p(ILjava/lang/String;Ljava/lang/String;)I

    .line 238
    .line 239
    .line 240
    move-result v0

    .line 241
    move-object v3, v4

    .line 242
    move v4, v0

    .line 243
    move-object v0, v3

    .line 244
    move-object v3, p0

    .line 245
    invoke-virtual/range {v0 .. v5}, Lc8;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILw9;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 246
    .line 247
    .line 248
    return-void

    .line 249
    :goto_6
    const-wide v1, -0x6d7afffffc05L

    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    invoke-static {v1, v2, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 255
    .line 256
    .line 257
    move-result-object v1

    .line 258
    const-wide v2, -0x6d89fffffc05L

    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    invoke-static {v2, v3, v6}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 264
    .line 265
    .line 266
    move-result-object v2

    .line 267
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 268
    .line 269
    .line 270
    return-void
.end method

.method public static m(Ljava/lang/String;IIII)V
    .locals 9

    .line 1
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    :try_start_0
    new-instance v0, Ls7;

    .line 4
    .line 5
    invoke-direct {v0}, Ls7;-><init>()V

    .line 6
    .line 7
    .line 8
    const v2, 0x7f03001f

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    invoke-static {v0, p0, p2, p3, p4}, Lb9;->h(Ls7;Ljava/lang/String;III)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p2

    .line 19
    new-instance v8, Lw9;

    .line 20
    .line 21
    const-wide p3, -0x6d9dfffffc05L

    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    invoke-static {p3, p4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p3

    .line 30
    invoke-direct {v8, p3}, Lw9;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    iput-object v2, v8, Lw9;->b:Ljava/lang/CharSequence;

    .line 34
    .line 35
    iput-object p2, v8, Lw9;->c:Ljava/lang/CharSequence;

    .line 36
    .line 37
    invoke-static {}, Lb9;->i()Landroid/graphics/drawable/Icon;

    .line 38
    .line 39
    .line 40
    move-result-object p3

    .line 41
    iput-object p3, v8, Lw9;->d:Landroid/graphics/drawable/Icon;

    .line 42
    .line 43
    invoke-static {p0, p1}, Lb9;->f(Ljava/lang/String;I)Landroid/app/PendingIntent;

    .line 44
    .line 45
    .line 46
    move-result-object p3

    .line 47
    iput-object p3, v8, Lw9;->e:Landroid/app/PendingIntent;

    .line 48
    .line 49
    const/4 p3, -0x1

    .line 50
    iput p3, v8, Lw9;->f:I

    .line 51
    .line 52
    const p3, -0xb704f

    .line 53
    .line 54
    .line 55
    iput p3, v8, Lw9;->g:I

    .line 56
    .line 57
    const/4 p3, 0x1

    .line 58
    iput-boolean p3, v8, Lw9;->h:Z

    .line 59
    .line 60
    iput-object p2, v8, Lw9;->l:Ljava/lang/CharSequence;

    .line 61
    .line 62
    iget-object p2, v8, Lw9;->j:Landroid/os/Bundle;

    .line 63
    .line 64
    const-wide p3, -0x6db4fffffc05L

    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    invoke-static {p3, p4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object p3

    .line 73
    const-wide v2, -0x6dc6fffffc05L

    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p4

    .line 82
    invoke-virtual {p2, p3, p4}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    sget-object v3, Lua;->g:Lc8;

    .line 86
    .line 87
    const-wide p2, -0x6dcefffffc05L

    .line 88
    .line 89
    .line 90
    .line 91
    .line 92
    invoke-static {p2, p3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v4

    .line 96
    sget-object v5, Lb9;->a:Ljava/lang/String;

    .line 97
    .line 98
    const-wide p2, -0x6dd6fffffc05L

    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    invoke-static {p2, p3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object p2

    .line 107
    invoke-static {p1, p2, p0}, Lb9;->p(ILjava/lang/String;Ljava/lang/String;)I

    .line 108
    .line 109
    .line 110
    move-result v7

    .line 111
    move-object v6, p0

    .line 112
    invoke-virtual/range {v3 .. v8}, Lc8;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILw9;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
    .line 114
    .line 115
    return-void

    .line 116
    :catchall_0
    move-exception v0

    .line 117
    move-object p0, v0

    .line 118
    const-wide p1, -0x6dedfffffc05L

    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    invoke-static {p1, p2, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object p1

    .line 127
    const-wide p2, -0x6dfcfffffc05L

    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    invoke-static {p2, p3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object p2

    .line 136
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 137
    .line 138
    .line 139
    return-void
.end method

.method public static n()V
    .locals 12

    .line 1
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    .line 4
    .line 5
    sget-object v2, Lb9;->f:Ljava/lang/String;

    .line 6
    .line 7
    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    const-wide v2, -0x6b36fffffc05L

    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 20
    .line 21
    .line 22
    new-instance v2, Landroid/content/Intent;

    .line 23
    .line 24
    sget-object v3, Lqa;->j:Ljava/lang/String;

    .line 25
    .line 26
    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    const-wide v3, -0x6b3efffffc05L

    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 39
    .line 40
    .line 41
    new-instance v3, Ls7;

    .line 42
    .line 43
    invoke-direct {v3}, Ls7;-><init>()V

    .line 44
    .line 45
    .line 46
    const/4 v4, 0x1

    .line 47
    const/high16 v5, 0xc000000

    .line 48
    .line 49
    invoke-static {v3, v4, v0, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    new-instance v11, Lw9;

    .line 54
    .line 55
    const-wide v6, -0x6b46fffffc05L

    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    invoke-static {v6, v7, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v6

    .line 64
    invoke-direct {v11, v6}, Lw9;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    const v6, 0x7f030006

    .line 68
    .line 69
    .line 70
    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v6

    .line 74
    iput-object v6, v11, Lw9;->b:Ljava/lang/CharSequence;

    .line 75
    .line 76
    const v6, 0x7f030005

    .line 77
    .line 78
    .line 79
    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v6

    .line 83
    iput-object v6, v11, Lw9;->c:Ljava/lang/CharSequence;

    .line 84
    .line 85
    invoke-static {}, Lb9;->i()Landroid/graphics/drawable/Icon;

    .line 86
    .line 87
    .line 88
    move-result-object v6

    .line 89
    iput-object v6, v11, Lw9;->d:Landroid/graphics/drawable/Icon;

    .line 90
    .line 91
    iput-object v0, v11, Lw9;->e:Landroid/app/PendingIntent;

    .line 92
    .line 93
    const/4 v6, -0x1

    .line 94
    iput v6, v11, Lw9;->f:I

    .line 95
    .line 96
    const v6, -0xb704f

    .line 97
    .line 98
    .line 99
    iput v6, v11, Lw9;->g:I

    .line 100
    .line 101
    const/4 v6, 0x0

    .line 102
    iput-boolean v6, v11, Lw9;->h:Z

    .line 103
    .line 104
    iput-boolean v4, v11, Lw9;->i:Z

    .line 105
    .line 106
    new-instance v6, Landroid/app/Notification$Action$Builder;

    .line 107
    .line 108
    const v7, 0x7f010002

    .line 109
    .line 110
    .line 111
    invoke-static {v3, v7}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 112
    .line 113
    .line 114
    move-result-object v7

    .line 115
    const v8, 0x7f03000e

    .line 116
    .line 117
    .line 118
    invoke-virtual {v3, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v8

    .line 122
    invoke-static {v3, v4, v2, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 123
    .line 124
    .line 125
    move-result-object v2

    .line 126
    invoke-direct {v6, v7, v8, v2}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v6}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    new-instance v4, Landroid/app/Notification$Action$Builder;

    .line 134
    .line 135
    const v5, 0x7f010003

    .line 136
    .line 137
    .line 138
    invoke-static {v3, v5}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 139
    .line 140
    .line 141
    move-result-object v5

    .line 142
    const v6, 0x7f03000f

    .line 143
    .line 144
    .line 145
    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v3

    .line 149
    invoke-direct {v4, v5, v3, v0}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 150
    .line 151
    .line 152
    invoke-virtual {v4}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 153
    .line 154
    .line 155
    move-result-object v0

    .line 156
    filled-new-array {v2, v0}, [Landroid/app/Notification$Action;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    iput-object v0, v11, Lw9;->k:[Landroid/app/Notification$Action;

    .line 161
    .line 162
    iget-object v0, v11, Lw9;->j:Landroid/os/Bundle;

    .line 163
    .line 164
    const-wide v2, -0x6b58fffffc05L

    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object v2

    .line 173
    const-wide v3, -0x6b6afffffc05L

    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object v3

    .line 182
    invoke-virtual {v0, v2, v3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    .line 184
    .line 185
    invoke-static {}, Lb9;->d()V

    .line 186
    .line 187
    .line 188
    sget-object v6, Lua;->g:Lc8;

    .line 189
    .line 190
    const-wide v2, -0x6b72fffffc05L

    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v7

    .line 199
    sget-object v8, Lb9;->a:Ljava/lang/String;

    .line 200
    .line 201
    const/4 v9, 0x0

    .line 202
    const/16 v10, 0x7d0

    .line 203
    .line 204
    invoke-virtual/range {v6 .. v11}, Lc8;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILw9;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    .line 206
    .line 207
    return-void

    .line 208
    :catchall_0
    move-exception v0

    .line 209
    const-wide v2, -0x6b7afffffc05L

    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v2

    .line 218
    const-wide v3, -0x6b89fffffc05L

    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    move-result-object v1

    .line 227
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 228
    .line 229
    .line 230
    return-void
.end method

.method public static o()V
    .locals 9

    .line 1
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    .line 4
    .line 5
    sget-object v2, Lb9;->f:Ljava/lang/String;

    .line 6
    .line 7
    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    const-wide v2, -0x6ad3fffffc05L

    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 20
    .line 21
    .line 22
    new-instance v2, Ls7;

    .line 23
    .line 24
    invoke-direct {v2}, Ls7;-><init>()V

    .line 25
    .line 26
    .line 27
    new-instance v8, Lw9;

    .line 28
    .line 29
    const-wide v3, -0x6adbfffffc05L

    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-direct {v8, v3}, Lw9;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    const v3, 0x7f030002

    .line 42
    .line 43
    .line 44
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    iput-object v3, v8, Lw9;->b:Ljava/lang/CharSequence;

    .line 49
    .line 50
    const v3, 0x7f030001

    .line 51
    .line 52
    .line 53
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    iput-object v3, v8, Lw9;->c:Ljava/lang/CharSequence;

    .line 58
    .line 59
    invoke-static {}, Lb9;->i()Landroid/graphics/drawable/Icon;

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    iput-object v3, v8, Lw9;->d:Landroid/graphics/drawable/Icon;

    .line 64
    .line 65
    const/4 v3, 0x1

    .line 66
    const/high16 v4, 0xc000000

    .line 67
    .line 68
    invoke-static {v2, v3, v0, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    iput-object v0, v8, Lw9;->e:Landroid/app/PendingIntent;

    .line 73
    .line 74
    const/4 v0, -0x1

    .line 75
    iput v0, v8, Lw9;->f:I

    .line 76
    .line 77
    const v0, -0xb704f

    .line 78
    .line 79
    .line 80
    iput v0, v8, Lw9;->g:I

    .line 81
    .line 82
    const/4 v0, 0x0

    .line 83
    iput-boolean v0, v8, Lw9;->h:Z

    .line 84
    .line 85
    iput-boolean v3, v8, Lw9;->i:Z

    .line 86
    .line 87
    iget-object v0, v8, Lw9;->j:Landroid/os/Bundle;

    .line 88
    .line 89
    const-wide v2, -0x6aeafffffc05L

    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v2

    .line 98
    const-wide v3, -0x6afcfffffc05L

    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v3

    .line 107
    invoke-virtual {v0, v2, v3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    invoke-static {}, Lb9;->d()V

    .line 111
    .line 112
    .line 113
    sget-object v3, Lua;->g:Lc8;

    .line 114
    .line 115
    const-wide v4, -0x6b04fffffc05L

    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v4

    .line 124
    sget-object v5, Lb9;->a:Ljava/lang/String;

    .line 125
    .line 126
    const/4 v6, 0x0

    .line 127
    const/16 v7, 0x7d0

    .line 128
    .line 129
    invoke-virtual/range {v3 .. v8}, Lc8;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILw9;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    .line 131
    .line 132
    return-void

    .line 133
    :catchall_0
    move-exception v0

    .line 134
    const-wide v2, -0x6b0cfffffc05L

    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v2

    .line 143
    const-wide v3, -0x6b1bfffffc05L

    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v1

    .line 152
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 153
    .line 154
    .line 155
    return-void
.end method

.method public static p(ILjava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lb9;->j(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    new-instance p1, Lq1;

    .line 6
    .line 7
    const/16 p2, 0xa

    .line 8
    .line 9
    invoke-direct {p1, p2}, Lq1;-><init>(B)V

    .line 10
    .line 11
    .line 12
    sget-object p2, Lb9;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 13
    .line 14
    invoke-virtual {p2, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    check-cast p0, Ljava/lang/Integer;

    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    return p0
.end method

.method public static q(Ljava/lang/String;ILandroid/os/IBinder;)Z
    .locals 3

    .line 1
    const-wide v0, -0x6f61fffffc05L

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
    invoke-static {p1, v0, p0}, Lb9;->j(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    sget-object p1, Lb9;->d:Ljava/lang/Object;

    .line 17
    .line 18
    monitor-enter p1

    .line 19
    :try_start_0
    sget-object v0, Lb9;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 20
    .line 21
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    check-cast v1, La9;

    .line 26
    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    iget-object v1, v1, La9;->a:Landroid/os/IBinder;

    .line 30
    .line 31
    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result p2

    .line 35
    if-nez p2, :cond_0

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    const/4 p0, 0x1

    .line 42
    monitor-exit p1

    .line 43
    return p0

    .line 44
    :catchall_0
    move-exception p0

    .line 45
    goto :goto_1

    .line 46
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 47
    monitor-exit p1

    .line 48
    return p0

    .line 49
    :goto_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    throw p0
.end method
