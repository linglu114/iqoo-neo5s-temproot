.class public final Lorg/lsposed/lspd/cli/CliCommand$Parsed;
.super Lh0;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field private final command:Ljava/lang/Object;

.field private final commandLine:Lz5;

.field private final parseResult:Lo5;

.field private final root:Lorg/lsposed/lspd/cli/CliCommand;


# direct methods
.method public constructor <init>(Lorg/lsposed/lspd/cli/CliCommand;Lo5;Lz5;Ljava/lang/Object;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->root:Lorg/lsposed/lspd/cli/CliCommand;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->parseResult:Lo5;

    .line 7
    .line 8
    iput-object p3, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->commandLine:Lz5;

    .line 9
    .line 10
    iput-object p4, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->command:Ljava/lang/Object;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public command()Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->command:Ljava/lang/Object;

    .line 2
    .line 3
    return-object p0
.end method

.method public commandLine()Lz5;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->commandLine:Lz5;

    .line 2
    .line 3
    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    instance-of v0, p1, Lorg/lsposed/lspd/cli/CliCommand$Parsed;

    .line 2
    .line 3
    if-eqz v0, :cond_3

    .line 4
    .line 5
    check-cast p1, Lorg/lsposed/lspd/cli/CliCommand$Parsed;

    .line 6
    .line 7
    iget-object v0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->root:Lorg/lsposed/lspd/cli/CliCommand;

    .line 8
    .line 9
    iget-object v1, p1, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->root:Lorg/lsposed/lspd/cli/CliCommand;

    .line 10
    .line 11
    if-eq v0, v1, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    iget-object v0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->parseResult:Lo5;

    .line 15
    .line 16
    iget-object v1, p1, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->parseResult:Lo5;

    .line 17
    .line 18
    if-eq v0, v1, :cond_1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_1
    iget-object v0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->commandLine:Lz5;

    .line 22
    .line 23
    iget-object v1, p1, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->commandLine:Lz5;

    .line 24
    .line 25
    if-eq v0, v1, :cond_2

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_2
    iget-object p0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->command:Ljava/lang/Object;

    .line 29
    .line 30
    iget-object p1, p1, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->command:Ljava/lang/Object;

    .line 31
    .line 32
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    if-eqz p0, :cond_3

    .line 37
    .line 38
    const/4 p0, 0x1

    .line 39
    return p0

    .line 40
    :cond_3
    :goto_0
    const/4 p0, 0x0

    .line 41
    return p0
.end method

.method public final hashCode()I
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->root:Lorg/lsposed/lspd/cli/CliCommand;

    .line 2
    .line 3
    iget-object v1, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->parseResult:Lo5;

    .line 4
    .line 5
    iget-object v2, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->commandLine:Lz5;

    .line 6
    .line 7
    iget-object p0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->command:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-static {v0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    mul-int/lit8 v0, v0, 0x1f

    .line 14
    .line 15
    invoke-static {v1}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    add-int/2addr v1, v0

    .line 20
    mul-int/lit8 v1, v1, 0x1f

    .line 21
    .line 22
    invoke-static {v2}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    add-int/2addr v0, v1

    .line 27
    mul-int/lit8 v0, v0, 0x1f

    .line 28
    .line 29
    invoke-static {p0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    .line 30
    .line 31
    .line 32
    move-result p0

    .line 33
    add-int/2addr p0, v0

    .line 34
    return p0
.end method

.method public helpRequested()Z
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->parseResult:Lo5;

    .line 2
    .line 3
    :goto_0
    if-eqz p0, :cond_2

    .line 4
    .line 5
    iget-boolean v0, p0, Lo5;->c:Z

    .line 6
    .line 7
    if-nez v0, :cond_1

    .line 8
    .line 9
    iget-boolean v0, p0, Lo5;->d:Z

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    goto :goto_1

    .line 14
    :cond_0
    invoke-virtual {p0}, Lo5;->b()Lo5;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    goto :goto_0

    .line 19
    :cond_1
    :goto_1
    const/4 p0, 0x1

    .line 20
    return p0

    .line 21
    :cond_2
    const/4 p0, 0x0

    .line 22
    return p0
.end method

.method public isDeveloper()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->command:Ljava/lang/Object;

    .line 2
    .line 3
    instance-of p0, p0, Lorg/lsposed/lspd/cli/CliCommand$Public;

    .line 4
    .line 5
    xor-int/lit8 p0, p0, 0x1

    .line 6
    .line 7
    return p0
.end method

.method public isNotAction()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->command:Ljava/lang/Object;

    .line 2
    .line 3
    instance-of p0, p0, Lorg/lsposed/lspd/cli/CliCommand$Action;

    .line 4
    .line 5
    xor-int/lit8 p0, p0, 0x1

    .line 6
    .line 7
    return p0
.end method

.method public missingSubcommandMessage()Ljava/lang/String;
    .locals 4

    .line 1
    iget-object p0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->command:Ljava/lang/Object;

    .line 2
    .line 3
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$Module;

    .line 7
    .line 8
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    check-cast p0, Lorg/lsposed/lspd/cli/CliCommand$Module;

    .line 13
    .line 14
    const-wide v2, -0xa25fffffc05L

    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0

    .line 24
    :cond_0
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$Scope;

    .line 25
    .line 26
    if-eqz v0, :cond_1

    .line 27
    .line 28
    check-cast p0, Lorg/lsposed/lspd/cli/CliCommand$Scope;

    .line 29
    .line 30
    const-wide v2, -0xa3ffffffc05L

    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    return-object p0

    .line 40
    :cond_1
    instance-of v0, p0, Lorg/lsposed/lspd/cli/CliCommand$HookDebug;

    .line 41
    .line 42
    if-eqz v0, :cond_2

    .line 43
    .line 44
    check-cast p0, Lorg/lsposed/lspd/cli/CliCommand$HookDebug;

    .line 45
    .line 46
    const-wide v2, -0xa58fffffc05L

    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    return-object p0

    .line 56
    :cond_2
    const-wide v2, -0xa76fffffc05L

    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    return-object p0
.end method

.method public parseResult()Lo5;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->parseResult:Lo5;

    .line 2
    .line 3
    return-object p0
.end method

.method public root()Lorg/lsposed/lspd/cli/CliCommand;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->root:Lorg/lsposed/lspd/cli/CliCommand;

    .line 2
    .line 3
    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 5

    .line 1
    iget-object v0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->root:Lorg/lsposed/lspd/cli/CliCommand;

    .line 2
    .line 3
    iget-object v1, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->parseResult:Lo5;

    .line 4
    .line 5
    iget-object v2, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->commandLine:Lz5;

    .line 6
    .line 7
    iget-object p0, p0, Lorg/lsposed/lspd/cli/CliCommand$Parsed;->command:Ljava/lang/Object;

    .line 8
    .line 9
    const/4 v3, 0x4

    .line 10
    new-array v3, v3, [Ljava/lang/Object;

    .line 11
    .line 12
    const/4 v4, 0x0

    .line 13
    aput-object v0, v3, v4

    .line 14
    .line 15
    const/4 v0, 0x1

    .line 16
    aput-object v1, v3, v0

    .line 17
    .line 18
    const/4 v1, 0x2

    .line 19
    aput-object v2, v3, v1

    .line 20
    .line 21
    const/4 v1, 0x3

    .line 22
    aput-object p0, v3, v1

    .line 23
    .line 24
    const-string p0, "root;parseResult;commandLine;command"

    .line 25
    .line 26
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-nez v1, :cond_0

    .line 31
    .line 32
    new-array p0, v4, [Ljava/lang/String;

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    const-string v1, ";"

    .line 36
    .line 37
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-class v2, Lorg/lsposed/lspd/cli/CliCommand$Parsed;

    .line 44
    .line 45
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    const-string v2, "["

    .line 53
    .line 54
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    :goto_1
    array-length v2, p0

    .line 58
    if-ge v4, v2, :cond_2

    .line 59
    .line 60
    aget-object v2, p0, v4

    .line 61
    .line 62
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    const-string v2, "="

    .line 66
    .line 67
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    aget-object v2, v3, v4

    .line 71
    .line 72
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    array-length v2, p0

    .line 76
    sub-int/2addr v2, v0

    .line 77
    if-eq v4, v2, :cond_1

    .line 78
    .line 79
    const-string v2, ", "

    .line 80
    .line 81
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_2
    const-string p0, "]"

    .line 88
    .line 89
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    return-object p0
.end method
