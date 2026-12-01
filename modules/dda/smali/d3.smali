.class public final Ld3;
.super Lx0;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# virtual methods
.method public final a(Lo4;Lo4;)I
    .locals 4

    .line 1
    iget-object v0, p1, Lt3;->K:Lr5;

    .line 2
    .line 3
    iget-object v1, p2, Lt3;->K:Lr5;

    .line 4
    .line 5
    iget v2, v0, Lr5;->b:I

    .line 6
    .line 7
    iget v3, v1, Lr5;->b:I

    .line 8
    .line 9
    sub-int/2addr v2, v3

    .line 10
    if-nez v2, :cond_0

    .line 11
    .line 12
    iget v0, v0, Lr5;->a:I

    .line 13
    .line 14
    iget v1, v1, Lr5;->a:I

    .line 15
    .line 16
    sub-int v2, v0, v1

    .line 17
    .line 18
    :cond_0
    if-nez v2, :cond_2

    .line 19
    .line 20
    invoke-virtual {p1}, Lt3;->o()Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_1

    .line 25
    .line 26
    invoke-virtual {p2}, Lt3;->o()Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-nez v0, :cond_1

    .line 31
    .line 32
    const/4 v2, 0x1

    .line 33
    :cond_1
    invoke-virtual {p1}, Lt3;->o()Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-nez v0, :cond_2

    .line 38
    .line 39
    invoke-virtual {p2}, Lt3;->o()Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-eqz v0, :cond_2

    .line 44
    .line 45
    const/4 v2, -0x1

    .line 46
    :cond_2
    if-nez v2, :cond_3

    .line 47
    .line 48
    invoke-super {p0, p1, p2}, Lx0;->a(Lo4;Lo4;)I

    .line 49
    .line 50
    .line 51
    move-result p0

    .line 52
    return p0

    .line 53
    :cond_3
    return v2
.end method

.method public final bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lo4;

    .line 2
    .line 3
    check-cast p2, Lo4;

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Ld3;->a(Lo4;Lo4;)I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method
