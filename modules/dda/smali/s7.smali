.class public final Ls7;
.super Landroid/content/ContextWrapper;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static b:Landroid/content/pm/ApplicationInfo;

.field public static c:Landroid/content/res/Resources$Theme;


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    .line 3
    .line 4
    .line 5
    const-wide v0, -0x176fffffc05L

    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 11
    .line 12
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iput-object v0, p0, Ls7;->a:Ljava/lang/String;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    .locals 0

    .line 1
    new-instance p0, Landroid/content/pm/PackageManager$NameNotFoundException;

    .line 2
    .line 3
    invoke-direct {p0, p1}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    throw p0
.end method

.method public final getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    .locals 5

    .line 1
    sget-object p0, Lab;->a:[Ljava/lang/String;

    .line 2
    .line 3
    :try_start_0
    sget-object v0, Ls7;->b:Landroid/content/pm/ApplicationInfo;

    .line 4
    .line 5
    if-nez v0, :cond_2

    .line 6
    .line 7
    const-wide v0, -0x18efffffc05L

    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    invoke-static {v0, v1, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    sget-object v1, Lf5;->d:Landroid/content/pm/IPackageManager;

    .line 17
    .line 18
    if-nez v1, :cond_0

    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 23
    .line 24
    const/16 v3, 0x21

    .line 25
    .line 26
    const/4 v4, 0x0

    .line 27
    if-lt v2, v3, :cond_1

    .line 28
    .line 29
    const-wide/16 v2, 0x0

    .line 30
    .line 31
    invoke-interface {v1, v0, v2, v3, v4}, Landroid/content/pm/IPackageManager;->getApplicationInfo(Ljava/lang/String;JI)Landroid/content/pm/ApplicationInfo;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    goto :goto_0

    .line 36
    :cond_1
    invoke-interface {v1, v0, v4, v4}, Landroid/content/pm/IPackageManager;->getApplicationInfo(Ljava/lang/String;II)Landroid/content/pm/ApplicationInfo;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    :goto_0
    sput-object v0, Ls7;->b:Landroid/content/pm/ApplicationInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :catchall_0
    move-exception v0

    .line 44
    const-wide v1, -0x196fffffc05L

    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    invoke-static {v1, v2, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    const-wide v2, -0x1a5fffffc05L

    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    invoke-static {v2, v3, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    invoke-static {v1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 63
    .line 64
    .line 65
    :cond_2
    :goto_1
    sget-object p0, Ls7;->b:Landroid/content/pm/ApplicationInfo;

    .line 66
    .line 67
    return-object p0
.end method

.method public final getAttributionTag()Ljava/lang/String;
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public final getContentResolver()Landroid/content/ContentResolver;
    .locals 1

    .line 1
    new-instance v0, Lr7;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroid/content/ContentResolver;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method public final getOpPackageName()Ljava/lang/String;
    .locals 2

    .line 1
    const-wide v0, -0x186fffffc05L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    sget-object p0, Lab;->a:[Ljava/lang/String;

    .line 7
    .line 8
    invoke-static {v0, v1, p0}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method public final getPackageName()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Ls7;->a:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getResources()Landroid/content/res/Resources;
    .locals 0

    .line 1
    invoke-static {}, Ld6;->k()V

    .line 2
    .line 3
    .line 4
    sget-object p0, Ld6;->o:Landroid/content/res/Resources;

    .line 5
    .line 6
    return-object p0
.end method

.method public final getTheme()Landroid/content/res/Resources$Theme;
    .locals 0

    .line 1
    sget-object p0, Ls7;->c:Landroid/content/res/Resources$Theme;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    invoke-static {}, Ld6;->k()V

    .line 6
    .line 7
    .line 8
    sget-object p0, Ld6;->o:Landroid/content/res/Resources;

    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    sput-object p0, Ls7;->c:Landroid/content/res/Resources$Theme;

    .line 15
    .line 16
    :cond_0
    return-object p0
.end method

.method public getUser()Landroid/os/UserHandle;
    .locals 0

    .line 1
    invoke-static {}, Lv7;->t()Landroid/os/UserHandle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public getUserId()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method
