.class public final synthetic Lr8;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lv8;

.field public final synthetic b:Z

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Lv8;ZLjava/lang/String;Landroid/content/Intent;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lr8;->a:Lv8;

    .line 5
    .line 6
    iput-boolean p2, p0, Lr8;->b:Z

    .line 7
    .line 8
    iput-object p3, p0, Lr8;->c:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p4, p0, Lr8;->d:Landroid/content/Intent;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 1
    iget-object v0, p0, Lr8;->a:Lv8;

    .line 2
    .line 3
    iget-object v1, p0, Lr8;->c:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v2, p0, Lr8;->d:Landroid/content/Intent;

    .line 6
    .line 7
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 8
    .line 9
    :try_start_0
    iget-object v4, v0, Lv8;->b:Lu8;

    .line 10
    .line 11
    if-eqz v4, :cond_0

    .line 12
    .line 13
    iget-object v5, v4, Lu8;->a:Landroid/os/IBinder;

    .line 14
    .line 15
    invoke-interface {v5}, Landroid/os/IBinder;->isBinderAlive()Z

    .line 16
    .line 17
    .line 18
    move-result v5
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 19
    if-eqz v5, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    const/4 v4, 0x0

    .line 23
    :goto_0
    iget-boolean p0, p0, Lr8;->b:Z

    .line 24
    .line 25
    const/4 v5, 0x1

    .line 26
    const/4 v6, 0x0

    .line 27
    if-nez p0, :cond_2

    .line 28
    .line 29
    if-eqz v4, :cond_2

    .line 30
    .line 31
    :try_start_1
    iget-object p0, v4, Lu8;->a:Landroid/os/IBinder;

    .line 32
    .line 33
    invoke-interface {p0}, Landroid/os/IBinder;->isBinderAlive()Z

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    if-nez p0, :cond_1

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_1
    move p0, v6

    .line 41
    goto :goto_2

    .line 42
    :cond_2
    :goto_1
    move p0, v5

    .line 43
    :goto_2
    const-wide v7, -0x5948fffffc05L

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    invoke-static {v7, v8, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result v4

    .line 56
    if-eqz v4, :cond_3

    .line 57
    .line 58
    if-eqz p0, :cond_3

    .line 59
    .line 60
    move v4, v5

    .line 61
    goto :goto_3

    .line 62
    :cond_3
    move v4, v6

    .line 63
    :goto_3
    if-eqz v4, :cond_4

    .line 64
    .line 65
    iget-boolean v7, v0, Lv8;->c:Z

    .line 66
    .line 67
    if-eqz v7, :cond_4

    .line 68
    .line 69
    const-wide v0, -0x595afffffc05L

    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    invoke-static {v0, v1, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    const-wide v0, -0x5969fffffc05L

    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    invoke-static {v0, v1, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    return-void

    .line 86
    :catch_0
    move-exception p0

    .line 87
    goto :goto_5

    .line 88
    :cond_4
    if-eqz p0, :cond_6

    .line 89
    .line 90
    if-eqz v1, :cond_6

    .line 91
    .line 92
    invoke-static {}, Ln1;->b()Landroid/app/IActivityManager;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    if-nez p0, :cond_5

    .line 97
    .line 98
    goto :goto_4

    .line 99
    :cond_5
    invoke-interface {p0, v1, v6}, Landroid/app/IActivityManager;->forceStopPackage(Ljava/lang/String;I)V

    .line 100
    .line 101
    .line 102
    :goto_4
    const-wide v7, -0x59a4fffffc05L

    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    invoke-static {v7, v8, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    const-wide v7, -0x59b3fffffc05L

    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    invoke-static {v7, v8, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    if-eqz v4, :cond_6

    .line 119
    .line 120
    iput-boolean v5, v0, Lv8;->c:Z

    .line 121
    .line 122
    :cond_6
    invoke-static {}, Lv8;->q()V

    .line 123
    .line 124
    .line 125
    const-wide v0, -0x59d7fffffc05L

    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    invoke-static {v0, v1, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    invoke-virtual {v2}, Landroid/content/Intent;->getType()Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    invoke-static {p0, v2, v0, v6}, Ln1;->i(Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;I)I

    .line 139
    .line 140
    .line 141
    const-wide v0, -0x59dffffffc05L

    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    invoke-static {v0, v1, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    const-wide v0, -0x59eefffffc05L

    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    invoke-static {v0, v1, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 155
    .line 156
    .line 157
    return-void

    .line 158
    :goto_5
    const-wide v0, -0x59fffffffc05L

    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    invoke-static {v0, v1, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    const-wide v1, -0x5a0efffffc05L

    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 177
    .line 178
    .line 179
    return-void
.end method
