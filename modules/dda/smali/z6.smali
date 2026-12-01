.class public final synthetic Lz6;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lk7;

.field public final synthetic b:Z

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Landroid/util/ArrayMap;

.field public final synthetic g:Ljava/util/HashMap;


# direct methods
.method public synthetic constructor <init>(Lk7;ZLjava/lang/String;ILjava/lang/String;Landroid/util/ArrayMap;Ljava/util/HashMap;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lz6;->a:Lk7;

    .line 5
    .line 6
    iput-boolean p2, p0, Lz6;->b:Z

    .line 7
    .line 8
    iput-object p3, p0, Lz6;->c:Ljava/lang/String;

    .line 9
    .line 10
    iput p4, p0, Lz6;->d:I

    .line 11
    .line 12
    iput-object p5, p0, Lz6;->e:Ljava/lang/String;

    .line 13
    .line 14
    iput-object p6, p0, Lz6;->f:Landroid/util/ArrayMap;

    .line 15
    .line 16
    iput-object p7, p0, Lz6;->g:Ljava/util/HashMap;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    .line 1
    iget-object v0, p0, Lz6;->a:Lk7;

    .line 2
    .line 3
    iget-object v0, v0, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 4
    .line 5
    iget-boolean v1, p0, Lz6;->b:Z

    .line 6
    .line 7
    iget-object v2, p0, Lz6;->c:Ljava/lang/String;

    .line 8
    .line 9
    iget v3, p0, Lz6;->d:I

    .line 10
    .line 11
    iget-object v4, p0, Lz6;->e:Ljava/lang/String;

    .line 12
    .line 13
    sget-object v5, Lab;->a:[Ljava/lang/String;

    .line 14
    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    const-wide v6, -0x2717fffffc05L

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    const-wide v6, -0x2726fffffc05L

    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v6

    .line 35
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v7

    .line 39
    filled-new-array {v2, v7, v4}, [Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v7

    .line 43
    invoke-virtual {v0, v1, v6, v7}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 44
    .line 45
    .line 46
    :cond_0
    iget-object v1, p0, Lz6;->f:Landroid/util/ArrayMap;

    .line 47
    .line 48
    invoke-virtual {v1}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 53
    .line 54
    .line 55
    move-result-object v1

    .line 56
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 57
    .line 58
    .line 59
    move-result v6

    .line 60
    if-eqz v6, :cond_2

    .line 61
    .line 62
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v6

    .line 66
    check-cast v6, Ljava/util/Map$Entry;

    .line 67
    .line 68
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v7

    .line 72
    check-cast v7, Ljava/lang/String;

    .line 73
    .line 74
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v6

    .line 78
    instance-of v8, v6, Ljava/io/Serializable;

    .line 79
    .line 80
    iget-object v9, p0, Lz6;->g:Ljava/util/HashMap;

    .line 81
    .line 82
    if-eqz v8, :cond_1

    .line 83
    .line 84
    invoke-virtual {v9, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    new-instance v8, Landroid/content/ContentValues;

    .line 88
    .line 89
    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    .line 90
    .line 91
    .line 92
    const-wide v9, -0x2757fffffc05L

    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    invoke-static {v9, v10, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v9

    .line 101
    invoke-virtual {v8, v9, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    const-wide v9, -0x2762fffffc05L

    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    invoke-static {v9, v10, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v9

    .line 113
    invoke-virtual {v8, v9, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    const-wide v9, -0x276bfffffc05L

    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    invoke-static {v9, v10, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v7

    .line 125
    check-cast v6, Ljava/io/Serializable;

    .line 126
    .line 127
    invoke-static {v6}, Lab;->z(Ljava/io/Serializable;)[B

    .line 128
    .line 129
    .line 130
    move-result-object v6

    .line 131
    invoke-virtual {v8, v7, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 132
    .line 133
    .line 134
    const-wide v6, -0x2770fffffc05L

    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v6

    .line 143
    invoke-virtual {v8, v6, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    const-wide v6, -0x2780fffffc05L

    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v6

    .line 155
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v7

    .line 159
    invoke-virtual {v8, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    .line 161
    .line 162
    const-wide v6, -0x2788fffffc05L

    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v6

    .line 171
    const/4 v7, 0x0

    .line 172
    const/4 v9, 0x5

    .line 173
    invoke-virtual {v0, v6, v7, v8, v9}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 174
    .line 175
    .line 176
    goto :goto_0

    .line 177
    :cond_1
    invoke-virtual {v9, v7}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    const-wide v8, -0x2797fffffc05L

    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    invoke-static {v8, v9, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object v6

    .line 189
    const-wide v8, -0x27a6fffffc05L

    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    invoke-static {v8, v9, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v8

    .line 198
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 199
    .line 200
    .line 201
    move-result-object v9

    .line 202
    filled-new-array {v2, v9, v4, v7}, [Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    move-result-object v7

    .line 206
    invoke-virtual {v0, v6, v8, v7}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 207
    .line 208
    .line 209
    goto/16 :goto_0

    .line 210
    .line 211
    :cond_2
    return-void
.end method
