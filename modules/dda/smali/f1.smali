.class public final Lf1;
.super Landroid/os/Binder;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final synthetic a:B

.field public final synthetic b:I

.field public c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-byte v0, p0, Lf1;->a:B

    .line 3
    .line 4
    iput p1, p0, Lf1;->b:I

    .line 5
    .line 6
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 7
    .line 8
    .line 9
    const/4 p1, 0x0

    .line 10
    iput-object p1, p0, Lf1;->c:Ljava/lang/Object;

    .line 11
    .line 12
    return-void
.end method

.method public constructor <init>(Lma;Ljava/util/Iterator;I)V
    .locals 0

    const/4 p1, 0x0

    iput-byte p1, p0, Lf1;->a:B

    .line 13
    iput-object p2, p0, Lf1;->c:Ljava/lang/Object;

    iput p3, p0, Lf1;->b:I

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 5

    .line 1
    iget-byte v0, p0, Lf1;->a:B

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    iget v3, p0, Lf1;->b:I

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 11
    .line 12
    if-eq p1, v1, :cond_3

    .line 13
    .line 14
    const/4 v4, 0x2

    .line 15
    if-eq p1, v4, :cond_1

    .line 16
    .line 17
    const/4 v3, 0x3

    .line 18
    if-eq p1, v3, :cond_0

    .line 19
    .line 20
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    goto/16 :goto_1

    .line 25
    .line 26
    :cond_0
    const-wide p0, -0x6892fffffc05L

    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    const-wide p0, -0x68a1fffffc05L

    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    invoke-static {v2}, Ljava/lang/System;->exit(I)V

    .line 43
    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_1
    const-wide p3, -0x6817fffffc05L

    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    invoke-static {p3, p4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    const-wide p3, -0x6826fffffc05L

    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    invoke-static {p3, p4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 63
    .line 64
    .line 65
    move-result p1

    .line 66
    if-eq p1, v3, :cond_2

    .line 67
    .line 68
    const-wide p2, -0x6845fffffc05L

    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    invoke-static {p2, p3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    new-instance p2, Ljava/lang/StringBuilder;

    .line 78
    .line 79
    const-wide p3, -0x6854fffffc05L

    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    invoke-static {p3, p4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object p3

    .line 88
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    const-wide p3, -0x688bfffffc05L

    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    invoke-static {p3, p4, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object p3

    .line 103
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    .line 105
    .line 106
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object p1

    .line 113
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    .line 115
    .line 116
    :goto_0
    move v1, v2

    .line 117
    goto :goto_1

    .line 118
    :cond_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 119
    .line 120
    .line 121
    move-result-object p1

    .line 122
    iput-object p1, p0, Lf1;->c:Ljava/lang/Object;

    .line 123
    .line 124
    goto :goto_1

    .line 125
    :cond_3
    if-nez p3, :cond_4

    .line 126
    .line 127
    goto :goto_0

    .line 128
    :cond_4
    const-wide p1, -0x67e9fffffc05L

    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    const-wide p1, -0x67f8fffffc05L

    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    invoke-static {p1, p2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    iget-object p0, p0, Lf1;->c:Ljava/lang/Object;

    .line 145
    .line 146
    check-cast p0, Landroid/os/IBinder;

    .line 147
    .line 148
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 149
    .line 150
    .line 151
    :goto_1
    return v1

    .line 152
    :pswitch_0
    if-ne p1, v1, :cond_6

    .line 153
    .line 154
    if-nez p3, :cond_5

    .line 155
    .line 156
    goto :goto_2

    .line 157
    :cond_5
    iget-object p0, p0, Lf1;->c:Ljava/lang/Object;

    .line 158
    .line 159
    check-cast p0, Ljava/util/Iterator;

    .line 160
    .line 161
    invoke-static {p0, p3, v3}, Lma;->a(Ljava/util/Iterator;Landroid/os/Parcel;I)V

    .line 162
    .line 163
    .line 164
    goto :goto_3

    .line 165
    :cond_6
    :goto_2
    move v1, v2

    .line 166
    :goto_3
    return v1

    .line 167
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
