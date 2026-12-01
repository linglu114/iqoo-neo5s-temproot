.class public final synthetic Li7;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic a:Lw2;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lr0;


# direct methods
.method public synthetic constructor <init>(Lw2;Ljava/lang/String;Lr0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Li7;->a:Lw2;

    .line 5
    .line 6
    iput-object p2, p0, Li7;->b:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Li7;->c:Lr0;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 1
    iget-object v0, p0, Li7;->a:Lw2;

    .line 2
    .line 3
    iget-object v1, p0, Li7;->b:Ljava/lang/String;

    .line 4
    .line 5
    check-cast p1, Landroid/util/Pair;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    :try_start_0
    iget-object v3, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v3, Ljava/lang/String;

    .line 11
    .line 12
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p1, Ljava/lang/Integer;

    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    invoke-static {v3, p1}, Lf5;->l(Ljava/lang/String;I)Lea;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    sget-object v3, Lea;->b:Lea;

    .line 25
    .line 26
    if-eq p1, v3, :cond_0

    .line 27
    .line 28
    iget-object p1, v0, Lw2;->h:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast p1, Lk7;

    .line 31
    .line 32
    iget-object p1, p1, Lk7;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 33
    .line 34
    invoke-virtual {p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    if-eqz p1, :cond_0

    .line 39
    .line 40
    const/4 v2, 0x1

    .line 41
    goto :goto_0

    .line 42
    :catchall_0
    move-exception p1

    .line 43
    const-wide v3, -0xe56fffffc05L

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    sget-object v5, Lab;->a:[Ljava/lang/String;

    .line 49
    .line 50
    invoke-static {v3, v4, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    const-wide v6, -0xe65fffffc05L

    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    invoke-static {v6, v7, v5}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v4

    .line 63
    invoke-static {v3, v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    .line 65
    .line 66
    :cond_0
    :goto_0
    if-nez v2, :cond_1

    .line 67
    .line 68
    new-instance p1, Lr0;

    .line 69
    .line 70
    invoke-direct {p1}, Lr0;-><init>()V

    .line 71
    .line 72
    .line 73
    iput-object v1, p1, Lr0;->a:Ljava/lang/String;

    .line 74
    .line 75
    iget-object p0, p0, Li7;->c:Lr0;

    .line 76
    .line 77
    iget p0, p0, Lr0;->b:I

    .line 78
    .line 79
    iput p0, p1, Lr0;->b:I

    .line 80
    .line 81
    iget-object p0, v0, Lw2;->e:Ljava/util/AbstractCollection;

    .line 82
    .line 83
    check-cast p0, Ljava/util/HashSet;

    .line 84
    .line 85
    invoke-virtual {p0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    :cond_1
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    return-object p0
.end method
