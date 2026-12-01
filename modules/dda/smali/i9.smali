.class public final Li9;
.super Landroid/app/IUidObserver$Stub;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# virtual methods
.method public final onUidActive(I)V
    .locals 0

    .line 1
    invoke-static {p1}, Lz8;->t(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final onUidCachedChanged(IZ)V
    .locals 0

    .line 1
    if-nez p2, :cond_0

    .line 2
    .line 3
    invoke-static {p1}, Lz8;->t(I)V

    .line 4
    .line 5
    .line 6
    :cond_0
    return-void
.end method

.method public final onUidGone(IZ)V
    .locals 1

    .line 1
    sget-object p0, Lz8;->e:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    invoke-virtual {p0, p2}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    sget-object p0, Lz8;->f:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 11
    .line 12
    new-instance p2, Ly6;

    .line 13
    .line 14
    const/4 v0, 0x2

    .line 15
    invoke-direct {p2, p1, v0}, Ly6;-><init>(IB)V

    .line 16
    .line 17
    .line 18
    invoke-interface {p0, p2}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    .line 19
    .line 20
    .line 21
    sget-object p0, Lz8;->g:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 22
    .line 23
    new-instance p2, Ly6;

    .line 24
    .line 25
    const/4 v0, 0x3

    .line 26
    invoke-direct {p2, p1, v0}, Ly6;-><init>(IB)V

    .line 27
    .line 28
    .line 29
    invoke-interface {p0, p2}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    .line 30
    .line 31
    .line 32
    sget-object p0, Lz8;->h:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 33
    .line 34
    new-instance p2, Ly6;

    .line 35
    .line 36
    invoke-direct {p2, p1, v0}, Ly6;-><init>(IB)V

    .line 37
    .line 38
    .line 39
    invoke-interface {p0, p2}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    .line 40
    .line 41
    .line 42
    sget-object p0, Lua;->c:Lk8;

    .line 43
    .line 44
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    sget-object p0, Lk8;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 48
    .line 49
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    new-instance p2, Ly6;

    .line 54
    .line 55
    const/4 v0, 0x1

    .line 56
    invoke-direct {p2, p1, v0}, Ly6;-><init>(IB)V

    .line 57
    .line 58
    .line 59
    invoke-interface {p0, p2}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    .line 60
    .line 61
    .line 62
    return-void
.end method

.method public final onUidIdle(IZ)V
    .locals 0

    .line 1
    invoke-static {p1}, Lz8;->t(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
