.class public abstract synthetic Lh0;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 0

    .line 1
    return-void
.end method

.method public static a(Ljava/lang/String;)I
    .locals 3

    .line 1
    const/4 v0, 0x2

    .line 2
    if-nez p0, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    invoke-static {p0}, Lz5;->f(Ljava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const/4 v2, 0x3

    .line 10
    if-nez v1, :cond_7

    .line 11
    .line 12
    const-string v1, "true"

    .line 13
    .line 14
    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_1

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_1
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 22
    .line 23
    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    if-eqz p0, :cond_6

    .line 28
    .line 29
    const-string v1, "OFF"

    .line 30
    .line 31
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-eqz v1, :cond_2

    .line 36
    .line 37
    const/4 v0, 0x1

    .line 38
    goto :goto_0

    .line 39
    :cond_2
    const-string v1, "WARN"

    .line 40
    .line 41
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v1

    .line 45
    if-eqz v1, :cond_3

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_3
    const-string v0, "INFO"

    .line 49
    .line 50
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result v0

    .line 54
    if-eqz v0, :cond_4

    .line 55
    .line 56
    move v0, v2

    .line 57
    goto :goto_0

    .line 58
    :cond_4
    const-string v0, "DEBUG"

    .line 59
    .line 60
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    if-eqz v0, :cond_5

    .line 65
    .line 66
    const/4 v0, 0x4

    .line 67
    :goto_0
    return v0

    .line 68
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 69
    .line 70
    const-string v1, "No enum constant picocli.CommandLine.TraceLevel."

    .line 71
    .line 72
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    throw v0

    .line 80
    :cond_6
    new-instance p0, Ljava/lang/NullPointerException;

    .line 81
    .line 82
    const-string v0, "Name is null"

    .line 83
    .line 84
    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    throw p0

    .line 88
    :cond_7
    :goto_1
    return v2
.end method

.method public static final varargs b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 2

    .line 1
    iget v0, p1, Ln5;->b:I

    .line 2
    .line 3
    invoke-static {v0}, Lh0;->c(I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    invoke-static {p0}, Lh0;->c(I)I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-lt v0, v1, :cond_0

    .line 12
    .line 13
    iget-object p1, p1, Ln5;->c:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p1, Ljava/io/PrintStream;

    .line 16
    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v1, "[picocli "

    .line 20
    .line 21
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-static {p0}, Lh0;->d(I)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    const-string p0, "] "

    .line 32
    .line 33
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    const-string p2, "%n"

    .line 44
    .line 45
    invoke-virtual {p0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    invoke-virtual {p1, p0, p3}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 50
    .line 51
    .line 52
    :cond_0
    return-void
.end method

.method public static synthetic c(I)I
    .locals 0

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    add-int/lit8 p0, p0, -0x1

    .line 4
    .line 5
    return p0

    .line 6
    :cond_0
    const/4 p0, 0x0

    .line 7
    throw p0
.end method

.method public static synthetic d(I)Ljava/lang/String;
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eq p0, v0, :cond_3

    .line 3
    .line 4
    const/4 v0, 0x2

    .line 5
    if-eq p0, v0, :cond_2

    .line 6
    .line 7
    const/4 v0, 0x3

    .line 8
    if-eq p0, v0, :cond_1

    .line 9
    .line 10
    const/4 v0, 0x4

    .line 11
    if-eq p0, v0, :cond_0

    .line 12
    .line 13
    const-string p0, "null"

    .line 14
    .line 15
    return-object p0

    .line 16
    :cond_0
    const-string p0, "DEBUG"

    .line 17
    .line 18
    return-object p0

    .line 19
    :cond_1
    const-string p0, "INFO"

    .line 20
    .line 21
    return-object p0

    .line 22
    :cond_2
    const-string p0, "WARN"

    .line 23
    .line 24
    return-object p0

    .line 25
    :cond_3
    const-string p0, "OFF"

    .line 26
    .line 27
    return-object p0
.end method

.method public static synthetic e(Ljava/lang/Object;)I
    .locals 1

    .line 1
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$Status;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    return p0

    .line 7
    :cond_0
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$Stop;

    .line 8
    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_1
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$HookDebugEnable;

    .line 14
    .line 15
    if-eqz v0, :cond_2

    .line 16
    .line 17
    const/4 p0, 0x2

    .line 18
    return p0

    .line 19
    :cond_2
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$HookDebugDisable;

    .line 20
    .line 21
    if-eqz v0, :cond_3

    .line 22
    .line 23
    const/4 p0, 0x3

    .line 24
    return p0

    .line 25
    :cond_3
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$HookDebugDump;

    .line 26
    .line 27
    if-eqz v0, :cond_4

    .line 28
    .line 29
    const/4 p0, 0x4

    .line 30
    return p0

    .line 31
    :cond_4
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$ModuleList;

    .line 32
    .line 33
    if-eqz v0, :cond_5

    .line 34
    .line 35
    const/4 p0, 0x5

    .line 36
    return p0

    .line 37
    :cond_5
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$ModuleShow;

    .line 38
    .line 39
    if-eqz v0, :cond_6

    .line 40
    .line 41
    const/4 p0, 0x6

    .line 42
    return p0

    .line 43
    :cond_6
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$ModuleEnable;

    .line 44
    .line 45
    if-eqz v0, :cond_7

    .line 46
    .line 47
    const/4 p0, 0x7

    .line 48
    return p0

    .line 49
    :cond_7
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$ModuleDisable;

    .line 50
    .line 51
    if-eqz v0, :cond_8

    .line 52
    .line 53
    const/16 p0, 0x8

    .line 54
    .line 55
    return p0

    .line 56
    :cond_8
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$ModuleDisableAll;

    .line 57
    .line 58
    if-eqz v0, :cond_9

    .line 59
    .line 60
    const/16 p0, 0x9

    .line 61
    .line 62
    return p0

    .line 63
    :cond_9
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$ScopeList;

    .line 64
    .line 65
    if-eqz v0, :cond_a

    .line 66
    .line 67
    const/16 p0, 0xa

    .line 68
    .line 69
    return p0

    .line 70
    :cond_a
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$ScopeAdd;

    .line 71
    .line 72
    if-eqz v0, :cond_b

    .line 73
    .line 74
    const/16 p0, 0xb

    .line 75
    .line 76
    return p0

    .line 77
    :cond_b
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$ScopeRemove;

    .line 78
    .line 79
    if-eqz v0, :cond_c

    .line 80
    .line 81
    const/16 p0, 0xc

    .line 82
    .line 83
    return p0

    .line 84
    :cond_c
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$ScopeSet;

    .line 85
    .line 86
    if-eqz v0, :cond_d

    .line 87
    .line 88
    const/16 p0, 0xd

    .line 89
    .line 90
    return p0

    .line 91
    :cond_d
    instance-of p0, p0, Lorg/lsposed/lspd/cli/CliCommand$ScopeClear;

    .line 92
    .line 93
    if-eqz p0, :cond_e

    .line 94
    .line 95
    const/16 p0, 0xe

    .line 96
    .line 97
    return p0

    .line 98
    :cond_e
    const/4 p0, -0x2

    .line 99
    return p0
.end method
