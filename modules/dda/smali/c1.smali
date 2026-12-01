.class public final enum Lc1;
.super Ljava/lang/Enum;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static final enum a:Lc1;

.field public static final enum b:Lc1;

.field public static final enum c:Lc1;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lc1;

    .line 2
    .line 3
    const-string v1, "UNIVERSAL"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lc1;->a:Lc1;

    .line 10
    .line 11
    new-instance v0, Lc1;

    .line 12
    .line 13
    const-string v1, "CONTEXT_SPECIFIC"

    .line 14
    .line 15
    const/4 v2, 0x2

    .line 16
    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Lc1;->b:Lc1;

    .line 20
    .line 21
    new-instance v0, Lc1;

    .line 22
    .line 23
    const-string v1, "AUTOMATIC"

    .line 24
    .line 25
    const/4 v2, 0x4

    .line 26
    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 27
    .line 28
    .line 29
    sput-object v0, Lc1;->c:Lc1;

    .line 30
    .line 31
    return-void
.end method
