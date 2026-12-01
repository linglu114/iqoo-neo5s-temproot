.class public final Lmb;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final a:Lu7;

.field public final b:Lva;

.field public final c:Lva;

.field public final d:[B

.field public final e:I


# direct methods
.method public constructor <init>(Lu7;Lva;Lva;[BI)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lmb;->a:Lu7;

    .line 5
    .line 6
    iput-object p2, p0, Lmb;->b:Lva;

    .line 7
    .line 8
    iput-object p3, p0, Lmb;->c:Lva;

    .line 9
    .line 10
    iput-object p4, p0, Lmb;->d:[B

    .line 11
    .line 12
    iput p5, p0, Lmb;->e:I

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    if-ne p0, p1, :cond_0

    .line 2
    .line 3
    goto :goto_1

    .line 4
    :cond_0
    instance-of v0, p1, Lmb;

    .line 5
    .line 6
    if-nez v0, :cond_1

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_1
    check-cast p1, Lmb;

    .line 10
    .line 11
    iget-object v0, p0, Lmb;->a:Lu7;

    .line 12
    .line 13
    iget-object v1, p1, Lmb;->a:Lu7;

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Lu7;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-nez v0, :cond_2

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_2
    iget-object v0, p0, Lmb;->b:Lva;

    .line 23
    .line 24
    iget-object v1, p1, Lmb;->b:Lva;

    .line 25
    .line 26
    if-eq v0, v1, :cond_3

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_3
    iget-object v0, p0, Lmb;->c:Lva;

    .line 30
    .line 31
    iget-object v1, p1, Lmb;->c:Lva;

    .line 32
    .line 33
    if-eq v0, v1, :cond_4

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_4
    iget-object v0, p0, Lmb;->d:[B

    .line 37
    .line 38
    iget-object v1, p1, Lmb;->d:[B

    .line 39
    .line 40
    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-nez v0, :cond_5

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_5
    iget p0, p0, Lmb;->e:I

    .line 48
    .line 49
    iget p1, p1, Lmb;->e:I

    .line 50
    .line 51
    if-eq p0, p1, :cond_6

    .line 52
    .line 53
    :goto_0
    const/4 p0, 0x0

    .line 54
    return p0

    .line 55
    :cond_6
    :goto_1
    const/4 p0, 0x1

    .line 56
    return p0
.end method

.method public final hashCode()I
    .locals 4

    .line 1
    iget v0, p0, Lmb;->e:I

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lmb;->a:Lu7;

    .line 8
    .line 9
    iget-object v2, p0, Lmb;->b:Lva;

    .line 10
    .line 11
    iget-object v3, p0, Lmb;->c:Lva;

    .line 12
    .line 13
    filled-new-array {v1, v2, v3, v0}, [Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    mul-int/lit8 v0, v0, 0x1f

    .line 22
    .line 23
    iget-object p0, p0, Lmb;->d:[B

    .line 24
    .line 25
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    add-int/2addr p0, v0

    .line 30
    return p0
.end method
