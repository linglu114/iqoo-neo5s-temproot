.class public final Lq5;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final a:Lr5;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    new-instance v0, Lr5;

    .line 2
    .line 3
    const/4 v4, 0x1

    .line 4
    const-string v5, "0"

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x0

    .line 9
    invoke-direct/range {v0 .. v5}, Lr5;-><init>(IIZZLjava/lang/String;)V

    .line 10
    .line 11
    .line 12
    sput-object v0, Lq5;->a:Lr5;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2

    .line 1
    check-cast p1, Lt3;

    .line 2
    .line 3
    check-cast p2, Lt3;

    .line 4
    .line 5
    invoke-virtual {p1}, Lt3;->p()Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    sget-object v0, Lq5;->a:Lr5;

    .line 10
    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    move-object p0, v0

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    move-object p0, p1

    .line 16
    check-cast p0, Lt4;

    .line 17
    .line 18
    iget-object p0, p0, Lt4;->Q:Lr5;

    .line 19
    .line 20
    :goto_0
    invoke-virtual {p2}, Lt3;->p()Z

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    if-eqz v1, :cond_1

    .line 25
    .line 26
    goto :goto_1

    .line 27
    :cond_1
    move-object v0, p2

    .line 28
    check-cast v0, Lt4;

    .line 29
    .line 30
    iget-object v0, v0, Lt4;->Q:Lr5;

    .line 31
    .line 32
    :goto_1
    invoke-virtual {p0, v0}, Lr5;->b(Lr5;)I

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    if-nez p0, :cond_2

    .line 37
    .line 38
    iget-object p0, p1, Lt3;->K:Lr5;

    .line 39
    .line 40
    iget-object p1, p2, Lt3;->K:Lr5;

    .line 41
    .line 42
    invoke-virtual {p0, p1}, Lr5;->b(Lr5;)I

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    :cond_2
    return p0
.end method
