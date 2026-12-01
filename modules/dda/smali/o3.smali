.class public final Lo3;
.super Lh5;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# direct methods
.method public constructor <init>(Lz5;Ljava/util/Collection;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p3}, Lh5;-><init>(Lz5;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    new-instance p0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {p0, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 7
    .line 8
    .line 9
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public constructor <init>(Lz5;Lt3;Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {p0, p1, p2, p3}, Lo3;-><init>(Lz5;Ljava/util/Collection;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Lz5;Ljava/util/ArrayList;Ljava/lang/String;)Lo3;
    .locals 5

    .line 1
    const-string v0, "\'"

    .line 2
    .line 3
    invoke-static {p1, p2, v0, v0}, Lt3;->e(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    const-string v0, ""

    .line 14
    .line 15
    goto :goto_1

    .line 16
    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    const/4 v1, 0x0

    .line 21
    move v2, v1

    .line 22
    move v3, v2

    .line 23
    :goto_0
    if-ge v3, v0, :cond_2

    .line 24
    .line 25
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v4

    .line 29
    add-int/lit8 v3, v3, 0x1

    .line 30
    .line 31
    check-cast v4, Lt3;

    .line 32
    .line 33
    invoke-virtual {v4}, Lt3;->p()Z

    .line 34
    .line 35
    .line 36
    move-result v4

    .line 37
    if-eqz v4, :cond_1

    .line 38
    .line 39
    add-int/lit8 v1, v1, 0x1

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_2
    const/4 v0, 0x1

    .line 46
    if-nez v1, :cond_4

    .line 47
    .line 48
    if-ne v2, v0, :cond_3

    .line 49
    .line 50
    const-string v0, "parameter"

    .line 51
    .line 52
    goto :goto_1

    .line 53
    :cond_3
    const-string v0, "parameters"

    .line 54
    .line 55
    goto :goto_1

    .line 56
    :cond_4
    if-nez v2, :cond_6

    .line 57
    .line 58
    if-ne v1, v0, :cond_5

    .line 59
    .line 60
    const-string v0, "option"

    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_5
    const-string v0, "options"

    .line 64
    .line 65
    goto :goto_1

    .line 66
    :cond_6
    const-string v0, "options and parameters"

    .line 67
    .line 68
    :goto_1
    new-instance v1, Lo3;

    .line 69
    .line 70
    new-instance v2, Ljava/lang/StringBuilder;

    .line 71
    .line 72
    const-string v3, "Missing required "

    .line 73
    .line 74
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    const-string v0, ": "

    .line 81
    .line 82
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object p2

    .line 92
    invoke-direct {v1, p0, p1, p2}, Lo3;-><init>(Lz5;Ljava/util/Collection;Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    return-object v1
.end method
