.class public final synthetic Ls6;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Lk7;

.field public final synthetic c:Ljava/util/ArrayList;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:I


# direct methods
.method public synthetic constructor <init>(Lk7;Ljava/util/ArrayList;Ljava/lang/String;IB)V
    .locals 0

    .line 1
    iput-byte p5, p0, Ls6;->a:B

    .line 2
    .line 3
    iput-object p1, p0, Ls6;->b:Lk7;

    .line 4
    .line 5
    iput-object p2, p0, Ls6;->c:Ljava/util/ArrayList;

    .line 6
    .line 7
    iput-object p3, p0, Ls6;->d:Ljava/lang/String;

    .line 8
    .line 9
    iput p4, p0, Ls6;->e:I

    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    .line 1
    iget-byte v0, p0, Ls6;->a:B

    .line 2
    .line 3
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    iget v3, p0, Ls6;->e:I

    .line 7
    .line 8
    iget-object v4, p0, Ls6;->d:Ljava/lang/String;

    .line 9
    .line 10
    iget-object v5, p0, Ls6;->c:Ljava/util/ArrayList;

    .line 11
    .line 12
    iget-object p0, p0, Ls6;->b:Lk7;

    .line 13
    .line 14
    packed-switch v0, :pswitch_data_0

    .line 15
    .line 16
    .line 17
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    :goto_0
    if-ge v2, v0, :cond_0

    .line 22
    .line 23
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v6

    .line 27
    add-int/lit8 v2, v2, 0x1

    .line 28
    .line 29
    check-cast v6, Ljava/lang/String;

    .line 30
    .line 31
    iget-object v7, p0, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 32
    .line 33
    const-wide v8, -0x2502fffffc05L

    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    invoke-static {v8, v9, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v8

    .line 42
    const-wide v9, -0x2508fffffc05L

    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    invoke-static {v9, v10, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v9

    .line 51
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v10

    .line 55
    filled-new-array {v4, v6, v10}, [Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v6

    .line 59
    invoke-virtual {v7, v8, v9, v6}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 60
    .line 61
    .line 62
    goto :goto_0

    .line 63
    :cond_0
    return-void

    .line 64
    :pswitch_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    :goto_1
    if-ge v2, v0, :cond_1

    .line 72
    .line 73
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v6

    .line 77
    add-int/lit8 v2, v2, 0x1

    .line 78
    .line 79
    check-cast v6, Ljava/lang/String;

    .line 80
    .line 81
    new-instance v7, Landroid/content/ContentValues;

    .line 82
    .line 83
    invoke-direct {v7}, Landroid/content/ContentValues;-><init>()V

    .line 84
    .line 85
    .line 86
    const-wide v8, -0x2541fffffc05L

    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
    invoke-static {v8, v9, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v8

    .line 95
    invoke-virtual {v7, v8, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    const-wide v8, -0x2551fffffc05L

    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    invoke-static {v8, v9, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v8

    .line 107
    invoke-virtual {v7, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    const-wide v8, -0x255efffffc05L

    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    invoke-static {v8, v9, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v6

    .line 119
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 120
    .line 121
    .line 122
    move-result-object v8

    .line 123
    invoke-virtual {v7, v6, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 124
    .line 125
    .line 126
    iget-object v6, p0, Lk7;->a:Landroid/database/sqlite/SQLiteDatabase;

    .line 127
    .line 128
    const-wide v8, -0x2566fffffc05L

    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    invoke-static {v8, v9, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v8

    .line 137
    const/4 v9, 0x0

    .line 138
    const/4 v10, 0x4

    .line 139
    invoke-virtual {v6, v8, v9, v7, v10}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 140
    .line 141
    .line 142
    goto :goto_1

    .line 143
    :cond_1
    return-void

    .line 144
    nop

    .line 145
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
