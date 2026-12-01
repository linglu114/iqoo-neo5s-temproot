.class public final synthetic Ln9;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# instance fields
.field public final synthetic a:Lorg/lsposed/lspd/service/LogcatService;


# direct methods
.method public synthetic constructor <init>(Lorg/lsposed/lspd/service/LogcatService;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ln9;->a:Lorg/lsposed/lspd/service/LogcatService;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 3

    .line 1
    sget p1, Lorg/lsposed/lspd/service/LogcatService;->f:I

    .line 2
    .line 3
    const-wide v0, -0x5d6afffffc05L

    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    sget-object p1, Lab;->a:[Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {v0, v1, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const-wide v1, -0x5d78fffffc05L

    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    invoke-static {v1, v2, p1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 24
    .line 25
    .line 26
    const/4 p1, 0x0

    .line 27
    iget-object p0, p0, Ln9;->a:Lorg/lsposed/lspd/service/LogcatService;

    .line 28
    .line 29
    iput-object p1, p0, Lorg/lsposed/lspd/service/LogcatService;->c:Ljava/lang/Thread;

    .line 30
    .line 31
    invoke-virtual {p0}, Lorg/lsposed/lspd/service/LogcatService;->d()V

    .line 32
    .line 33
    .line 34
    return-void
.end method
