.class public final synthetic Lu1;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;B)V
    .locals 0

    .line 1
    iput-byte p2, p0, Lu1;->a:B

    .line 2
    .line 3
    iput-object p1, p0, Lu1;->b:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 6

    .line 1
    iget-byte v0, p0, Lu1;->a:B

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    iget-object p0, p0, Lu1;->b:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p0, Lk7;

    .line 11
    .line 12
    check-cast p1, Lt9;

    .line 13
    .line 14
    iget-object v0, p1, Lt9;->e:Lna;

    .line 15
    .line 16
    if-eqz v0, :cond_0

    .line 17
    .line 18
    :goto_0
    move v1, v2

    .line 19
    goto :goto_1

    .line 20
    :cond_0
    iget-object v0, p1, Lt9;->d:Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {p0}, Lk7;->e()Z

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    invoke-static {v0, v3}, Ld6;->j(Ljava/lang/String;Z)Lna;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    if-nez v0, :cond_1

    .line 31
    .line 32
    const-wide v2, -0x3242fffffc05L

    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 38
    .line 39
    invoke-static {v2, v3, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    new-instance v3, Ljava/lang/StringBuilder;

    .line 44
    .line 45
    const-wide v4, -0x3251fffffc05L

    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    iget-object v4, p1, Lt9;->d:Ljava/lang/String;

    .line 58
    .line 59
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    const-wide v4, -0x325ffffffc05L

    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    invoke-static {v4, v5, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    .line 80
    .line 81
    iget-object p1, p1, Lt9;->a:Ljava/lang/String;

    .line 82
    .line 83
    invoke-virtual {p0, p1}, Lk7;->h(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_1
    iput-object v0, p1, Lt9;->e:Lna;

    .line 88
    .line 89
    iget-object v0, p0, Lk7;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 90
    .line 91
    iget-object v1, p1, Lt9;->a:Ljava/lang/String;

    .line 92
    .line 93
    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    iget-object p0, p0, Lk7;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 97
    .line 98
    iget v0, p1, Lt9;->b:I

    .line 99
    .line 100
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    new-instance v1, Lq1;

    .line 105
    .line 106
    const/4 v3, 0x6

    .line 107
    invoke-direct {v1, v3}, Lq1;-><init>(B)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    check-cast p0, Ljava/util/Set;

    .line 115
    .line 116
    iget-object p1, p1, Lt9;->a:Ljava/lang/String;

    .line 117
    .line 118
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 119
    .line 120
    .line 121
    goto :goto_0

    .line 122
    :goto_1
    return v1

    .line 123
    :pswitch_0
    check-cast p0, Lz1;

    .line 124
    .line 125
    check-cast p1, Lz1;

    .line 126
    .line 127
    iget-object v0, p0, Lz1;->a:Ljava/net/InetSocketAddress;

    .line 128
    .line 129
    iget-object v3, p1, Lz1;->b:Ljava/net/InetSocketAddress;

    .line 130
    .line 131
    invoke-virtual {v0, v3}, Ljava/net/InetSocketAddress;->equals(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    move-result v0

    .line 135
    if-eqz v0, :cond_2

    .line 136
    .line 137
    iget-object p0, p0, Lz1;->b:Ljava/net/InetSocketAddress;

    .line 138
    .line 139
    iget-object p1, p1, Lz1;->a:Ljava/net/InetSocketAddress;

    .line 140
    .line 141
    invoke-virtual {p0, p1}, Ljava/net/InetSocketAddress;->equals(Ljava/lang/Object;)Z

    .line 142
    .line 143
    .line 144
    move-result p0

    .line 145
    if-eqz p0, :cond_2

    .line 146
    .line 147
    move v1, v2

    .line 148
    :cond_2
    return v1

    .line 149
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
