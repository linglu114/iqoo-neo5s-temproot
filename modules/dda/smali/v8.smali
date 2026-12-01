.class public final Lv8;
.super Lb8;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static d:Landroid/content/Intent;

.field public static final e:Ljava/lang/Object;

.field public static final f:Ljava/util/LinkedHashSet;

.field public static g:J

.field public static h:J

.field public static i:I


# instance fields
.field public b:Lu8;

.field public c:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lv8;->e:Ljava/lang/Object;

    .line 7
    .line 8
    new-instance v0, Ljava/util/LinkedHashSet;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lv8;->f:Ljava/util/LinkedHashSet;

    .line 14
    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v0

    .line 19
    sput-wide v0, Lv8;->h:J

    .line 20
    .line 21
    sput-wide v0, Lv8;->g:J

    .line 22
    .line 23
    const/4 v0, -0x1

    .line 24
    sput v0, Lv8;->i:I

    .line 25
    .line 26
    return-void
.end method

.method public static o(Ljava/lang/String;ILjava/lang/Boolean;Lorg/lsposed/lspd/models/ModuleInfo;)V
    .locals 9

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    sput-wide v0, Lv8;->h:J

    .line 6
    .line 7
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-eqz v2, :cond_0

    .line 12
    .line 13
    sput-wide v0, Lv8;->g:J

    .line 14
    .line 15
    :cond_0
    const/4 v1, 0x0

    .line 16
    if-nez p3, :cond_1

    .line 17
    .line 18
    move-object v6, v1

    .line 19
    goto :goto_0

    .line 20
    :cond_1
    new-instance v0, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 21
    .line 22
    invoke-direct {v0, p3}, Lorg/lsposed/lspd/models/ModuleInfo;-><init>(Lorg/lsposed/lspd/models/ModuleInfo;)V

    .line 23
    .line 24
    .line 25
    move-object v6, v0

    .line 26
    :goto_0
    if-eqz v6, :cond_2

    .line 27
    .line 28
    invoke-static {v6}, Lv8;->t(Lorg/lsposed/lspd/models/ModuleInfo;)V

    .line 29
    .line 30
    .line 31
    :cond_2
    sget-object p3, Lv8;->e:Ljava/lang/Object;

    .line 32
    .line 33
    monitor-enter p3

    .line 34
    :try_start_0
    new-instance v0, Ljava/util/LinkedList;

    .line 35
    .line 36
    sget-object v2, Lv8;->f:Ljava/util/LinkedHashSet;

    .line 37
    .line 38
    invoke-direct {v0, v2}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    .line 39
    .line 40
    .line 41
    monitor-exit p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 42
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 43
    .line 44
    .line 45
    move-result-object p3

    .line 46
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    if-eqz v0, :cond_6

    .line 51
    .line 52
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    check-cast v0, Ls8;

    .line 57
    .line 58
    :try_start_1
    iget-object v2, v0, Ls8;->b:La8;

    .line 59
    .line 60
    const/4 v0, 0x1

    .line 61
    if-eqz p0, :cond_5

    .line 62
    .line 63
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 64
    .line 65
    const-wide v4, -0x54b8fffffc05L

    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    const-wide v4, -0x54c7fffffc05L

    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    const-wide v4, -0x54d0fffffc05L

    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    const-wide v4, -0x54d2fffffc05L

    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 98
    .line 99
    .line 100
    move-result v3

    .line 101
    if-eqz v3, :cond_4

    .line 102
    .line 103
    const/4 v3, -0x1

    .line 104
    if-ne p1, v3, :cond_3

    .line 105
    .line 106
    :goto_2
    move v5, v0

    .line 107
    goto :goto_3

    .line 108
    :cond_3
    const/4 v0, 0x0

    .line 109
    goto :goto_2

    .line 110
    :goto_3
    sget-wide v7, Lv8;->g:J
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 111
    .line 112
    move-object v3, p0

    .line 113
    move v4, p1

    .line 114
    :try_start_2
    invoke-virtual/range {v2 .. v8}, La8;->b(Ljava/lang/String;IZLorg/lsposed/lspd/models/ModuleInfo;J)V

    .line 115
    .line 116
    .line 117
    goto/16 :goto_6

    .line 118
    .line 119
    :catch_0
    move-exception v0

    .line 120
    :goto_4
    move-object p0, v0

    .line 121
    goto/16 :goto_5

    .line 122
    .line 123
    :catch_1
    move-exception v0

    .line 124
    move-object v3, p0

    .line 125
    move v4, p1

    .line 126
    goto :goto_4

    .line 127
    :cond_4
    move-object v3, p0

    .line 128
    move v4, p1

    .line 129
    sget-wide p0, Lv8;->h:J

    .line 130
    .line 131
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 132
    .line 133
    .line 134
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 135
    .line 136
    .line 137
    move-result-object v5
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    .line 138
    :try_start_3
    const-string v7, "org.lsposed.lspd.ILSPManagerDispatchService"

    .line 139
    .line 140
    invoke-virtual {v5, v7}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    invoke-virtual {v5, p0, p1}, Landroid/os/Parcel;->writeLong(J)V

    .line 144
    .line 145
    .line 146
    iget-object p0, v2, La8;->a:Landroid/os/IBinder;

    .line 147
    .line 148
    const/4 p1, 0x4

    .line 149
    invoke-interface {p0, p1, v5, v1, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 150
    .line 151
    .line 152
    :try_start_4
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 153
    .line 154
    .line 155
    goto :goto_6

    .line 156
    :catchall_0
    move-exception v0

    .line 157
    move-object p0, v0

    .line 158
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 159
    .line 160
    .line 161
    throw p0

    .line 162
    :cond_5
    move-object v3, p0

    .line 163
    move v4, p1

    .line 164
    sget-object p0, Lab;->a:[Ljava/lang/String;

    .line 165
    .line 166
    const-wide v7, -0x5506fffffc05L

    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    invoke-static {v7, v8, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 172
    .line 173
    .line 174
    const-wide v7, -0x5515fffffc05L

    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    invoke-static {v7, v8, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    const-wide v7, -0x551bfffffc05L

    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    invoke-static {v7, v8, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    sget-wide p0, Lv8;->g:J

    .line 191
    .line 192
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 193
    .line 194
    .line 195
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 196
    .line 197
    .line 198
    move-result-object v5
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_0

    .line 199
    :try_start_5
    const-string v7, "org.lsposed.lspd.ILSPManagerDispatchService"

    .line 200
    .line 201
    invoke-virtual {v5, v7}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 202
    .line 203
    .line 204
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 205
    .line 206
    .line 207
    invoke-virtual {v5, p0, p1}, Landroid/os/Parcel;->writeLong(J)V

    .line 208
    .line 209
    .line 210
    iget-object p0, v2, La8;->a:Landroid/os/IBinder;

    .line 211
    .line 212
    const/4 p1, 0x3

    .line 213
    invoke-interface {p0, p1, v5, v1, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 214
    .line 215
    .line 216
    :try_start_6
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 217
    .line 218
    .line 219
    goto :goto_6

    .line 220
    :catchall_1
    move-exception v0

    .line 221
    move-object p0, v0

    .line 222
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 223
    .line 224
    .line 225
    throw p0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_6} :catch_0

    .line 226
    :goto_5
    sget-object p1, Lab;->a:[Ljava/lang/String;

    .line 227
    .line 228
    const-wide v7, -0x553cfffffc05L

    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    invoke-static {v7, v8, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 234
    .line 235
    .line 236
    move-result-object v0

    .line 237
    const-wide v7, -0x554bfffffc05L

    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    invoke-static {v7, v8, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 243
    .line 244
    .line 245
    move-result-object p1

    .line 246
    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 247
    .line 248
    .line 249
    :goto_6
    move-object p0, v3

    .line 250
    move p1, v4

    .line 251
    goto/16 :goto_1

    .line 252
    .line 253
    :cond_6
    return-void

    .line 254
    :catchall_2
    move-exception v0

    .line 255
    move-object p0, v0

    .line 256
    :try_start_7
    monitor-exit p3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 257
    throw p0
.end method

.method public static p(Ljava/lang/String;)V
    .locals 8

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    sget-object v2, Lv8;->e:Ljava/lang/Object;

    .line 6
    .line 7
    monitor-enter v2

    .line 8
    :try_start_0
    new-instance v3, Ljava/util/LinkedList;

    .line 9
    .line 10
    sget-object v4, Lv8;->f:Ljava/util/LinkedHashSet;

    .line 11
    .line 12
    invoke-direct {v3, v4}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    .line 13
    .line 14
    .line 15
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 16
    invoke-virtual {v3}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    if-eqz v3, :cond_0

    .line 25
    .line 26
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    check-cast v3, Ls8;

    .line 31
    .line 32
    :try_start_1
    iget-object v3, v3, Ls8;->b:La8;

    .line 33
    .line 34
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 38
    .line 39
    .line 40
    move-result-object v4
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 41
    :try_start_2
    const-string v5, "org.lsposed.lspd.ILSPManagerDispatchService"

    .line 42
    .line 43
    invoke-virtual {v4, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v4, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v4, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 50
    .line 51
    .line 52
    iget-object v3, v3, La8;->a:Landroid/os/IBinder;

    .line 53
    .line 54
    const/4 v5, 0x0

    .line 55
    const/4 v6, 0x1

    .line 56
    const/4 v7, 0x5

    .line 57
    invoke-interface {v3, v7, v4, v5, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 58
    .line 59
    .line 60
    :try_start_3
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 61
    .line 62
    .line 63
    goto :goto_0

    .line 64
    :catchall_0
    move-exception v3

    .line 65
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 66
    .line 67
    .line 68
    throw v3
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 69
    :catch_0
    move-exception v3

    .line 70
    sget-object v4, Lab;->a:[Ljava/lang/String;

    .line 71
    .line 72
    const-wide v5, -0x5568fffffc05L

    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    invoke-static {v5, v6, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v5

    .line 81
    const-wide v6, -0x5577fffffc05L

    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    invoke-static {v6, v7, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v4

    .line 90
    invoke-static {v5, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 91
    .line 92
    .line 93
    goto :goto_0

    .line 94
    :cond_0
    return-void

    .line 95
    :catchall_1
    move-exception p0

    .line 96
    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 97
    throw p0
.end method

.method public static q()V
    .locals 6

    .line 1
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    const-wide v1, -0x55dcfffffc05L

    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    :try_start_0
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    const/4 v2, 0x0

    .line 13
    invoke-static {v2, v2, v1}, Lf5;->j(IILjava/lang/String;)Landroid/content/pm/PackageInfo;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    if-eqz v1, :cond_1

    .line 18
    .line 19
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 20
    .line 21
    if-eqz v2, :cond_0

    .line 22
    .line 23
    new-instance v2, Ljava/io/File;

    .line 24
    .line 25
    new-instance v3, Ljava/lang/StringBuilder;

    .line 26
    .line 27
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 28
    .line 29
    .line 30
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 31
    .line 32
    invoke-static {v1}, Lv7;->f(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    const-wide v4, -0x55eefffffc05L

    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    goto :goto_0

    .line 59
    :catchall_0
    move-exception v1

    .line 60
    goto :goto_1

    .line 61
    :cond_0
    const/4 v2, 0x0

    .line 62
    :goto_0
    if-eqz v2, :cond_1

    .line 63
    .line 64
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 65
    .line 66
    .line 67
    invoke-static {v2}, Lv8;->r(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    .line 69
    .line 70
    :cond_1
    return-void

    .line 71
    :goto_1
    const-wide v2, -0x55f5fffffc05L

    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    const-wide v3, -0x5604fffffc05L

    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    invoke-static {v2, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 90
    .line 91
    .line 92
    return-void
.end method

.method public static r(Ljava/io/File;)V
    .locals 6

    .line 1
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    goto :goto_2

    .line 8
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    const-wide v1, -0x55a1fffffc05L

    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 18
    .line 19
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-static {v0, v1}, Landroid/os/SELinux;->setFileContext(Ljava/lang/String;Ljava/lang/String;)Z

    .line 24
    .line 25
    .line 26
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    const/16 v1, 0x7d0

    .line 31
    .line 32
    invoke-static {v0, v1, v1}, Landroid/system/Os;->chown(Ljava/lang/String;II)V
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :catch_0
    move-exception v0

    .line 37
    const-wide v1, -0x55bcfffffc05L

    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    const-wide v4, -0x55cbfffffc05L

    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 56
    .line 57
    .line 58
    :goto_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    .line 59
    .line 60
    .line 61
    move-result v0

    .line 62
    if-eqz v0, :cond_1

    .line 63
    .line 64
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    array-length v0, p0

    .line 69
    const/4 v1, 0x0

    .line 70
    :goto_1
    if-ge v1, v0, :cond_1

    .line 71
    .line 72
    aget-object v2, p0, v1

    .line 73
    .line 74
    invoke-static {v2}, Lv8;->r(Ljava/io/File;)V

    .line 75
    .line 76
    .line 77
    add-int/lit8 v1, v1, 0x1

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_1
    :goto_2
    return-void
.end method

.method public static s(Landroid/net/Uri;)V
    .locals 9

    .line 1
    sget-object v0, Lv8;->d:Landroid/content/Intent;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 6
    .line 7
    if-eqz v0, :cond_3

    .line 8
    .line 9
    const-wide v4, -0x53f0fffffc05L

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    sget-object v4, Lv8;->d:Landroid/content/Intent;

    .line 19
    .line 20
    invoke-virtual {v4}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    const/4 v4, -0x1

    .line 29
    if-eqz v0, :cond_0

    .line 30
    .line 31
    invoke-static {v2}, Lk7;->t(Z)Lk7;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    iget v0, v0, Lk7;->j:I

    .line 36
    .line 37
    if-eq v0, v4, :cond_1

    .line 38
    .line 39
    :cond_0
    const-wide v5, -0x5404fffffc05L

    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    invoke-static {v5, v6, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    sget-object v5, Lv8;->d:Landroid/content/Intent;

    .line 49
    .line 50
    invoke-virtual {v5}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v5

    .line 54
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-eqz v0, :cond_2

    .line 59
    .line 60
    invoke-static {v2}, Lk7;->t(Z)Lk7;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    iget v0, v0, Lk7;->j:I

    .line 65
    .line 66
    if-eq v0, v4, :cond_2

    .line 67
    .line 68
    :cond_1
    const/4 v0, 0x0

    .line 69
    sput-object v0, Lv8;->d:Landroid/content/Intent;

    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_2
    sget-object v0, Lv8;->d:Landroid/content/Intent;

    .line 73
    .line 74
    goto/16 :goto_6

    .line 75
    .line 76
    :cond_3
    :goto_0
    const-wide v4, -0x5416fffffc05L

    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    :try_start_0
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    invoke-static {v0}, Lf5;->i(Ljava/lang/String;)Landroid/content/Intent;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    if-nez v0, :cond_4

    .line 90
    .line 91
    const-wide v4, -0x542afffffc05L

    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    invoke-static {v0}, Lf5;->i(Ljava/lang/String;)Landroid/content/Intent;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    goto :goto_1

    .line 105
    :catch_0
    move-exception v0

    .line 106
    goto/16 :goto_4

    .line 107
    .line 108
    :cond_4
    :goto_1
    if-nez v0, :cond_6

    .line 109
    .line 110
    const-wide v4, -0x543cfffffc05L

    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v4

    .line 119
    invoke-static {v2, v1, v4}, Lf5;->j(IILjava/lang/String;)Landroid/content/pm/PackageInfo;

    .line 120
    .line 121
    .line 122
    move-result-object v2

    .line 123
    if-eqz v2, :cond_6

    .line 124
    .line 125
    iget-object v2, v2, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    .line 126
    .line 127
    if-eqz v2, :cond_6

    .line 128
    .line 129
    array-length v4, v2

    .line 130
    move v5, v1

    .line 131
    :goto_2
    if-ge v5, v4, :cond_6

    .line 132
    .line 133
    aget-object v6, v2, v5

    .line 134
    .line 135
    iget-object v7, v6, Landroid/content/pm/ActivityInfo;->processName:Ljava/lang/String;

    .line 136
    .line 137
    iget-object v8, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 138
    .line 139
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    move-result v7

    .line 143
    if-eqz v7, :cond_5

    .line 144
    .line 145
    new-instance v0, Landroid/content/Intent;

    .line 146
    .line 147
    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 148
    .line 149
    .line 150
    new-instance v2, Landroid/content/ComponentName;

    .line 151
    .line 152
    iget-object v4, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 153
    .line 154
    iget-object v5, v6, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 155
    .line 156
    invoke-direct {v2, v4, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    .line 158
    .line 159
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 160
    .line 161
    .line 162
    const-wide v4, -0x544efffffc05L

    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v2

    .line 171
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 172
    .line 173
    .line 174
    const-wide v4, -0x5469fffffc05L

    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object v2

    .line 183
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 184
    .line 185
    .line 186
    goto :goto_3

    .line 187
    :cond_5
    add-int/lit8 v5, v5, 0x1

    .line 188
    .line 189
    goto :goto_2

    .line 190
    :cond_6
    :goto_3
    if-eqz v0, :cond_8

    .line 191
    .line 192
    invoke-virtual {v0}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    .line 193
    .line 194
    .line 195
    move-result-object v2

    .line 196
    if-eqz v2, :cond_7

    .line 197
    .line 198
    invoke-virtual {v0}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    .line 199
    .line 200
    .line 201
    move-result-object v2

    .line 202
    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 203
    .line 204
    .line 205
    :cond_7
    const-wide v4, -0x547bfffffc05L

    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object v2

    .line 214
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 215
    .line 216
    .line 217
    new-instance v2, Landroid/content/Intent;

    .line 218
    .line 219
    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 220
    .line 221
    .line 222
    sput-object v2, Lv8;->d:Landroid/content/Intent;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 223
    .line 224
    goto :goto_5

    .line 225
    :goto_4
    const-wide v4, -0x549efffffc05L

    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object v2

    .line 234
    const-wide v4, -0x54adfffffc05L

    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object v3

    .line 243
    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 244
    .line 245
    .line 246
    :cond_8
    :goto_5
    sget-object v0, Lv8;->d:Landroid/content/Intent;

    .line 247
    .line 248
    :goto_6
    if-nez v0, :cond_9

    .line 249
    .line 250
    return-void

    .line 251
    :cond_9
    new-instance v2, Landroid/content/Intent;

    .line 252
    .line 253
    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 254
    .line 255
    .line 256
    invoke-virtual {v2, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 257
    .line 258
    .line 259
    sget-object p0, Lua;->d:Lv8;

    .line 260
    .line 261
    invoke-virtual {p0, v2, v1}, Lv8;->w(Landroid/content/Intent;Z)V

    .line 262
    .line 263
    .line 264
    return-void
.end method

.method public static t(Lorg/lsposed/lspd/models/ModuleInfo;)V
    .locals 14

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->i:Z

    .line 3
    .line 4
    iget-object v1, p0, Lorg/lsposed/lspd/models/ModuleInfo;->h:Landroid/util/SparseBooleanArray;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/lsposed/lspd/models/ModuleInfo;->a()Z

    .line 7
    .line 8
    .line 9
    move-result v2

    .line 10
    if-eqz v2, :cond_a

    .line 11
    .line 12
    iget-object v2, p0, Lorg/lsposed/lspd/models/ModuleInfo;->j:Landroid/content/pm/PackageInfo;

    .line 13
    .line 14
    if-eqz v2, :cond_a

    .line 15
    .line 16
    iget-object v2, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 17
    .line 18
    if-nez v2, :cond_0

    .line 19
    .line 20
    goto/16 :goto_8

    .line 21
    .line 22
    :cond_0
    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    .line 23
    .line 24
    if-nez v2, :cond_1

    .line 25
    .line 26
    goto/16 :goto_8

    .line 27
    .line 28
    :cond_1
    const-wide v3, -0x5906fffffc05L

    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    sget-object v5, Lab;->a:[Ljava/lang/String;

    .line 34
    .line 35
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    const/4 v4, -0x1

    .line 40
    invoke-virtual {v2, v3, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    .line 41
    .line 42
    .line 43
    move-result v3

    .line 44
    const/16 v4, 0x5c

    .line 45
    .line 46
    if-gt v3, v4, :cond_2

    .line 47
    .line 48
    const-wide v3, -0x5917fffffc05L

    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    invoke-virtual {v2, v3}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 58
    .line 59
    .line 60
    move-result v2

    .line 61
    if-nez v2, :cond_2

    .line 62
    .line 63
    goto/16 :goto_8

    .line 64
    .line 65
    :cond_2
    const/4 v2, 0x1

    .line 66
    invoke-static {v2}, Lk7;->t(Z)Lk7;

    .line 67
    .line 68
    .line 69
    move-result-object v3

    .line 70
    :goto_0
    invoke-virtual {v1}, Landroid/util/SparseBooleanArray;->size()I

    .line 71
    .line 72
    .line 73
    move-result v4

    .line 74
    if-ge v0, v4, :cond_a

    .line 75
    .line 76
    invoke-virtual {v1, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    .line 77
    .line 78
    .line 79
    move-result v4

    .line 80
    iget-object v6, p0, Lorg/lsposed/lspd/models/ModuleInfo;->a:Ljava/lang/String;

    .line 81
    .line 82
    iget-object v7, v3, Lk7;->i:Ljava/nio/file/Path;

    .line 83
    .line 84
    if-nez v7, :cond_3

    .line 85
    .line 86
    goto/16 :goto_7

    .line 87
    .line 88
    :cond_3
    new-instance v8, Ljava/lang/StringBuilder;

    .line 89
    .line 90
    const-wide v9, -0x2228fffffc05L

    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    invoke-static {v9, v10, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v9

    .line 99
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    if-nez v4, :cond_4

    .line 103
    .line 104
    const-wide v9, -0x222efffffc05L

    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    invoke-static {v9, v10, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v4

    .line 113
    goto :goto_1

    .line 114
    :cond_4
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v4

    .line 118
    :goto_1
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v4

    .line 125
    invoke-interface {v7, v4}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 126
    .line 127
    .line 128
    move-result-object v4

    .line 129
    invoke-interface {v4, v6}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 130
    .line 131
    .line 132
    move-result-object v4

    .line 133
    sget-object v6, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    .line 134
    .line 135
    filled-new-array {v6}, [Ljava/nio/file/LinkOption;

    .line 136
    .line 137
    .line 138
    move-result-object v6

    .line 139
    invoke-static {v4, v6}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    .line 140
    .line 141
    .line 142
    move-result v6

    .line 143
    if-nez v6, :cond_5

    .line 144
    .line 145
    goto/16 :goto_7

    .line 146
    .line 147
    :cond_5
    const-wide v6, -0x222ffffffc05L

    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    :try_start_0
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v6

    .line 156
    invoke-static {v4, v6}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;Ljava/lang/String;)Ljava/nio/file/DirectoryStream;

    .line 157
    .line 158
    .line 159
    move-result-object v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 160
    :try_start_1
    invoke-interface {v6}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    .line 161
    .line 162
    .line 163
    move-result-object v7

    .line 164
    :cond_6
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 165
    .line 166
    .line 167
    move-result v8

    .line 168
    if-eqz v8, :cond_8

    .line 169
    .line 170
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    move-result-object v8

    .line 174
    check-cast v8, Ljava/nio/file/Path;

    .line 175
    .line 176
    sget-object v9, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    .line 177
    .line 178
    filled-new-array {v9}, [Ljava/nio/file/LinkOption;

    .line 179
    .line 180
    .line 181
    move-result-object v10

    .line 182
    invoke-static {v8, v10}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    .line 183
    .line 184
    .line 185
    move-result v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 186
    if-nez v10, :cond_7

    .line 187
    .line 188
    goto :goto_2

    .line 189
    :cond_7
    :try_start_2
    filled-new-array {v9}, [Ljava/nio/file/LinkOption;

    .line 190
    .line 191
    .line 192
    move-result-object v9

    .line 193
    invoke-static {v8, v9}, Ljava/nio/file/Files;->getPosixFilePermissions(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/util/Set;

    .line 194
    .line 195
    .line 196
    move-result-object v9

    .line 197
    sget-object v10, Ljava/nio/file/attribute/PosixFilePermission;->OTHERS_READ:Ljava/nio/file/attribute/PosixFilePermission;

    .line 198
    .line 199
    invoke-interface {v9, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 200
    .line 201
    .line 202
    move-result v8
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 203
    if-eqz v8, :cond_6

    .line 204
    .line 205
    :try_start_3
    invoke-interface {v6}, Ljava/io/Closeable;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 206
    .line 207
    .line 208
    iput-boolean v2, p0, Lorg/lsposed/lspd/models/ModuleInfo;->i:Z

    .line 209
    .line 210
    return-void

    .line 211
    :catch_0
    move-exception v6

    .line 212
    goto :goto_6

    .line 213
    :catchall_0
    move-exception v7

    .line 214
    goto :goto_4

    .line 215
    :catch_1
    move-exception v9

    .line 216
    goto :goto_3

    .line 217
    :catch_2
    move-exception v9

    .line 218
    :goto_3
    const-wide v10, -0x2235fffffc05L

    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    :try_start_4
    invoke-static {v10, v11, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    move-result-object v10

    .line 227
    new-instance v11, Ljava/lang/StringBuilder;

    .line 228
    .line 229
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 230
    .line 231
    .line 232
    const-wide v12, -0x2244fffffc05L

    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    invoke-static {v12, v13, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 238
    .line 239
    .line 240
    move-result-object v12

    .line 241
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    .line 243
    .line 244
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 245
    .line 246
    .line 247
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 248
    .line 249
    .line 250
    move-result-object v8

    .line 251
    invoke-static {v10, v8, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 252
    .line 253
    .line 254
    goto :goto_2

    .line 255
    :cond_8
    :try_start_5
    invoke-interface {v6}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 256
    .line 257
    .line 258
    goto :goto_7

    .line 259
    :goto_4
    if-eqz v6, :cond_9

    .line 260
    .line 261
    :try_start_6
    invoke-interface {v6}, Ljava/io/Closeable;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 262
    .line 263
    .line 264
    goto :goto_5

    .line 265
    :catchall_1
    move-exception v6

    .line 266
    :try_start_7
    invoke-virtual {v7, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 267
    .line 268
    .line 269
    :cond_9
    :goto_5
    throw v7
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0

    .line 270
    :goto_6
    const-wide v7, -0x2276fffffc05L

    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    invoke-static {v7, v8, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 276
    .line 277
    .line 278
    move-result-object v7

    .line 279
    new-instance v8, Ljava/lang/StringBuilder;

    .line 280
    .line 281
    const-wide v9, -0x2285fffffc05L

    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    invoke-static {v9, v10, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 287
    .line 288
    .line 289
    move-result-object v9

    .line 290
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 291
    .line 292
    .line 293
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 294
    .line 295
    .line 296
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v4

    .line 300
    invoke-static {v7, v4, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 301
    .line 302
    .line 303
    :goto_7
    add-int/lit8 v0, v0, 0x1

    .line 304
    .line 305
    goto/16 :goto_0

    .line 306
    .line 307
    :cond_a
    :goto_8
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)V
    .locals 5

    .line 1
    new-instance p0, Ljava/lang/ProcessBuilder;

    .line 2
    .line 3
    const-wide v0, -0x5883fffffc05L

    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const-wide v3, -0x588afffffc05L

    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    filled-new-array {v0, v1, p1}, [Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-direct {p0, p1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    new-instance p1, Ljava/io/File;

    .line 31
    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    const-wide v3, -0x589bfffffc05L

    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFd()I

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    invoke-static {p1}, Ljava/lang/ProcessBuilder$Redirect;->appendTo(Ljava/io/File;)Ljava/lang/ProcessBuilder$Redirect;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    invoke-virtual {p0, v0}, Ljava/lang/ProcessBuilder;->redirectOutput(Ljava/lang/ProcessBuilder$Redirect;)Ljava/lang/ProcessBuilder;

    .line 65
    .line 66
    .line 67
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    .line 68
    .line 69
    const/4 v1, 0x1

    .line 70
    invoke-direct {v0, p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 71
    .line 72
    .line 73
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 78
    .line 79
    const-wide/16 v3, 0xa

    .line 80
    .line 81
    invoke-virtual {p0, v3, v4, p1}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    .line 82
    .line 83
    .line 84
    move-result p1

    .line 85
    if-eqz p1, :cond_1

    .line 86
    .line 87
    invoke-virtual {p0}, Ljava/lang/Process;->exitValue()I

    .line 88
    .line 89
    .line 90
    move-result p0

    .line 91
    if-nez p0, :cond_0

    .line 92
    .line 93
    const-wide p0, -0x58aafffffc05L

    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    invoke-static {p0, p1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    .line 103
    .line 104
    .line 105
    move-result-object p0

    .line 106
    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 107
    .line 108
    .line 109
    const-wide/16 p0, 0x1388

    .line 110
    .line 111
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V

    .line 112
    .line 113
    .line 114
    invoke-static {}, Lc5;->o()V

    .line 115
    .line 116
    .line 117
    goto :goto_0

    .line 118
    :catchall_0
    move-exception p0

    .line 119
    goto :goto_1

    .line 120
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    .line 121
    .line 122
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 123
    .line 124
    .line 125
    const-wide v3, -0x58bdfffffc05L

    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object v1

    .line 134
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 138
    .line 139
    .line 140
    const-wide v3, -0x58d8fffffc05L

    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 161
    .line 162
    .line 163
    goto :goto_0

    .line 164
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Process;->destroy()V

    .line 165
    .line 166
    .line 167
    const-wide p0, -0x58dafffffc05L

    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    invoke-static {p0, p1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object p0

    .line 176
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    .line 177
    .line 178
    .line 179
    move-result-object p0

    .line 180
    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 181
    .line 182
    .line 183
    :goto_0
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 184
    .line 185
    .line 186
    :try_start_3
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 187
    .line 188
    .line 189
    return-void

    .line 190
    :catch_0
    move-exception p0

    .line 191
    goto :goto_5

    .line 192
    :catch_1
    move-exception p0

    .line 193
    goto :goto_5

    .line 194
    :catch_2
    move-exception p0

    .line 195
    goto :goto_5

    .line 196
    :catchall_1
    move-exception p0

    .line 197
    goto :goto_3

    .line 198
    :goto_1
    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 199
    .line 200
    .line 201
    goto :goto_2

    .line 202
    :catchall_2
    move-exception p1

    .line 203
    :try_start_5
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 204
    .line 205
    .line 206
    :goto_2
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 207
    :goto_3
    :try_start_6
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 208
    .line 209
    .line 210
    goto :goto_4

    .line 211
    :catchall_3
    move-exception p1

    .line 212
    :try_start_7
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 213
    .line 214
    .line 215
    :goto_4
    throw p0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_7} :catch_0

    .line 216
    :goto_5
    const-wide p1, -0x58ecfffffc05L

    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    invoke-static {p1, p2, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 222
    .line 223
    .line 224
    move-result-object p1

    .line 225
    const-wide v0, -0x58fbfffffc05L

    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object p2

    .line 234
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 235
    .line 236
    .line 237
    return-void
.end method

.method public final d(Landroid/os/ParcelFileDescriptor;)V
    .locals 8

    .line 1
    sget-object p0, Ld6;->a:Ljava/nio/file/Path;

    .line 2
    .line 3
    sget-object p0, Lab;->a:[Ljava/lang/String;

    .line 4
    .line 5
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    .line 6
    .line 7
    new-instance v1, Ljava/io/FileOutputStream;

    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 14
    .line 15
    .line 16
    invoke-direct {v0, v1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 17
    .line 18
    .line 19
    :try_start_1
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 20
    .line 21
    const-wide v2, -0x5ec8fffffc05L

    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    invoke-static {v2, v3, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    const-wide v3, -0x5edbfffffc05L

    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    const-wide v4, -0x5ee3fffffc05L

    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    invoke-static {v4, v5, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v4

    .line 48
    const/16 v5, 0x1f12

    .line 49
    .line 50
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 51
    .line 52
    .line 53
    move-result-object v5

    .line 54
    filled-new-array {v3, v4, v5}, [Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v3

    .line 58
    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    invoke-virtual {v0, v1}, Ljava/util/zip/ZipOutputStream;->setComment(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    const/16 v1, 0x9

    .line 66
    .line 67
    invoke-virtual {v0, v1}, Ljava/util/zip/ZipOutputStream;->setLevel(I)V

    .line 68
    .line 69
    .line 70
    sget-object v1, Ld6;->k:Ljava/nio/file/Path;

    .line 71
    .line 72
    invoke-static {v1, v0}, Ld6;->s(Ljava/nio/file/Path;Ljava/util/zip/ZipOutputStream;)V

    .line 73
    .line 74
    .line 75
    sget-object v1, Ld6;->l:Ljava/nio/file/Path;

    .line 76
    .line 77
    invoke-static {v1, v0}, Ld6;->s(Ljava/nio/file/Path;Ljava/util/zip/ZipOutputStream;)V

    .line 78
    .line 79
    .line 80
    const-wide v1, -0x5ee9fffffc05L

    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    invoke-static {v1, v2, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    const/4 v2, 0x0

    .line 90
    new-array v3, v2, [Ljava/lang/String;

    .line 91
    .line 92
    invoke-static {v1, v3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    .line 93
    .line 94
    .line 95
    move-result-object v1

    .line 96
    invoke-static {v1, v0}, Ld6;->s(Ljava/nio/file/Path;Ljava/util/zip/ZipOutputStream;)V

    .line 97
    .line 98
    .line 99
    const-wide v3, -0x5efafffffc05L

    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v1

    .line 108
    new-array v3, v2, [Ljava/lang/String;

    .line 109
    .line 110
    invoke-static {v1, v3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    .line 111
    .line 112
    .line 113
    move-result-object v1

    .line 114
    invoke-static {v1, v0}, Ld6;->s(Ljava/nio/file/Path;Ljava/util/zip/ZipOutputStream;)V

    .line 115
    .line 116
    .line 117
    const-wide v3, -0x5f04fffffc05L

    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    new-array v3, v2, [Ljava/lang/String;

    .line 127
    .line 128
    invoke-static {v1, v3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    .line 129
    .line 130
    .line 131
    move-result-object v1

    .line 132
    invoke-static {v1, v0}, Ld6;->s(Ljava/nio/file/Path;Ljava/util/zip/ZipOutputStream;)V

    .line 133
    .line 134
    .line 135
    const-wide v3, -0x5f19fffffc05L

    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    move-result-object v1

    .line 144
    new-array v3, v2, [Ljava/lang/String;

    .line 145
    .line 146
    invoke-static {v1, v3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    .line 147
    .line 148
    .line 149
    move-result-object v1

    .line 150
    const-wide v3, -0x5f24fffffc05L

    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v3

    .line 159
    invoke-interface {v1, v3}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 160
    .line 161
    .line 162
    move-result-object v3

    .line 163
    const-wide v4, -0x5f42fffffc05L

    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    invoke-static {v4, v5, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 169
    .line 170
    .line 171
    move-result-object v4

    .line 172
    invoke-interface {v1, v4}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    invoke-static {v3, v0}, Ld6;->s(Ljava/nio/file/Path;Ljava/util/zip/ZipOutputStream;)V

    .line 177
    .line 178
    .line 179
    invoke-static {v1, v0}, Ld6;->s(Ljava/nio/file/Path;Ljava/util/zip/ZipOutputStream;)V

    .line 180
    .line 181
    .line 182
    const-wide v3, -0x5f62fffffc05L

    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object v1

    .line 191
    const-wide v3, -0x5f6bfffffc05L

    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object v3

    .line 200
    const-wide v4, -0x5f72fffffc05L

    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    invoke-static {v4, v5, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v4

    .line 209
    const-wide v5, -0x5f75fffffc05L

    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    invoke-static {v5, v6, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v5

    .line 218
    const-wide v6, -0x5f79fffffc05L

    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    invoke-static {v6, v7, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    move-result-object v6

    .line 227
    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/String;

    .line 228
    .line 229
    .line 230
    move-result-object v3

    .line 231
    invoke-static {v0, v1, v3}, Ld6;->u(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[Ljava/lang/String;)V

    .line 232
    .line 233
    .line 234
    const-wide v3, -0x5f7cfffffc05L

    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object v1

    .line 243
    const-wide v3, -0x5f86fffffc05L

    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 249
    .line 250
    .line 251
    move-result-object v3

    .line 252
    filled-new-array {v3}, [Ljava/lang/String;

    .line 253
    .line 254
    .line 255
    move-result-object v3

    .line 256
    invoke-static {v0, v1, v3}, Ld6;->u(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[Ljava/lang/String;)V

    .line 257
    .line 258
    .line 259
    const-wide v3, -0x5f8cfffffc05L

    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 265
    .line 266
    .line 267
    move-result-object v1

    .line 268
    new-array v3, v2, [Ljava/lang/String;

    .line 269
    .line 270
    invoke-static {v1, v3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    .line 271
    .line 272
    .line 273
    move-result-object v1

    .line 274
    const-wide v3, -0x5f96fffffc05L

    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 280
    .line 281
    .line 282
    move-result-object v3

    .line 283
    invoke-interface {v1, v3}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 284
    .line 285
    .line 286
    move-result-object v3

    .line 287
    invoke-static {v3}, Ljava/nio/file/Files;->list(Ljava/nio/file/Path;)Ljava/util/stream/Stream;

    .line 288
    .line 289
    .line 290
    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 291
    :try_start_2
    new-instance v4, La6;

    .line 292
    .line 293
    invoke-direct {v4, v1, v0}, La6;-><init>(Ljava/nio/file/Path;Ljava/util/zip/ZipOutputStream;)V

    .line 294
    .line 295
    .line 296
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 297
    .line 298
    .line 299
    :try_start_3
    invoke-interface {v3}, Ljava/util/stream/BaseStream;->close()V

    .line 300
    .line 301
    .line 302
    const-wide v3, -0x5f9efffffc05L

    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 308
    .line 309
    .line 310
    move-result-object v1

    .line 311
    new-array v3, v2, [Ljava/lang/String;

    .line 312
    .line 313
    invoke-static {v1, v3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    .line 314
    .line 315
    .line 316
    move-result-object v1

    .line 317
    const-wide v3, -0x5fa4fffffc05L

    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 323
    .line 324
    .line 325
    move-result-object v3

    .line 326
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 327
    .line 328
    .line 329
    move-result v4

    .line 330
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 331
    .line 332
    .line 333
    move-result-object v4

    .line 334
    filled-new-array {v3, v4}, [Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    move-result-object v3

    .line 338
    :goto_0
    const/4 v4, 0x2

    .line 339
    if-ge v2, v4, :cond_0

    .line 340
    .line 341
    aget-object v4, v3, v2

    .line 342
    .line 343
    invoke-interface {v1, v4}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 344
    .line 345
    .line 346
    move-result-object v4

    .line 347
    const-wide v5, -0x5fa9fffffc05L

    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    invoke-static {v5, v6, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 353
    .line 354
    .line 355
    move-result-object v5

    .line 356
    invoke-interface {v4, v5}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 357
    .line 358
    .line 359
    move-result-object v5

    .line 360
    invoke-static {v0, v5, v1}, Ld6;->t(Ljava/util/zip/ZipOutputStream;Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    .line 361
    .line 362
    .line 363
    const-wide v5, -0x5faefffffc05L

    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    invoke-static {v5, v6, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 369
    .line 370
    .line 371
    move-result-object v5

    .line 372
    invoke-interface {v4, v5}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 373
    .line 374
    .line 375
    move-result-object v5

    .line 376
    invoke-static {v0, v5, v1}, Ld6;->t(Ljava/util/zip/ZipOutputStream;Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    .line 377
    .line 378
    .line 379
    const-wide v5, -0x5fb8fffffc05L

    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
    invoke-static {v5, v6, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 385
    .line 386
    .line 387
    move-result-object v5

    .line 388
    invoke-interface {v4, v5}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 389
    .line 390
    .line 391
    move-result-object v4

    .line 392
    invoke-static {v0, v4, v1}, Ld6;->t(Ljava/util/zip/ZipOutputStream;Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    .line 393
    .line 394
    .line 395
    add-int/lit8 v2, v2, 0x1

    .line 396
    .line 397
    goto :goto_0

    .line 398
    :catchall_0
    move-exception v1

    .line 399
    goto :goto_2

    .line 400
    :cond_0
    sget-object v1, Ld6;->g:Ljava/io/File;

    .line 401
    .line 402
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    .line 403
    .line 404
    .line 405
    move-result-object v1

    .line 406
    sget-object v2, Ld6;->f:Ljava/nio/file/Path;

    .line 407
    .line 408
    invoke-static {v0, v1, v2}, Ld6;->t(Ljava/util/zip/ZipOutputStream;Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    .line 409
    .line 410
    .line 411
    const/4 v1, 0x1

    .line 412
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 413
    .line 414
    .line 415
    move-result-object v2

    .line 416
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 417
    .line 418
    .line 419
    new-instance v3, Ljava/util/zip/ZipEntry;

    .line 420
    .line 421
    const-wide v5, -0x22e2fffffc05L

    .line 422
    .line 423
    .line 424
    .line 425
    .line 426
    invoke-static {v5, v6, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 427
    .line 428
    .line 429
    move-result-object v5

    .line 430
    invoke-direct {v3, v5}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 431
    .line 432
    .line 433
    invoke-virtual {v0, v3}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 434
    .line 435
    .line 436
    iget-object v2, v2, Lk7;->s:Ljava/util/concurrent/ConcurrentHashMap;

    .line 437
    .line 438
    new-instance v3, Lk6;

    .line 439
    .line 440
    invoke-direct {v3, v0, v4}, Lk6;-><init>(Ljava/lang/Object;B)V

    .line 441
    .line 442
    .line 443
    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 444
    .line 445
    .line 446
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 447
    .line 448
    .line 449
    invoke-static {v1}, Lk7;->t(Z)Lk7;

    .line 450
    .line 451
    .line 452
    move-result-object v1

    .line 453
    invoke-virtual {v1, v0}, Lk7;->i(Ljava/util/zip/ZipOutputStream;)V

    .line 454
    .line 455
    .line 456
    invoke-static {v0}, Lorg/lsposed/lspd/service/Dex2OatService;->c(Ljava/util/zip/ZipOutputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 457
    .line 458
    .line 459
    :try_start_4
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 460
    .line 461
    .line 462
    :try_start_5
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 463
    .line 464
    .line 465
    return-void

    .line 466
    :catchall_1
    move-exception p1

    .line 467
    goto :goto_6

    .line 468
    :catchall_2
    move-exception v0

    .line 469
    goto :goto_4

    .line 470
    :catchall_3
    move-exception v1

    .line 471
    if-eqz v3, :cond_1

    .line 472
    .line 473
    :try_start_6
    invoke-interface {v3}, Ljava/util/stream/BaseStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 474
    .line 475
    .line 476
    goto :goto_1

    .line 477
    :catchall_4
    move-exception v2

    .line 478
    :try_start_7
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 479
    .line 480
    .line 481
    :cond_1
    :goto_1
    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 482
    :goto_2
    :try_start_8
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 483
    .line 484
    .line 485
    goto :goto_3

    .line 486
    :catchall_5
    move-exception v0

    .line 487
    :try_start_9
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 488
    .line 489
    .line 490
    :goto_3
    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 491
    :goto_4
    if-eqz p1, :cond_2

    .line 492
    .line 493
    :try_start_a
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 494
    .line 495
    .line 496
    goto :goto_5

    .line 497
    :catchall_6
    move-exception p1

    .line 498
    :try_start_b
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 499
    .line 500
    .line 501
    :cond_2
    :goto_5
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 502
    :goto_6
    const-wide v0, -0x5fbffffffc05L

    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    invoke-static {v0, v1, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 508
    .line 509
    .line 510
    move-result-object v0

    .line 511
    const-wide v1, -0x5fcefffffc05L

    .line 512
    .line 513
    .line 514
    .line 515
    .line 516
    invoke-static {v1, v2, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 517
    .line 518
    .line 519
    move-result-object p0

    .line 520
    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 521
    .line 522
    .line 523
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 524
    .line 525
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    .line 526
    .line 527
    .line 528
    throw p0
.end method

.method public final e()Landroid/os/ParcelFileDescriptor;
    .locals 4

    .line 1
    sget-object p0, Lua;->f:Lorg/lsposed/lspd/service/LogcatService;

    .line 2
    .line 3
    iget v0, p0, Lorg/lsposed/lspd/service/LogcatService;->a:I

    .line 4
    .line 5
    const/4 v1, -0x1

    .line 6
    if-ne v0, v1, :cond_0

    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    invoke-static {v0}, Lorg/lsposed/lspd/service/LogcatService;->c(Z)V

    .line 10
    .line 11
    .line 12
    :cond_0
    iget p0, p0, Lorg/lsposed/lspd/service/LogcatService;->b:I

    .line 13
    .line 14
    const/4 v0, 0x1

    .line 15
    if-ne p0, v1, :cond_1

    .line 16
    .line 17
    invoke-static {v0}, Lorg/lsposed/lspd/service/LogcatService;->c(Z)V

    .line 18
    .line 19
    .line 20
    :cond_1
    invoke-static {v0}, Lk7;->t(Z)Lk7;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    const/4 p0, 0x0

    .line 28
    :try_start_0
    sget-object v0, Lua;->f:Lorg/lsposed/lspd/service/LogcatService;

    .line 29
    .line 30
    iget v0, v0, Lorg/lsposed/lspd/service/LogcatService;->a:I

    .line 31
    .line 32
    invoke-static {v0}, Lorg/lsposed/lspd/service/LogcatService;->b(I)Ljava/nio/file/Path;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    if-nez v0, :cond_2

    .line 37
    .line 38
    move-object v0, p0

    .line 39
    goto :goto_0

    .line 40
    :cond_2
    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    :goto_0
    if-nez v0, :cond_3

    .line 45
    .line 46
    return-object p0

    .line 47
    :cond_3
    const/high16 v1, 0x10000000

    .line 48
    .line 49
    invoke-static {v0, v1}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    .line 50
    .line 51
    .line 52
    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 53
    return-object p0

    .line 54
    :catch_0
    move-exception v0

    .line 55
    const-wide v1, -0x21e0fffffc05L

    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 61
    .line 62
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    .line 72
    .line 73
    return-object p0
.end method

.method public final f()Landroid/os/ParcelFileDescriptor;
    .locals 4

    .line 1
    const/4 p0, 0x1

    .line 2
    invoke-static {p0}, Lk7;->t(Z)Lk7;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    :try_start_0
    sget-object v0, Lua;->f:Lorg/lsposed/lspd/service/LogcatService;

    .line 11
    .line 12
    iget v0, v0, Lorg/lsposed/lspd/service/LogcatService;->b:I

    .line 13
    .line 14
    invoke-static {v0}, Lorg/lsposed/lspd/service/LogcatService;->b(I)Ljava/nio/file/Path;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    if-nez v0, :cond_0

    .line 19
    .line 20
    move-object v0, p0

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    :goto_0
    if-nez v0, :cond_1

    .line 27
    .line 28
    return-object p0

    .line 29
    :cond_1
    const/high16 v1, 0x10000000

    .line 30
    .line 31
    invoke-static {v0, v1}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    .line 32
    .line 33
    .line 34
    move-result-object p0
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    return-object p0

    .line 36
    :catch_0
    move-exception v0

    .line 37
    const-wide v1, -0x21effffffc05L

    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 43
    .line 44
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    .line 54
    .line 55
    return-object p0
.end method

.method public final g(Ljava/lang/String;I)I
    .locals 11

    .line 1
    sget-object p0, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    const/16 v1, -0x6e

    .line 4
    .line 5
    :try_start_0
    invoke-static {}, Ln1;->b()Landroid/app/IActivityManager;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const/4 v2, 0x0

    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    move v0, v2

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    invoke-interface {v0, p2}, Landroid/app/IActivityManager;->startUserInBackground(I)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    :goto_0
    if-eqz v0, :cond_3

    .line 19
    .line 20
    const-wide v3, -0x817cfffffc05L

    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    const-wide v3, -0x818bfffffc05L

    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    const-wide v3, -0x81aefffffc05L

    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    sget-object v5, Lf5;->d:Landroid/content/pm/IPackageManager;

    .line 45
    .line 46
    if-nez v5, :cond_1

    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 50
    .line 51
    const/16 v3, 0x1d

    .line 52
    .line 53
    if-lt v0, v3, :cond_2

    .line 54
    .line 55
    const/4 v9, 0x4

    .line 56
    const/4 v10, 0x0

    .line 57
    const/4 v8, 0x0

    .line 58
    move-object v6, p1

    .line 59
    move v7, p2

    .line 60
    invoke-interface/range {v5 .. v10}, Landroid/content/pm/IPackageManager;->installExistingPackageAsUser(Ljava/lang/String;IIILjava/util/List;)I

    .line 61
    .line 62
    .line 63
    move-result p0

    .line 64
    return p0

    .line 65
    :catchall_0
    move-exception v0

    .line 66
    move-object p1, v0

    .line 67
    goto :goto_2

    .line 68
    :cond_2
    move-object v6, p1

    .line 69
    move v7, p2

    .line 70
    const/4 p1, 0x4

    .line 71
    invoke-interface {v5, v6, v7, v2, p1}, Landroid/content/pm/IPackageManager;->installExistingPackageAsUser(Ljava/lang/String;III)I

    .line 72
    .line 73
    .line 74
    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    return p0

    .line 76
    :cond_3
    :goto_1
    return v1

    .line 77
    :goto_2
    const-wide v2, -0x56a2fffffc05L

    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    invoke-static {v2, v3, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object p2

    .line 86
    const-wide v2, -0x56b1fffffc05L

    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
    invoke-static {v2, v3, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-static {p2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 96
    .line 97
    .line 98
    return v1
.end method

.method public final i(Ljava/lang/String;)Z
    .locals 10

    .line 1
    const-wide v0, -0x824bfffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    sget-object p0, Lab;->a:[Ljava/lang/String;

    .line 7
    .line 8
    invoke-static {v0, v1, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const/4 v1, 0x1

    .line 17
    const/4 v2, 0x0

    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    const-wide v3, -0x8252fffffc05L

    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    const-wide v3, -0x8276fffffc05L

    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    filled-new-array {v0, v3}, [Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    invoke-virtual {p1, v0}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    .line 51
    .line 52
    .line 53
    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 54
    const/16 p1, 0x50

    .line 55
    .line 56
    if-ne p0, p1, :cond_1

    .line 57
    .line 58
    return v1

    .line 59
    :catch_0
    move-exception p1

    .line 60
    const-wide v0, -0x8286fffffc05L

    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    invoke-static {v0, v1, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    const-wide v3, -0x8295fffffc05L

    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 79
    .line 80
    .line 81
    return v2

    .line 82
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 83
    .line 84
    const/16 v3, 0x22

    .line 85
    .line 86
    if-lt v0, v3, :cond_2

    .line 87
    .line 88
    const-wide v4, -0x82aefffffc05L

    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    invoke-static {v4, v5, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v4

    .line 97
    const-wide v5, -0x82c1fffffc05L

    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    invoke-static {v5, v6, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v5

    .line 106
    const-wide v6, -0x82c5fffffc05L

    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    invoke-static {v6, v7, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v6

    .line 115
    filled-new-array {v5, v6, p1}, [Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v5

    .line 119
    const-wide/16 v6, 0x1e

    .line 120
    .line 121
    invoke-static {v4, v5, v6, v7}, Lf5;->d(Ljava/lang/String;[Ljava/lang/String;J)Z

    .line 122
    .line 123
    .line 124
    move-result v4

    .line 125
    if-nez v4, :cond_2

    .line 126
    .line 127
    :cond_1
    return v2

    .line 128
    :cond_2
    const/4 v4, 0x4

    .line 129
    const/4 v5, 0x3

    .line 130
    const/4 v6, 0x2

    .line 131
    const/4 v7, 0x5

    .line 132
    if-lt v0, v3, :cond_3

    .line 133
    .line 134
    new-array v0, v7, [Ljava/lang/String;

    .line 135
    .line 136
    const-wide v7, -0x82d8fffffc05L

    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    invoke-static {v7, v8, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v3

    .line 145
    aput-object v3, v0, v2

    .line 146
    .line 147
    const-wide v2, -0x82e0fffffc05L

    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    invoke-static {v2, v3, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v2

    .line 156
    aput-object v2, v0, v1

    .line 157
    .line 158
    const-wide v1, -0x82e3fffffc05L

    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    invoke-static {v1, v2, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v1

    .line 167
    aput-object v1, v0, v6

    .line 168
    .line 169
    const-wide v1, -0x82ecfffffc05L

    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    invoke-static {v1, v2, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v1

    .line 178
    aput-object v1, v0, v5

    .line 179
    .line 180
    aput-object p1, v0, v4

    .line 181
    .line 182
    goto :goto_0

    .line 183
    :cond_3
    const/4 v0, 0x6

    .line 184
    new-array v0, v0, [Ljava/lang/String;

    .line 185
    .line 186
    const-wide v8, -0x82effffffc05L

    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    invoke-static {v8, v9, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 192
    .line 193
    .line 194
    move-result-object v3

    .line 195
    aput-object v3, v0, v2

    .line 196
    .line 197
    const-wide v2, -0x82f7fffffc05L

    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    invoke-static {v2, v3, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    move-result-object v2

    .line 206
    aput-object v2, v0, v1

    .line 207
    .line 208
    const-wide v1, -0x82fafffffc05L

    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    invoke-static {v1, v2, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 214
    .line 215
    .line 216
    move-result-object v1

    .line 217
    aput-object v1, v0, v6

    .line 218
    .line 219
    const-wide v1, -0x8303fffffc05L

    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    invoke-static {v1, v2, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object v1

    .line 228
    aput-object v1, v0, v5

    .line 229
    .line 230
    const-wide v1, -0x8306fffffc05L

    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    invoke-static {v1, v2, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v1

    .line 239
    aput-object v1, v0, v4

    .line 240
    .line 241
    aput-object p1, v0, v7

    .line 242
    .line 243
    :goto_0
    const-wide v1, -0x8309fffffc05L

    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    invoke-static {v1, v2, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 249
    .line 250
    .line 251
    move-result-object p0

    .line 252
    const-wide/16 v1, 0x78

    .line 253
    .line 254
    invoke-static {p0, v0, v1, v2}, Lf5;->d(Ljava/lang/String;[Ljava/lang/String;J)Z

    .line 255
    .line 256
    .line 257
    move-result p0

    .line 258
    return p0
.end method

.method public final j(Z)V
    .locals 9

    .line 1
    new-instance v6, Landroid/os/Bundle;

    .line 2
    .line 3
    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 4
    .line 5
    .line 6
    const-wide v0, -0x576afffffc05L

    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    sget-object p0, Lab;->a:[Ljava/lang/String;

    .line 12
    .line 13
    invoke-static {v0, v1, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    if-eqz p1, :cond_0

    .line 18
    .line 19
    const-wide v1, -0x5770fffffc05L

    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    :goto_0
    invoke-static {v1, v2, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    goto :goto_1

    .line 29
    :cond_0
    const-wide v1, -0x5772fffffc05L

    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    goto :goto_0

    .line 35
    :goto_1
    invoke-virtual {v6, v0, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    const-wide v0, -0x5774fffffc05L

    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    invoke-static {v0, v1, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    const-wide v0, -0x577afffffc05L

    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    invoke-static {v0, v1, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    invoke-virtual {v6, p1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    const/4 p1, 0x0

    .line 60
    const/4 v1, 0x0

    .line 61
    const-wide v2, -0x577cfffffc05L

    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    :try_start_0
    invoke-static {v2, v3, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    invoke-static {v0, p1}, Ln1;->c(Ljava/lang/String;I)Landroid/content/IContentProvider;

    .line 71
    .line 72
    .line 73
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    if-eqz v1, :cond_3

    .line 75
    .line 76
    :try_start_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 77
    .line 78
    const/16 v2, 0x1f

    .line 79
    .line 80
    if-lt v0, v2, :cond_1

    .line 81
    .line 82
    invoke-static {}, Lq8;->a()V

    .line 83
    .line 84
    .line 85
    new-instance v0, Landroid/content/AttributionSource$Builder;

    .line 86
    .line 87
    const/16 v2, 0x3e8

    .line 88
    .line 89
    invoke-direct {v0, v2}, Landroid/content/AttributionSource$Builder;-><init>(I)V

    .line 90
    .line 91
    .line 92
    const-wide v2, -0x5785fffffc05L

    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    invoke-static {v2, v3, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v2

    .line 101
    invoke-virtual {v0, v2}, Landroid/content/AttributionSource$Builder;->setPackageName(Ljava/lang/String;)Landroid/content/AttributionSource$Builder;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    invoke-virtual {v0}, Landroid/content/AttributionSource$Builder;->build()Landroid/content/AttributionSource;

    .line 106
    .line 107
    .line 108
    move-result-object v2

    .line 109
    const-wide v3, -0x578dfffffc05L

    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v3

    .line 118
    const-wide v4, -0x5796fffffc05L

    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    invoke-static {v4, v5, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v4

    .line 127
    const-wide v7, -0x57a1fffffc05L

    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    invoke-static {v7, v8, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v5

    .line 136
    invoke-interface/range {v1 .. v6}, Landroid/content/IContentProvider;->call(Landroid/content/AttributionSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 137
    .line 138
    .line 139
    goto/16 :goto_3

    .line 140
    .line 141
    :catchall_0
    move-exception v0

    .line 142
    goto/16 :goto_4

    .line 143
    .line 144
    :catch_0
    move-exception v0

    .line 145
    goto :goto_2

    .line 146
    :cond_1
    const/16 v2, 0x1e

    .line 147
    .line 148
    if-ne v0, v2, :cond_2

    .line 149
    .line 150
    const-wide v2, -0x57bffffffc05L

    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    invoke-static {v2, v3, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v2

    .line 159
    const-wide v3, -0x57c7fffffc05L

    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v4

    .line 168
    const-wide v7, -0x57d0fffffc05L

    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    invoke-static {v7, v8, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v5

    .line 177
    const-wide v7, -0x57dbfffffc05L

    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    invoke-static {v7, v8, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    const/4 v3, 0x0

    .line 187
    move-object v7, v6

    .line 188
    move-object v6, v0

    .line 189
    invoke-interface/range {v1 .. v7}, Landroid/content/IContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 190
    .line 191
    .line 192
    goto :goto_3

    .line 193
    :cond_2
    const/16 v2, 0x1d

    .line 194
    .line 195
    if-ne v0, v2, :cond_3

    .line 196
    .line 197
    const-wide v2, -0x57f9fffffc05L

    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    invoke-static {v2, v3, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    move-result-object v2

    .line 206
    const-wide v3, -0x5801fffffc05L

    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v3

    .line 215
    const-wide v4, -0x580afffffc05L

    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    invoke-static {v4, v5, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v4

    .line 224
    const-wide v7, -0x5815fffffc05L

    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    invoke-static {v7, v8, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v5

    .line 233
    invoke-interface/range {v1 .. v6}, Landroid/content/IContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_1
    .catch Ljava/lang/NoSuchMethodError; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 234
    .line 235
    .line 236
    goto :goto_3

    .line 237
    :goto_2
    const-wide v2, -0x5833fffffc05L

    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    :try_start_2
    invoke-static {v2, v3, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 243
    .line 244
    .line 245
    move-result-object v2

    .line 246
    const-wide v3, -0x5842fffffc05L

    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    invoke-static {v3, v4, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 252
    .line 253
    .line 254
    move-result-object v3

    .line 255
    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 256
    .line 257
    .line 258
    :cond_3
    :goto_3
    if-eqz v1, :cond_5

    .line 259
    .line 260
    const-wide v0, -0x5852fffffc05L

    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    :try_start_3
    invoke-static {v0, v1, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 266
    .line 267
    .line 268
    move-result-object v0

    .line 269
    invoke-static {v0, p1}, Ln1;->g(Ljava/lang/String;I)V

    .line 270
    .line 271
    .line 272
    goto :goto_6

    .line 273
    :catchall_1
    move-exception v0

    .line 274
    move-object p1, v0

    .line 275
    goto :goto_5

    .line 276
    :goto_4
    if-eqz v1, :cond_4

    .line 277
    .line 278
    const-wide v1, -0x585bfffffc05L

    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    invoke-static {v1, v2, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object v1

    .line 287
    invoke-static {v1, p1}, Ln1;->g(Ljava/lang/String;I)V

    .line 288
    .line 289
    .line 290
    :cond_4
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 291
    :goto_5
    const-wide v0, -0x5864fffffc05L

    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    invoke-static {v0, v1, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v0

    .line 300
    const-wide v1, -0x5873fffffc05L

    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    invoke-static {v1, v2, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 306
    .line 307
    .line 308
    move-result-object p0

    .line 309
    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 310
    .line 311
    .line 312
    :cond_5
    :goto_6
    return-void
.end method

.method public final m(Landroid/content/Intent;I)I
    .locals 5

    .line 1
    const-wide v0, -0x56fdfffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    sget-object p0, Lab;->a:[Ljava/lang/String;

    .line 7
    .line 8
    invoke-static {v0, v1, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    const/4 v1, 0x0

    .line 13
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-nez v0, :cond_7

    .line 18
    .line 19
    const-wide v2, -0x5713fffffc05L

    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    invoke-static {v2, v3, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    invoke-static {}, Ln1;->b()Landroid/app/IActivityManager;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    const/4 v2, 0x0

    .line 36
    if-nez v0, :cond_0

    .line 37
    .line 38
    move-object v0, v2

    .line 39
    goto :goto_0

    .line 40
    :cond_0
    invoke-interface {v0}, Landroid/app/IActivityManager;->getCurrentUser()Landroid/content/pm/UserInfo;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    :goto_0
    const/4 v3, -0x1

    .line 45
    if-nez v0, :cond_1

    .line 46
    .line 47
    goto :goto_3

    .line 48
    :cond_1
    invoke-static {}, Lm7;->d()Landroid/os/IUserManager;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    if-nez v4, :cond_2

    .line 53
    .line 54
    move v4, v3

    .line 55
    goto :goto_1

    .line 56
    :cond_2
    invoke-interface {v4, p2}, Landroid/os/IUserManager;->getProfileParent(I)Landroid/content/pm/UserInfo;

    .line 57
    .line 58
    .line 59
    move-result-object v4

    .line 60
    if-nez v4, :cond_3

    .line 61
    .line 62
    move v4, p2

    .line 63
    goto :goto_1

    .line 64
    :cond_3
    iget v4, v4, Landroid/content/pm/UserInfo;->id:I

    .line 65
    .line 66
    :goto_1
    if-gez v4, :cond_4

    .line 67
    .line 68
    goto :goto_3

    .line 69
    :cond_4
    iget v0, v0, Landroid/content/pm/UserInfo;->id:I

    .line 70
    .line 71
    if-eq v0, v4, :cond_7

    .line 72
    .line 73
    invoke-static {}, Ln1;->b()Landroid/app/IActivityManager;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    if-nez v0, :cond_5

    .line 78
    .line 79
    goto :goto_2

    .line 80
    :cond_5
    invoke-interface {v0, v4}, Landroid/app/IActivityManager;->switchUser(I)Z

    .line 81
    .line 82
    .line 83
    move-result v1

    .line 84
    :goto_2
    if-nez v1, :cond_6

    .line 85
    .line 86
    :goto_3
    return v3

    .line 87
    :cond_6
    const-wide v0, -0x5729fffffc05L

    .line 88
    .line 89
    .line 90
    .line 91
    .line 92
    invoke-static {v0, v1, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    if-eqz v0, :cond_7

    .line 101
    .line 102
    invoke-static {v0}, Landroid/view/IWindowManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IWindowManager;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    invoke-interface {v0, v2}, Landroid/view/IWindowManager;->lockNow(Landroid/os/Bundle;)V

    .line 107
    .line 108
    .line 109
    :cond_7
    const-wide v0, -0x5730fffffc05L

    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    invoke-static {v0, v1, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    invoke-static {p0, p1, v0, p2}, Ln1;->i(Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;I)I

    .line 123
    .line 124
    .line 125
    move-result p0

    .line 126
    return p0
.end method

.method public final n(Ljava/lang/String;I)Z
    .locals 2

    .line 1
    const/4 p0, 0x0

    .line 2
    :try_start_0
    invoke-static {}, Ln1;->b()Landroid/app/IActivityManager;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    move v0, p0

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    invoke-interface {v0, p2}, Landroid/app/IActivityManager;->startUserInBackground(I)Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    :goto_0
    if-eqz v0, :cond_1

    .line 15
    .line 16
    new-instance v0, Landroid/content/pm/VersionedPackage;

    .line 17
    .line 18
    const/4 v1, -0x1

    .line 19
    invoke-direct {v0, p1, v1}, Landroid/content/pm/VersionedPackage;-><init>(Ljava/lang/String;I)V

    .line 20
    .line 21
    .line 22
    invoke-static {v0, p2}, Lf5;->y(Landroid/content/pm/VersionedPackage;I)Z

    .line 23
    .line 24
    .line 25
    move-result p0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 26
    return p0

    .line 27
    :catch_0
    move-exception p1

    .line 28
    goto :goto_1

    .line 29
    :catch_1
    move-exception p1

    .line 30
    goto :goto_1

    .line 31
    :cond_1
    return p0

    .line 32
    :goto_1
    const-wide v0, -0x5693fffffc05L

    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    sget-object p2, Lab;->a:[Ljava/lang/String;

    .line 38
    .line 39
    invoke-static {v0, v1, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p2

    .line 43
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 48
    .line 49
    .line 50
    return p0
.end method

.method public final declared-synchronized u(II)Z
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    sget v0, Lv8;->i:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    if-ne p1, v0, :cond_0

    .line 5
    .line 6
    const/16 p1, 0x7d0

    .line 7
    .line 8
    if-ne p2, p1, :cond_0

    .line 9
    .line 10
    const/4 p1, 0x1

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 p1, 0x0

    .line 13
    :goto_0
    monitor-exit p0

    .line 14
    return p1

    .line 15
    :catchall_0
    move-exception p1

    .line 16
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 17
    throw p1
.end method

.method public final declared-synchronized v(IILjava/lang/String;)Z
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 3
    .line 4
    const-wide v1, -0x561efffffc05L

    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    const/4 v2, 0x0

    .line 18
    if-nez v1, :cond_1

    .line 19
    .line 20
    const/16 v1, 0x7d0

    .line 21
    .line 22
    if-ne p2, v1, :cond_0

    .line 23
    .line 24
    const-wide v3, -0x5632fffffc05L

    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p2

    .line 33
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result p2

    .line 37
    if-eqz p2, :cond_0

    .line 38
    .line 39
    iget-boolean p2, p0, Lv8;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    if-nez p2, :cond_1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :catchall_0
    move-exception p1

    .line 45
    goto :goto_1

    .line 46
    :cond_0
    :goto_0
    monitor-exit p0

    .line 47
    return v2

    .line 48
    :cond_1
    :try_start_1
    iput-boolean v2, p0, Lv8;->c:Z

    .line 49
    .line 50
    sput p1, Lv8;->i:I

    .line 51
    .line 52
    const-wide p1, -0x5644fffffc05L

    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    const-wide p1, -0x5653fffffc05L

    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    const-wide p1, -0x5675fffffc05L

    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    const-wide p1, -0x567dfffffc05L

    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 82
    .line 83
    .line 84
    monitor-exit p0

    .line 85
    const/4 p0, 0x1

    .line 86
    return p0

    .line 87
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 88
    throw p1
.end method

.method public final declared-synchronized w(Landroid/content/Intent;Z)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    .line 3
    .line 4
    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    sget-object v1, Lua;->k:Ljava/util/concurrent/ExecutorService;

    .line 12
    .line 13
    new-instance v2, Lr8;

    .line 14
    .line 15
    invoke-direct {v2, p0, p2, p1, v0}, Lr8;-><init>(Lv8;ZLjava/lang/String;Landroid/content/Intent;)V

    .line 16
    .line 17
    .line 18
    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    .line 20
    .line 21
    monitor-exit p0

    .line 22
    return-void

    .line 23
    :catchall_0
    move-exception p1

    .line 24
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 25
    throw p1
.end method
