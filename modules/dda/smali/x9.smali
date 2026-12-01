.class public final synthetic Lx9;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:I

.field public final synthetic c:Z

.field public final synthetic d:I

.field public final synthetic e:Z


# direct methods
.method public synthetic constructor <init>(Laa;Ljava/lang/String;IZIZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lx9;->a:Ljava/lang/String;

    .line 5
    .line 6
    iput p3, p0, Lx9;->b:I

    .line 7
    .line 8
    iput-boolean p4, p0, Lx9;->c:Z

    .line 9
    .line 10
    iput p5, p0, Lx9;->d:I

    .line 11
    .line 12
    iput-boolean p6, p0, Lx9;->e:Z

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 1
    iget-object v0, p0, Lx9;->a:Ljava/lang/String;

    .line 2
    .line 3
    iget v1, p0, Lx9;->b:I

    .line 4
    .line 5
    iget-boolean v2, p0, Lx9;->c:Z

    .line 6
    .line 7
    iget v3, p0, Lx9;->d:I

    .line 8
    .line 9
    invoke-static {v0, v1, v2, v3}, Laa;->g(Ljava/lang/String;IZI)V

    .line 10
    .line 11
    .line 12
    iget-boolean p0, p0, Lx9;->e:Z

    .line 13
    .line 14
    if-eqz p0, :cond_0

    .line 15
    .line 16
    const/4 v3, -0x1

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    move v3, v1

    .line 19
    :goto_0
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 20
    .line 21
    .line 22
    move-result-object v4

    .line 23
    const/4 v5, 0x0

    .line 24
    invoke-static {v0, v3, v4, v5}, Lv8;->o(Ljava/lang/String;ILjava/lang/Boolean;Lorg/lsposed/lspd/models/ModuleInfo;)V

    .line 25
    .line 26
    .line 27
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 28
    .line 29
    if-eqz v2, :cond_1

    .line 30
    .line 31
    const-wide v6, -0x4582fffffc05L

    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    invoke-static {v1, v2, v0}, Lb9;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    :cond_1
    if-eqz p0, :cond_4

    .line 44
    .line 45
    sget-object p0, Lorg/lsposed/lspd/service/Dex2OatService;->d:Lorg/lsposed/lspd/service/Dex2OatService;

    .line 46
    .line 47
    if-nez p0, :cond_2

    .line 48
    .line 49
    goto :goto_1

    .line 50
    :cond_2
    const-wide v1, -0x3badfffffc05L

    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    const-wide v1, -0x3bbcfffffc05L

    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    sget-object p0, Lorg/lsposed/lspd/service/Dex2OatService;->d:Lorg/lsposed/lspd/service/Dex2OatService;

    .line 67
    .line 68
    iget-object p0, p0, Lorg/lsposed/lspd/service/Dex2OatService;->b:Landroid/database/sqlite/SQLiteDatabase;

    .line 69
    .line 70
    const-wide v1, -0x3bc3fffffc05L

    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    const-wide v6, -0x3bd0fffffc05L

    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    filled-new-array {v0}, [Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v4

    .line 92
    invoke-virtual {p0, v1, v2, v4}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 93
    .line 94
    .line 95
    sget-object p0, Lorg/lsposed/lspd/service/Dex2OatService;->d:Lorg/lsposed/lspd/service/Dex2OatService;

    .line 96
    .line 97
    iget-object p0, p0, Lorg/lsposed/lspd/service/Dex2OatService;->b:Landroid/database/sqlite/SQLiteDatabase;

    .line 98
    .line 99
    const-wide v1, -0x3bd8fffffc05L

    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v1

    .line 108
    const-wide v6, -0x3be7fffffc05L

    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    invoke-static {v6, v7, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v2

    .line 117
    filled-new-array {v0, v0}, [Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v4

    .line 121
    invoke-virtual {p0, v1, v2, v4}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 122
    .line 123
    .line 124
    const-wide v1, -0x3c02fffffc05L

    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    const-wide v1, -0x3c11fffffc05L

    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    const-wide v1, -0x3c19fffffc05L

    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    :goto_1
    sget-object p0, Lk7;->B:Lk7;

    .line 149
    .line 150
    if-nez p0, :cond_3

    .line 151
    .line 152
    goto :goto_2

    .line 153
    :cond_3
    invoke-virtual {p0, v0, v5}, Lk7;->H(Ljava/lang/String;Ljava/util/HashMap;)Z

    .line 154
    .line 155
    .line 156
    :cond_4
    :goto_2
    return-void
.end method
