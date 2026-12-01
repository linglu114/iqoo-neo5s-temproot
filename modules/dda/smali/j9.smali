.class public final Lj9;
.super Landroid/app/IProcessObserver$Stub;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# virtual methods
.method public final onForegroundActivitiesChanged(IIZ)V
    .locals 0

    .line 1
    if-eqz p3, :cond_0

    .line 2
    .line 3
    invoke-static {p2, p1}, Lz8;->q(II)V

    .line 4
    .line 5
    .line 6
    :cond_0
    return-void
.end method

.method public final onForegroundServicesChanged(III)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onProcessDied(II)V
    .locals 1

    .line 1
    sget-object p0, Lz8;->f:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 2
    .line 3
    new-instance v0, Ly8;

    .line 4
    .line 5
    invoke-direct {v0, p2, p1}, Ly8;-><init>(II)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final onProcessStarted(IIILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-static {p2, p1}, Lz8;->q(II)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
