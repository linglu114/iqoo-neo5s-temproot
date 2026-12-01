.class public final synthetic Li6;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:Lk7;

.field public final synthetic b:Ljava/util/Set;

.field public final synthetic c:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Lk7;Ljava/util/concurrent/ConcurrentHashMap$KeySetView;Ljava/util/concurrent/ConcurrentHashMap$KeySetView;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Li6;->a:Lk7;

    .line 5
    .line 6
    iput-object p2, p0, Li6;->b:Ljava/util/Set;

    .line 7
    .line 8
    iput-object p3, p0, Li6;->c:Ljava/util/Set;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 5

    .line 1
    check-cast p1, Lt9;

    .line 2
    .line 3
    iget-object v0, p0, Li6;->a:Lk7;

    .line 4
    .line 5
    iget-object v1, v0, Lk7;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 6
    .line 7
    iget-object v2, p1, Lt9;->d:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {v0}, Lk7;->e()Z

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    invoke-static {v2, v3}, Ld6;->j(Ljava/lang/String;Z)Lna;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    if-nez v2, :cond_0

    .line 18
    .line 19
    const-wide v0, -0x2629fffffc05L

    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 25
    .line 26
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    new-instance v1, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    const-wide v3, -0x2638fffffc05L

    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    iget-object v2, p1, Lt9;->a:Ljava/lang/String;

    .line 45
    .line 46
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    iget-object p1, p1, Lt9;->a:Ljava/lang/String;

    .line 57
    .line 58
    iget-object p0, p0, Li6;->b:Ljava/util/Set;

    .line 59
    .line 60
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    return-void

    .line 64
    :cond_0
    iput-object v2, p1, Lt9;->e:Lna;

    .line 65
    .line 66
    iget-object v0, v0, Lk7;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 67
    .line 68
    iget-object v2, p1, Lt9;->a:Ljava/lang/String;

    .line 69
    .line 70
    invoke-virtual {v0, v2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    check-cast v0, Lt9;

    .line 75
    .line 76
    if-eqz v0, :cond_1

    .line 77
    .line 78
    iget-object v2, v0, Lt9;->e:Lna;

    .line 79
    .line 80
    iget-object v2, v2, Lna;->a:Ljava/util/ArrayList;

    .line 81
    .line 82
    iget-object p0, p0, Li6;->c:Ljava/util/Set;

    .line 83
    .line 84
    invoke-interface {p0, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 85
    .line 86
    .line 87
    :cond_1
    if-eqz v0, :cond_2

    .line 88
    .line 89
    iget p0, v0, Lt9;->b:I

    .line 90
    .line 91
    iget v2, p1, Lt9;->b:I

    .line 92
    .line 93
    if-eq p0, v2, :cond_2

    .line 94
    .line 95
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    new-instance v2, Lq6;

    .line 100
    .line 101
    const/4 v3, 0x2

    .line 102
    invoke-direct {v2, v0, v3}, Lq6;-><init>(Ljava/lang/Object;B)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v1, p0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfPresent(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    :cond_2
    iget p0, p1, Lt9;->b:I

    .line 109
    .line 110
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    new-instance v0, Lq1;

    .line 115
    .line 116
    const/4 v2, 0x4

    .line 117
    invoke-direct {v0, v2}, Lq1;-><init>(B)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v1, p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    check-cast p0, Ljava/util/Set;

    .line 125
    .line 126
    iget-object p1, p1, Lt9;->a:Ljava/lang/String;

    .line 127
    .line 128
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 129
    .line 130
    .line 131
    return-void
.end method
