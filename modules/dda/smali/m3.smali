.class public final Lm3;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lm5;

.field public final synthetic b:I

.field public final synthetic c:Ln5;


# direct methods
.method public constructor <init>(Lm5;ILn5;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lm3;->a:Lm5;

    .line 5
    .line 6
    iput p2, p0, Lm3;->b:I

    .line 7
    .line 8
    iput-object p3, p0, Lm3;->c:Ln5;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lm3;->a:Lm5;

    .line 2
    .line 3
    invoke-virtual {v0}, Lm5;->g()Ll5;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    iget v2, p0, Lm3;->b:I

    .line 8
    .line 9
    iput v2, v1, Ll5;->a:I

    .line 10
    .line 11
    iget-object p0, p0, Lm3;->c:Ln5;

    .line 12
    .line 13
    invoke-virtual {p0}, Ln5;->b()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    invoke-virtual {v0}, Lm5;->g()Ll5;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    iget v1, v1, Ll5;->a:I

    .line 24
    .line 25
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    filled-new-array {v1, v0}, [Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    const/4 v1, 0x4

    .line 34
    const-string v2, "Updated group position to %s for group %s."

    .line 35
    .line 36
    invoke-static {v1, p0, v2, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    :cond_0
    return-void
.end method
