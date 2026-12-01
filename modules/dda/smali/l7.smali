.class public final enum Ll7;
.super Ljava/lang/Enum;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static final enum d:Ll7;

.field public static final enum e:Ll7;

.field public static final enum f:Ll7;

.field public static final enum g:Ll7;

.field public static final synthetic h:[Ll7;


# instance fields
.field public final a:B

.field public final b:Ljava/lang/String;

.field public final c:B


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 1
    new-instance v0, Ll7;

    .line 2
    .line 3
    const-string v5, "SHA-256"

    .line 4
    .line 5
    const/16 v3, 0x20

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    const/4 v2, 0x1

    .line 9
    const-string v4, "CHUNKED_SHA256"

    .line 10
    .line 11
    invoke-direct/range {v0 .. v5}, Ll7;-><init>(IIILjava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    sput-object v0, Ll7;->d:Ll7;

    .line 15
    .line 16
    new-instance v1, Ll7;

    .line 17
    .line 18
    const-string v6, "SHA-512"

    .line 19
    .line 20
    const/16 v4, 0x40

    .line 21
    .line 22
    const/4 v3, 0x2

    .line 23
    const-string v5, "CHUNKED_SHA512"

    .line 24
    .line 25
    invoke-direct/range {v1 .. v6}, Ll7;-><init>(IIILjava/lang/String;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    sput-object v1, Ll7;->e:Ll7;

    .line 29
    .line 30
    new-instance v2, Ll7;

    .line 31
    .line 32
    const-string v7, "SHA-256"

    .line 33
    .line 34
    const/16 v5, 0x20

    .line 35
    .line 36
    const/4 v4, 0x3

    .line 37
    const-string v6, "VERITY_CHUNKED_SHA256"

    .line 38
    .line 39
    invoke-direct/range {v2 .. v7}, Ll7;-><init>(IIILjava/lang/String;Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    sput-object v2, Ll7;->f:Ll7;

    .line 43
    .line 44
    new-instance v3, Ll7;

    .line 45
    .line 46
    const-string v8, "SHA-256"

    .line 47
    .line 48
    const/16 v6, 0x20

    .line 49
    .line 50
    const/4 v5, 0x4

    .line 51
    const-string v7, "SHA256"

    .line 52
    .line 53
    invoke-direct/range {v3 .. v8}, Ll7;-><init>(IIILjava/lang/String;Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    sput-object v3, Ll7;->g:Ll7;

    .line 57
    .line 58
    filled-new-array {v0, v1, v2, v3}, [Ll7;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    sput-object v0, Ll7;->h:[Ll7;

    .line 63
    .line 64
    return-void
.end method

.method public constructor <init>(IIILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p4, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput-byte p2, p0, Ll7;->a:B

    .line 5
    .line 6
    iput-object p5, p0, Ll7;->b:Ljava/lang/String;

    .line 7
    .line 8
    iput-byte p3, p0, Ll7;->c:B

    .line 9
    .line 10
    return-void
.end method

.method public static values()[Ll7;
    .locals 1

    .line 1
    sget-object v0, Ll7;->h:[Ll7;

    .line 2
    .line 3
    invoke-virtual {v0}, [Ll7;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Ll7;

    .line 8
    .line 9
    return-object v0
.end method
