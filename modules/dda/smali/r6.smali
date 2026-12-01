.class public final synthetic Lr6;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;B)V
    .locals 0

    .line 1
    iput-byte p4, p0, Lr6;->a:B

    .line 2
    .line 3
    iput-object p1, p0, Lr6;->b:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p2, p0, Lr6;->c:Ljava/lang/Object;

    .line 6
    .line 7
    iput-object p3, p0, Lr6;->d:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 1
    iget-byte v0, p0, Lr6;->a:B

    .line 2
    .line 3
    iget-object v1, p0, Lr6;->d:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lr6;->c:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object p0, p0, Lr6;->b:Ljava/lang/Object;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    check-cast p0, Laa;

    .line 13
    .line 14
    check-cast v2, Landroid/content/pm/PackageInfo;

    .line 15
    .line 16
    check-cast v1, Landroid/content/pm/ApplicationInfo;

    .line 17
    .line 18
    iget-object v0, p0, Laa;->d:Ljava/util/concurrent/ConcurrentHashMap;

    .line 19
    .line 20
    iget-object v3, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    check-cast v0, Ljava/util/Set;

    .line 27
    .line 28
    new-instance v3, Ljava/util/HashSet;

    .line 29
    .line 30
    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 31
    .line 32
    .line 33
    iget-object v4, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 34
    .line 35
    if-eqz v4, :cond_0

    .line 36
    .line 37
    invoke-virtual {v3, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    :cond_0
    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    .line 41
    .line 42
    if-eqz v1, :cond_1

    .line 43
    .line 44
    invoke-static {v3, v1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    :cond_1
    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    if-eqz v0, :cond_2

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_2
    const/4 v0, -0x1

    .line 55
    const/4 v1, 0x0

    .line 56
    invoke-virtual {p0, v2, v1, v1, v0}, Laa;->h(Landroid/content/pm/PackageInfo;ZZI)V

    .line 57
    .line 58
    .line 59
    :goto_0
    return-void

    .line 60
    :pswitch_0
    check-cast p0, Lp8;

    .line 61
    .line 62
    check-cast v2, Lo8;

    .line 63
    .line 64
    check-cast v1, Ln8;

    .line 65
    .line 66
    iget-object p0, p0, Lp8;->c:Ljava/util/concurrent/ConcurrentHashMap;

    .line 67
    .line 68
    new-instance v0, Lq6;

    .line 69
    .line 70
    const/4 v3, 0x3

    .line 71
    invoke-direct {v0, v1, v3}, Lq6;-><init>(Ljava/lang/Object;B)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {p0, v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfPresent(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    return-void

    .line 78
    :pswitch_1
    check-cast p0, Lk7;

    .line 79
    .line 80
    check-cast v2, Ljava/lang/String;

    .line 81
    .line 82
    check-cast v1, Ljava/util/List;

    .line 83
    .line 84
    invoke-virtual {p0, v2}, Lk7;->m(Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    iget-object p0, p0, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 88
    .line 89
    const-wide v3, -0x25ddfffffc05L

    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 95
    .line 96
    invoke-static {v3, v4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v3

    .line 100
    const-wide v4, -0x25e3fffffc05L

    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v4

    .line 109
    filled-new-array {v2}, [Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v5

    .line 113
    invoke-virtual {p0, v3, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 114
    .line 115
    .line 116
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 117
    .line 118
    .line 119
    move-result-object v1

    .line 120
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 121
    .line 122
    .line 123
    move-result v3

    .line 124
    if-eqz v3, :cond_4

    .line 125
    .line 126
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v3

    .line 130
    check-cast v3, Lr0;

    .line 131
    .line 132
    iget-object v4, v3, Lr0;->a:Ljava/lang/String;

    .line 133
    .line 134
    const-wide v5, -0x25f7fffffc05L

    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v5

    .line 143
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    move-result v4

    .line 147
    if-eqz v4, :cond_3

    .line 148
    .line 149
    iget v4, v3, Lr0;->b:I

    .line 150
    .line 151
    if-eqz v4, :cond_3

    .line 152
    .line 153
    goto :goto_1

    .line 154
    :cond_3
    new-instance v4, Landroid/content/ContentValues;

    .line 155
    .line 156
    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 157
    .line 158
    .line 159
    const-wide v5, -0x25fefffffc05L

    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v5

    .line 168
    invoke-virtual {v4, v5, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    .line 170
    .line 171
    const-wide v5, -0x260efffffc05L

    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object v5

    .line 180
    iget-object v6, v3, Lr0;->a:Ljava/lang/String;

    .line 181
    .line 182
    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    .line 184
    .line 185
    const-wide v5, -0x261bfffffc05L

    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object v5

    .line 194
    iget v3, v3, Lr0;->b:I

    .line 195
    .line 196
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 197
    .line 198
    .line 199
    move-result-object v3

    .line 200
    invoke-virtual {v4, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 201
    .line 202
    .line 203
    const-wide v5, -0x2623fffffc05L

    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    invoke-static {v5, v6, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v3

    .line 212
    const/4 v5, 0x0

    .line 213
    const/4 v6, 0x4

    .line 214
    invoke-virtual {p0, v3, v5, v4, v6}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 215
    .line 216
    .line 217
    goto :goto_1

    .line 218
    :cond_4
    return-void

    .line 219
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
