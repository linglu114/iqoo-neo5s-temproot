.class public final synthetic Lf7;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic a:B


# direct methods
.method public synthetic constructor <init>(B)V
    .locals 0

    .line 1
    iput-byte p1, p0, Lf7;->a:B

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    .line 1
    iget-byte p0, p0, Lf7;->a:B

    .line 2
    .line 3
    sget-object v0, Lab;->a:[Ljava/lang/String;

    .line 4
    .line 5
    packed-switch p0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p1, Lh7;

    .line 9
    .line 10
    check-cast p2, Ljava/util/List;

    .line 11
    .line 12
    const-wide v1, -0xe81fffffc05L

    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    invoke-static {v1, v2, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    iget-object p0, p1, Lh7;->a:Ljava/lang/String;

    .line 21
    .line 22
    const-wide p0, -0xe90fffffc05L

    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    new-instance p0, Le6;

    .line 31
    .line 32
    const/4 p1, 0x3

    .line 33
    invoke-direct {p0, p1}, Le6;-><init>(B)V

    .line 34
    .line 35
    .line 36
    invoke-interface {p2, p0}, Ljava/lang/Iterable;->forEach(Ljava/util/function/Consumer;)V

    .line 37
    .line 38
    .line 39
    return-void

    .line 40
    :pswitch_0
    check-cast p1, Ljava/lang/String;

    .line 41
    .line 42
    const-wide p0, -0x4d2cfffffc05L

    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    const-wide p0, -0x4d3bfffffc05L

    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    const-wide p0, -0x4d3dfffffc05L

    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    invoke-static {p2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    :pswitch_1
    check-cast p1, Ljava/lang/String;

    .line 71
    .line 72
    check-cast p2, Ljava/util/HashMap;

    .line 73
    .line 74
    const-wide p0, -0x4d1dfffffc05L

    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    invoke-static {p0, p1, v0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    new-instance p0, Lf7;

    .line 83
    .line 84
    const/4 p1, 0x1

    .line 85
    invoke-direct {p0, p1}, Lf7;-><init>(B)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {p2, p0}, Ljava/util/HashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    nop

    .line 93
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
