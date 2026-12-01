.class public final synthetic Lc0;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# instance fields
.field public final synthetic a:B


# direct methods
.method public synthetic constructor <init>(B)V
    .locals 0

    .line 1
    iput-byte p1, p0, Lc0;->a:B

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .locals 0

    .line 1
    iget-byte p0, p0, Lc0;->a:B

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    check-cast p1, Lq;

    .line 7
    .line 8
    iget p0, p1, Lq;->a:I

    .line 9
    .line 10
    return p0

    .line 11
    :pswitch_0
    check-cast p1, Lr0;

    .line 12
    .line 13
    iget p0, p1, Lr0;->b:I

    .line 14
    .line 15
    return p0

    .line 16
    :pswitch_1
    check-cast p1, Lq7;

    .line 17
    .line 18
    iget-object p0, p1, Lq7;->b:Ljava/util/AbstractList;

    .line 19
    .line 20
    if-nez p0, :cond_0

    .line 21
    .line 22
    const/4 p0, 0x0

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    :goto_0
    return p0

    .line 29
    :pswitch_2
    check-cast p1, Lq;

    .line 30
    .line 31
    iget p0, p1, Lq;->a:I

    .line 32
    .line 33
    return p0

    .line 34
    :pswitch_3
    check-cast p1, Lt;

    .line 35
    .line 36
    iget p0, p1, Lt;->l:I

    .line 37
    .line 38
    return p0

    .line 39
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
