.class public final Lp8;
.super Landroid/os/Binder;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Landroid/os/IInterface;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final c:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method private static constructor <clinit>()V
    .locals 2

    .line 1
    const-wide v0, -0x5de3fffffc05L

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

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 2
    .line 3
    .line 4
    const-wide v0, -0xbe5fffffc05L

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
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lp8;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 24
    .line 25
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 26
    .line 27
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Lp8;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 31
    .line 32
    iput-object p1, p0, Lp8;->a:Ljava/lang/String;

    .line 33
    .line 34
    return-void
.end method


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final b(IIIZ)V
    .locals 2

    .line 1
    iget-object p0, p0, Lp8;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Ljava/util/Set;

    .line 22
    .line 23
    new-instance v1, Lm8;

    .line 24
    .line 25
    invoke-direct {v1, p1, p2, p3, p4}, Lm8;-><init>(IIIZ)V

    .line 26
    .line 27
    .line 28
    invoke-interface {v0, v1}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    .line 29
    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    return-void
.end method

.method public final c(ILjava/lang/String;Landroid/os/Bundle;)V
    .locals 7

    .line 1
    iget-object v0, p0, Lp8;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Lp8;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 5
    .line 6
    new-instance v2, Lo8;

    .line 7
    .line 8
    invoke-direct {v2, p2, p1}, Lo8;-><init>(Ljava/lang/String;I)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    check-cast v1, Ljava/util/Set;

    .line 16
    .line 17
    if-nez v1, :cond_0

    .line 18
    .line 19
    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 20
    .line 21
    goto :goto_1

    .line 22
    :catchall_0
    move-exception p0

    .line 23
    goto :goto_3

    .line 24
    :cond_0
    new-instance v2, Ljava/util/HashSet;

    .line 25
    .line 26
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(I)V

    .line 31
    .line 32
    .line 33
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    if-eqz v3, :cond_1

    .line 42
    .line 43
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_1
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    :cond_2
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    if-eqz v1, :cond_3

    .line 68
    .line 69
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    check-cast v1, Ln8;

    .line 74
    .line 75
    :try_start_1
    iget-object v2, v1, Ln8;->d:Ld8;

    .line 76
    .line 77
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 78
    .line 79
    .line 80
    move-result-object v3
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 81
    :try_start_2
    sget-object v4, Ln1;->f:[Ljava/lang/String;

    .line 82
    .line 83
    const-wide v5, -0xbb2fffffc05L

    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    invoke-static {v5, v6, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v4

    .line 92
    invoke-virtual {v3, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    const/4 v4, 0x1

    .line 96
    invoke-virtual {v3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 97
    .line 98
    .line 99
    const/4 v5, 0x0

    .line 100
    invoke-virtual {p3, v3, v5}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 101
    .line 102
    .line 103
    iget-object v2, v2, Ld8;->a:Landroid/os/IBinder;

    .line 104
    .line 105
    const/4 v5, 0x0

    .line 106
    invoke-interface {v2, v4, v3, v5, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 107
    .line 108
    .line 109
    :try_start_3
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 110
    .line 111
    .line 112
    goto :goto_2

    .line 113
    :catchall_1
    move-exception v2

    .line 114
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 115
    .line 116
    .line 117
    throw v2
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 118
    :catch_0
    iget-object v2, p0, Lp8;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 119
    .line 120
    new-instance v3, Lo8;

    .line 121
    .line 122
    invoke-direct {v3, p2, p1}, Lo8;-><init>(Ljava/lang/String;I)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v2

    .line 129
    check-cast v2, Ljava/util/Set;

    .line 130
    .line 131
    if-eqz v2, :cond_2

    .line 132
    .line 133
    invoke-interface {v2, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    goto :goto_2

    .line 137
    :cond_3
    return-void

    .line 138
    :goto_3
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 139
    throw p0
.end method

.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 9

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
    const-wide v1, -0xc4bfffffc05L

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
    if-eq p1, v0, :cond_f

    .line 24
    .line 25
    const/4 v1, 0x2

    .line 26
    const v2, 0x186a0

    .line 27
    .line 28
    .line 29
    const/4 v3, 0x0

    .line 30
    if-eq p1, v1, :cond_a

    .line 31
    .line 32
    const/4 v1, 0x3

    .line 33
    const/4 v4, -0x1

    .line 34
    if-eq p1, v1, :cond_8

    .line 35
    .line 36
    const/4 v1, 0x4

    .line 37
    if-eq p1, v1, :cond_6

    .line 38
    .line 39
    const/4 v1, 0x5

    .line 40
    if-eq p1, v1, :cond_1

    .line 41
    .line 42
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    return p0

    .line 47
    :cond_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    .line 48
    .line 49
    .line 50
    move-result-wide p3

    .line 51
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 52
    .line 53
    .line 54
    move-result p1

    .line 55
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 60
    .line 61
    .line 62
    move-result p2

    .line 63
    if-eqz p2, :cond_2

    .line 64
    .line 65
    move v3, v0

    .line 66
    :cond_2
    sget-object p2, Lua;->c:Lk8;

    .line 67
    .line 68
    iget-object p0, p0, Lp8;->a:Ljava/lang/String;

    .line 69
    .line 70
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 71
    .line 72
    .line 73
    move-result v2

    .line 74
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 75
    .line 76
    .line 77
    sget-object p2, Lab;->a:[Ljava/lang/String;

    .line 78
    .line 79
    sget-object v4, Lk8;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 80
    .line 81
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 82
    .line 83
    .line 84
    move-result-object v5

    .line 85
    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v4

    .line 89
    check-cast v4, Lj8;

    .line 90
    .line 91
    if-eqz v4, :cond_5

    .line 92
    .line 93
    iget-object v5, v4, Lj8;->b:Ljava/lang/String;

    .line 94
    .line 95
    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result p0

    .line 99
    if-nez p0, :cond_3

    .line 100
    .line 101
    goto :goto_0

    .line 102
    :cond_3
    iget-object p0, v4, Lj8;->a:Li8;

    .line 103
    .line 104
    iget p0, p0, Li8;->a:I

    .line 105
    .line 106
    if-eq p0, v2, :cond_4

    .line 107
    .line 108
    const-wide p0, -0x8b6dfffffc05L

    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    invoke-static {p0, p1, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    new-instance p1, Ljava/lang/StringBuilder;

    .line 118
    .line 119
    const-wide v3, -0x8b7cfffffc05L

    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    invoke-static {v3, v4, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object v1

    .line 128
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    const-wide p3, -0x8b9afffffc05L

    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    invoke-static {p3, p4, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object p2

    .line 143
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    .line 145
    .line 146
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 147
    .line 148
    .line 149
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object p1

    .line 153
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    .line 155
    .line 156
    return v0

    .line 157
    :cond_4
    invoke-virtual {v4, p1, v1, v3}, Lj8;->a(ILjava/lang/String;Z)V

    .line 158
    .line 159
    .line 160
    return v0

    .line 161
    :cond_5
    :goto_0
    const-wide p0, -0x8b2dfffffc05L

    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    invoke-static {p0, p1, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object p0

    .line 170
    new-instance p1, Ljava/lang/StringBuilder;

    .line 171
    .line 172
    const-wide v3, -0x8b3cfffffc05L

    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    invoke-static {v3, v4, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object v1

    .line 181
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 182
    .line 183
    .line 184
    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 185
    .line 186
    .line 187
    const-wide p3, -0x8b62fffffc05L

    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    invoke-static {p3, p4, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object p2

    .line 196
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    .line 198
    .line 199
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 200
    .line 201
    .line 202
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    move-result-object p1

    .line 206
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    .line 208
    .line 209
    return v0

    .line 210
    :cond_6
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 211
    .line 212
    .line 213
    move-result p1

    .line 214
    div-int/2addr p1, v2

    .line 215
    :try_start_0
    iget-object p0, p0, Lp8;->a:Ljava/lang/String;

    .line 216
    .line 217
    sget-object p2, Lab;->a:[Ljava/lang/String;

    .line 218
    .line 219
    const-wide v1, -0x5dddfffffc05L

    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    invoke-static {v1, v2, p2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object p2

    .line 228
    invoke-static {p1, v4, p0, p2}, Ld6;->q(IILjava/lang/String;Ljava/lang/String;)Ljava/nio/file/Path;

    .line 229
    .line 230
    .line 231
    move-result-object p0

    .line 232
    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    .line 233
    .line 234
    .line 235
    move-result-object p0

    .line 236
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object p0

    .line 240
    if-nez p0, :cond_7

    .line 241
    .line 242
    new-array p0, v3, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 243
    .line 244
    :cond_7
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 245
    .line 246
    .line 247
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 248
    .line 249
    .line 250
    return v0

    .line 251
    :catchall_0
    move-exception p0

    .line 252
    new-instance p1, Landroid/os/RemoteException;

    .line 253
    .line 254
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 255
    .line 256
    .line 257
    move-result-object p0

    .line 258
    invoke-direct {p1, p0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 259
    .line 260
    .line 261
    throw p1

    .line 262
    :cond_8
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 263
    .line 264
    .line 265
    move-result-object p1

    .line 266
    invoke-static {p1}, Ld6;->f(Ljava/lang/String;)V

    .line 267
    .line 268
    .line 269
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 270
    .line 271
    .line 272
    move-result p2

    .line 273
    div-int/2addr p2, v2

    .line 274
    :try_start_1
    iget-object p0, p0, Lp8;->a:Ljava/lang/String;

    .line 275
    .line 276
    sget-object p4, Lab;->a:[Ljava/lang/String;

    .line 277
    .line 278
    const-wide v1, -0x5dd7fffffc05L

    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    invoke-static {v1, v2, p4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object p4

    .line 287
    invoke-static {p2, v4, p0, p4}, Ld6;->q(IILjava/lang/String;Ljava/lang/String;)Ljava/nio/file/Path;

    .line 288
    .line 289
    .line 290
    move-result-object p0

    .line 291
    invoke-interface {p0, p1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 292
    .line 293
    .line 294
    move-result-object p0

    .line 295
    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    .line 296
    .line 297
    .line 298
    move-result-object p0

    .line 299
    const/high16 p1, 0x10000000

    .line 300
    .line 301
    invoke-static {p0, p1}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    .line 302
    .line 303
    .line 304
    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 305
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 306
    .line 307
    .line 308
    if-eqz p0, :cond_9

    .line 309
    .line 310
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 311
    .line 312
    .line 313
    invoke-interface {p0, p3, v0}, Landroid/os/Parcelable;->writeToParcel(Landroid/os/Parcel;I)V

    .line 314
    .line 315
    .line 316
    return v0

    .line 317
    :cond_9
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 318
    .line 319
    .line 320
    return v0

    .line 321
    :catchall_1
    move-exception p0

    .line 322
    new-instance p1, Landroid/os/RemoteException;

    .line 323
    .line 324
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 325
    .line 326
    .line 327
    move-result-object p0

    .line 328
    invoke-direct {p1, p0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 329
    .line 330
    .line 331
    throw p1

    .line 332
    :cond_a
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 333
    .line 334
    .line 335
    move-result-object p1

    .line 336
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 337
    .line 338
    .line 339
    move-result-object p2

    .line 340
    const/4 p4, 0x0

    .line 341
    if-nez p2, :cond_b

    .line 342
    .line 343
    move-object v1, p4

    .line 344
    goto :goto_1

    .line 345
    :cond_b
    const-wide v4, -0xb19fffffc05L

    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    sget-object v1, Ln1;->f:[Ljava/lang/String;

    .line 351
    .line 352
    invoke-static {v4, v5, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 353
    .line 354
    .line 355
    move-result-object v1

    .line 356
    invoke-interface {p2, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 357
    .line 358
    .line 359
    move-result-object v1

    .line 360
    if-eqz v1, :cond_c

    .line 361
    .line 362
    instance-of v4, v1, Ld8;

    .line 363
    .line 364
    if-eqz v4, :cond_c

    .line 365
    .line 366
    check-cast v1, Ld8;

    .line 367
    .line 368
    goto :goto_1

    .line 369
    :cond_c
    new-instance v1, Ld8;

    .line 370
    .line 371
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 372
    .line 373
    .line 374
    iput-object p2, v1, Ld8;->a:Landroid/os/IBinder;

    .line 375
    .line 376
    :goto_1
    new-instance p2, Landroid/os/Bundle;

    .line 377
    .line 378
    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 379
    .line 380
    .line 381
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 382
    .line 383
    .line 384
    move-result v4

    .line 385
    div-int/2addr v4, v2

    .line 386
    iget-object v2, p0, Lp8;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 387
    .line 388
    monitor-enter v2

    .line 389
    :try_start_2
    sget-object v5, Lab;->a:[Ljava/lang/String;

    .line 390
    .line 391
    const-wide v6, -0x5d9bfffffc05L

    .line 392
    .line 393
    .line 394
    .line 395
    .line 396
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 397
    .line 398
    .line 399
    move-result-object v5

    .line 400
    invoke-static {v0}, Lk7;->t(Z)Lk7;

    .line 401
    .line 402
    .line 403
    move-result-object v6

    .line 404
    iget-object v7, p0, Lp8;->a:Ljava/lang/String;

    .line 405
    .line 406
    invoke-virtual {v6, v4, v7, p1}, Lk7;->v(ILjava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    .line 407
    .line 408
    .line 409
    move-result-object v6

    .line 410
    invoke-virtual {p2, v5, v6}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 411
    .line 412
    .line 413
    if-eqz v1, :cond_d

    .line 414
    .line 415
    new-instance p4, Lo8;

    .line 416
    .line 417
    invoke-direct {p4, p1, v4}, Lo8;-><init>(Ljava/lang/String;I)V

    .line 418
    .line 419
    .line 420
    new-instance p1, Ln8;

    .line 421
    .line 422
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 423
    .line 424
    .line 425
    move-result v4

    .line 426
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 427
    .line 428
    .line 429
    move-result v5

    .line 430
    iget-object v6, p0, Lp8;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 431
    .line 432
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 433
    .line 434
    .line 435
    move-result v6

    .line 436
    invoke-direct {p1, v4, v5, v6, v1}, Ln8;-><init>(IIILd8;)V

    .line 437
    .line 438
    .line 439
    iget-object v4, p0, Lp8;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 440
    .line 441
    new-instance v5, Lq1;

    .line 442
    .line 443
    const/16 v6, 0x8

    .line 444
    .line 445
    invoke-direct {v5, v6}, Lq1;-><init>(B)V

    .line 446
    .line 447
    .line 448
    invoke-virtual {v4, p4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 449
    .line 450
    .line 451
    move-result-object v4

    .line 452
    check-cast v4, Ljava/util/Set;

    .line 453
    .line 454
    invoke-interface {v4, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 455
    .line 456
    .line 457
    move-object v8, p4

    .line 458
    move-object p4, p1

    .line 459
    move-object p1, v8

    .line 460
    goto :goto_2

    .line 461
    :catchall_2
    move-exception p0

    .line 462
    goto :goto_4

    .line 463
    :cond_d
    move-object p1, p4

    .line 464
    :goto_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 465
    if-eqz p4, :cond_e

    .line 466
    .line 467
    new-instance v2, Lr6;

    .line 468
    .line 469
    invoke-direct {v2, p0, p1, p4, v0}, Lr6;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;B)V

    .line 470
    .line 471
    .line 472
    :try_start_3
    iget-object p0, v1, Ld8;->a:Landroid/os/IBinder;

    .line 473
    .line 474
    new-instance p1, Ll8;

    .line 475
    .line 476
    invoke-direct {p1, v2}, Ll8;-><init>(Lr6;)V

    .line 477
    .line 478
    .line 479
    invoke-interface {p0, p1, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 480
    .line 481
    .line 482
    goto :goto_3

    .line 483
    :catch_0
    move-exception p0

    .line 484
    sget-object p1, Lab;->a:[Ljava/lang/String;

    .line 485
    .line 486
    const-wide v3, -0x5d9ffffffc05L

    .line 487
    .line 488
    .line 489
    .line 490
    .line 491
    invoke-static {v3, v4, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 492
    .line 493
    .line 494
    move-result-object p4

    .line 495
    const-wide v3, -0x5dbcfffffc05L

    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    invoke-static {v3, v4, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 501
    .line 502
    .line 503
    move-result-object p1

    .line 504
    invoke-static {p4, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 505
    .line 506
    .line 507
    invoke-virtual {v2}, Lr6;->run()V

    .line 508
    .line 509
    .line 510
    :cond_e
    :goto_3
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 511
    .line 512
    .line 513
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 514
    .line 515
    .line 516
    invoke-virtual {p2, p3, v0}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 517
    .line 518
    .line 519
    return v0

    .line 520
    :goto_4
    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 521
    throw p0

    .line 522
    :cond_f
    invoke-static {v0}, Lk7;->t(Z)Lk7;

    .line 523
    .line 524
    .line 525
    move-result-object p0

    .line 526
    invoke-virtual {p0}, Lk7;->e()Z

    .line 527
    .line 528
    .line 529
    move-result p0

    .line 530
    if-eqz p0, :cond_10

    .line 531
    .line 532
    const-wide/16 p0, 0x7

    .line 533
    .line 534
    goto :goto_5

    .line 535
    :cond_10
    const-wide/16 p0, 0x3

    .line 536
    .line 537
    :goto_5
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 538
    .line 539
    .line 540
    invoke-virtual {p3, p0, p1}, Landroid/os/Parcel;->writeLong(J)V

    .line 541
    .line 542
    .line 543
    return v0
.end method
