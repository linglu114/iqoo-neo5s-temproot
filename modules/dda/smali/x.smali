.class public final synthetic Lx;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:B


# direct methods
.method public synthetic constructor <init>(B)V
    .locals 0

    .line 1
    iput-byte p1, p0, Lx;->a:B

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 1
    iget-byte p0, p0, Lx;->a:B

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    check-cast p1, Lw0;

    .line 7
    .line 8
    check-cast p2, Lw0;

    .line 9
    .line 10
    iget-object p0, p1, Lw0;->c:La1;

    .line 11
    .line 12
    invoke-interface {p0}, La1;->index()I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    iget-object p1, p2, Lw0;->c:La1;

    .line 17
    .line 18
    invoke-interface {p1}, La1;->index()I

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    sub-int/2addr p0, p1

    .line 23
    return p0

    .line 24
    :pswitch_0
    check-cast p1, Ls0;

    .line 25
    .line 26
    check-cast p2, Ls0;

    .line 27
    .line 28
    iget-object p0, p1, Ls0;->b:La1;

    .line 29
    .line 30
    invoke-interface {p0}, La1;->index()I

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    iget-object p1, p2, Ls0;->b:La1;

    .line 35
    .line 36
    invoke-interface {p1}, La1;->index()I

    .line 37
    .line 38
    .line 39
    move-result p1

    .line 40
    sub-int/2addr p0, p1

    .line 41
    return p0

    .line 42
    :pswitch_1
    check-cast p1, Ly;

    .line 43
    .line 44
    check-cast p2, Ly;

    .line 45
    .line 46
    iget-object p0, p1, Ly;->a:Lva;

    .line 47
    .line 48
    iget-short p0, p0, Lva;->a:S

    .line 49
    .line 50
    iget-object p1, p2, Ly;->a:Lva;

    .line 51
    .line 52
    iget-short p1, p1, Lva;->a:S

    .line 53
    .line 54
    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    .line 55
    .line 56
    .line 57
    move-result p0

    .line 58
    return p0

    .line 59
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
