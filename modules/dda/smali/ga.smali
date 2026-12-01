.class public final synthetic Lga;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:Lla;

.field public final synthetic b:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lla;Ljava/io/File;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lga;->a:Lla;

    .line 5
    .line 6
    iput-object p2, p0, Lga;->b:Ljava/io/File;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 4

    .line 1
    iget-object v0, p0, Lga;->b:Ljava/io/File;

    .line 2
    .line 3
    iget-object p0, p0, Lga;->a:Lla;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    new-instance v1, Lka;

    .line 9
    .line 10
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    :try_start_0
    iput-object v0, v1, Lka;->c:Ljava/io/File;

    .line 14
    .line 15
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 16
    .line 17
    const/16 v3, 0x23

    .line 18
    .line 19
    if-lt v2, v3, :cond_0

    .line 20
    .line 21
    invoke-virtual {p0, v0, v1}, Lla;->b(Ljava/io/File;Lka;)V

    .line 22
    .line 23
    .line 24
    return-object v1

    .line 25
    :catchall_0
    move-exception p0

    .line 26
    goto :goto_0

    .line 27
    :cond_0
    new-instance p0, Landroid/content/pm/PackageParser;

    .line 28
    .line 29
    invoke-direct {p0}, Landroid/content/pm/PackageParser;-><init>()V

    .line 30
    .line 31
    .line 32
    invoke-static {p0, v0, v1}, Lla;->a(Landroid/content/pm/PackageParser;Ljava/io/File;Lka;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    .line 34
    .line 35
    return-object v1

    .line 36
    :goto_0
    iput-object p0, v1, Lka;->d:Ljava/lang/Throwable;

    .line 37
    .line 38
    return-object v1
.end method
