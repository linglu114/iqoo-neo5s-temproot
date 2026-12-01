.class public abstract Lv7;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# direct methods
.method public static a()I
    .locals 1

    .line 1
    sget v0, Landroid/app/ActivityManager;->PROCESS_STATE_UNKNOWN:I

    .line 2
    .line 3
    return v0
.end method

.method public static b()I
    .locals 1

    .line 1
    sget v0, Landroid/app/ActivityManager;->UID_OBSERVER_ACTIVE:I

    .line 2
    .line 3
    return v0
.end method

.method public static c()I
    .locals 1

    .line 1
    sget v0, Landroid/app/ActivityManager;->UID_OBSERVER_CACHED:I

    .line 2
    .line 3
    return v0
.end method

.method public static d()I
    .locals 1

    .line 1
    sget v0, Landroid/app/ActivityManager;->UID_OBSERVER_GONE:I

    .line 2
    .line 3
    return v0
.end method

.method public static e()I
    .locals 1

    .line 1
    sget v0, Landroid/app/ActivityManager;->UID_OBSERVER_IDLE:I

    .line 2
    .line 3
    return v0
.end method

.method public static f(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->credentialProtectedDataDir:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public static g(Landroid/content/pm/ApplicationInfo;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Landroid/content/pm/ApplicationInfo;->initForUser(I)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static h(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryRootDir:Ljava/lang/String;

    .line 2
    .line 3
    return-void
.end method

.method public static i(Landroid/content/pm/ApplicationInfo;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryRootRequiresIsa:Z

    .line 3
    .line 4
    return-void
.end method

.method public static j(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->primaryCpuAbi:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public static k(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroid/content/pm/ApplicationInfo;->primaryCpuAbi:Ljava/lang/String;

    .line 2
    .line 3
    return-void
.end method

.method public static l(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->secondaryCpuAbi:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public static m(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroid/content/pm/ApplicationInfo;->secondaryCpuAbi:Ljava/lang/String;

    .line 2
    .line 3
    return-void
.end method

.method public static n(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroid/content/pm/ApplicationInfo;->secondaryNativeLibraryDir:Ljava/lang/String;

    .line 2
    .line 3
    return-void
.end method

.method public static o(Landroid/os/IBinder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Lda;)V
    .locals 7

    .line 1
    const/4 v5, 0x0

    .line 2
    move-object v0, p0

    .line 3
    move-object v1, p1

    .line 4
    move-object v2, p2

    .line 5
    move-object v3, p3

    .line 6
    move-object v4, p4

    .line 7
    move-object v6, p5

    .line 8
    invoke-interface/range {v0 .. v6}, Landroid/os/IBinder;->shellCommand(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public static p(Ljava/io/FileDescriptor;I)V
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1f

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    new-instance v0, Landroid/system/Int32Ref;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-direct {v0, v1}, Landroid/system/Int32Ref;-><init>(I)V

    .line 11
    .line 12
    .line 13
    invoke-static {p0, p1, v0}, Landroid/system/Os;->ioctlInt(Ljava/io/FileDescriptor;ILandroid/system/Int32Ref;)I

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    invoke-static {p0, p1}, Landroid/system/Os;->ioctlInt(Ljava/io/FileDescriptor;I)I

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public static q([Ljava/lang/String;)[I
    .locals 0

    .line 1
    invoke-static {p0}, Landroid/os/Process;->getPidsForCommands([Ljava/lang/String;)[I

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static r(Ljava/lang/String;)V
    .locals 0

    .line 1
    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static s(Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-static {p0}, Landroid/os/SystemService;->stop(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static t()Landroid/os/UserHandle;
    .locals 2

    .line 1
    new-instance v0, Landroid/os/UserHandle;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/os/UserHandle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    return-object v0
.end method

.method public static u(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0}, Ldalvik/system/VMRuntime;->getInstructionSet(Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
