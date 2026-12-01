.class public final Lu8;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final a:Landroid/os/IBinder;

.field public final b:I

.field public final c:I

.field public final d:Lt8;

.field public final synthetic e:Lv8;


# direct methods
.method public constructor <init>(Lv8;Landroid/os/IBinder;II)V
    .locals 12

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 5
    .line 6
    iput-object p1, p0, Lu8;->e:Lv8;

    .line 7
    .line 8
    new-instance v7, Lt8;

    .line 9
    .line 10
    invoke-direct {v7}, Landroid/app/IServiceConnection$Stub;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v7, p0, Lu8;->d:Lt8;

    .line 14
    .line 15
    iput-object p0, p1, Lv8;->b:Lu8;

    .line 16
    .line 17
    iput p3, p0, Lu8;->b:I

    .line 18
    .line 19
    move/from16 v0, p4

    .line 20
    .line 21
    iput v0, p0, Lu8;->c:I

    .line 22
    .line 23
    iput-object p2, p0, Lu8;->a:Landroid/os/IBinder;

    .line 24
    .line 25
    const/4 v0, 0x0

    .line 26
    :try_start_0
    invoke-interface {p2, p0, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 27
    .line 28
    .line 29
    sget-boolean p0, Lfb;->a:Z

    .line 30
    .line 31
    if-eqz p0, :cond_2

    .line 32
    .line 33
    new-instance v5, Landroid/content/Intent;

    .line 34
    .line 35
    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    .line 36
    .line 37
    .line 38
    const-wide v2, -0x804ffffffc05L

    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-static {p0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-virtual {v5, p0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v5}, Landroid/content/Intent;->getType()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v6

    .line 58
    const-wide v2, -0x808bfffffc05L

    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v9

    .line 67
    invoke-static {}, Ln1;->b()Landroid/app/IActivityManager;

    .line 68
    .line 69
    .line 70
    move-result-object v2

    .line 71
    if-eqz v2, :cond_2

    .line 72
    .line 73
    sget-object p0, Ln1;->c:Landroid/app/IApplicationThread;

    .line 74
    .line 75
    if-nez p0, :cond_0

    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_0
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 79
    .line 80
    const/16 p2, 0x22

    .line 81
    .line 82
    const/4 v11, 0x0

    .line 83
    if-lt p0, p2, :cond_1

    .line 84
    .line 85
    sget-object v3, Ln1;->c:Landroid/app/IApplicationThread;

    .line 86
    .line 87
    sget-object v4, Ln1;->d:Landroid/os/IBinder;

    .line 88
    .line 89
    move-object v10, v9

    .line 90
    const-wide/16 v8, 0x1

    .line 91
    .line 92
    invoke-interface/range {v2 .. v11}, Landroid/app/IActivityManager;->bindService(Landroid/app/IApplicationThread;Landroid/os/IBinder;Landroid/content/Intent;Ljava/lang/String;Landroid/app/IServiceConnection;JLjava/lang/String;I)I

    .line 93
    .line 94
    .line 95
    return-void

    .line 96
    :cond_1
    move-object v10, v9

    .line 97
    sget-object v3, Ln1;->c:Landroid/app/IApplicationThread;

    .line 98
    .line 99
    sget-object v4, Ln1;->d:Landroid/os/IBinder;

    .line 100
    .line 101
    const/4 v8, 0x1

    .line 102
    move-object v9, v10

    .line 103
    move v10, v11

    .line 104
    invoke-interface/range {v2 .. v10}, Landroid/app/IActivityManager;->bindService(Landroid/app/IApplicationThread;Landroid/os/IBinder;Landroid/content/Intent;Ljava/lang/String;Landroid/app/IServiceConnection;ILjava/lang/String;I)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 105
    .line 106
    .line 107
    return-void

    .line 108
    :catchall_0
    move-exception v0

    .line 109
    move-object p0, v0

    .line 110
    goto :goto_1

    .line 111
    :cond_2
    :goto_0
    return-void

    .line 112
    :goto_1
    const-wide v2, -0x8093fffffc05L

    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p2

    .line 121
    const-wide v2, -0x80a2fffffc05L

    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    invoke-static {p2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 131
    .line 132
    .line 133
    const/4 p0, 0x0

    .line 134
    iput-object p0, p1, Lv8;->b:Lu8;

    .line 135
    .line 136
    return-void
.end method


# virtual methods
.method public final binderDied()V
    .locals 6

    .line 1
    :try_start_0
    iget-object v0, p0, Lu8;->a:Landroid/os/IBinder;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lu8;->d:Lt8;

    .line 8
    .line 9
    invoke-static {}, Ln1;->b()Landroid/app/IActivityManager;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    if-nez v1, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    invoke-interface {v1, v0}, Landroid/app/IActivityManager;->unbindService(Landroid/app/IServiceConnection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 17
    .line 18
    .line 19
    goto :goto_0

    .line 20
    :catchall_0
    move-exception v0

    .line 21
    const-wide v1, -0x80b0fffffc05L

    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 27
    .line 28
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    const-wide v4, -0x80bffffffc05L

    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    invoke-static {v4, v5, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 42
    .line 43
    .line 44
    :goto_0
    iget-object p0, p0, Lu8;->e:Lv8;

    .line 45
    .line 46
    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lv8;->b:Lu8;

    .line 48
    .line 49
    return-void
.end method
