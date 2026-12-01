.class public final Lm5;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final a:Lr3;

.field public b:Lm5;

.field public final c:Ljava/util/ArrayList;

.field public final d:Ljava/util/ArrayList;

.field public e:Ln5;


# direct methods
.method public constructor <init>(Lr3;Lz5;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lm5;->c:Ljava/util/ArrayList;

    .line 10
    .line 11
    new-instance v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lm5;->d:Ljava/util/ArrayList;

    .line 17
    .line 18
    iput-object p1, p0, Lm5;->a:Lr3;

    .line 19
    .line 20
    invoke-virtual {p0, p2}, Lm5;->a(Lz5;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public static e(Lr3;)Z
    .locals 5

    .line 1
    iget-object v0, p0, Lr3;->d:Lr5;

    .line 2
    .line 3
    iget v0, v0, Lr5;->a:I

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    goto :goto_2

    .line 9
    :cond_0
    invoke-static {p0}, Lm5;->i(Lr3;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/4 v2, 0x0

    .line 14
    if-eqz v0, :cond_4

    .line 15
    .line 16
    iget-object p0, p0, Lr3;->k:Ljava/util/List;

    .line 17
    .line 18
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_2

    .line 27
    .line 28
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    check-cast p0, Lr3;

    .line 33
    .line 34
    iget-boolean v0, p0, Lr3;->c:Z

    .line 35
    .line 36
    if-eqz v0, :cond_3

    .line 37
    .line 38
    iget-object v0, p0, Lr3;->k:Ljava/util/List;

    .line 39
    .line 40
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    move v3, v1

    .line 45
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 46
    .line 47
    .line 48
    move-result v4

    .line 49
    if-eqz v4, :cond_1

    .line 50
    .line 51
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    check-cast v4, Lr3;

    .line 56
    .line 57
    invoke-static {v4}, Lm5;->e(Lr3;)Z

    .line 58
    .line 59
    .line 60
    move-result v4

    .line 61
    xor-int/2addr v4, v1

    .line 62
    and-int/2addr v3, v4

    .line 63
    goto :goto_0

    .line 64
    :cond_1
    if-eqz v3, :cond_2

    .line 65
    .line 66
    invoke-static {p0}, Lm5;->i(Lr3;)Z

    .line 67
    .line 68
    .line 69
    move-result p0

    .line 70
    if-nez p0, :cond_2

    .line 71
    .line 72
    move p0, v1

    .line 73
    goto :goto_1

    .line 74
    :cond_2
    move p0, v2

    .line 75
    goto :goto_1

    .line 76
    :cond_3
    invoke-static {p0}, Lm5;->e(Lr3;)Z

    .line 77
    .line 78
    .line 79
    move-result p0

    .line 80
    xor-int/2addr p0, v1

    .line 81
    :goto_1
    if-nez p0, :cond_4

    .line 82
    .line 83
    :goto_2
    return v1

    .line 84
    :cond_4
    return v2
.end method

.method public static i(Lr3;)Z
    .locals 3

    .line 1
    invoke-virtual {p0}, Lr3;->i()Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-interface {v0}, Ljava/util/Set;->size()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-virtual {p0}, Lr3;->f()Ljava/util/List;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    if-eqz v1, :cond_2

    .line 25
    .line 26
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    check-cast v1, Lo4;

    .line 31
    .line 32
    invoke-virtual {v1}, Lt3;->r()Z

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    if-eqz v2, :cond_1

    .line 37
    .line 38
    iget-boolean v1, v1, Lt3;->E:Z

    .line 39
    .line 40
    if-nez v1, :cond_1

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_2
    invoke-virtual {p0}, Lr3;->g()Ljava/util/List;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    if-eqz v0, :cond_4

    .line 56
    .line 57
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    check-cast v0, Lt4;

    .line 62
    .line 63
    invoke-virtual {v0}, Lt3;->r()Z

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    if-eqz v1, :cond_3

    .line 68
    .line 69
    iget-boolean v0, v0, Lt3;->E:Z

    .line 70
    .line 71
    if-nez v0, :cond_3

    .line 72
    .line 73
    :goto_0
    const/4 p0, 0x0

    .line 74
    return p0

    .line 75
    :cond_4
    const/4 p0, 0x1

    .line 76
    return p0
.end method


# virtual methods
.method public final a(Lz5;)V
    .locals 5

    .line 1
    invoke-static {}, Lz5;->s()Ln5;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x3

    .line 6
    iget-object v2, p0, Lm5;->a:Lr3;

    .line 7
    .line 8
    if-eqz v2, :cond_1

    .line 9
    .line 10
    invoke-virtual {p0}, Lm5;->f()Z

    .line 11
    .line 12
    .line 13
    move-result v3

    .line 14
    if-eqz v3, :cond_1

    .line 15
    .line 16
    const-string v3, "Completing GroupMatchContainer %s: max multiplicity is reached."

    .line 17
    .line 18
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v4

    .line 22
    invoke-static {v1, v0, v3, v4}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    iget-object v0, p0, Lm5;->b:Lm5;

    .line 26
    .line 27
    if-nez v0, :cond_0

    .line 28
    .line 29
    invoke-virtual {p0, p1}, Lm5;->a(Lz5;)V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    invoke-virtual {v0, p1}, Lm5;->a(Lz5;)V

    .line 34
    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    if-eqz v2, :cond_2

    .line 38
    .line 39
    iget-object v3, v2, Lr3;->p:Ljava/lang/String;

    .line 40
    .line 41
    invoke-virtual {v2}, Lr3;->l()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v4

    .line 45
    filled-new-array {p0, v3, v4}, [Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    const-string v4, "Adding match to GroupMatchContainer %s (group=%s %s)."

    .line 50
    .line 51
    invoke-static {v1, v0, v4, v3}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    :cond_2
    new-instance v0, Ll5;

    .line 55
    .line 56
    invoke-direct {v0, p0}, Ll5;-><init>(Lm5;)V

    .line 57
    .line 58
    .line 59
    iget-object p0, p0, Lm5;->d:Ljava/util/ArrayList;

    .line 60
    .line 61
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    if-nez v2, :cond_3

    .line 65
    .line 66
    return-void

    .line 67
    :cond_3
    :goto_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    if-nez p1, :cond_4

    .line 71
    .line 72
    invoke-static {}, Lz5;->s()Ln5;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    const/4 v0, 0x4

    .line 81
    const-string v1, "Could not create user object for %s with null CommandLine%n."

    .line 82
    .line 83
    invoke-static {v0, p0, v1, p1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 84
    .line 85
    .line 86
    return-void

    .line 87
    :cond_4
    :try_start_0
    invoke-virtual {v2, p1}, Lr3;->n(Lz5;)V
    :try_end_0
    .catch Lp5; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    .line 89
    .line 90
    return-void

    .line 91
    :catch_0
    move-exception p0

    .line 92
    new-instance p1, Ll3;

    .line 93
    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    .line 95
    .line 96
    const-string v1, "Could not create user object for "

    .line 97
    .line 98
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    invoke-direct {p1, v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 109
    .line 110
    .line 111
    throw p1

    .line 112
    :catch_1
    move-exception p0

    .line 113
    throw p0
.end method

.method public final b(Lr3;)Lm5;
    .locals 1

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1, v0}, Lm5;->c(Lr3;Ljava/util/ArrayList;)Ljava/util/List;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    const/4 p0, 0x0

    .line 16
    return-object p0

    .line 17
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    add-int/lit8 p0, p0, -0x1

    .line 22
    .line 23
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lm5;

    .line 28
    .line 29
    return-object p0
.end method

.method public final c(Lr3;Ljava/util/ArrayList;)Ljava/util/List;
    .locals 2

    .line 1
    iget-object v0, p0, Lm5;->a:Lr3;

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    return-object p2

    .line 9
    :cond_0
    iget-object p0, p0, Lm5;->d:Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_2

    .line 24
    .line 25
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    check-cast v0, Ll5;

    .line 30
    .line 31
    iget-object v0, v0, Ll5;->d:Ljava/util/LinkedHashMap;

    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 42
    .line 43
    .line 44
    move-result v1

    .line 45
    if-eqz v1, :cond_1

    .line 46
    .line 47
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    check-cast v1, Lm5;

    .line 52
    .line 53
    invoke-virtual {v1, p1, p2}, Lm5;->c(Lr3;Ljava/util/ArrayList;)Ljava/util/List;

    .line 54
    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_2
    return-object p2
.end method

.method public final d(Lt3;Lz5;)Lm5;
    .locals 4

    .line 1
    iget-object v0, p1, Lt3;->k:Lr3;

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    const-string v2, "group for "

    .line 6
    .line 7
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-static {v0, p1}, Lc5;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    iget-object p1, p0, Lm5;->a:Lr3;

    .line 21
    .line 22
    if-ne v0, p1, :cond_0

    .line 23
    .line 24
    return-object p0

    .line 25
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    .line 26
    .line 27
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 28
    .line 29
    .line 30
    :goto_0
    if-eqz v0, :cond_1

    .line 31
    .line 32
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    iget-object v0, v0, Lr3;->o:Lr3;

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    invoke-static {p1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    const/4 v1, 0x0

    .line 46
    :goto_1
    if-ge v1, v0, :cond_3

    .line 47
    .line 48
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    add-int/lit8 v1, v1, 0x1

    .line 53
    .line 54
    check-cast v2, Lr3;

    .line 55
    .line 56
    invoke-virtual {p0}, Lm5;->g()Ll5;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    iget-object v3, v3, Ll5;->d:Ljava/util/LinkedHashMap;

    .line 61
    .line 62
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v3

    .line 70
    check-cast v3, Lm5;

    .line 71
    .line 72
    if-nez v3, :cond_2

    .line 73
    .line 74
    new-instance v3, Lm5;

    .line 75
    .line 76
    invoke-direct {v3, v2, p2}, Lm5;-><init>(Lr3;Lz5;)V

    .line 77
    .line 78
    .line 79
    iput-object p0, v3, Lm5;->b:Lm5;

    .line 80
    .line 81
    invoke-virtual {p0}, Lm5;->g()Ll5;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    iget-object p0, p0, Ll5;->d:Ljava/util/LinkedHashMap;

    .line 86
    .line 87
    invoke-interface {p0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    :cond_2
    move-object p0, v3

    .line 91
    goto :goto_1

    .line 92
    :cond_3
    return-object p0
.end method

.method public final f()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lm5;->d:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object p0, p0, Lm5;->a:Lr3;

    .line 8
    .line 9
    iget-object p0, p0, Lr3;->d:Lr5;

    .line 10
    .line 11
    iget p0, p0, Lr5;->b:I

    .line 12
    .line 13
    if-lt v0, p0, :cond_0

    .line 14
    .line 15
    const/4 p0, 0x1

    .line 16
    return p0

    .line 17
    :cond_0
    const/4 p0, 0x0

    .line 18
    return p0
.end method

.method public final g()Ll5;
    .locals 1

    .line 1
    iget-object p0, p0, Lm5;->d:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    add-int/lit8 v0, v0, -0x1

    .line 8
    .line 9
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    check-cast p0, Ll5;

    .line 14
    .line 15
    return-object p0
.end method

.method public final h(Z)Z
    .locals 7

    .line 1
    iget-object v0, p0, Lm5;->d:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    move v3, v2

    .line 9
    :cond_0
    const/4 v4, 0x1

    .line 10
    if-ge v3, v1, :cond_2

    .line 11
    .line 12
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v5

    .line 16
    add-int/lit8 v3, v3, 0x1

    .line 17
    .line 18
    check-cast v5, Ll5;

    .line 19
    .line 20
    if-eqz p1, :cond_1

    .line 21
    .line 22
    invoke-virtual {p0}, Lm5;->g()Ll5;

    .line 23
    .line 24
    .line 25
    move-result-object v6

    .line 26
    if-ne v5, v6, :cond_1

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    move v4, v2

    .line 30
    :goto_0
    invoke-virtual {v5, v4}, Ll5;->a(Z)Z

    .line 31
    .line 32
    .line 33
    move-result v4

    .line 34
    if-nez v4, :cond_0

    .line 35
    .line 36
    goto :goto_1

    .line 37
    :cond_2
    if-eqz p1, :cond_3

    .line 38
    .line 39
    invoke-virtual {p0}, Lm5;->f()Z

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    return p0

    .line 44
    :cond_3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 45
    .line 46
    .line 47
    move-result p1

    .line 48
    iget-object p0, p0, Lm5;->a:Lr3;

    .line 49
    .line 50
    iget-object p0, p0, Lr3;->d:Lr5;

    .line 51
    .line 52
    iget p0, p0, Lr5;->a:I

    .line 53
    .line 54
    if-lt p1, p0, :cond_4

    .line 55
    .line 56
    return v4

    .line 57
    :cond_4
    :goto_1
    return v2
.end method

.method public final j(Ljava/lang/StringBuilder;)V
    .locals 5

    .line 1
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-string v1, ""

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const-string v0, "={"

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    move-object v0, v1

    .line 13
    :goto_0
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    if-nez v2, :cond_1

    .line 18
    .line 19
    const-string v2, "}"

    .line 20
    .line 21
    goto :goto_1

    .line 22
    :cond_1
    move-object v2, v1

    .line 23
    :goto_1
    iget-object v3, p0, Lm5;->a:Lr3;

    .line 24
    .line 25
    if-eqz v3, :cond_2

    .line 26
    .line 27
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    if-nez v4, :cond_2

    .line 32
    .line 33
    invoke-virtual {v3}, Lr3;->j()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    :cond_2
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    iget-object p0, p0, Lm5;->d:Ljava/util/ArrayList;

    .line 44
    .line 45
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    const/4 v3, 0x0

    .line 50
    :goto_2
    if-ge v3, v0, :cond_3

    .line 51
    .line 52
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    add-int/lit8 v3, v3, 0x1

    .line 57
    .line 58
    check-cast v4, Ll5;

    .line 59
    .line 60
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v4, p1}, Ll5;->b(Ljava/lang/StringBuilder;)V

    .line 64
    .line 65
    .line 66
    const-string v1, " "

    .line 67
    .line 68
    goto :goto_2

    .line 69
    :cond_3
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    return-void
.end method

.method public final k()V
    .locals 2

    .line 1
    iget-object p0, p0, Lm5;->d:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_2

    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Ll5;

    .line 18
    .line 19
    iget-object v1, v0, Ll5;->f:Ljava/util/LinkedHashMap;

    .line 20
    .line 21
    iget-object v0, v0, Ll5;->d:Ljava/util/LinkedHashMap;

    .line 22
    .line 23
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    if-eqz v1, :cond_1

    .line 34
    .line 35
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    .line 36
    .line 37
    .line 38
    :cond_1
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    if-eqz v1, :cond_0

    .line 51
    .line 52
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v1

    .line 56
    check-cast v1, Lm5;

    .line 57
    .line 58
    invoke-virtual {v1}, Lm5;->k()V

    .line 59
    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_2
    return-void
.end method

.method public final l(Lr3;)V
    .locals 5

    .line 1
    iget-object v0, p1, Lr3;->o:Lr3;

    .line 2
    .line 3
    iget-object v1, p0, Lm5;->a:Lr3;

    .line 4
    .line 5
    invoke-static {v1, v0}, Lc5;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_3

    .line 10
    .line 11
    new-instance v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, p1, v0}, Lm5;->c(Lr3;Ljava/util/ArrayList;)Ljava/util/List;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-eqz v1, :cond_0

    .line 24
    .line 25
    iget-object p0, p0, Lm5;->c:Ljava/util/ArrayList;

    .line 26
    .line 27
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    const/4 v1, 0x0

    .line 35
    :cond_1
    if-ge v1, p0, :cond_2

    .line 36
    .line 37
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    add-int/lit8 v1, v1, 0x1

    .line 42
    .line 43
    check-cast v2, Lm5;

    .line 44
    .line 45
    iget-object v3, p1, Lr3;->k:Ljava/util/List;

    .line 46
    .line 47
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 52
    .line 53
    .line 54
    move-result v4

    .line 55
    if-eqz v4, :cond_1

    .line 56
    .line 57
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    check-cast v4, Lr3;

    .line 62
    .line 63
    invoke-virtual {v2, v4}, Lm5;->l(Lr3;)V

    .line 64
    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_2
    return-void

    .line 68
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 69
    .line 70
    iget-object v0, p1, Lr3;->o:Lr3;

    .line 71
    .line 72
    new-instance v2, Ljava/lang/StringBuilder;

    .line 73
    .line 74
    const-string v3, "Internal error: expected "

    .line 75
    .line 76
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    const-string v0, " (the parent of "

    .line 83
    .line 84
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    const-string p1, "), but was "

    .line 91
    .line 92
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    throw p0
.end method

.method public final m(Lz5;)V
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    const-string v10, " and "

    .line 6
    .line 7
    const-string v11, ""

    .line 8
    .line 9
    const/4 v13, 0x1

    .line 10
    iget-object v14, v0, Lm5;->d:Ljava/util/ArrayList;

    .line 11
    .line 12
    iget-object v15, v0, Lm5;->a:Lr3;

    .line 13
    .line 14
    if-nez v15, :cond_8

    .line 15
    .line 16
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    if-le v1, v13, :cond_8

    .line 21
    .line 22
    new-instance v1, Ljava/util/LinkedHashMap;

    .line 23
    .line 24
    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    move-object v4, v11

    .line 32
    const/4 v5, 0x0

    .line 33
    :cond_0
    if-ge v5, v3, :cond_3

    .line 34
    .line 35
    invoke-virtual {v14, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v6

    .line 39
    add-int/lit8 v5, v5, 0x1

    .line 40
    .line 41
    check-cast v6, Ll5;

    .line 42
    .line 43
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 44
    .line 45
    .line 46
    move-result v7

    .line 47
    if-lez v7, :cond_1

    .line 48
    .line 49
    invoke-virtual {v4, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    .line 54
    .line 55
    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    iget-object v6, v6, Ll5;->d:Ljava/util/LinkedHashMap;

    .line 66
    .line 67
    invoke-static {v6}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 68
    .line 69
    .line 70
    move-result-object v6

    .line 71
    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 72
    .line 73
    .line 74
    move-result-object v7

    .line 75
    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 76
    .line 77
    .line 78
    move-result-object v7

    .line 79
    :cond_2
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 80
    .line 81
    .line 82
    move-result v8

    .line 83
    if-eqz v8, :cond_0

    .line 84
    .line 85
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v8

    .line 89
    check-cast v8, Lr3;

    .line 90
    .line 91
    const/16 v16, 0x0

    .line 92
    .line 93
    iget-boolean v9, v8, Lr3;->e:Z

    .line 94
    .line 95
    if-eqz v9, :cond_2

    .line 96
    .line 97
    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object v9

    .line 101
    check-cast v9, Lm5;

    .line 102
    .line 103
    iget-object v9, v9, Lm5;->d:Ljava/util/ArrayList;

    .line 104
    .line 105
    invoke-static {v9}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 106
    .line 107
    .line 108
    move-result-object v9

    .line 109
    invoke-static {v1, v8, v9}, Lz5;->a(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 110
    .line 111
    .line 112
    goto :goto_0

    .line 113
    :cond_3
    const/16 v16, 0x0

    .line 114
    .line 115
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    .line 116
    .line 117
    .line 118
    move-result v3

    .line 119
    if-nez v3, :cond_9

    .line 120
    .line 121
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 130
    .line 131
    .line 132
    move-result v3

    .line 133
    if-eqz v3, :cond_7

    .line 134
    .line 135
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object v3

    .line 139
    check-cast v3, Lr3;

    .line 140
    .line 141
    invoke-virtual {v1, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    move-result-object v5

    .line 145
    check-cast v5, Ljava/util/Collection;

    .line 146
    .line 147
    sget-object v6, Lz5;->h:Ln5;

    .line 148
    .line 149
    new-instance v6, Ljava/util/ArrayList;

    .line 150
    .line 151
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 152
    .line 153
    .line 154
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 155
    .line 156
    .line 157
    move-result-object v5

    .line 158
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 159
    .line 160
    .line 161
    move-result v7

    .line 162
    if-eqz v7, :cond_4

    .line 163
    .line 164
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object v7

    .line 168
    check-cast v7, Ljava/util/Collection;

    .line 169
    .line 170
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 171
    .line 172
    .line 173
    goto :goto_2

    .line 174
    :cond_4
    new-instance v5, Ljava/util/LinkedHashSet;

    .line 175
    .line 176
    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 180
    .line 181
    .line 182
    move-result v7

    .line 183
    const/4 v8, 0x0

    .line 184
    :goto_3
    if-ge v8, v7, :cond_5

    .line 185
    .line 186
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 187
    .line 188
    .line 189
    move-result-object v9

    .line 190
    add-int/lit8 v8, v8, 0x1

    .line 191
    .line 192
    check-cast v9, Ll5;

    .line 193
    .line 194
    iget-object v10, v9, Ll5;->d:Ljava/util/LinkedHashMap;

    .line 195
    .line 196
    invoke-static {v10}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 197
    .line 198
    .line 199
    move-result-object v10

    .line 200
    invoke-interface {v10}, Ljava/util/Map;->isEmpty()Z

    .line 201
    .line 202
    .line 203
    move-result v10

    .line 204
    if-eqz v10, :cond_7

    .line 205
    .line 206
    iget-object v9, v9, Ll5;->e:Ljava/util/IdentityHashMap;

    .line 207
    .line 208
    invoke-virtual {v9}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    .line 209
    .line 210
    .line 211
    move-result-object v9

    .line 212
    invoke-interface {v5, v9}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 213
    .line 214
    .line 215
    goto :goto_3

    .line 216
    :cond_5
    invoke-virtual {v3, v2, v5}, Lr3;->p(Lz5;Ljava/util/Set;)Ln5;

    .line 217
    .line 218
    .line 219
    move-result-object v3

    .line 220
    iget-object v3, v3, Ln5;->c:Ljava/lang/Object;

    .line 221
    .line 222
    check-cast v3, Lh5;

    .line 223
    .line 224
    if-nez v3, :cond_6

    .line 225
    .line 226
    goto :goto_1

    .line 227
    :cond_6
    iget-object v0, v2, Lz5;->b:Ln3;

    .line 228
    .line 229
    invoke-virtual {v0, v3}, Ln3;->C(Lp5;)V

    .line 230
    .line 231
    .line 232
    throw v16

    .line 233
    :cond_7
    iget-object v0, v2, Lz5;->b:Ln3;

    .line 234
    .line 235
    new-instance v1, Lo3;

    .line 236
    .line 237
    const-string v3, "Error: expected only one match but got "

    .line 238
    .line 239
    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object v3

    .line 243
    invoke-direct {v1, v2, v3}, Lh5;-><init>(Lz5;Ljava/lang/String;)V

    .line 244
    .line 245
    .line 246
    invoke-virtual {v0, v1}, Ln3;->C(Lp5;)V

    .line 247
    .line 248
    .line 249
    throw v16

    .line 250
    :cond_8
    const/16 v16, 0x0

    .line 251
    .line 252
    :cond_9
    invoke-virtual {v14}, Ljava/util/ArrayList;->isEmpty()Z

    .line 253
    .line 254
    .line 255
    move-result v1

    .line 256
    sget-object v9, Ln5;->d:Ln5;

    .line 257
    .line 258
    if-eqz v1, :cond_a

    .line 259
    .line 260
    sget-object v1, Ln5;->e:Ln5;

    .line 261
    .line 262
    goto :goto_4

    .line 263
    :cond_a
    move-object v1, v9

    .line 264
    :goto_4
    iput-object v1, v0, Lm5;->e:Ln5;

    .line 265
    .line 266
    iget-object v1, v0, Lm5;->c:Ljava/util/ArrayList;

    .line 267
    .line 268
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 269
    .line 270
    .line 271
    move-result v3

    .line 272
    const/4 v4, 0x0

    .line 273
    :goto_5
    if-ge v4, v3, :cond_c

    .line 274
    .line 275
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    move-result-object v5

    .line 279
    add-int/lit8 v17, v4, 0x1

    .line 280
    .line 281
    check-cast v5, Lr3;

    .line 282
    .line 283
    iget-boolean v4, v5, Lr3;->e:Z

    .line 284
    .line 285
    if-eqz v4, :cond_b

    .line 286
    .line 287
    invoke-static {v5}, Lm5;->e(Lr3;)Z

    .line 288
    .line 289
    .line 290
    move-result v4

    .line 291
    if-nez v4, :cond_b

    .line 292
    .line 293
    invoke-virtual {v5}, Lr3;->l()Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object v6

    .line 297
    invoke-virtual {v5}, Lr3;->l()Ljava/lang/String;

    .line 298
    .line 299
    .line 300
    move-result-object v7

    .line 301
    move v4, v3

    .line 302
    const/4 v3, 0x0

    .line 303
    move v8, v4

    .line 304
    const/4 v4, 0x1

    .line 305
    move-object/from16 v18, v1

    .line 306
    .line 307
    move-object v1, v5

    .line 308
    const/4 v5, 0x0

    .line 309
    move/from16 v19, v8

    .line 310
    .line 311
    move-object v8, v7

    .line 312
    invoke-virtual/range {v1 .. v8}, Lr3;->o(Lz5;IZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ln5;

    .line 313
    .line 314
    .line 315
    move-result-object v1

    .line 316
    iput-object v1, v0, Lm5;->e:Ln5;

    .line 317
    .line 318
    goto :goto_6

    .line 319
    :cond_b
    move-object/from16 v18, v1

    .line 320
    .line 321
    move/from16 v19, v3

    .line 322
    .line 323
    :goto_6
    move/from16 v4, v17

    .line 324
    .line 325
    move-object/from16 v1, v18

    .line 326
    .line 327
    move/from16 v3, v19

    .line 328
    .line 329
    goto :goto_5

    .line 330
    :cond_c
    const/4 v1, 0x2

    .line 331
    if-eqz v15, :cond_12

    .line 332
    .line 333
    iget-object v3, v15, Lr3;->l:Ljava/util/Set;

    .line 334
    .line 335
    iget-object v4, v15, Lr3;->d:Lr5;

    .line 336
    .line 337
    iget-boolean v5, v15, Lr3;->e:Z

    .line 338
    .line 339
    if-nez v5, :cond_d

    .line 340
    .line 341
    goto/16 :goto_9

    .line 342
    .line 343
    :cond_d
    invoke-static {v14}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 344
    .line 345
    .line 346
    move-result-object v5

    .line 347
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 348
    .line 349
    .line 350
    move-result v5

    .line 351
    const-string v6, " times but was matched "

    .line 352
    .line 353
    const-string v7, "Error: Group: "

    .line 354
    .line 355
    if-gtz v5, :cond_e

    .line 356
    .line 357
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    .line 358
    .line 359
    .line 360
    move-result v8

    .line 361
    if-nez v8, :cond_11

    .line 362
    .line 363
    :cond_e
    iget v8, v4, Lr5;->a:I

    .line 364
    .line 365
    if-ge v5, v8, :cond_11

    .line 366
    .line 367
    iget-object v8, v0, Lm5;->e:Ln5;

    .line 368
    .line 369
    iget v8, v8, Ln5;->b:I

    .line 370
    .line 371
    if-eq v8, v1, :cond_f

    .line 372
    .line 373
    if-ne v8, v13, :cond_12

    .line 374
    .line 375
    :cond_f
    new-instance v8, Ln5;

    .line 376
    .line 377
    if-nez v5, :cond_10

    .line 378
    .line 379
    const/16 v17, 0x4

    .line 380
    .line 381
    :goto_7
    move/from16 v1, v17

    .line 382
    .line 383
    goto :goto_8

    .line 384
    :cond_10
    const/16 v17, 0x5

    .line 385
    .line 386
    goto :goto_7

    .line 387
    :goto_8
    new-instance v12, Lo3;

    .line 388
    .line 389
    new-instance v13, Ljava/lang/StringBuilder;

    .line 390
    .line 391
    invoke-direct {v13, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 392
    .line 393
    .line 394
    invoke-virtual {v15}, Lr3;->l()Ljava/lang/String;

    .line 395
    .line 396
    .line 397
    move-result-object v7

    .line 398
    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    .line 400
    .line 401
    const-string v7, " must be specified "

    .line 402
    .line 403
    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    .line 405
    .line 406
    iget v4, v4, Lr5;->a:I

    .line 407
    .line 408
    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 409
    .line 410
    .line 411
    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 412
    .line 413
    .line 414
    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 415
    .line 416
    .line 417
    const-string v4, " times"

    .line 418
    .line 419
    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 420
    .line 421
    .line 422
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 423
    .line 424
    .line 425
    move-result-object v4

    .line 426
    invoke-direct {v12, v2, v3, v4}, Lo3;-><init>(Lz5;Ljava/util/Collection;Ljava/lang/String;)V

    .line 427
    .line 428
    .line 429
    invoke-direct {v8, v1, v12}, Ln5;-><init>(ILh5;)V

    .line 430
    .line 431
    .line 432
    iput-object v8, v0, Lm5;->e:Ln5;

    .line 433
    .line 434
    goto :goto_9

    .line 435
    :cond_11
    iget v1, v4, Lr5;->b:I

    .line 436
    .line 437
    if-le v5, v1, :cond_12

    .line 438
    .line 439
    iget-object v1, v0, Lm5;->e:Ln5;

    .line 440
    .line 441
    invoke-virtual {v1}, Ln5;->a()Z

    .line 442
    .line 443
    .line 444
    move-result v1

    .line 445
    if-nez v1, :cond_12

    .line 446
    .line 447
    new-instance v1, Ln5;

    .line 448
    .line 449
    new-instance v3, Lo3;

    .line 450
    .line 451
    new-instance v8, Ljava/lang/StringBuilder;

    .line 452
    .line 453
    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 454
    .line 455
    .line 456
    invoke-virtual {v15}, Lr3;->l()Ljava/lang/String;

    .line 457
    .line 458
    .line 459
    move-result-object v7

    .line 460
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 461
    .line 462
    .line 463
    const-string v7, " can only be specified "

    .line 464
    .line 465
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 466
    .line 467
    .line 468
    iget v4, v4, Lr5;->b:I

    .line 469
    .line 470
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 471
    .line 472
    .line 473
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 474
    .line 475
    .line 476
    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 477
    .line 478
    .line 479
    const-string v4, " times."

    .line 480
    .line 481
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 482
    .line 483
    .line 484
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 485
    .line 486
    .line 487
    move-result-object v4

    .line 488
    invoke-direct {v3, v2, v4}, Lh5;-><init>(Lz5;Ljava/lang/String;)V

    .line 489
    .line 490
    .line 491
    const/4 v4, 0x3

    .line 492
    invoke-direct {v1, v4, v3}, Ln5;-><init>(ILh5;)V

    .line 493
    .line 494
    .line 495
    iput-object v1, v0, Lm5;->e:Ln5;

    .line 496
    .line 497
    :cond_12
    :goto_9
    iget-object v1, v0, Lm5;->e:Ln5;

    .line 498
    .line 499
    invoke-virtual {v1}, Ln5;->a()Z

    .line 500
    .line 501
    .line 502
    move-result v1

    .line 503
    if-nez v1, :cond_27

    .line 504
    .line 505
    invoke-static {v14}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 506
    .line 507
    .line 508
    move-result-object v1

    .line 509
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 510
    .line 511
    .line 512
    move-result-object v12

    .line 513
    :cond_13
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 514
    .line 515
    .line 516
    move-result v1

    .line 517
    if-eqz v1, :cond_23

    .line 518
    .line 519
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 520
    .line 521
    .line 522
    move-result-object v1

    .line 523
    move-object v13, v1

    .line 524
    check-cast v13, Ll5;

    .line 525
    .line 526
    iget-object v1, v13, Ll5;->d:Ljava/util/LinkedHashMap;

    .line 527
    .line 528
    iget-object v3, v13, Ll5;->e:Ljava/util/IdentityHashMap;

    .line 529
    .line 530
    iput-object v9, v13, Ll5;->h:Ln5;

    .line 531
    .line 532
    iget-object v4, v13, Ll5;->c:Lm5;

    .line 533
    .line 534
    iget-object v5, v4, Lm5;->a:Lr3;

    .line 535
    .line 536
    if-eqz v5, :cond_14

    .line 537
    .line 538
    iget-boolean v6, v5, Lr3;->e:Z

    .line 539
    .line 540
    if-nez v6, :cond_14

    .line 541
    .line 542
    :goto_a
    goto :goto_b

    .line 543
    :cond_14
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 544
    .line 545
    .line 546
    move-result-object v6

    .line 547
    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 548
    .line 549
    .line 550
    move-result-object v6

    .line 551
    :cond_15
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 552
    .line 553
    .line 554
    move-result v7

    .line 555
    if-eqz v7, :cond_17

    .line 556
    .line 557
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 558
    .line 559
    .line 560
    move-result-object v7

    .line 561
    check-cast v7, Lm5;

    .line 562
    .line 563
    invoke-virtual {v7, v2}, Lm5;->m(Lz5;)V

    .line 564
    .line 565
    .line 566
    iget-object v8, v7, Lm5;->e:Ln5;

    .line 567
    .line 568
    invoke-virtual {v8}, Ln5;->a()Z

    .line 569
    .line 570
    .line 571
    move-result v8

    .line 572
    if-eqz v8, :cond_15

    .line 573
    .line 574
    iget-object v1, v7, Lm5;->e:Ln5;

    .line 575
    .line 576
    iput-object v1, v13, Ll5;->h:Ln5;

    .line 577
    .line 578
    :cond_16
    :goto_b
    const/4 v14, 0x2

    .line 579
    goto/16 :goto_12

    .line 580
    .line 581
    :cond_17
    if-eqz v5, :cond_16

    .line 582
    .line 583
    iget-object v6, v5, Lr3;->k:Ljava/util/List;

    .line 584
    .line 585
    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    .line 586
    .line 587
    .line 588
    move-result-object v7

    .line 589
    invoke-virtual {v5, v2, v7}, Lr3;->p(Lz5;Ljava/util/Set;)Ln5;

    .line 590
    .line 591
    .line 592
    move-result-object v7

    .line 593
    iput-object v7, v13, Ll5;->h:Ln5;

    .line 594
    .line 595
    invoke-virtual {v7}, Ln5;->a()Z

    .line 596
    .line 597
    .line 598
    move-result v7

    .line 599
    if-eqz v7, :cond_18

    .line 600
    .line 601
    goto :goto_a

    .line 602
    :cond_18
    new-instance v7, Ljava/util/LinkedHashSet;

    .line 603
    .line 604
    iget-object v8, v5, Lr3;->l:Ljava/util/Set;

    .line 605
    .line 606
    invoke-direct {v7, v8}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 607
    .line 608
    .line 609
    new-instance v8, Ljava/util/LinkedHashSet;

    .line 610
    .line 611
    invoke-virtual {v5}, Lr3;->i()Ljava/util/Set;

    .line 612
    .line 613
    .line 614
    move-result-object v14

    .line 615
    invoke-direct {v8, v14}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 616
    .line 617
    .line 618
    new-instance v14, Ljava/util/LinkedHashSet;

    .line 619
    .line 620
    move-object/from16 v20, v1

    .line 621
    .line 622
    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    .line 623
    .line 624
    .line 625
    move-result-object v1

    .line 626
    invoke-direct {v14, v1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 627
    .line 628
    .line 629
    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    .line 630
    .line 631
    .line 632
    move-result-object v1

    .line 633
    invoke-interface {v8, v1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 634
    .line 635
    .line 636
    invoke-interface {v7, v14}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 637
    .line 638
    .line 639
    const-string v1, "="

    .line 640
    .line 641
    invoke-static {v7, v1, v11, v11}, Lt3;->e(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 642
    .line 643
    .line 644
    move-result-object v7

    .line 645
    invoke-virtual {v5}, Lr3;->i()Ljava/util/Set;

    .line 646
    .line 647
    .line 648
    move-result-object v5

    .line 649
    invoke-static {v5, v1, v11, v11}, Lt3;->e(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 650
    .line 651
    .line 652
    move-result-object v5

    .line 653
    invoke-static {v8, v1, v11, v11}, Lt3;->e(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 654
    .line 655
    .line 656
    move-result-object v1

    .line 657
    new-instance v14, Ljava/util/LinkedHashSet;

    .line 658
    .line 659
    invoke-direct {v14, v6}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 660
    .line 661
    .line 662
    move-object/from16 v21, v1

    .line 663
    .line 664
    invoke-virtual/range {v20 .. v20}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    .line 665
    .line 666
    .line 667
    move-result-object v1

    .line 668
    invoke-interface {v14, v1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 669
    .line 670
    .line 671
    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 672
    .line 673
    .line 674
    move-result-object v1

    .line 675
    move-object/from16 v14, v21

    .line 676
    .line 677
    const/16 v21, 0x0

    .line 678
    .line 679
    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 680
    .line 681
    .line 682
    move-result v22

    .line 683
    if-eqz v22, :cond_1b

    .line 684
    .line 685
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 686
    .line 687
    .line 688
    move-result-object v22

    .line 689
    move-object/from16 v23, v1

    .line 690
    .line 691
    move-object/from16 v1, v22

    .line 692
    .line 693
    check-cast v1, Lr3;

    .line 694
    .line 695
    iget-object v2, v1, Lr3;->d:Lr5;

    .line 696
    .line 697
    iget v2, v2, Lr5;->a:I

    .line 698
    .line 699
    if-lez v2, :cond_1a

    .line 700
    .line 701
    add-int/lit8 v21, v21, 0x1

    .line 702
    .line 703
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    .line 704
    .line 705
    .line 706
    move-result v2

    .line 707
    if-lez v2, :cond_19

    .line 708
    .line 709
    invoke-virtual {v14, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 710
    .line 711
    .line 712
    move-result-object v14

    .line 713
    :cond_19
    invoke-virtual {v1}, Lr3;->l()Ljava/lang/String;

    .line 714
    .line 715
    .line 716
    move-result-object v1

    .line 717
    invoke-virtual {v14, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 718
    .line 719
    .line 720
    move-result-object v1

    .line 721
    move-object v14, v1

    .line 722
    :cond_1a
    move-object/from16 v2, p1

    .line 723
    .line 724
    move-object/from16 v1, v23

    .line 725
    .line 726
    goto :goto_c

    .line 727
    :cond_1b
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 728
    .line 729
    .line 730
    move-result-object v1

    .line 731
    move-object v6, v7

    .line 732
    move-object v7, v5

    .line 733
    :cond_1c
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 734
    .line 735
    .line 736
    move-result v2

    .line 737
    if-eqz v2, :cond_1f

    .line 738
    .line 739
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 740
    .line 741
    .line 742
    move-result-object v2

    .line 743
    check-cast v2, Lr3;

    .line 744
    .line 745
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 746
    .line 747
    .line 748
    move-result v5

    .line 749
    if-lez v5, :cond_1d

    .line 750
    .line 751
    invoke-virtual {v6, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 752
    .line 753
    .line 754
    move-result-object v6

    .line 755
    :cond_1d
    invoke-virtual {v2}, Lr3;->l()Ljava/lang/String;

    .line 756
    .line 757
    .line 758
    move-result-object v5

    .line 759
    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 760
    .line 761
    .line 762
    move-result-object v6

    .line 763
    iget-object v5, v2, Lr3;->d:Lr5;

    .line 764
    .line 765
    iget v5, v5, Lr5;->a:I

    .line 766
    .line 767
    if-lez v5, :cond_1c

    .line 768
    .line 769
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 770
    .line 771
    .line 772
    move-result v5

    .line 773
    if-lez v5, :cond_1e

    .line 774
    .line 775
    invoke-virtual {v7, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 776
    .line 777
    .line 778
    move-result-object v7

    .line 779
    :cond_1e
    invoke-virtual {v2}, Lr3;->l()Ljava/lang/String;

    .line 780
    .line 781
    .line 782
    move-result-object v2

    .line 783
    invoke-virtual {v7, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 784
    .line 785
    .line 786
    move-result-object v2

    .line 787
    move-object v7, v2

    .line 788
    goto :goto_d

    .line 789
    :cond_1f
    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->size()I

    .line 790
    .line 791
    .line 792
    move-result v1

    .line 793
    invoke-interface/range {v20 .. v20}, Ljava/util/Map;->size()I

    .line 794
    .line 795
    .line 796
    move-result v2

    .line 797
    add-int v3, v2, v1

    .line 798
    .line 799
    invoke-interface {v8}, Ljava/util/Set;->isEmpty()Z

    .line 800
    .line 801
    .line 802
    move-result v1

    .line 803
    if-eqz v1, :cond_21

    .line 804
    .line 805
    if-lez v21, :cond_20

    .line 806
    .line 807
    goto :goto_e

    .line 808
    :cond_20
    const/4 v1, 0x0

    .line 809
    goto :goto_f

    .line 810
    :cond_21
    :goto_e
    const/4 v1, 0x1

    .line 811
    :goto_f
    iget-object v2, v4, Lm5;->a:Lr3;

    .line 812
    .line 813
    if-lez v3, :cond_22

    .line 814
    .line 815
    if-eqz v1, :cond_22

    .line 816
    .line 817
    const/4 v5, 0x1

    .line 818
    :goto_10
    move v4, v1

    .line 819
    move-object v1, v2

    .line 820
    move-object v8, v14

    .line 821
    const/4 v14, 0x2

    .line 822
    move-object/from16 v2, p1

    .line 823
    .line 824
    goto :goto_11

    .line 825
    :cond_22
    const/4 v5, 0x0

    .line 826
    goto :goto_10

    .line 827
    :goto_11
    invoke-virtual/range {v1 .. v8}, Lr3;->o(Lz5;IZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ln5;

    .line 828
    .line 829
    .line 830
    move-result-object v1

    .line 831
    iput-object v1, v13, Ll5;->h:Ln5;

    .line 832
    .line 833
    :goto_12
    iget-object v1, v13, Ll5;->h:Ln5;

    .line 834
    .line 835
    invoke-virtual {v1}, Ln5;->a()Z

    .line 836
    .line 837
    .line 838
    move-result v1

    .line 839
    if-eqz v1, :cond_13

    .line 840
    .line 841
    iget-object v1, v13, Ll5;->h:Ln5;

    .line 842
    .line 843
    iput-object v1, v0, Lm5;->e:Ln5;

    .line 844
    .line 845
    goto :goto_13

    .line 846
    :cond_23
    const/4 v14, 0x2

    .line 847
    :goto_13
    iget-object v1, v0, Lm5;->e:Ln5;

    .line 848
    .line 849
    invoke-virtual {v1}, Ln5;->a()Z

    .line 850
    .line 851
    .line 852
    move-result v1

    .line 853
    if-nez v1, :cond_26

    .line 854
    .line 855
    if-nez v15, :cond_25

    .line 856
    .line 857
    iget-object v0, v0, Lm5;->e:Ln5;

    .line 858
    .line 859
    iget v1, v0, Ln5;->b:I

    .line 860
    .line 861
    if-eq v1, v14, :cond_25

    .line 862
    .line 863
    const/4 v3, 0x1

    .line 864
    if-ne v1, v3, :cond_24

    .line 865
    .line 866
    goto :goto_14

    .line 867
    :cond_24
    iget-object v1, v2, Lz5;->b:Ln3;

    .line 868
    .line 869
    iget-object v0, v0, Ln5;->c:Ljava/lang/Object;

    .line 870
    .line 871
    check-cast v0, Lh5;

    .line 872
    .line 873
    invoke-virtual {v1, v0}, Ln3;->C(Lp5;)V

    .line 874
    .line 875
    .line 876
    throw v16

    .line 877
    :cond_25
    :goto_14
    return-void

    .line 878
    :cond_26
    iget-object v1, v2, Lz5;->b:Ln3;

    .line 879
    .line 880
    iget-object v0, v0, Lm5;->e:Ln5;

    .line 881
    .line 882
    iget-object v0, v0, Ln5;->c:Ljava/lang/Object;

    .line 883
    .line 884
    check-cast v0, Lh5;

    .line 885
    .line 886
    invoke-virtual {v1, v0}, Ln3;->C(Lp5;)V

    .line 887
    .line 888
    .line 889
    throw v16

    .line 890
    :cond_27
    iget-object v1, v2, Lz5;->b:Ln3;

    .line 891
    .line 892
    iget-object v0, v0, Lm5;->e:Ln5;

    .line 893
    .line 894
    iget-object v0, v0, Ln5;->c:Ljava/lang/Object;

    .line 895
    .line 896
    check-cast v0, Lh5;

    .line 897
    .line 898
    invoke-virtual {v1, v0}, Ln3;->C(Lp5;)V

    .line 899
    .line 900
    .line 901
    throw v16
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lm5;->j(Ljava/lang/StringBuilder;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method
