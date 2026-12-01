.class public final Lc3;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final synthetic a:B

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public final e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lk7;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-byte v0, p0, Lc3;->a:B

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lc3;->e:Ljava/lang/Object;

    .line 8
    .line 9
    new-instance p1, Ljava/util/HashMap;

    .line 10
    .line 11
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object p1, p0, Lc3;->b:Ljava/lang/Object;

    .line 15
    .line 16
    new-instance p1, Ljava/util/HashSet;

    .line 17
    .line 18
    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object p1, p0, Lc3;->c:Ljava/lang/Object;

    .line 22
    .line 23
    const/4 p1, 0x0

    .line 24
    iput-object p1, p0, Lc3;->d:Ljava/lang/Object;

    .line 25
    .line 26
    return-void
.end method

.method public constructor <init>(Lx2;Lf3;La3;Lb3;)V
    .locals 1

    const/4 v0, 0x0

    iput-byte v0, p0, Lc3;->a:B

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const-string v0, "colorScheme"

    invoke-static {p1, v0}, Lc5;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lc3;->b:Ljava/lang/Object;

    .line 29
    iput-object p2, p0, Lc3;->c:Ljava/lang/Object;

    .line 30
    iput-object p3, p0, Lc3;->d:Ljava/lang/Object;

    .line 31
    iput-object p4, p0, Lc3;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Lt4;Li0;)V
    .locals 12

    .line 1
    iget-object v0, p0, Lc3;->e:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lb3;

    .line 4
    .line 5
    iget-object v1, p0, Lc3;->b:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lx2;

    .line 8
    .line 9
    iget-object v2, v1, Lx2;->g:Lu2;

    .line 10
    .line 11
    iget-object v3, v1, Lx2;->g:Lu2;

    .line 12
    .line 13
    iget-object v4, v1, Lx2;->c:Ljava/util/List;

    .line 14
    .line 15
    invoke-virtual {p2, p1, v2, v4}, Li0;->c(Lt3;Lu2;Ljava/util/List;)Lt2;

    .line 16
    .line 17
    .line 18
    move-result-object p2

    .line 19
    iget-object v2, p1, Lt3;->K:Lr5;

    .line 20
    .line 21
    iget v2, v2, Lr5;->a:I

    .line 22
    .line 23
    if-lez v2, :cond_0

    .line 24
    .line 25
    iget-object v2, v0, Lb3;->a:Ljava/lang/String;

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const-string v2, ""

    .line 29
    .line 30
    :goto_0
    invoke-virtual {v1, v2, v4}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    sget-object v4, Lu2;->d:Lt2;

    .line 35
    .line 36
    iget-boolean v0, v0, Lb3;->b:Z

    .line 37
    .line 38
    invoke-virtual {p1, v0}, Lt3;->m(Z)Z

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    const/4 v5, 0x1

    .line 43
    new-array v6, v5, [Z

    .line 44
    .line 45
    const/4 v7, 0x0

    .line 46
    aput-boolean v0, v6, v7

    .line 47
    .line 48
    new-instance v0, Ljava/util/ArrayList;

    .line 49
    .line 50
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p1}, Lt3;->f()[Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v8

    .line 57
    invoke-static {v1, p1, v8, v6}, Lh3;->e(Lx2;Lt3;[Ljava/lang/String;[Z)[Lt2;

    .line 58
    .line 59
    .line 60
    move-result-object v9

    .line 61
    aget-object v10, v9, v7

    .line 62
    .line 63
    filled-new-array {v2, v4, v4, p2, v10}, [Lt2;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move p2, v5

    .line 71
    :goto_1
    array-length v2, v9

    .line 72
    if-ge p2, v2, :cond_1

    .line 73
    .line 74
    aget-object v2, v9, p2

    .line 75
    .line 76
    filled-new-array {v4, v4, v4, v4, v2}, [Lt2;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    add-int/lit8 p2, p2, 0x1

    .line 84
    .line 85
    goto :goto_1

    .line 86
    :cond_1
    move p2, v5

    .line 87
    :goto_2
    array-length v2, v8

    .line 88
    if-ge p2, v2, :cond_3

    .line 89
    .line 90
    new-instance v2, Lt2;

    .line 91
    .line 92
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 93
    .line 94
    .line 95
    aget-object v9, v8, p2

    .line 96
    .line 97
    invoke-direct {v2, v3, v9, v1}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {v2}, Lt2;->d()[Lt2;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    array-length v9, v2

    .line 105
    move v10, v7

    .line 106
    :goto_3
    if-ge v10, v9, :cond_2

    .line 107
    .line 108
    aget-object v11, v2, v10

    .line 109
    .line 110
    filled-new-array {v4, v4, v4, v4, v11}, [Lt2;

    .line 111
    .line 112
    .line 113
    move-result-object v11

    .line 114
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    add-int/lit8 v10, v10, 0x1

    .line 118
    .line 119
    goto :goto_3

    .line 120
    :cond_2
    add-int/lit8 p2, p2, 0x1

    .line 121
    .line 122
    goto :goto_2

    .line 123
    :cond_3
    aget-boolean p2, v6, v7

    .line 124
    .line 125
    if-eqz p2, :cond_4

    .line 126
    .line 127
    sget-object p2, Lu2;->d:Lt2;

    .line 128
    .line 129
    new-instance v2, Lt2;

    .line 130
    .line 131
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 132
    .line 133
    .line 134
    invoke-virtual {p1, v5}, Lt3;->c(Z)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object p1

    .line 138
    const-string v4, "  Default: "

    .line 139
    .line 140
    invoke-virtual {v4, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    move-result-object p1

    .line 144
    invoke-direct {v2, v3, p1, v1}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 145
    .line 146
    .line 147
    filled-new-array {p2, p2, p2, p2, v2}, [Lt2;

    .line 148
    .line 149
    .line 150
    move-result-object p1

    .line 151
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    .line 153
    .line 154
    :cond_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 155
    .line 156
    .line 157
    move-result p1

    .line 158
    new-array p1, p1, [[Lt2;

    .line 159
    .line 160
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    move-result-object p1

    .line 164
    check-cast p1, [[Lt2;

    .line 165
    .line 166
    array-length p2, p1

    .line 167
    :goto_4
    if-ge v7, p2, :cond_5

    .line 168
    .line 169
    aget-object v0, p1, v7

    .line 170
    .line 171
    iget-object v1, p0, Lc3;->c:Ljava/lang/Object;

    .line 172
    .line 173
    check-cast v1, Lf3;

    .line 174
    .line 175
    invoke-virtual {v1, v0}, Lf3;->b([Lt2;)V

    .line 176
    .line 177
    .line 178
    add-int/lit8 v7, v7, 0x1

    .line 179
    .line 180
    goto :goto_4

    .line 181
    :cond_5
    return-void
.end method

.method public b(Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 10

    .line 1
    iget-object v0, p0, Lc3;->e:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lk7;

    .line 4
    .line 5
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 6
    .line 7
    const v2, 0x4c2200

    .line 8
    .line 9
    .line 10
    const/4 v3, 0x0

    .line 11
    :try_start_0
    invoke-static {v2, v3, p1}, Lf5;->j(IILjava/lang/String;)Landroid/content/pm/PackageInfo;

    .line 12
    .line 13
    .line 14
    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 15
    goto :goto_0

    .line 16
    :catchall_0
    move-exception v2

    .line 17
    const-wide v4, -0x4c7ffffffc05L

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    new-instance v5, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    const-wide v6, -0x4c8efffffc05L

    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    invoke-static {v6, v7, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v6

    .line 37
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v5

    .line 47
    invoke-static {v4, v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 48
    .line 49
    .line 50
    const/4 v2, 0x0

    .line 51
    :goto_0
    if-nez v2, :cond_0

    .line 52
    .line 53
    iget-object p0, p0, Lc3;->c:Ljava/lang/Object;

    .line 54
    .line 55
    check-cast p0, Ljava/util/HashSet;

    .line 56
    .line 57
    invoke-virtual {p0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    return-void

    .line 61
    :cond_0
    iget-object v2, v0, Lk7;->x:Ljava/util/concurrent/ConcurrentHashMap;

    .line 62
    .line 63
    invoke-virtual {v2, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    :try_start_1
    invoke-static {}, Lm7;->e()Ljava/util/List;

    .line 67
    .line 68
    .line 69
    move-result-object v2

    .line 70
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 75
    .line 76
    .line 77
    move-result v4

    .line 78
    if-eqz v4, :cond_3

    .line 79
    .line 80
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v4

    .line 84
    check-cast v4, Landroid/content/pm/UserInfo;

    .line 85
    .line 86
    new-instance v5, Lr0;

    .line 87
    .line 88
    invoke-direct {v5}, Lr0;-><init>()V

    .line 89
    .line 90
    .line 91
    iput-object p1, v5, Lr0;->a:Ljava/lang/String;

    .line 92
    .line 93
    iget v4, v4, Landroid/content/pm/UserInfo;->id:I

    .line 94
    .line 95
    iput v4, v5, Lr0;->b:I

    .line 96
    .line 97
    iget-object v4, p0, Lc3;->b:Ljava/lang/Object;

    .line 98
    .line 99
    check-cast v4, Ljava/util/HashMap;

    .line 100
    .line 101
    new-instance v6, Landroid/util/Pair;

    .line 102
    .line 103
    iget v7, v5, Lr0;->b:I

    .line 104
    .line 105
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 106
    .line 107
    .line 108
    move-result-object v7

    .line 109
    invoke-direct {v6, p1, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 110
    .line 111
    .line 112
    new-instance v7, Lg7;

    .line 113
    .line 114
    invoke-direct {v7, p0, v5, v3}, Lg7;-><init>(Lc3;Lr0;B)V

    .line 115
    .line 116
    .line 117
    invoke-virtual {v4, v6, v7}, Ljava/util/HashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object v4

    .line 121
    check-cast v4, Ljava/util/List;

    .line 122
    .line 123
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 124
    .line 125
    .line 126
    move-result v5

    .line 127
    if-eqz v5, :cond_2

    .line 128
    .line 129
    goto :goto_1

    .line 130
    :cond_2
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 131
    .line 132
    .line 133
    move-result-object v4

    .line 134
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 135
    .line 136
    .line 137
    move-result v5

    .line 138
    if-eqz v5, :cond_1

    .line 139
    .line 140
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v5

    .line 144
    check-cast v5, Lh7;

    .line 145
    .line 146
    iget-object v6, v0, Lk7;->y:Ljava/util/concurrent/ConcurrentHashMap;

    .line 147
    .line 148
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 149
    .line 150
    const-wide v8, -0x4ca3fffffc05L

    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    invoke-static {v8, v9, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v8

    .line 159
    invoke-virtual {p2, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v8

    .line 163
    invoke-virtual {v7, v8}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 164
    .line 165
    .line 166
    move-result v7

    .line 167
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 168
    .line 169
    .line 170
    move-result-object v7

    .line 171
    invoke-virtual {v6, v5, v7}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 172
    .line 173
    .line 174
    goto :goto_2

    .line 175
    :catch_0
    move-exception p0

    .line 176
    const-wide p1, -0x4cbbfffffc05L

    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    invoke-static {p1, p2, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object p1

    .line 185
    const-wide v2, -0x4ccafffffc05L

    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object p2

    .line 194
    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 195
    .line 196
    .line 197
    :cond_3
    return-void
.end method

.method public c()V
    .locals 10

    .line 1
    iget-object v0, p0, Lc3;->e:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lk7;

    .line 4
    .line 5
    :try_start_0
    sget-object v1, Lua;->g:Lc8;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-virtual {v1}, Lc8;->d()Landroid/content/pm/ActivityInfo;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    iput-object v1, p0, Lc3;->d:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 14
    .line 15
    :catchall_0
    :cond_0
    iget-object v2, v0, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 16
    .line 17
    const-wide v3, -0x4cedfffffc05L

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 23
    .line 24
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    const-wide v4, -0x4cf9fffffc05L

    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    const-wide v5, -0x4d06fffffc05L

    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    invoke-static {v5, v6, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v5

    .line 46
    filled-new-array {v4, v5}, [Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    const/4 v8, 0x0

    .line 51
    const/4 v9, 0x0

    .line 52
    const/4 v5, 0x0

    .line 53
    const/4 v6, 0x0

    .line 54
    const/4 v7, 0x0

    .line 55
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 56
    .line 57
    .line 58
    move-result-object v2

    .line 59
    const-wide v3, -0x4d0bfffffc05L

    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    :try_start_1
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 69
    .line 70
    .line 71
    move-result v3

    .line 72
    const-wide v4, -0x4d18fffffc05L

    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v4

    .line 81
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 82
    .line 83
    .line 84
    move-result v4

    .line 85
    :cond_1
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    .line 86
    .line 87
    .line 88
    move-result v5

    .line 89
    if-eqz v5, :cond_2

    .line 90
    .line 91
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v5

    .line 95
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getBlob(I)[B

    .line 96
    .line 97
    .line 98
    move-result-object v6

    .line 99
    invoke-static {v6}, Lab;->b([B)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v6

    .line 103
    instance-of v7, v6, Ljava/util/HashMap;

    .line 104
    .line 105
    if-eqz v7, :cond_1

    .line 106
    .line 107
    check-cast v6, Ljava/util/HashMap;

    .line 108
    .line 109
    invoke-virtual {p0, v5, v6}, Lc3;->b(Ljava/lang/String;Ljava/util/HashMap;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 110
    .line 111
    .line 112
    goto :goto_0

    .line 113
    :catchall_1
    move-exception v0

    .line 114
    move-object p0, v0

    .line 115
    goto :goto_1

    .line 116
    :cond_2
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 117
    .line 118
    .line 119
    invoke-static {}, Lf5;->s()Z

    .line 120
    .line 121
    .line 122
    move-result v2

    .line 123
    if-eqz v2, :cond_3

    .line 124
    .line 125
    iget-object p0, p0, Lc3;->c:Ljava/lang/Object;

    .line 126
    .line 127
    check-cast p0, Ljava/util/HashSet;

    .line 128
    .line 129
    new-instance v1, Le6;

    .line 130
    .line 131
    const/4 v2, 0x2

    .line 132
    invoke-direct {v1, v2}, Le6;-><init>(B)V

    .line 133
    .line 134
    .line 135
    invoke-interface {p0, v1}, Ljava/lang/Iterable;->forEach(Ljava/util/function/Consumer;)V

    .line 136
    .line 137
    .line 138
    iget-object p0, v0, Lk7;->x:Ljava/util/concurrent/ConcurrentHashMap;

    .line 139
    .line 140
    new-instance v0, Lf7;

    .line 141
    .line 142
    const/4 v1, 0x0

    .line 143
    invoke-direct {v0, v1}, Lf7;-><init>(B)V

    .line 144
    .line 145
    .line 146
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 147
    .line 148
    .line 149
    return-void

    .line 150
    :cond_3
    const-wide v2, -0x4c46fffffc05L

    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object p0

    .line 159
    const-wide v2, -0x4c55fffffc05L

    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v1

    .line 168
    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    .line 170
    .line 171
    invoke-virtual {v0}, Lk7;->d()V

    .line 172
    .line 173
    .line 174
    return-void

    .line 175
    :goto_1
    if-eqz v2, :cond_4

    .line 176
    .line 177
    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 178
    .line 179
    .line 180
    goto :goto_2

    .line 181
    :catchall_2
    move-exception v0

    .line 182
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 183
    .line 184
    .line 185
    :cond_4
    :goto_2
    throw p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 1
    iget-byte v0, p0, Lc3;->a:B

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0

    .line 11
    :pswitch_0
    iget-object p0, p0, Lc3;->c:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Lf3;

    .line 14
    .line 15
    invoke-virtual {p0}, Lf3;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0

    .line 20
    nop

    .line 21
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
