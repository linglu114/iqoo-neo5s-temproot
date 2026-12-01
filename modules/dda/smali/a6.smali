.class public final synthetic La6;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:Ljava/util/zip/ZipOutputStream;

.field public final synthetic b:Ljava/nio/file/Path;


# direct methods
.method public synthetic constructor <init>(Ljava/nio/file/Path;Ljava/util/zip/ZipOutputStream;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, La6;->a:Ljava/util/zip/ZipOutputStream;

    .line 5
    .line 6
    iput-object p1, p0, La6;->b:Ljava/nio/file/Path;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 4

    .line 1
    check-cast p1, Ljava/nio/file/Path;

    .line 2
    .line 3
    iget-object v0, p0, La6;->a:Ljava/util/zip/ZipOutputStream;

    .line 4
    .line 5
    iget-object p0, p0, La6;->b:Ljava/nio/file/Path;

    .line 6
    .line 7
    invoke-static {v0, p1, p0}, Ld6;->t(Ljava/util/zip/ZipOutputStream;Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    .line 8
    .line 9
    .line 10
    const-wide v1, -0x637efffffc05L

    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    sget-object v3, Lab;->a:[Ljava/lang/String;

    .line 16
    .line 17
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-interface {p1, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-static {v0, v1, p0}, Ld6;->t(Ljava/util/zip/ZipOutputStream;Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    .line 26
    .line 27
    .line 28
    const-wide v1, -0x638afffffc05L

    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    invoke-interface {p1, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-static {v0, v1, p0}, Ld6;->t(Ljava/util/zip/ZipOutputStream;Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    .line 42
    .line 43
    .line 44
    const-wide v1, -0x6391fffffc05L

    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    invoke-interface {p1, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    invoke-static {v0, v1, p0}, Ld6;->t(Ljava/util/zip/ZipOutputStream;Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    .line 58
    .line 59
    .line 60
    const-wide v1, -0x6399fffffc05L

    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v1

    .line 69
    invoke-interface {p1, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    invoke-static {v0, v1, p0}, Ld6;->t(Ljava/util/zip/ZipOutputStream;Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    .line 74
    .line 75
    .line 76
    const-wide v1, -0x63a0fffffc05L

    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    invoke-static {v1, v2, v3}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object v1

    .line 85
    invoke-interface {p1, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    invoke-static {v0, p1, p0}, Ld6;->t(Ljava/util/zip/ZipOutputStream;Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    .line 90
    .line 91
    .line 92
    return-void
.end method
