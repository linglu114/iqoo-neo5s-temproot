.class public final synthetic Le9;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Lk9;

.field public final synthetic c:J


# direct methods
.method public synthetic constructor <init>(Lk9;JB)V
    .locals 0

    .line 1
    iput-byte p4, p0, Le9;->a:B

    .line 2
    .line 3
    iput-object p1, p0, Le9;->b:Lk9;

    .line 4
    .line 5
    iput-wide p2, p0, Le9;->c:J

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 1
    iget-byte v0, p0, Le9;->a:B

    .line 2
    .line 3
    iget-wide v1, p0, Le9;->c:J

    .line 4
    .line 5
    iget-object p0, p0, Le9;->b:Lk9;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, v1, v2}, Lk9;->c(J)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    invoke-virtual {p0, v1, v2}, Lk9;->b(J)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    nop

    .line 19
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
