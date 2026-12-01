.class public final synthetic Lv6;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lk7;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(Lk7;Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lv6;->a:Lk7;

    .line 5
    .line 6
    iput-object p2, p0, Lv6;->b:Ljava/lang/String;

    .line 7
    .line 8
    iput p3, p0, Lv6;->c:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 1
    iget-object v0, p0, Lv6;->a:Lk7;

    .line 2
    .line 3
    iget-object v1, p0, Lv6;->b:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lk7;->m(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-wide v2, -0x23dcfffffc05L

    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    sget-object v4, Lab;->a:[Ljava/lang/String;

    .line 14
    .line 15
    invoke-static {v2, v3, v4}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    new-instance v3, Ln6;

    .line 20
    .line 21
    iget p0, p0, Lv6;->c:I

    .line 22
    .line 23
    invoke-direct {v3, v0, v2, p0, v1}, Ln6;-><init>(Lk7;Ljava/lang/String;ILjava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, v3}, Lk7;->q(Ljava/lang/Runnable;)V

    .line 27
    .line 28
    .line 29
    return-void
.end method
