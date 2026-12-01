.class public final Lw2;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final a:Ljava/util/HashMap;

.field public final b:Ljava/io/Serializable;

.field public final c:Ljava/util/AbstractCollection;

.field public final d:Ljava/util/AbstractCollection;

.field public final e:Ljava/util/AbstractCollection;

.field public final f:Ljava/lang/Object;

.field public g:Ljava/lang/Object;

.field public final h:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lk7;)V
    .locals 0

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw2;->h:Ljava/lang/Object;

    .line 116
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lw2;->b:Ljava/io/Serializable;

    .line 117
    new-instance p1, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentSkipListSet;-><init>()V

    iput-object p1, p0, Lw2;->c:Ljava/util/AbstractCollection;

    .line 118
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lw2;->a:Ljava/util/HashMap;

    .line 119
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lw2;->d:Ljava/util/AbstractCollection;

    .line 120
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lw2;->e:Ljava/util/AbstractCollection;

    .line 121
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lw2;->f:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 122
    iput-object p1, p0, Lw2;->g:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lu2;)V
    .locals 1

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lw2;->b:Ljava/io/Serializable;

    .line 108
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lw2;->c:Ljava/util/AbstractCollection;

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lw2;->d:Ljava/util/AbstractCollection;

    .line 110
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lw2;->e:Ljava/util/AbstractCollection;

    .line 111
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lw2;->f:Ljava/lang/Object;

    .line 112
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lw2;->g:Ljava/lang/Object;

    .line 113
    sget-object v0, Lu2;->a:Lu2;

    iput-object v0, p0, Lw2;->h:Ljava/lang/Object;

    .line 114
    const-string v0, "ansi"

    invoke-static {p1, v0}, Lc5;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lw2;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lx2;)V
    .locals 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lw2;->b:Ljava/io/Serializable;

    .line 10
    .line 11
    new-instance v1, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v1, p0, Lw2;->c:Ljava/util/AbstractCollection;

    .line 17
    .line 18
    new-instance v2, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v2, p0, Lw2;->d:Ljava/util/AbstractCollection;

    .line 24
    .line 25
    new-instance v3, Ljava/util/ArrayList;

    .line 26
    .line 27
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object v3, p0, Lw2;->e:Ljava/util/AbstractCollection;

    .line 31
    .line 32
    new-instance v4, Ljava/util/ArrayList;

    .line 33
    .line 34
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 35
    .line 36
    .line 37
    iput-object v4, p0, Lw2;->f:Ljava/lang/Object;

    .line 38
    .line 39
    new-instance v5, Ljava/util/ArrayList;

    .line 40
    .line 41
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 42
    .line 43
    .line 44
    iput-object v5, p0, Lw2;->g:Ljava/lang/Object;

    .line 45
    .line 46
    sget-object v6, Lu2;->a:Lu2;

    .line 47
    .line 48
    iput-object v6, p0, Lw2;->h:Ljava/lang/Object;

    .line 49
    .line 50
    const-string v6, "colorScheme"

    .line 51
    .line 52
    invoke-static {p1, v6}, Lc5;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    iget-object v6, p1, Lx2;->g:Lu2;

    .line 56
    .line 57
    const-string v7, "ansi"

    .line 58
    .line 59
    invoke-static {v6, v7}, Lc5;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    iput-object v6, p0, Lw2;->h:Ljava/lang/Object;

    .line 63
    .line 64
    iget-object v6, p1, Lx2;->a:Ljava/util/List;

    .line 65
    .line 66
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 67
    .line 68
    .line 69
    iget-object v0, p1, Lx2;->b:Ljava/util/List;

    .line 70
    .line 71
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 72
    .line 73
    .line 74
    iget-object v0, p1, Lx2;->c:Ljava/util/List;

    .line 75
    .line 76
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 77
    .line 78
    .line 79
    iget-object v0, p1, Lx2;->d:Ljava/util/List;

    .line 80
    .line 81
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 82
    .line 83
    .line 84
    iget-object v0, p1, Lx2;->e:Ljava/util/List;

    .line 85
    .line 86
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 87
    .line 88
    .line 89
    iget-object v0, p1, Lx2;->f:Ljava/util/List;

    .line 90
    .line 91
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 92
    .line 93
    .line 94
    iget-object p1, p1, Lx2;->h:Ljava/util/Map;

    .line 95
    .line 96
    if-eqz p1, :cond_0

    .line 97
    .line 98
    new-instance v0, Ljava/util/HashMap;

    .line 99
    .line 100
    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 101
    .line 102
    .line 103
    iput-object v0, p0, Lw2;->a:Ljava/util/HashMap;

    .line 104
    .line 105
    :cond_0
    return-void
.end method


# virtual methods
.method public varargs a(Ljava/util/List;[Lp2;)V
    .locals 0

    .line 1
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-interface {p1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public b(Lr0;Ljava/lang/String;)V
    .locals 5

    .line 1
    iget-object v0, p0, Lw2;->c:Ljava/util/AbstractCollection;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/ConcurrentSkipListSet;

    .line 4
    .line 5
    iget-object v1, p0, Lw2;->f:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ljava/util/HashMap;

    .line 8
    .line 9
    new-instance v2, Landroid/util/Pair;

    .line 10
    .line 11
    iget v3, p1, Lr0;->b:I

    .line 12
    .line 13
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    invoke-direct {v2, p2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    new-instance v3, Li7;

    .line 21
    .line 22
    invoke-direct {v3, p0, p2, p1}, Li7;-><init>(Lw2;Ljava/lang/String;Lr0;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    check-cast v1, Ljava/lang/Boolean;

    .line 30
    .line 31
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-nez v1, :cond_0

    .line 36
    .line 37
    goto/16 :goto_1

    .line 38
    .line 39
    :cond_0
    iget-object v1, p1, Lr0;->a:Ljava/lang/String;

    .line 40
    .line 41
    const-wide v2, -0xd2cfffffc05L

    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    sget-object v4, Lab;->a:[Ljava/lang/String;

    .line 47
    .line 48
    invoke-static {v2, v3, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    if-eqz v1, :cond_1

    .line 57
    .line 58
    const-wide p0, -0xd33fffffc05L

    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    invoke-static {p0, p1, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    return-void

    .line 71
    :cond_1
    new-instance v1, Landroid/util/Pair;

    .line 72
    .line 73
    iget-object v2, p1, Lr0;->a:Ljava/lang/String;

    .line 74
    .line 75
    iget v3, p1, Lr0;->b:I

    .line 76
    .line 77
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    new-instance v2, Lj7;

    .line 85
    .line 86
    const/4 v3, 0x0

    .line 87
    invoke-direct {v2, p0, p1, v3}, Lj7;-><init>(Ljava/lang/Object;Landroid/os/Parcelable;B)V

    .line 88
    .line 89
    .line 90
    iget-object v3, p0, Lw2;->a:Ljava/util/HashMap;

    .line 91
    .line 92
    invoke-virtual {v3, v1, v2}, Ljava/util/HashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v1

    .line 96
    check-cast v1, Ljava/util/List;

    .line 97
    .line 98
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 99
    .line 100
    .line 101
    move-result v2

    .line 102
    if-eqz v2, :cond_2

    .line 103
    .line 104
    iget-object p0, p0, Lw2;->d:Ljava/util/AbstractCollection;

    .line 105
    .line 106
    check-cast p0, Ljava/util/HashSet;

    .line 107
    .line 108
    invoke-virtual {p0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 109
    .line 110
    .line 111
    return-void

    .line 112
    :cond_2
    iget-object v2, p0, Lw2;->h:Ljava/lang/Object;

    .line 113
    .line 114
    check-cast v2, Lk7;

    .line 115
    .line 116
    iget-object v2, v2, Lk7;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 117
    .line 118
    invoke-virtual {v2, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-result-object p2

    .line 122
    check-cast p2, Lt9;

    .line 123
    .line 124
    iget-object p1, p1, Lr0;->a:Ljava/lang/String;

    .line 125
    .line 126
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 134
    .line 135
    .line 136
    move-result v0

    .line 137
    if-eqz v0, :cond_3

    .line 138
    .line 139
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 140
    .line 141
    .line 142
    move-result-object v0

    .line 143
    check-cast v0, Lh7;

    .line 144
    .line 145
    iget-object v1, p0, Lw2;->b:Ljava/io/Serializable;

    .line 146
    .line 147
    check-cast v1, Ljava/util/concurrent/ConcurrentHashMap;

    .line 148
    .line 149
    new-instance v2, Lq1;

    .line 150
    .line 151
    const/4 v3, 0x7

    .line 152
    invoke-direct {v2, v3}, Lq1;-><init>(B)V

    .line 153
    .line 154
    .line 155
    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 156
    .line 157
    .line 158
    move-result-object v0

    .line 159
    check-cast v0, Ljava/util/List;

    .line 160
    .line 161
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    goto :goto_0

    .line 165
    :cond_3
    :goto_1
    return-void
.end method

.method public c(Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 4
    .line 5
    .line 6
    invoke-static {p1}, Lr2;->d(Ljava/lang/String;)[Lp2;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-virtual {p0, p2, p1}, Lw2;->a(Ljava/util/List;[Lp2;)V

    .line 11
    .line 12
    .line 13
    :cond_0
    return-void
.end method

.method public d()Z
    .locals 12

    .line 1
    iget-object v0, p0, Lw2;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lk7;

    .line 4
    .line 5
    iget-object v1, v0, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 6
    .line 7
    :try_start_0
    sget-object v2, Lua;->g:Lc8;

    .line 8
    .line 9
    if-eqz v2, :cond_0

    .line 10
    .line 11
    invoke-virtual {v2}, Lc8;->d()Landroid/content/pm/ActivityInfo;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    iput-object v2, p0, Lw2;->g:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    .line 17
    :catchall_0
    :cond_0
    iget-object v3, v0, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 18
    .line 19
    const-wide v4, -0xd3afffffc05L

    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 25
    .line 26
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    const-wide v5, -0xd48fffffc05L

    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v5

    .line 39
    const-wide v6, -0xd58fffffc05L

    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v6

    .line 48
    filled-new-array {v5, v6}, [Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v5

    .line 52
    const-wide v6, -0xd60fffffc05L

    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v6

    .line 61
    const/4 v9, 0x0

    .line 62
    const/4 v10, 0x0

    .line 63
    const/4 v7, 0x0

    .line 64
    const/4 v8, 0x0

    .line 65
    invoke-virtual/range {v3 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    const-wide v4, -0xd6cfffffc05L

    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    :try_start_1
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v4

    .line 78
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 79
    .line 80
    .line 81
    move-result v4

    .line 82
    const-wide v5, -0xd7cfffffc05L

    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v5

    .line 91
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 92
    .line 93
    .line 94
    move-result v5

    .line 95
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    .line 96
    .line 97
    .line 98
    move-result v6

    .line 99
    if-eqz v6, :cond_3

    .line 100
    .line 101
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v6

    .line 105
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I

    .line 106
    .line 107
    .line 108
    move-result v7

    .line 109
    iget-object v8, v0, Lk7;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 110
    .line 111
    invoke-virtual {v8, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v8

    .line 115
    check-cast v8, Lt9;

    .line 116
    .line 117
    if-nez v8, :cond_1

    .line 118
    .line 119
    goto :goto_0

    .line 120
    :cond_1
    iget-object v8, v8, Lt9;->e:Lna;

    .line 121
    .line 122
    iget v8, v8, Lna;->d:I

    .line 123
    .line 124
    invoke-static {v8}, Lorg/lsposed/lspd/models/ModuleInfo;->b(I)Z

    .line 125
    .line 126
    .line 127
    move-result v8

    .line 128
    if-nez v8, :cond_2

    .line 129
    .line 130
    goto :goto_0

    .line 131
    :cond_2
    iget-object v8, p0, Lw2;->c:Ljava/util/AbstractCollection;

    .line 132
    .line 133
    check-cast v8, Ljava/util/concurrent/ConcurrentSkipListSet;

    .line 134
    .line 135
    invoke-virtual {v8, v6}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    .line 136
    .line 137
    .line 138
    new-instance v8, Lr0;

    .line 139
    .line 140
    invoke-direct {v8}, Lr0;-><init>()V

    .line 141
    .line 142
    .line 143
    iput-object v6, v8, Lr0;->a:Ljava/lang/String;

    .line 144
    .line 145
    iput v7, v8, Lr0;->b:I

    .line 146
    .line 147
    invoke-virtual {p0, v8, v6}, Lw2;->b(Lr0;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 148
    .line 149
    .line 150
    goto :goto_0

    .line 151
    :catchall_1
    move-exception v0

    .line 152
    move-object p0, v0

    .line 153
    goto/16 :goto_6

    .line 154
    .line 155
    :cond_3
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 156
    .line 157
    .line 158
    iget-object v4, v0, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 159
    .line 160
    const-wide v5, -0xd84fffffc05L

    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v5

    .line 169
    const-wide v6, -0xdc4fffffc05L

    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v3

    .line 178
    const-wide v6, -0xdd1fffffc05L

    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    move-result-object v6

    .line 187
    const-wide v7, -0xdfbfffffc05L

    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v7

    .line 196
    filled-new-array {v3, v6, v7}, [Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object v6

    .line 200
    const-wide v7, -0xe15fffffc05L

    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v7

    .line 209
    const/4 v10, 0x0

    .line 210
    const/4 v11, 0x0

    .line 211
    const/4 v8, 0x0

    .line 212
    const/4 v9, 0x0

    .line 213
    invoke-virtual/range {v4 .. v11}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 214
    .line 215
    .line 216
    move-result-object v3

    .line 217
    const-wide v4, -0xe2ffffffc05L

    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    :try_start_2
    invoke-static {v4, v5, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v4

    .line 226
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 227
    .line 228
    .line 229
    move-result v4

    .line 230
    const-wide v5, -0xe3cfffffc05L

    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    invoke-static {v5, v6, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v5

    .line 239
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 240
    .line 241
    .line 242
    move-result v5

    .line 243
    const-wide v6, -0xe4dfffffc05L

    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 249
    .line 250
    .line 251
    move-result-object v6

    .line 252
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 253
    .line 254
    .line 255
    move-result v6

    .line 256
    :goto_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    .line 257
    .line 258
    .line 259
    move-result v7

    .line 260
    if-eqz v7, :cond_4

    .line 261
    .line 262
    new-instance v7, Lr0;

    .line 263
    .line 264
    invoke-direct {v7}, Lr0;-><init>()V

    .line 265
    .line 266
    .line 267
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object v8

    .line 271
    iput-object v8, v7, Lr0;->a:Ljava/lang/String;

    .line 272
    .line 273
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getInt(I)I

    .line 274
    .line 275
    .line 276
    move-result v8

    .line 277
    iput v8, v7, Lr0;->b:I

    .line 278
    .line 279
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 280
    .line 281
    .line 282
    move-result-object v8

    .line 283
    invoke-virtual {p0, v7, v8}, Lw2;->b(Lr0;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 284
    .line 285
    .line 286
    goto :goto_1

    .line 287
    :catchall_2
    move-exception v0

    .line 288
    move-object p0, v0

    .line 289
    goto/16 :goto_4

    .line 290
    .line 291
    :cond_4
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 292
    .line 293
    .line 294
    invoke-static {}, Lf5;->s()Z

    .line 295
    .line 296
    .line 297
    move-result v3

    .line 298
    if-eqz v3, :cond_7

    .line 299
    .line 300
    iget-object v3, p0, Lw2;->d:Ljava/util/AbstractCollection;

    .line 301
    .line 302
    check-cast v3, Ljava/util/HashSet;

    .line 303
    .line 304
    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 305
    .line 306
    .line 307
    move-result-object v3

    .line 308
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 309
    .line 310
    .line 311
    move-result v4

    .line 312
    const/4 v5, 0x2

    .line 313
    if-eqz v4, :cond_5

    .line 314
    .line 315
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 316
    .line 317
    .line 318
    move-result-object v4

    .line 319
    check-cast v4, Lr0;

    .line 320
    .line 321
    const-wide v6, -0xc9afffffc05L

    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 327
    .line 328
    .line 329
    const-wide v6, -0xca9fffffc05L

    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    iget-object v6, v4, Lr0;->a:Ljava/lang/String;

    .line 338
    .line 339
    const-wide v6, -0xcc5fffffc05L

    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 345
    .line 346
    .line 347
    const-wide v6, -0x1dcffffffc05L

    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 353
    .line 354
    .line 355
    const-wide v6, -0x1ddefffffc05L

    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 361
    .line 362
    .line 363
    new-instance v6, Lo6;

    .line 364
    .line 365
    invoke-direct {v6, v0, v4, v5}, Lo6;-><init>(Lk7;Ljava/lang/Object;B)V

    .line 366
    .line 367
    .line 368
    invoke-static {v1, v6}, Lk7;->o(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/function/Supplier;)Ljava/lang/Object;

    .line 369
    .line 370
    .line 371
    move-result-object v4

    .line 372
    check-cast v4, Ljava/lang/Boolean;

    .line 373
    .line 374
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 375
    .line 376
    .line 377
    goto :goto_2

    .line 378
    :cond_5
    iget-object v3, p0, Lw2;->e:Ljava/util/AbstractCollection;

    .line 379
    .line 380
    check-cast v3, Ljava/util/HashSet;

    .line 381
    .line 382
    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 383
    .line 384
    .line 385
    move-result-object v3

    .line 386
    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 387
    .line 388
    .line 389
    move-result v4

    .line 390
    if-eqz v4, :cond_6

    .line 391
    .line 392
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 393
    .line 394
    .line 395
    move-result-object v4

    .line 396
    check-cast v4, Lr0;

    .line 397
    .line 398
    const-wide v6, -0xcc7fffffc05L

    .line 399
    .line 400
    .line 401
    .line 402
    .line 403
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 404
    .line 405
    .line 406
    const-wide v6, -0xcd6fffffc05L

    .line 407
    .line 408
    .line 409
    .line 410
    .line 411
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 412
    .line 413
    .line 414
    iget-object v6, v4, Lr0;->a:Ljava/lang/String;

    .line 415
    .line 416
    const-wide v6, -0xcf1fffffc05L

    .line 417
    .line 418
    .line 419
    .line 420
    .line 421
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 422
    .line 423
    .line 424
    iget v6, v4, Lr0;->b:I

    .line 425
    .line 426
    iget-object v7, v4, Lr0;->a:Ljava/lang/String;

    .line 427
    .line 428
    invoke-virtual {v0, v7, v6}, Lk7;->D(Ljava/lang/String;I)V

    .line 429
    .line 430
    .line 431
    iget-object v4, v4, Lr0;->a:Ljava/lang/String;

    .line 432
    .line 433
    const-wide v6, -0x2030fffffc05L

    .line 434
    .line 435
    .line 436
    .line 437
    .line 438
    invoke-static {v6, v7, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 439
    .line 440
    .line 441
    move-result-object v6

    .line 442
    const-wide v7, -0x203efffffc05L

    .line 443
    .line 444
    .line 445
    .line 446
    .line 447
    invoke-static {v7, v8, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 448
    .line 449
    .line 450
    move-result-object v7

    .line 451
    filled-new-array {v4}, [Ljava/lang/String;

    .line 452
    .line 453
    .line 454
    move-result-object v4

    .line 455
    invoke-virtual {v1, v6, v7, v4}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 456
    .line 457
    .line 458
    goto :goto_3

    .line 459
    :cond_6
    iget-object p0, p0, Lw2;->b:Ljava/io/Serializable;

    .line 460
    .line 461
    check-cast p0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 462
    .line 463
    new-instance v0, Lf7;

    .line 464
    .line 465
    invoke-direct {v0, v5}, Lf7;-><init>(B)V

    .line 466
    .line 467
    .line 468
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 469
    .line 470
    .line 471
    const/4 p0, 0x1

    .line 472
    return p0

    .line 473
    :cond_7
    const-wide v3, -0xcf3fffffc05L

    .line 474
    .line 475
    .line 476
    .line 477
    .line 478
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 479
    .line 480
    .line 481
    move-result-object p0

    .line 482
    const-wide v3, -0xd02fffffc05L

    .line 483
    .line 484
    .line 485
    .line 486
    .line 487
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 488
    .line 489
    .line 490
    move-result-object v1

    .line 491
    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    .line 493
    .line 494
    invoke-virtual {v0}, Lk7;->d()V

    .line 495
    .line 496
    .line 497
    const/4 p0, 0x0

    .line 498
    return p0

    .line 499
    :goto_4
    if-eqz v3, :cond_8

    .line 500
    .line 501
    :try_start_3
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 502
    .line 503
    .line 504
    goto :goto_5

    .line 505
    :catchall_3
    move-exception v0

    .line 506
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 507
    .line 508
    .line 509
    :cond_8
    :goto_5
    throw p0

    .line 510
    :goto_6
    if-eqz v3, :cond_9

    .line 511
    .line 512
    :try_start_4
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 513
    .line 514
    .line 515
    goto :goto_7

    .line 516
    :catchall_4
    move-exception v0

    .line 517
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 518
    .line 519
    .line 520
    :cond_9
    :goto_7
    throw p0
.end method
