.class public final synthetic Lt6;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lk7;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lk7;Ljava/util/ArrayList;Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lt6;->a:Lk7;

    .line 5
    .line 6
    iput-object p2, p0, Lt6;->b:Ljava/util/ArrayList;

    .line 7
    .line 8
    iput-object p3, p0, Lt6;->c:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p4, p0, Lt6;->d:Ljava/util/ArrayList;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    .line 1
    iget-object v0, p0, Lt6;->a:Lk7;

    .line 2
    .line 3
    iget-object v1, v0, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 4
    .line 5
    iget-object v2, p0, Lt6;->b:Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    const/4 v4, 0x0

    .line 12
    move v5, v4

    .line 13
    :goto_0
    iget-object v6, p0, Lt6;->c:Ljava/lang/String;

    .line 14
    .line 15
    sget-object v7, Lab;->a:[Ljava/lang/String;

    .line 16
    .line 17
    if-ge v5, v3, :cond_0

    .line 18
    .line 19
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v8

    .line 23
    add-int/lit8 v5, v5, 0x1

    .line 24
    .line 25
    check-cast v8, Lr0;

    .line 26
    .line 27
    const-wide v9, -0x256cfffffc05L

    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    invoke-static {v9, v10, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v9

    .line 36
    const-wide v10, -0x2572fffffc05L

    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    invoke-static {v10, v11, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v7

    .line 45
    iget-object v10, v8, Lr0;->a:Ljava/lang/String;

    .line 46
    .line 47
    iget v8, v8, Lr0;->b:I

    .line 48
    .line 49
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v8

    .line 53
    filled-new-array {v6, v10, v8}, [Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v6

    .line 57
    invoke-virtual {v1, v9, v7, v6}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 58
    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_0
    iget-object p0, p0, Lt6;->d:Ljava/util/ArrayList;

    .line 62
    .line 63
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 64
    .line 65
    .line 66
    move-result v2

    .line 67
    if-nez v2, :cond_1

    .line 68
    .line 69
    invoke-virtual {v0, v6}, Lk7;->m(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    :cond_1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 73
    .line 74
    .line 75
    move-result v0

    .line 76
    :goto_1
    if-ge v4, v0, :cond_3

    .line 77
    .line 78
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v2

    .line 82
    add-int/lit8 v4, v4, 0x1

    .line 83
    .line 84
    check-cast v2, Lr0;

    .line 85
    .line 86
    iget-object v3, v2, Lr0;->a:Ljava/lang/String;

    .line 87
    .line 88
    const-wide v8, -0x25abfffffc05L

    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v5

    .line 97
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    move-result v3

    .line 101
    if-eqz v3, :cond_2

    .line 102
    .line 103
    iget v3, v2, Lr0;->b:I

    .line 104
    .line 105
    if-eqz v3, :cond_2

    .line 106
    .line 107
    goto :goto_1

    .line 108
    :cond_2
    new-instance v3, Landroid/content/ContentValues;

    .line 109
    .line 110
    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 111
    .line 112
    .line 113
    const-wide v8, -0x25b2fffffc05L

    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v5

    .line 122
    invoke-virtual {v3, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    const-wide v8, -0x25c2fffffc05L

    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object v5

    .line 134
    iget-object v8, v2, Lr0;->a:Ljava/lang/String;

    .line 135
    .line 136
    invoke-virtual {v3, v5, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    const-wide v8, -0x25cffffffc05L

    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object v5

    .line 148
    iget v2, v2, Lr0;->b:I

    .line 149
    .line 150
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 151
    .line 152
    .line 153
    move-result-object v2

    .line 154
    invoke-virtual {v3, v5, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 155
    .line 156
    .line 157
    const-wide v8, -0x25d7fffffc05L

    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    invoke-static {v8, v9, v7}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object v2

    .line 166
    const/4 v5, 0x0

    .line 167
    const/4 v8, 0x4

    .line 168
    invoke-virtual {v1, v2, v5, v3, v8}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 169
    .line 170
    .line 171
    goto :goto_1

    .line 172
    :cond_3
    return-void
.end method
