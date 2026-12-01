.class public final Lm;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final a:Ll7;

.field public final b:B

.field public final c:[B


# direct methods
.method public constructor <init>(Ll7;I)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lm;->a:Ll7;

    .line 5
    .line 6
    iget-byte p1, p1, Ll7;->c:B

    .line 7
    .line 8
    iput-byte p1, p0, Lm;->b:B

    .line 9
    .line 10
    mul-int/2addr p1, p2

    .line 11
    add-int/lit8 p1, p1, 0x5

    .line 12
    .line 13
    new-array p1, p1, [B

    .line 14
    .line 15
    iput-object p1, p0, Lm;->c:[B

    .line 16
    .line 17
    const/4 p0, 0x0

    .line 18
    const/16 v0, 0x5a

    .line 19
    .line 20
    aput-byte v0, p1, p0

    .line 21
    .line 22
    invoke-static {p2, p1}, Lb5;->q(I[B)V

    .line 23
    .line 24
    .line 25
    return-void
.end method
