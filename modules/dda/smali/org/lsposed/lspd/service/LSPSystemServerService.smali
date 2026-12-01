.class public Lorg/lsposed/lspd/service/LSPSystemServerService;
.super Landroid/os/Binder;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;
.implements Landroid/os/IInterface;


# static fields
.field public static final synthetic c:I


# instance fields
.field public a:Z

.field public b:Landroid/os/IBinder;


# direct methods
.method private static constructor <clinit>()V
    .locals 2

    .line 1
    const-wide v0, -0x53b5fffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    invoke-static {v0, v1}, Lab;->i(J)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private static native nativeStartBridge()V
.end method


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final b(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    if-lt p1, v0, :cond_0

    .line 3
    .line 4
    const v1, 0xffffff

    .line 5
    .line 6
    .line 7
    if-gt p1, v1, :cond_0

    .line 8
    .line 9
    const-wide v1, -0xd42fffffc05L

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    sget-object v3, Ln1;->f:[Ljava/lang/String;

    .line 15
    .line 16
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    :cond_0
    if-eq p1, v0, :cond_1

    .line 24
    .line 25
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    return p0

    .line 30
    :cond_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 35
    .line 36
    .line 37
    move-result p4

    .line 38
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 43
    .line 44
    .line 45
    move-result-object p2

    .line 46
    invoke-virtual {p0, p1, p4, v1, p2}, Lorg/lsposed/lspd/service/LSPSystemServerService;->c(IILjava/lang/String;Landroid/os/IBinder;)Lk8;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 54
    .line 55
    .line 56
    return v0
.end method

.method public final binderDied()V
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 3
    .line 4
    const-wide v1, -0x4feafffffc05L

    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    new-instance v1, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 15
    .line 16
    .line 17
    const-wide v2, -0x4ff9fffffc05L

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    iget-object v0, p0, Lorg/lsposed/lspd/service/LSPSystemServerService;->b:Landroid/os/IBinder;

    .line 30
    .line 31
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    const/4 v0, 0x0

    .line 35
    iput-object v0, p0, Lorg/lsposed/lspd/service/LSPSystemServerService;->b:Landroid/os/IBinder;

    .line 36
    .line 37
    monitor-exit p0

    .line 38
    return-void

    .line 39
    :catchall_0
    move-exception v0

    .line 40
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    throw v0
.end method

.method public final c(IILjava/lang/String;Landroid/os/IBinder;)Lk8;
    .locals 16

    .line 1
    move/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p3

    .line 4
    .line 5
    move-object/from16 v2, p4

    .line 6
    .line 7
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 8
    .line 9
    const-wide v4, -0x51f4fffffc05L

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    const-wide v4, -0x5203fffffc05L

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    const-wide v4, -0x5236fffffc05L

    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    const-wide v4, -0x5238fffffc05L

    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    const-wide v4, -0x523afffffc05L

    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    const/4 v4, 0x1

    .line 53
    move-object/from16 v5, p0

    .line 54
    .line 55
    iput-boolean v4, v5, Lorg/lsposed/lspd/service/LSPSystemServerService;->a:Z

    .line 56
    .line 57
    sget-object v5, Lua;->b:Lk9;

    .line 58
    .line 59
    monitor-enter v5

    .line 60
    const/4 v6, 0x0

    .line 61
    const/4 v7, 0x0

    .line 62
    :try_start_0
    invoke-static {v6, v7}, Lqa;->a(Landroid/os/IBinder;Z)Z

    .line 63
    .line 64
    .line 65
    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 66
    monitor-exit v5

    .line 67
    if-nez v8, :cond_5

    .line 68
    .line 69
    invoke-static {v4}, Lk7;->t(Z)Lk7;

    .line 70
    .line 71
    .line 72
    move-result-object v5

    .line 73
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    .line 75
    .line 76
    const-wide v8, -0xf07fffffc05L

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
    const-wide v9, -0xf1cfffffc05L

    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    invoke-static {v9, v10, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v9

    .line 94
    const-wide v10, -0xf31fffffc05L

    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    invoke-static {v10, v11, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v10

    .line 103
    const-wide v11, -0xf39fffffc05L

    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    invoke-static {v11, v12, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v11

    .line 112
    invoke-static {v8, v9, v10, v11}, Landroid/os/SELinux;->checkSELinuxAccess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 113
    .line 114
    .line 115
    move-result v8

    .line 116
    if-nez v8, :cond_0

    .line 117
    .line 118
    const-wide v7, -0xf41fffffc05L

    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    invoke-static {v7, v8, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v5

    .line 127
    const-wide v7, -0xf50fffffc05L

    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    invoke-static {v7, v8, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v7

    .line 136
    invoke-static {v5, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    .line 138
    .line 139
    goto :goto_2

    .line 140
    :cond_0
    iget-object v8, v5, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 141
    .line 142
    const-wide v9, -0xf95fffffc05L

    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    invoke-static {v9, v10, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v9

    .line 151
    const-wide v10, -0xfd5fffffc05L

    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    invoke-static {v10, v11, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object v5

    .line 160
    filled-new-array {v5}, [Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v10

    .line 164
    const-wide v11, -0xfd7fffffc05L

    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    invoke-static {v11, v12, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object v11

    .line 173
    const/4 v14, 0x0

    .line 174
    const/4 v15, 0x0

    .line 175
    const/4 v12, 0x0

    .line 176
    const/4 v13, 0x0

    .line 177
    invoke-virtual/range {v8 .. v15}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 178
    .line 179
    .line 180
    move-result-object v5

    .line 181
    if-eqz v5, :cond_2

    .line 182
    .line 183
    :try_start_1
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    .line 184
    .line 185
    .line 186
    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 187
    if-nez v8, :cond_1

    .line 188
    .line 189
    goto :goto_1

    .line 190
    :cond_1
    move v4, v7

    .line 191
    goto :goto_1

    .line 192
    :catchall_0
    move-exception v0

    .line 193
    move-object v1, v0

    .line 194
    :try_start_2
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 195
    .line 196
    .line 197
    goto :goto_0

    .line 198
    :catchall_1
    move-exception v0

    .line 199
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 200
    .line 201
    .line 202
    :goto_0
    throw v1

    .line 203
    :cond_2
    :goto_1
    if-eqz v5, :cond_3

    .line 204
    .line 205
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 206
    .line 207
    .line 208
    :cond_3
    :goto_2
    if-nez v4, :cond_5

    .line 209
    .line 210
    const/16 v4, 0x3e8

    .line 211
    .line 212
    if-ne v0, v4, :cond_5

    .line 213
    .line 214
    if-eqz v2, :cond_5

    .line 215
    .line 216
    const-wide v4, -0x523cfffffc05L

    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 222
    .line 223
    .line 224
    move-result-object v3

    .line 225
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 226
    .line 227
    .line 228
    move-result v3

    .line 229
    if-nez v3, :cond_4

    .line 230
    .line 231
    goto :goto_3

    .line 232
    :cond_4
    sget-object v3, Lua;->c:Lk8;

    .line 233
    .line 234
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 235
    .line 236
    .line 237
    :try_start_3
    new-instance v3, Li8;

    .line 238
    .line 239
    move/from16 v4, p2

    .line 240
    .line 241
    invoke-direct {v3, v0, v4, v1, v2}, Li8;-><init>(IILjava/lang/String;Landroid/os/IBinder;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 242
    .line 243
    .line 244
    sget-object v0, Lua;->c:Lk8;

    .line 245
    .line 246
    return-object v0

    .line 247
    :catch_0
    :cond_5
    :goto_3
    return-object v6

    .line 248
    :catchall_2
    move-exception v0

    .line 249
    :try_start_4
    monitor-exit v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 250
    throw v0
.end method

.method public final declared-synchronized d()V
    .locals 6

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/lsposed/lspd/service/LSPSystemServerService;->b:Landroid/os/IBinder;

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 8
    .line 9
    const-wide v2, -0x5092fffffc05L

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    const-wide v3, -0x50a1fffffc05L

    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    invoke-static {}, Lorg/lsposed/lspd/service/LSPSystemServerService;->nativeStartBridge()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 31
    .line 32
    .line 33
    const-wide v2, -0x50cdfffffc05L

    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    :try_start_1
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    invoke-static {v2}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    invoke-interface {v2, p0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 47
    .line 48
    .line 49
    const-wide v3, -0x50d4fffffc05L

    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    const-wide v3, -0x50e3fffffc05L

    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    iput-object v2, p0, Lorg/lsposed/lspd/service/LSPSystemServerService;->b:Landroid/os/IBinder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 69
    .line 70
    goto :goto_0

    .line 71
    :catchall_0
    move-exception v0

    .line 72
    :try_start_2
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 73
    .line 74
    const-wide v2, -0x5109fffffc05L

    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v2

    .line 83
    const-wide v3, -0x5118fffffc05L

    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    invoke-static {v3, v4, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 93
    .line 94
    .line 95
    monitor-exit p0

    .line 96
    return-void

    .line 97
    :catchall_1
    move-exception v0

    .line 98
    goto :goto_3

    .line 99
    :cond_0
    :try_start_3
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 100
    .line 101
    const-wide v2, -0x513efffffc05L

    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v2

    .line 110
    const-wide v3, -0x514dfffffc05L

    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    .line 121
    .line 122
    :goto_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 123
    .line 124
    .line 125
    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 126
    :try_start_4
    invoke-virtual {v0, p0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 127
    .line 128
    .line 129
    iget-object v2, p0, Lorg/lsposed/lspd/service/LSPSystemServerService;->b:Landroid/os/IBinder;

    .line 130
    .line 131
    const/4 v3, 0x2

    .line 132
    const/4 v4, 0x0

    .line 133
    invoke-interface {v2, v3, v0, v4, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 134
    .line 135
    .line 136
    :goto_1
    :try_start_5
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 137
    .line 138
    .line 139
    goto :goto_2

    .line 140
    :catchall_2
    move-exception v1

    .line 141
    :try_start_6
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 142
    .line 143
    const-wide v3, -0x5184fffffc05L

    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v3

    .line 152
    const-wide v4, -0x5193fffffc05L

    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v2

    .line 161
    invoke-static {v3, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 162
    .line 163
    .line 164
    goto :goto_1

    .line 165
    :goto_2
    monitor-exit p0

    .line 166
    return-void

    .line 167
    :catchall_3
    move-exception v1

    .line 168
    :try_start_7
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 169
    .line 170
    .line 171
    throw v1

    .line 172
    :goto_3
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 173
    throw v0
.end method

.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 6

    .line 1
    const-wide v0, -0x5243fffffc05L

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
    const-wide v0, -0x5252fffffc05L

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    iget-object v0, p0, Lorg/lsposed/lspd/service/LSPSystemServerService;->b:Landroid/os/IBinder;

    .line 20
    .line 21
    const/4 v1, 0x1

    .line 22
    if-eqz v0, :cond_0

    .line 23
    .line 24
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    const/4 v4, 0x3

    .line 29
    const/4 v5, 0x0

    .line 30
    :try_start_0
    invoke-interface {v0, v4, v3, v5, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    .line 32
    .line 33
    :catchall_0
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 34
    .line 35
    .line 36
    :cond_0
    sget v0, Lj1;->a:I

    .line 37
    .line 38
    const/4 v3, 0x0

    .line 39
    if-ne p1, v0, :cond_2

    .line 40
    .line 41
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 42
    .line 43
    .line 44
    move-result p1

    .line 45
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 46
    .line 47
    .line 48
    move-result p4

    .line 49
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 54
    .line 55
    .line 56
    move-result-object p2

    .line 57
    invoke-virtual {p0, p1, p4, v0, p2}, Lorg/lsposed/lspd/service/LSPSystemServerService;->c(IILjava/lang/String;Landroid/os/IBinder;)Lk8;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    if-eqz p0, :cond_1

    .line 62
    .line 63
    const-wide p1, -0x527bfffffc05L

    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    invoke-static {p1, p2, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    const-wide p1, -0x528afffffc05L

    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    invoke-static {p1, p2, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 80
    .line 81
    .line 82
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 83
    .line 84
    .line 85
    return v1

    .line 86
    :cond_1
    const-wide p0, -0x52d0fffffc05L

    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
    invoke-static {p0, p1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    const-wide p0, -0x52dffffffc05L

    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    invoke-static {p0, p1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    return v3

    .line 103
    :cond_2
    const v0, 0x2b2f81e4

    .line 104
    .line 105
    .line 106
    if-eq p1, v0, :cond_6

    .line 107
    .line 108
    const v0, 0x4c53504d    # 5.5394612E7f

    .line 109
    .line 110
    .line 111
    if-eq p1, v0, :cond_3

    .line 112
    .line 113
    const v0, 0x4e167ab4    # 6.31156E8f

    .line 114
    .line 115
    .line 116
    if-eq p1, v0, :cond_6

    .line 117
    .line 118
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/lsposed/lspd/service/LSPSystemServerService;->b(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 119
    .line 120
    .line 121
    move-result p0

    .line 122
    return p0

    .line 123
    :cond_3
    sget-object p0, Lua;->b:Lk9;

    .line 124
    .line 125
    if-eqz p3, :cond_5

    .line 126
    .line 127
    if-nez p0, :cond_4

    .line 128
    .line 129
    goto :goto_0

    .line 130
    :cond_4
    const-wide p1, -0x536efffffc05L

    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    invoke-static {p1, p2, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    const-wide p1, -0x537dfffffc05L

    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    invoke-static {p1, p2, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 147
    .line 148
    .line 149
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 150
    .line 151
    .line 152
    return v1

    .line 153
    :cond_5
    :goto_0
    const-wide p0, -0x5324fffffc05L

    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    invoke-static {p0, p1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object p0

    .line 162
    const-wide p1, -0x5333fffffc05L

    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    invoke-static {p1, p2, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object p1

    .line 171
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    .line 173
    .line 174
    return v3

    .line 175
    :cond_6
    sget-object p0, Lua;->c:Lk8;

    .line 176
    .line 177
    invoke-virtual {p0, p1, p2, p3, p4}, Lk8;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 178
    .line 179
    .line 180
    move-result p0

    .line 181
    return p0
.end method
