.class public final synthetic Lm8;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:I

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(IIIZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lm8;->a:I

    .line 5
    .line 6
    iput p2, p0, Lm8;->b:I

    .line 7
    .line 8
    iput p3, p0, Lm8;->c:I

    .line 9
    .line 10
    iput-boolean p4, p0, Lm8;->d:Z

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 3

    .line 1
    check-cast p1, Ln8;

    .line 2
    .line 3
    iget v0, p1, Ln8;->a:I

    .line 4
    .line 5
    iget v1, p0, Lm8;->a:I

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-ne v0, v1, :cond_1

    .line 9
    .line 10
    iget v0, p1, Ln8;->b:I

    .line 11
    .line 12
    iget v1, p0, Lm8;->b:I

    .line 13
    .line 14
    if-ne v0, v1, :cond_1

    .line 15
    .line 16
    iget p1, p1, Ln8;->c:I

    .line 17
    .line 18
    iget v0, p0, Lm8;->c:I

    .line 19
    .line 20
    const/4 v1, 0x1

    .line 21
    if-gt p1, v0, :cond_0

    .line 22
    .line 23
    move p1, v1

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    move p1, v2

    .line 26
    :goto_0
    iget-boolean p0, p0, Lm8;->d:Z

    .line 27
    .line 28
    if-ne p1, p0, :cond_1

    .line 29
    .line 30
    return v1

    .line 31
    :cond_1
    return v2
.end method
