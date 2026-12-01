.class public final Lg0;
.super Lb0;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final d:Lf0;

.field public final e:[Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lf0;[Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object v0, p1, Lf0;->a:Ljava/lang/String;

    .line 2
    .line 3
    invoke-direct {p0, v0, p2}, Lb0;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Lg0;->d:Lf0;

    .line 7
    .line 8
    iput-object p2, p0, Lg0;->e:[Ljava/lang/Object;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a()[Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lg0;->e:[Ljava/lang/Object;

    .line 2
    .line 3
    invoke-virtual {p0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, [Ljava/lang/Object;

    .line 8
    .line 9
    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lg0;->d:Lf0;

    .line 2
    .line 3
    iget-object v0, v0, Lf0;->a:Ljava/lang/String;

    .line 4
    .line 5
    iget-object p0, p0, Lg0;->e:[Ljava/lang/Object;

    .line 6
    .line 7
    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method
