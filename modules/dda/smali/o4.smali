.class public final Lo4;
.super Lt3;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements La4;


# instance fields
.field public final Q:[Ljava/lang/String;

.field public final R:Z

.field public final S:Z

.field public final T:Z

.field public final U:Z

.field public final V:Ljava/lang/String;

.field public final W:Ljava/lang/String;

.field public final X:I


# direct methods
.method public constructor <init>(Ln4;)V
    .locals 2

    .line 1
    invoke-direct {p0, p1}, Lt3;-><init>(Ls3;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Ln4;->K:[Ljava/lang/String;

    .line 5
    .line 6
    if-eqz v0, :cond_2

    .line 7
    .line 8
    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    check-cast v0, [Ljava/lang/String;

    .line 13
    .line 14
    iput-object v0, p0, Lo4;->Q:[Ljava/lang/String;

    .line 15
    .line 16
    iget-boolean v1, p1, Ln4;->L:Z

    .line 17
    .line 18
    iput-boolean v1, p0, Lo4;->R:Z

    .line 19
    .line 20
    iget-boolean v1, p1, Ln4;->M:Z

    .line 21
    .line 22
    iput-boolean v1, p0, Lo4;->S:Z

    .line 23
    .line 24
    iget-boolean v1, p1, Ln4;->N:Z

    .line 25
    .line 26
    iput-boolean v1, p0, Lo4;->T:Z

    .line 27
    .line 28
    iget v1, p1, Ln4;->R:I

    .line 29
    .line 30
    iput v1, p0, Lo4;->X:I

    .line 31
    .line 32
    iget-boolean v1, p1, Ln4;->O:Z

    .line 33
    .line 34
    iput-boolean v1, p0, Lo4;->U:Z

    .line 35
    .line 36
    iget-object v1, p1, Ln4;->P:Ljava/lang/String;

    .line 37
    .line 38
    iput-object v1, p0, Lo4;->V:Ljava/lang/String;

    .line 39
    .line 40
    iget-object p1, p1, Ln4;->Q:Ljava/lang/String;

    .line 41
    .line 42
    iput-object p1, p0, Lo4;->W:Ljava/lang/String;

    .line 43
    .line 44
    array-length p1, v0

    .line 45
    if-eqz p1, :cond_1

    .line 46
    .line 47
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    const-string v1, ""

    .line 52
    .line 53
    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    move-result p1

    .line 57
    if-nez p1, :cond_1

    .line 58
    .line 59
    iget-object p1, p0, Lt3;->N:Ljava/lang/String;

    .line 60
    .line 61
    if-nez p1, :cond_0

    .line 62
    .line 63
    new-instance p1, Ljava/lang/StringBuilder;

    .line 64
    .line 65
    const-string v0, "option "

    .line 66
    .line 67
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {p0}, Lo4;->w()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    iput-object p1, p0, Lt3;->N:Ljava/lang/String;

    .line 82
    .line 83
    :cond_0
    return-void

    .line 84
    :cond_1
    new-instance p0, Ll3;

    .line 85
    .line 86
    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    .line 91
    .line 92
    const-string v1, "Invalid names: "

    .line 93
    .line 94
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    throw p0

    .line 108
    :cond_2
    new-instance p0, Ll3;

    .line 109
    .line 110
    const-string p1, "OptionSpec names cannot be null. Specify at least one option name."

    .line 111
    .line 112
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    throw p0
.end method

.method public static v(Lo4;)Ln4;
    .locals 2

    .line 1
    new-instance v0, Ln4;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Ls3;-><init>(Lt3;)V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lo4;->Q:[Ljava/lang/String;

    .line 7
    .line 8
    iput-object v1, v0, Ln4;->K:[Ljava/lang/String;

    .line 9
    .line 10
    iget-boolean v1, p0, Lo4;->R:Z

    .line 11
    .line 12
    iput-boolean v1, v0, Ln4;->L:Z

    .line 13
    .line 14
    iget-boolean v1, p0, Lo4;->S:Z

    .line 15
    .line 16
    iput-boolean v1, v0, Ln4;->M:Z

    .line 17
    .line 18
    iget-boolean v1, p0, Lo4;->T:Z

    .line 19
    .line 20
    iput-boolean v1, v0, Ln4;->N:Z

    .line 21
    .line 22
    iget-boolean v1, p0, Lo4;->U:Z

    .line 23
    .line 24
    iput-boolean v1, v0, Ln4;->O:Z

    .line 25
    .line 26
    iget-object v1, p0, Lo4;->V:Ljava/lang/String;

    .line 27
    .line 28
    iput-object v1, v0, Ln4;->P:Ljava/lang/String;

    .line 29
    .line 30
    iget-object v1, p0, Lo4;->W:Ljava/lang/String;

    .line 31
    .line 32
    iput-object v1, v0, Ln4;->Q:Ljava/lang/String;

    .line 33
    .line 34
    iget p0, p0, Lo4;->X:I

    .line 35
    .line 36
    iput p0, v0, Ln4;->R:I

    .line 37
    .line 38
    return-object v0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p1, p0, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    instance-of v1, p1, Lo4;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_1

    .line 9
    .line 10
    return v2

    .line 11
    :cond_1
    check-cast p1, Lo4;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lt3;->g(Lt3;)Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_2

    .line 18
    .line 19
    iget-boolean v1, p0, Lo4;->R:Z

    .line 20
    .line 21
    iget-boolean v3, p1, Lo4;->R:Z

    .line 22
    .line 23
    if-ne v1, v3, :cond_2

    .line 24
    .line 25
    iget-boolean v1, p0, Lo4;->S:Z

    .line 26
    .line 27
    iget-boolean v3, p1, Lo4;->S:Z

    .line 28
    .line 29
    if-ne v1, v3, :cond_2

    .line 30
    .line 31
    iget-boolean v1, p0, Lo4;->T:Z

    .line 32
    .line 33
    iget-boolean v3, p1, Lo4;->T:Z

    .line 34
    .line 35
    if-ne v1, v3, :cond_2

    .line 36
    .line 37
    iget v1, p0, Lo4;->X:I

    .line 38
    .line 39
    iget v3, p1, Lo4;->X:I

    .line 40
    .line 41
    if-ne v1, v3, :cond_2

    .line 42
    .line 43
    iget-boolean v1, p0, Lo4;->U:Z

    .line 44
    .line 45
    iget-boolean v3, p1, Lo4;->U:Z

    .line 46
    .line 47
    if-ne v1, v3, :cond_2

    .line 48
    .line 49
    iget-object v1, p0, Lo4;->V:Ljava/lang/String;

    .line 50
    .line 51
    iget-object v3, p1, Lo4;->V:Ljava/lang/String;

    .line 52
    .line 53
    invoke-static {v1, v3}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    move-result v1

    .line 57
    if-eqz v1, :cond_2

    .line 58
    .line 59
    new-instance v1, Ljava/util/HashSet;

    .line 60
    .line 61
    iget-object p0, p0, Lo4;->Q:[Ljava/lang/String;

    .line 62
    .line 63
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-direct {v1, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 68
    .line 69
    .line 70
    new-instance p0, Ljava/util/HashSet;

    .line 71
    .line 72
    iget-object p1, p1, Lo4;->Q:[Ljava/lang/String;

    .line 73
    .line 74
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    invoke-direct {p0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    move-result p0

    .line 85
    if-eqz p0, :cond_2

    .line 86
    .line 87
    return v0

    .line 88
    :cond_2
    return v2
.end method

.method public final h()Ljava/util/Collection;
    .locals 4

    .line 1
    new-instance v0, Ljava/util/LinkedHashSet;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lo4;->x()[Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    array-length v1, p0

    .line 11
    const/4 v2, 0x0

    .line 12
    :goto_0
    if-ge v2, v1, :cond_0

    .line 13
    .line 14
    aget-object v3, p0, v2

    .line 15
    .line 16
    invoke-static {v3}, Lw3;->y(Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    add-int/lit8 v2, v2, 0x1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    return-object v0
.end method

.method public final hashCode()I
    .locals 2

    .line 1
    invoke-virtual {p0}, Lt3;->k()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-boolean v1, p0, Lo4;->R:Z

    .line 6
    .line 7
    mul-int/lit8 v1, v1, 0x25

    .line 8
    .line 9
    add-int/2addr v1, v0

    .line 10
    iget-boolean v0, p0, Lo4;->S:Z

    .line 11
    .line 12
    mul-int/lit8 v0, v0, 0x25

    .line 13
    .line 14
    add-int/2addr v0, v1

    .line 15
    iget-boolean v1, p0, Lo4;->T:Z

    .line 16
    .line 17
    mul-int/lit8 v1, v1, 0x25

    .line 18
    .line 19
    add-int/2addr v1, v0

    .line 20
    iget-object v0, p0, Lo4;->Q:[Ljava/lang/String;

    .line 21
    .line 22
    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    mul-int/lit8 v0, v0, 0x25

    .line 27
    .line 28
    add-int/2addr v0, v1

    .line 29
    iget-boolean v1, p0, Lo4;->U:Z

    .line 30
    .line 31
    mul-int/lit8 v1, v1, 0x25

    .line 32
    .line 33
    add-int/2addr v1, v0

    .line 34
    iget-object v0, p0, Lo4;->V:Ljava/lang/String;

    .line 35
    .line 36
    invoke-static {v0}, Lc5;->k(Ljava/lang/Object;)I

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    mul-int/lit8 v0, v0, 0x25

    .line 41
    .line 42
    add-int/2addr v0, v1

    .line 43
    iget p0, p0, Lo4;->X:I

    .line 44
    .line 45
    mul-int/lit8 p0, p0, 0x25

    .line 46
    .line 47
    add-int/2addr p0, v0

    .line 48
    return p0
.end method

.method public final m(Z)Z
    .locals 0

    .line 1
    invoke-super {p0, p1}, Lt3;->m(Z)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iget-boolean p1, p0, Lo4;->R:Z

    .line 8
    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    iget-boolean p1, p0, Lo4;->T:Z

    .line 12
    .line 13
    if-nez p1, :cond_0

    .line 14
    .line 15
    iget-boolean p0, p0, Lo4;->S:Z

    .line 16
    .line 17
    if-nez p0, :cond_0

    .line 18
    .line 19
    const/4 p0, 0x1

    .line 20
    return p0

    .line 21
    :cond_0
    const/4 p0, 0x0

    .line 22
    return p0
.end method

.method public final order()I
    .locals 0

    .line 1
    iget p0, p0, Lo4;->X:I

    .line 2
    .line 3
    return p0
.end method

.method public final w()Ljava/lang/String;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lo4;->x()[Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    new-instance v0, Lx0;

    .line 6
    .line 7
    const/4 v1, 0x4

    .line 8
    invoke-direct {v0, v1}, Lx0;-><init>(B)V

    .line 9
    .line 10
    .line 11
    invoke-static {v0}, Ljava/util/Collections;->reverseOrder(Ljava/util/Comparator;)Ljava/util/Comparator;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-static {p0, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 16
    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    aget-object p0, p0, v0

    .line 20
    .line 21
    return-object p0
.end method

.method public final x()[Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lo4;->Q:[Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Ljava/lang/String;

    .line 8
    .line 9
    iget-object p0, p0, Lt3;->j:Lw3;

    .line 10
    .line 11
    if-nez p0, :cond_0

    .line 12
    .line 13
    return-object v0

    .line 14
    :cond_0
    iget-object p0, p0, Lw3;->p:Ls5;

    .line 15
    .line 16
    invoke-virtual {p0, v0}, Ls5;->d([Ljava/lang/String;)[Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0
.end method
