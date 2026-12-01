.class public final Lz5;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static final h:Ln5;


# instance fields
.field public final a:Lw3;

.field public final b:Ln3;

.field public final c:Lk2;

.field public d:Ljava/lang/Object;

.field public e:Ljava/io/PrintWriter;

.field public f:Ljava/io/PrintWriter;

.field public g:Lx2;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ln5;

    .line 2
    .line 3
    invoke-direct {v0}, Ln5;-><init>()V

    .line 4
    .line 5
    .line 6
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 7
    .line 8
    iput-object v1, v0, Ln5;->c:Ljava/lang/Object;

    .line 9
    .line 10
    const-string v1, "picocli.trace"

    .line 11
    .line 12
    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-static {v1}, Lh0;->a(Ljava/lang/String;)I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    iput v1, v0, Ln5;->b:I

    .line 21
    .line 22
    sput-object v0, Lz5;->h:Ln5;

    .line 23
    .line 24
    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 2

    .line 66
    new-instance v0, Lk2;

    .line 67
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x1

    .line 68
    invoke-direct {p0, p1, v0, v1}, Lz5;-><init>(Ljava/lang/Object;Lk2;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Lk2;Z)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lu2;->a:Lu2;

    .line 5
    .line 6
    invoke-static {v0}, Lh3;->g(Lu2;)Lx2;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    iput-object v1, p0, Lz5;->g:Lx2;

    .line 11
    .line 12
    invoke-static {v0}, Lh3;->g(Lu2;)Lx2;

    .line 13
    .line 14
    .line 15
    const-string v0, "factory"

    .line 16
    .line 17
    invoke-static {p2, v0}, Lc5;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    iput-object p2, p0, Lz5;->c:Lk2;

    .line 21
    .line 22
    new-instance v0, Ln3;

    .line 23
    .line 24
    invoke-direct {v0, p0}, Ln3;-><init>(Lz5;)V

    .line 25
    .line 26
    .line 27
    iput-object v0, p0, Lz5;->b:Ln3;

    .line 28
    .line 29
    invoke-static {p1, p2}, Lw3;->o(Ljava/lang/Object;Lk2;)Lw3;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    iput-object p1, p0, Lz5;->a:Lw3;

    .line 34
    .line 35
    invoke-virtual {p1, p0}, Lw3;->l(Lz5;)V

    .line 36
    .line 37
    .line 38
    if-eqz p3, :cond_0

    .line 39
    .line 40
    invoke-virtual {p0}, Lz5;->b()V

    .line 41
    .line 42
    .line 43
    :cond_0
    iget-object p1, p0, Lz5;->a:Lw3;

    .line 44
    .line 45
    invoke-virtual {p1}, Lw3;->C()V

    .line 46
    .line 47
    .line 48
    iget-object p1, p0, Lz5;->a:Lw3;

    .line 49
    .line 50
    iget-object p1, p1, Lw3;->k:Ljava/util/ArrayList;

    .line 51
    .line 52
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 57
    .line 58
    .line 59
    move-result p1

    .line 60
    if-lez p1, :cond_1

    .line 61
    .line 62
    invoke-virtual {p0}, Lz5;->p()V

    .line 63
    .line 64
    .line 65
    :cond_1
    return-void
.end method

.method public static a(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 1
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Ljava/util/List;

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 12
    .line 13
    .line 14
    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    :cond_0
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public static c(Ljava/lang/String;)Ljava/nio/charset/Charset;
    .locals 4

    .line 1
    if-eqz p0, :cond_1

    .line 2
    .line 3
    const-string v0, "cp65001"

    .line 4
    .line 5
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    const-string p0, "UTF-8"

    .line 12
    .line 13
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 14
    .line 15
    .line 16
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    return-object p0

    .line 18
    :catch_0
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-static {}, Lz5;->s()Ln5;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    filled-new-array {p0, v2}, [Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    const/4 v2, 0x3

    .line 35
    const-string v3, "The %s encoding in not available, falling back to %s"

    .line 36
    .line 37
    invoke-static {v2, v1, v3, p0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    return-object v0

    .line 41
    :cond_1
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    return-object p0
.end method

.method public static d(Ljava/io/BufferedReader;)V
    .locals 4

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    return-void

    .line 4
    :cond_0
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 5
    .line 6
    .line 7
    return-void

    .line 8
    :catch_0
    move-exception v0

    .line 9
    invoke-static {}, Lz5;->s()Ln5;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    new-instance v2, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    const-string v3, "Could not close "

    .line 16
    .line 17
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string p0, ": "

    .line 24
    .line 25
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    const/4 v0, 0x0

    .line 40
    new-array v0, v0, [Ljava/lang/Object;

    .line 41
    .line 42
    const/4 v2, 0x2

    .line 43
    invoke-static {v2, v1, p0, v0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    return-void
.end method

.method public static e(Ljava/util/Stack;)Ljava/util/Stack;
    .locals 0

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    check-cast p0, Ljava/util/Stack;

    .line 6
    .line 7
    return-object p0
.end method

.method public static f(Ljava/lang/String;)Z
    .locals 0

    .line 1
    if-eqz p0, :cond_1

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    if-nez p0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 p0, 0x0

    .line 15
    return p0

    .line 16
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 17
    return p0
.end method

.method public static varargs g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    :try_start_0
    const-string p0, ""

    .line 4
    .line 5
    return-object p0

    .line 6
    :catch_0
    move-exception p1

    .line 7
    goto :goto_0

    .line 8
    :cond_0
    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p0
    :try_end_0
    .catch Ljava/util/IllegalFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 12
    return-object p0

    .line 13
    :goto_0
    invoke-static {}, Lz5;->s()Ln5;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    const/4 v1, 0x2

    .line 26
    const-string v2, "Could not format \'%s\' (Underlying error: %s). Using raw String: \'%%n\' format strings have not been replaced with newlines. Please ensure to escape \'%%\' characters with another \'%%\'."

    .line 27
    .line 28
    invoke-static {v1, v0, v2, p1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    return-object p0
.end method

.method public static h(Ljava/lang/Class;)Z
    .locals 1

    .line 1
    const-class v0, Ljava/lang/Boolean;

    .line 2
    .line 3
    if-eq p0, v0, :cond_1

    .line 4
    .line 5
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 6
    .line 7
    if-ne p0, v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 p0, 0x0

    .line 11
    return p0

    .line 12
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 13
    return p0
.end method

.method public static i(Ljava/lang/Class;)Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Ljava/lang/Class;->isArray()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    const-class v0, [C

    .line 8
    .line 9
    if-ne p0, v0, :cond_2

    .line 10
    .line 11
    :cond_0
    const-class v0, Ljava/util/Collection;

    .line 12
    .line 13
    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-nez v0, :cond_2

    .line 18
    .line 19
    const-class v0, Ljava/util/Map;

    .line 20
    .line 21
    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    if-eqz p0, :cond_1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_1
    const/4 p0, 0x0

    .line 29
    return p0

    .line 30
    :cond_2
    :goto_0
    const/4 p0, 0x1

    .line 31
    return p0
.end method

.method public static j(Ljava/lang/Class;)Z
    .locals 1

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    const-string v0, "java.util.Optional"

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    const/4 p0, 0x1

    .line 16
    return p0

    .line 17
    :cond_0
    const/4 p0, 0x0

    .line 18
    return p0
.end method

.method public static varargs k(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/util/LinkedHashMap;
    .locals 2

    .line 1
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    :goto_0
    array-length p1, p2

    .line 11
    add-int/lit8 p1, p1, -0x1

    .line 12
    .line 13
    if-ge p0, p1, :cond_0

    .line 14
    .line 15
    aget-object p1, p2, p0

    .line 16
    .line 17
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    add-int/lit8 v1, p0, 0x1

    .line 22
    .line 23
    aget-object v1, p2, v1

    .line 24
    .line 25
    invoke-virtual {v0, p1, v1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    add-int/lit8 p0, p0, 0x2

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    return-object v0
.end method

.method public static l(Lt3;I)Ljava/lang/String;
    .locals 6

    .line 1
    invoke-virtual {p0}, Lt3;->p()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Lt3;->d:Ljava/lang/String;

    .line 6
    .line 7
    const-string v2, ")"

    .line 8
    .line 9
    const-string v3, " ("

    .line 10
    .line 11
    if-eqz v0, :cond_2

    .line 12
    .line 13
    new-instance v0, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    const-string v4, "option \'"

    .line 16
    .line 17
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    move-object v4, p0

    .line 21
    check-cast v4, Lo4;

    .line 22
    .line 23
    invoke-virtual {v4}, Lo4;->w()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const-string v4, "\'"

    .line 31
    .line 32
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    if-ltz p1, :cond_1

    .line 40
    .line 41
    iget-object v4, p0, Lt3;->K:Lr5;

    .line 42
    .line 43
    iget v4, v4, Lr5;->b:I

    .line 44
    .line 45
    const/4 v5, 0x1

    .line 46
    if-le v4, v5, :cond_0

    .line 47
    .line 48
    new-instance v4, Ljava/lang/StringBuilder;

    .line 49
    .line 50
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    const-string v0, " at index "

    .line 54
    .line 55
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    :cond_0
    iget-object p1, p0, Lt3;->K:Lr5;

    .line 66
    .line 67
    iget p1, p1, Lr5;->b:I

    .line 68
    .line 69
    if-lez p1, :cond_1

    .line 70
    .line 71
    new-instance p1, Ljava/lang/StringBuilder;

    .line 72
    .line 73
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {p0, v1}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    return-object p0

    .line 94
    :cond_1
    return-object v0

    .line 95
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    .line 96
    .line 97
    const-string v0, "positional parameter at index "

    .line 98
    .line 99
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    move-object v0, p0

    .line 103
    check-cast v0, Lt4;

    .line 104
    .line 105
    iget-object v0, v0, Lt4;->Q:Lr5;

    .line 106
    .line 107
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    invoke-virtual {p0, v1}, Lt3;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    .line 119
    .line 120
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    return-object p0
.end method

.method public static m([Ljava/lang/Object;)V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    :goto_0
    array-length v1, p0

    .line 3
    div-int/lit8 v1, v1, 0x2

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    aget-object v1, p0, v0

    .line 8
    .line 9
    array-length v2, p0

    .line 10
    sub-int/2addr v2, v0

    .line 11
    add-int/lit8 v2, v2, -0x1

    .line 12
    .line 13
    aget-object v2, p0, v2

    .line 14
    .line 15
    aput-object v2, p0, v0

    .line 16
    .line 17
    array-length v2, p0

    .line 18
    sub-int/2addr v2, v0

    .line 19
    add-int/lit8 v2, v2, -0x1

    .line 20
    .line 21
    aput-object v1, p0, v2

    .line 22
    .line 23
    add-int/lit8 v0, v0, 0x1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    return-void
.end method

.method public static r(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 1
    invoke-static {p0}, Lz5;->t(Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-ne v0, p0, :cond_0

    .line 6
    .line 7
    goto :goto_1

    .line 8
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    .line 9
    .line 10
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 11
    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    move v3, v2

    .line 15
    move v4, v3

    .line 16
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 17
    .line 18
    .line 19
    move-result v5

    .line 20
    if-ge v3, v5, :cond_5

    .line 21
    .line 22
    invoke-virtual {v0, v3}, Ljava/lang/String;->codePointAt(I)I

    .line 23
    .line 24
    .line 25
    move-result v5

    .line 26
    const/16 v6, 0x22

    .line 27
    .line 28
    if-eq v5, v6, :cond_3

    .line 29
    .line 30
    const/16 v6, 0x5c

    .line 31
    .line 32
    if-eq v5, v6, :cond_2

    .line 33
    .line 34
    :cond_1
    move v4, v2

    .line 35
    goto :goto_2

    .line 36
    :cond_2
    add-int/lit8 v4, v4, 0x1

    .line 37
    .line 38
    goto :goto_2

    .line 39
    :cond_3
    if-nez v4, :cond_1

    .line 40
    .line 41
    :goto_1
    return-object p0

    .line 42
    :goto_2
    and-int/lit8 v6, v4, 0x1

    .line 43
    .line 44
    if-nez v6, :cond_4

    .line 45
    .line 46
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    :cond_4
    invoke-static {v5}, Ljava/lang/Character;->charCount(I)I

    .line 50
    .line 51
    .line 52
    move-result v5

    .line 53
    add-int/2addr v3, v5

    .line 54
    goto :goto_0

    .line 55
    :cond_5
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    return-object p0
.end method

.method public static s()Ln5;
    .locals 2

    .line 1
    sget-object v0, Lz5;->h:Ln5;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    const-string v1, "picocli.trace"

    .line 7
    .line 8
    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-static {v1}, Lh0;->a(Ljava/lang/String;)I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    iput v1, v0, Ln5;->b:I

    .line 17
    .line 18
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 19
    .line 20
    iput-object v1, v0, Ln5;->c:Ljava/lang/Object;

    .line 21
    .line 22
    return-object v0
.end method

.method public static t(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return-object p0

    .line 5
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x1

    .line 10
    if-le v0, v1, :cond_1

    .line 11
    .line 12
    const-string v0, "\""

    .line 13
    .line 14
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_1

    .line 19
    .line 20
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_1

    .line 25
    .line 26
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    sub-int/2addr v0, v1

    .line 31
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    :cond_1
    return-object p0
.end method


# virtual methods
.method public final b()V
    .locals 1

    .line 1
    iget-object p0, p0, Lz5;->a:Lw3;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    new-instance v0, Lv3;

    .line 7
    .line 8
    iget-object p0, p0, Lw3;->a:Lv3;

    .line 9
    .line 10
    invoke-direct {v0, p0}, Lv3;-><init>(Lv3;)V

    .line 11
    .line 12
    .line 13
    iget-object p0, v0, Lv3;->a:Ljava/util/LinkedHashMap;

    .line 14
    .line 15
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_0

    .line 28
    .line 29
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    check-cast v0, Lz5;

    .line 34
    .line 35
    invoke-virtual {v0}, Lz5;->b()V

    .line 36
    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    return-void
.end method

.method public final n(Ljava/io/PrintWriter;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lz5;->f:Ljava/io/PrintWriter;

    .line 2
    .line 3
    new-instance v0, Lv3;

    .line 4
    .line 5
    iget-object p0, p0, Lz5;->a:Lw3;

    .line 6
    .line 7
    iget-object p0, p0, Lw3;->a:Lv3;

    .line 8
    .line 9
    invoke-direct {v0, p0}, Lv3;-><init>(Lv3;)V

    .line 10
    .line 11
    .line 12
    iget-object p0, v0, Lv3;->a:Ljava/util/LinkedHashMap;

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_0

    .line 27
    .line 28
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    check-cast v0, Lz5;

    .line 33
    .line 34
    invoke-virtual {v0, p1}, Lz5;->n(Ljava/io/PrintWriter;)V

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    return-void
.end method

.method public final o(Ljava/io/PrintWriter;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lz5;->e:Ljava/io/PrintWriter;

    .line 2
    .line 3
    new-instance v0, Lv3;

    .line 4
    .line 5
    iget-object p0, p0, Lz5;->a:Lw3;

    .line 6
    .line 7
    iget-object p0, p0, Lw3;->a:Lv3;

    .line 8
    .line 9
    invoke-direct {v0, p0}, Lv3;-><init>(Lv3;)V

    .line 10
    .line 11
    .line 12
    iget-object p0, v0, Lv3;->a:Ljava/util/LinkedHashMap;

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_0

    .line 27
    .line 28
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    check-cast v0, Lz5;

    .line 33
    .line 34
    invoke-virtual {v0, p1}, Lz5;->o(Ljava/io/PrintWriter;)V

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    return-void
.end method

.method public final p()V
    .locals 2

    .line 1
    iget-object p0, p0, Lz5;->a:Lw3;

    .line 2
    .line 3
    iget-object v0, p0, Lw3;->o:Lp4;

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    iput-boolean v1, v0, Lp4;->d:Z

    .line 7
    .line 8
    iget-object p0, p0, Lw3;->a:Lv3;

    .line 9
    .line 10
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_0

    .line 27
    .line 28
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    check-cast v0, Lz5;

    .line 33
    .line 34
    invoke-virtual {v0}, Lz5;->p()V

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    return-void
.end method

.method public final q()V
    .locals 2

    .line 1
    iget-object p0, p0, Lz5;->a:Lw3;

    .line 2
    .line 3
    iget-object v0, p0, Lw3;->q:Lz4;

    .line 4
    .line 5
    const/16 v1, 0x64

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Lz4;->o(I)V

    .line 8
    .line 9
    .line 10
    iget-object p0, p0, Lw3;->a:Lv3;

    .line 11
    .line 12
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    if-eqz v0, :cond_0

    .line 29
    .line 30
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    check-cast v0, Lz5;

    .line 35
    .line 36
    invoke-virtual {v0}, Lz5;->q()V

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    return-void
.end method

.method public final u(Ljava/lang/StringBuilder;Lh3;)V
    .locals 31

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 1
    iget-object v0, v0, Lz5;->a:Lw3;

    iget-object v2, v0, Lw3;->q:Lz4;

    .line 2
    iget-object v2, v2, Lz4;->b:Ljava/util/List;

    .line 3
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_55

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 4
    iget-object v4, v0, Lw3;->q:Lz4;

    .line 5
    iget-object v4, v4, Lz4;->c:Ljava/util/HashMap;

    .line 6
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx4;

    if-eqz v3, :cond_54

    .line 7
    iget-byte v3, v3, Lx4;->a:B

    sget-object v4, Ly2;->c:Ly2;

    sget-object v5, Ly2;->b:Ly2;

    const/4 v7, -0x1

    const/4 v9, 0x6

    const/4 v12, 0x1

    const-string v13, ""

    const/4 v14, 0x0

    packed-switch v3, :pswitch_data_0

    .line 8
    iget-object v3, v1, Lh3;->a:Lt4;

    .line 9
    invoke-virtual {v1}, Lh3;->h()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 10
    iget-object v4, v1, Lh3;->c:Lw3;

    .line 11
    iget-object v4, v4, Lw3;->q:Lz4;

    .line 12
    iget-object v4, v4, Lz4;->F:Li4;

    .line 13
    iput-object v4, v3, Lt3;->i:Li4;

    .line 14
    invoke-virtual {v1}, Lh3;->c()Lc3;

    move-result-object v4

    .line 15
    iget-object v5, v1, Lh3;->h:Li0;

    .line 16
    invoke-virtual {v4, v3, v5}, Lc3;->a(Lt4;Li0;)V

    .line 17
    iget-object v3, v4, Lc3;->c:Ljava/lang/Object;

    check-cast v3, Lf3;

    invoke-virtual {v3}, Lf3;->toString()Ljava/lang/String;

    move-result-object v13

    :cond_0
    :goto_1
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move-object/from16 v0, p1

    move-object v2, v1

    goto/16 :goto_2f

    .line 18
    :pswitch_0
    new-array v3, v14, [Ljava/lang/Object;

    .line 19
    iget-object v4, v1, Lh3;->c:Lw3;

    .line 20
    invoke-virtual {v1}, Lh3;->h()Z

    move-result v5

    if-nez v5, :cond_1

    .line 21
    iget-object v5, v4, Lw3;->j:Ljava/util/ArrayList;

    .line 22
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    .line 23
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    .line 24
    :cond_1
    iget-object v4, v4, Lw3;->q:Lz4;

    .line 25
    const-string v5, "usage.parameterListHeading"

    .line 26
    invoke-virtual {v4, v5}, Lz4;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 27
    iget-object v6, v4, Lz4;->u:Ljava/lang/String;

    invoke-virtual {v4, v5, v6, v13}, Lz4;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 28
    invoke-virtual {v1, v4, v3}, Lh3;->f(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    goto :goto_1

    .line 29
    :pswitch_1
    new-array v8, v14, [Ljava/lang/Object;

    .line 30
    iget-object v3, v1, Lh3;->d:Lx2;

    .line 31
    iget-object v3, v3, Lx2;->g:Lu2;

    .line 32
    invoke-virtual {v1}, Lh3;->k()I

    move-result v4

    invoke-virtual {v1}, Lh3;->a()Z

    move-result v5

    iget-object v6, v1, Lh3;->c:Lw3;

    .line 33
    iget-object v6, v6, Lw3;->q:Lz4;

    .line 34
    invoke-virtual {v6}, Lz4;->e()[Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v3 .. v8}, Lh3;->i(Lu2;IZ[Ljava/lang/String;Ljava/lang/StringBuilder;[Ljava/lang/Object;)V

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_1

    .line 35
    :pswitch_2
    new-array v3, v14, [Ljava/lang/Object;

    .line 36
    iget-object v4, v1, Lh3;->c:Lw3;

    .line 37
    iget-object v5, v4, Lw3;->q:Lz4;

    .line 38
    invoke-virtual {v5}, Lz4;->f()Ljava/lang/String;

    move-result-object v5

    .line 39
    invoke-static {v5}, Lz5;->f(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    .line 40
    :cond_2
    iget-object v4, v4, Lw3;->q:Lz4;

    .line 41
    invoke-virtual {v4}, Lz4;->f()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v3}, Lh3;->f(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    goto :goto_1

    .line 42
    :pswitch_3
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    new-instance v3, Lt2;

    sget-object v4, Lu2;->c:Lu2;

    iget-object v5, v1, Lh3;->c:Lw3;

    .line 44
    iget-object v13, v5, Lw3;->q:Lz4;

    .line 45
    invoke-virtual {v13}, Lz4;->l()Ljava/lang/String;

    move-result-object v13

    .line 46
    invoke-static {v4}, Lh3;->g(Lu2;)Lx2;

    move-result-object v15

    invoke-direct {v3, v4, v13, v15}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 47
    invoke-virtual {v3}, Lt2;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\\r?\\n|\\r|%n"

    invoke-virtual {v3, v4, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 48
    array-length v4, v3

    sub-int/2addr v4, v12

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    .line 49
    iget-object v4, v1, Lh3;->h:Li0;

    iget-object v13, v1, Lh3;->d:Lx2;

    .line 50
    iget-object v15, v5, Lw3;->q:Lz4;

    iget-object v11, v5, Lw3;->n:Ljava/util/ArrayList;

    iget-object v12, v5, Lw3;->a:Lv3;

    iget-object v8, v5, Lw3;->j:Ljava/util/ArrayList;

    iget-object v6, v5, Lw3;->o:Lp4;

    iget-object v10, v5, Lw3;->i:Ljava/util/ArrayList;

    .line 51
    invoke-virtual {v15}, Lz4;->d()[Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_4

    .line 52
    array-length v7, v7

    if-nez v7, :cond_3

    goto :goto_3

    .line 53
    :cond_3
    new-array v3, v14, [Ljava/lang/Object;

    .line 54
    iget-object v4, v13, Lx2;->g:Lu2;

    .line 55
    invoke-virtual {v1}, Lh3;->k()I

    move-result v22

    invoke-virtual {v1}, Lh3;->a()Z

    move-result v23

    invoke-virtual {v15}, Lz4;->d()[Ljava/lang/String;

    move-result-object v24

    new-instance v25, Ljava/lang/StringBuilder;

    invoke-direct/range {v25 .. v25}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v26, v3

    move-object/from16 v21, v4

    invoke-static/range {v21 .. v26}, Lh3;->i(Lu2;IZ[Ljava/lang/String;Ljava/lang/StringBuilder;[Ljava/lang/Object;)V

    invoke-virtual/range {v25 .. v25}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :goto_2
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move-object v2, v1

    goto/16 :goto_15

    .line 56
    :cond_4
    :goto_3
    iget-object v7, v15, Lz4;->j:Ljava/lang/Boolean;

    if-nez v7, :cond_5

    .line 57
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_5
    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_6

    .line 58
    new-instance v7, Ld3;

    .line 59
    invoke-direct {v7, v9}, Lx0;-><init>(B)V

    goto :goto_5

    .line 60
    :cond_6
    invoke-static {v10}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    .line 61
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lo4;

    .line 62
    iget v9, v9, Lo4;->X:I

    const/4 v14, -0x1

    if-eq v9, v14, :cond_7

    .line 63
    new-instance v7, Lx0;

    const/4 v9, 0x5

    .line 64
    invoke-direct {v7, v9}, Lx0;-><init>(B)V

    goto :goto_5

    :cond_7
    const/4 v14, 0x0

    goto :goto_4

    :cond_8
    const/4 v7, 0x0

    .line 65
    :goto_5
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 66
    iget-object v6, v15, Lz4;->h:Ljava/lang/Boolean;

    if-nez v6, :cond_9

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :cond_9
    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    .line 67
    const-string v9, " "

    if-eqz v6, :cond_e

    .line 68
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 69
    iget-object v6, v5, Lw3;->b:Lv3;

    .line 70
    invoke-static {v6}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v6

    .line 71
    invoke-interface {v6}, Ljava/util/Map;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_a

    .line 72
    const-string v6, " [OPTIONS]"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    :cond_a
    invoke-static {v8}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    .line 74
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_b
    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lt4;

    .line 75
    iget-boolean v8, v7, Lt3;->c:Z

    if-nez v8, :cond_b

    const/16 v8, 0x20

    .line 76
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 77
    iget-object v8, v13, Lx2;->g:Lu2;

    .line 78
    iget-object v10, v13, Lx2;->c:Ljava/util/List;

    .line 79
    invoke-virtual {v4, v7, v8, v10}, Li0;->c(Lt3;Lu2;Ljava/util/List;)Lt2;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_6

    .line 80
    :cond_c
    invoke-static {v12}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v4

    .line 81
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d

    .line 82
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Lz4;->m()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    :cond_d
    new-instance v4, Ljava/lang/StringBuilder;

    .line 84
    invoke-virtual {v5, v9}, Lw3;->v(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 85
    iget-object v6, v13, Lx2;->a:Ljava/util/List;

    .line 86
    invoke-virtual {v13, v5, v6}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    move-result-object v5

    .line 87
    invoke-virtual {v5}, Lt2;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 88
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "line.separator"

    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto/16 :goto_2

    .line 89
    :cond_e
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 90
    new-instance v14, Lt2;

    move-object/from16 v22, v0

    .line 91
    iget-object v0, v13, Lx2;->g:Lu2;

    move-object/from16 v23, v2

    iget-object v2, v13, Lx2;->b:Ljava/util/List;

    .line 92
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v24, v8

    const/4 v8, 0x0

    invoke-direct {v14, v0, v8}, Lt2;-><init>(Lu2;I)V

    .line 93
    invoke-static {v11}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v8

    .line 94
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_7
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_10

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v20, v8

    move-object/from16 v8, v19

    check-cast v8, Lr3;

    move-object/from16 v25, v10

    .line 95
    iget-boolean v10, v8, Lr3;->e:Z

    if-eqz v10, :cond_f

    .line 96
    invoke-virtual {v14, v9}, Lt2;->b(Ljava/lang/String;)Lt2;

    move-result-object v10

    invoke-virtual {v8, v13, v6}, Lr3;->k(Lx2;Ljava/util/HashSet;)Lt2;

    move-result-object v8

    invoke-virtual {v10, v8}, Lt2;->a(Lt2;)Lt2;

    move-result-object v8

    move-object v14, v8

    :cond_f
    move-object/from16 v8, v20

    move-object/from16 v10, v25

    goto :goto_7

    :cond_10
    move-object/from16 v25, v10

    .line 97
    invoke-static/range {v25 .. v25}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v8

    .line 98
    new-instance v10, Lt2;

    move-object/from16 v25, v11

    const/4 v11, 0x0

    invoke-direct {v10, v0, v11}, Lt2;-><init>(Lu2;I)V

    .line 99
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz v7, :cond_11

    .line 100
    invoke-static {v11, v7}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 101
    :cond_11
    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 102
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 103
    new-instance v8, Ljava/lang/StringBuilder;

    move-object/from16 v26, v12

    const-string v12, "-"

    invoke-direct {v8, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v27, v3

    .line 104
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v19, v14

    .line 105
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v14

    move-object/from16 v20, v6

    const/4 v6, 0x0

    :goto_8
    if-ge v6, v14, :cond_17

    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v28

    add-int/lit8 v6, v6, 0x1

    move/from16 v29, v6

    move-object/from16 v6, v28

    check-cast v6, Lo4;

    move/from16 v28, v14

    .line 106
    iget-boolean v14, v6, Lt3;->c:Z

    if-eqz v14, :cond_12

    move/from16 v14, v28

    move/from16 v6, v29

    goto :goto_8

    .line 107
    :cond_12
    iget-object v14, v6, Lt3;->t:Lu4;

    .line 108
    invoke-virtual {v14}, Lu4;->e()Z

    move-result v14

    if-eqz v14, :cond_16

    .line 109
    iget-object v14, v6, Lt3;->K:Lr5;

    .line 110
    iget v14, v14, Lr5;->b:I

    if-gtz v14, :cond_16

    .line 111
    invoke-virtual {v6}, Lo4;->x()[Ljava/lang/String;

    move-result-object v14

    move-object/from16 v30, v15

    .line 112
    new-instance v15, Lx0;

    const/4 v1, 0x4

    .line 113
    invoke-direct {v15, v1}, Lx0;-><init>(B)V

    .line 114
    invoke-static {v14, v15}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    const/16 v21, 0x0

    .line 115
    aget-object v1, v14, v21

    .line 116
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v14

    const/4 v15, 0x2

    if-ne v14, v15, :cond_13

    invoke-virtual {v1, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_13

    .line 117
    iget-boolean v14, v6, Lo4;->U:Z

    if-eqz v14, :cond_14

    .line 118
    iget-object v14, v5, Lw3;->A:Ls5;

    .line 119
    invoke-virtual {v14, v1}, Ls5;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_13

    goto :goto_a

    :cond_13
    :goto_9
    const/4 v6, 0x1

    goto :goto_b

    .line 120
    :cond_14
    :goto_a
    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    invoke-virtual {v6}, Lt3;->r()Z

    move-result v6

    if-eqz v6, :cond_15

    const/4 v6, 0x1

    .line 122
    invoke-virtual {v1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b

    :cond_15
    const/4 v6, 0x1

    .line 123
    invoke-virtual {v1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b

    :cond_16
    move-object/from16 v30, v15

    goto :goto_9

    :goto_b
    move-object/from16 v1, p2

    move/from16 v14, v28

    move/from16 v6, v29

    move-object/from16 v15, v30

    goto/16 :goto_8

    :cond_17
    move-object/from16 v30, v15

    const/4 v6, 0x1

    .line 124
    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 125
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-le v1, v6, :cond_18

    .line 126
    invoke-virtual {v10, v9}, Lt2;->b(Ljava/lang/String;)Lt2;

    move-result-object v1

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 127
    invoke-virtual {v13, v7, v2}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    move-result-object v7

    .line 128
    invoke-virtual {v1, v7}, Lt2;->a(Lt2;)Lt2;

    move-result-object v10

    .line 129
    :cond_18
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const-string v7, "]"

    const-string v8, " ["

    if-le v1, v6, :cond_19

    .line 130
    invoke-virtual {v10, v8}, Lt2;->b(Ljava/lang/String;)Lt2;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 131
    invoke-virtual {v13, v3, v2}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    move-result-object v3

    .line 132
    invoke-virtual {v1, v3}, Lt2;->a(Lt2;)Lt2;

    move-result-object v1

    invoke-virtual {v1, v7}, Lt2;->b(Ljava/lang/String;)Lt2;

    move-result-object v10

    .line 133
    :cond_19
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v1, :cond_1a

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v3, v3, 0x1

    check-cast v6, Lo4;

    .line 134
    invoke-static {v9, v10, v13, v6, v4}, Lh3;->b(Ljava/lang/String;Lt2;Lx2;Lo4;Li0;)Lt2;

    move-result-object v10

    goto :goto_c

    .line 135
    :cond_1a
    invoke-virtual/range {v30 .. v30}, Lz4;->j()Z

    move-result v1

    if-nez v1, :cond_1b

    .line 136
    new-instance v1, Lt2;

    const/4 v11, 0x0

    invoke-direct {v1, v0, v11}, Lt2;-><init>(Lu2;I)V

    :goto_d
    move-object/from16 v2, p2

    goto :goto_e

    :cond_1b
    const/4 v11, 0x0

    .line 137
    new-instance v1, Lt2;

    invoke-direct {v1, v0, v11}, Lt2;-><init>(Lu2;I)V

    invoke-virtual {v1, v8}, Lt2;->b(Ljava/lang/String;)Lt2;

    move-result-object v1

    .line 138
    const-string v3, "--"

    .line 139
    invoke-virtual {v13, v3, v2}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    move-result-object v2

    .line 140
    invoke-virtual {v1, v2}, Lt2;->a(Lt2;)Lt2;

    move-result-object v1

    invoke-virtual {v1, v7}, Lt2;->b(Ljava/lang/String;)Lt2;

    move-result-object v1

    goto :goto_d

    .line 141
    :goto_e
    iget-object v3, v2, Lh3;->a:Lt4;

    new-instance v6, Lt2;

    invoke-direct {v6, v0, v11}, Lt2;-><init>(Lu2;I)V

    .line 142
    new-instance v7, Ljava/util/ArrayList;

    .line 143
    invoke-static/range {v24 .. v24}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v8

    .line 144
    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 145
    invoke-virtual {v2}, Lh3;->h()Z

    move-result v8

    if-eqz v8, :cond_1c

    .line 146
    invoke-virtual {v7, v11, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move-object/from16 v8, v30

    .line 147
    iget-object v11, v8, Lz4;->F:Li4;

    .line 148
    iput-object v11, v3, Lt3;->i:Li4;

    :goto_f
    move-object/from16 v3, v20

    goto :goto_10

    :cond_1c
    move-object/from16 v8, v30

    goto :goto_f

    .line 149
    :goto_10
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 150
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v11, 0x0

    :cond_1d
    :goto_11
    if-ge v11, v3, :cond_1e

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v11, v11, 0x1

    check-cast v12, Lt4;

    .line 151
    iget-boolean v14, v12, Lt3;->c:Z

    if-nez v14, :cond_1d

    .line 152
    iget-object v14, v13, Lx2;->g:Lu2;

    .line 153
    iget-object v15, v13, Lx2;->c:Ljava/util/List;

    .line 154
    invoke-virtual {v4, v12, v14, v15}, Li0;->c(Lt3;Lu2;Ljava/util/List;)Lt2;

    move-result-object v12

    .line 155
    invoke-virtual {v6, v9}, Lt2;->b(Ljava/lang/String;)Lt2;

    move-result-object v6

    invoke-virtual {v6, v12}, Lt2;->a(Lt2;)Lt2;

    move-result-object v6

    goto :goto_11

    .line 156
    :cond_1e
    new-instance v3, Lt2;

    const/4 v11, 0x0

    invoke-direct {v3, v0, v11}, Lt2;-><init>(Lu2;I)V

    .line 157
    invoke-static/range {v26 .. v26}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 158
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 159
    invoke-virtual {v3, v9}, Lt2;->b(Ljava/lang/String;)Lt2;

    move-result-object v0

    invoke-virtual {v8}, Lz4;->m()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lt2;->b(Ljava/lang/String;)Lt2;

    move-result-object v3

    .line 160
    :cond_1f
    invoke-static/range {v25 .. v25}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 161
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x1

    :cond_20
    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lr3;

    .line 162
    iget-boolean v11, v7, Lr3;->e:Z

    if-eqz v11, :cond_20

    .line 163
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7, v11}, Lr3;->a(Ljava/util/ArrayList;)V

    .line 164
    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    and-int/2addr v4, v7

    goto :goto_12

    :cond_21
    if-eqz v4, :cond_22

    .line 165
    invoke-virtual {v10, v1}, Lt2;->a(Lt2;)Lt2;

    move-result-object v0

    move-object/from16 v14, v19

    invoke-virtual {v0, v14}, Lt2;->a(Lt2;)Lt2;

    move-result-object v0

    invoke-virtual {v0, v6}, Lt2;->a(Lt2;)Lt2;

    move-result-object v0

    invoke-virtual {v0, v3}, Lt2;->a(Lt2;)Lt2;

    move-result-object v0

    goto :goto_13

    :cond_22
    move-object/from16 v14, v19

    .line 166
    invoke-virtual {v10, v14}, Lt2;->a(Lt2;)Lt2;

    move-result-object v0

    invoke-virtual {v0, v1}, Lt2;->a(Lt2;)Lt2;

    move-result-object v0

    invoke-virtual {v0, v6}, Lt2;->a(Lt2;)Lt2;

    move-result-object v0

    invoke-virtual {v0, v3}, Lt2;->a(Lt2;)Lt2;

    move-result-object v0

    :goto_13
    if-ltz v27, :cond_24

    .line 167
    invoke-virtual {v5, v9}, Lw3;->v(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 168
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    add-int v3, v3, v27

    const/16 v16, 0x1

    add-int/lit8 v3, v3, 0x1

    int-to-double v4, v3

    .line 169
    invoke-virtual {v2}, Lh3;->k()I

    move-result v6

    int-to-double v6, v6

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v9, v6

    cmpl-double v4, v4, v9

    if-lez v4, :cond_23

    .line 170
    invoke-virtual {v2}, Lh3;->k()I

    move-result v3

    int-to-double v3, v3

    const-wide v5, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v3, v5

    double-to-int v3, v3

    move/from16 v4, v27

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_14

    :cond_23
    move/from16 v4, v27

    .line 171
    :goto_14
    invoke-virtual {v2}, Lh3;->k()I

    move-result v5

    filled-new-array {v5}, [I

    move-result-object v5

    invoke-static {v13, v5}, Lf3;->f(Lx2;[I)Lf3;

    move-result-object v5

    .line 172
    invoke-virtual {v8}, Lz4;->a()Z

    move-result v6

    .line 173
    iput-boolean v6, v5, Lf3;->f:Z

    .line 174
    iput v3, v5, Lf3;->c:I

    .line 175
    new-instance v3, Lt2;

    sget-object v6, Lu2;->c:Lu2;

    .line 176
    new-array v7, v4, [C

    const/16 v8, 0x58

    .line 177
    invoke-static {v7, v8}, Ljava/util/Arrays;->fill([CC)V

    .line 178
    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v7}, Ljava/lang/String;-><init>([C)V

    .line 179
    iget-object v7, v0, Lt2;->f:Lx2;

    .line 180
    invoke-direct {v3, v6, v8, v7}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 181
    iget-object v6, v13, Lx2;->a:Ljava/util/List;

    .line 182
    invoke-virtual {v13, v1, v6}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    move-result-object v1

    .line 183
    invoke-virtual {v3, v1}, Lt2;->a(Lt2;)Lt2;

    move-result-object v1

    invoke-virtual {v1, v0}, Lt2;->a(Lt2;)Lt2;

    move-result-object v0

    filled-new-array {v0}, [Lt2;

    move-result-object v0

    invoke-virtual {v5, v0}, Lf3;->b([Lt2;)V

    .line 184
    invoke-virtual {v5}, Lf3;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    goto :goto_15

    :cond_24
    move/from16 v4, v27

    .line 185
    const-string v0, "synopsisHeadingLength must be a positive number but was "

    invoke-static {v0, v4}, Lc;->d(Ljava/lang/String;I)V

    const/4 v11, 0x0

    :goto_15
    move-object/from16 v0, p1

    move-object v13, v11

    goto/16 :goto_2f

    :pswitch_4
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move v11, v14

    move-object v2, v1

    .line 186
    new-array v0, v11, [Ljava/lang/Object;

    .line 187
    iget-object v1, v2, Lh3;->c:Lw3;

    .line 188
    iget-object v1, v1, Lw3;->q:Lz4;

    .line 189
    invoke-virtual {v1}, Lz4;->l()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v0}, Lh3;->f(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    :cond_25
    :goto_16
    move-object/from16 v0, p1

    goto/16 :goto_2f

    :pswitch_5
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move v11, v14

    move-object v2, v1

    .line 190
    new-array v8, v11, [Ljava/lang/Object;

    .line 191
    iget-object v0, v2, Lh3;->d:Lx2;

    .line 192
    iget-object v3, v0, Lx2;->g:Lu2;

    .line 193
    invoke-virtual {v2}, Lh3;->k()I

    move-result v4

    invoke-virtual {v2}, Lh3;->a()Z

    move-result v5

    iget-object v0, v2, Lh3;->c:Lw3;

    .line 194
    iget-object v0, v0, Lw3;->q:Lz4;

    .line 195
    invoke-virtual {v0}, Lz4;->h()[Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v3 .. v8}, Lh3;->i(Lu2;IZ[Ljava/lang/String;Ljava/lang/StringBuilder;[Ljava/lang/Object;)V

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_16

    :pswitch_6
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move v11, v14

    move-object v2, v1

    .line 196
    new-array v0, v11, [Ljava/lang/Object;

    .line 197
    iget-object v1, v2, Lh3;->c:Lw3;

    .line 198
    iget-object v1, v1, Lw3;->q:Lz4;

    .line 199
    const-string v3, "usage.headerHeading"

    .line 200
    invoke-virtual {v1, v3}, Lz4;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 201
    iget-object v4, v1, Lz4;->q:Ljava/lang/String;

    invoke-virtual {v1, v3, v4, v13}, Lz4;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 202
    invoke-virtual {v2, v1, v0}, Lh3;->f(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    goto :goto_16

    :pswitch_7
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move v11, v14

    move-object v2, v1

    .line 203
    new-array v8, v11, [Ljava/lang/Object;

    .line 204
    iget-object v0, v2, Lh3;->d:Lx2;

    .line 205
    iget-object v3, v0, Lx2;->g:Lu2;

    .line 206
    invoke-virtual {v2}, Lh3;->k()I

    move-result v4

    invoke-virtual {v2}, Lh3;->a()Z

    move-result v5

    iget-object v0, v2, Lh3;->c:Lw3;

    .line 207
    iget-object v0, v0, Lw3;->q:Lz4;

    .line 208
    iget-object v1, v0, Lz4;->F:Li4;

    if-nez v1, :cond_26

    const/4 v11, 0x0

    goto :goto_17

    .line 209
    :cond_26
    const-string v6, "usage.footer"

    invoke-virtual {v1, v6}, Li4;->b(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    .line 210
    :goto_17
    iget-object v1, v0, Lz4;->g:[Ljava/lang/String;

    sget-object v6, Lz4;->H:[Ljava/lang/String;

    invoke-virtual {v0, v11, v1, v6}, Lz4;->b([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 211
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v3 .. v8}, Lh3;->i(Lu2;IZ[Ljava/lang/String;Ljava/lang/StringBuilder;[Ljava/lang/Object;)V

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto/16 :goto_16

    :pswitch_8
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move v11, v14

    move-object v2, v1

    .line 212
    new-array v0, v11, [Ljava/lang/Object;

    .line 213
    iget-object v1, v2, Lh3;->c:Lw3;

    .line 214
    iget-object v1, v1, Lw3;->q:Lz4;

    .line 215
    const-string v3, "usage.footerHeading"

    .line 216
    invoke-virtual {v1, v3}, Lz4;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 217
    iget-object v4, v1, Lz4;->x:Ljava/lang/String;

    invoke-virtual {v1, v3, v4, v13}, Lz4;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 218
    invoke-virtual {v2, v1, v0}, Lh3;->f(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    goto/16 :goto_16

    :pswitch_9
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move-object v2, v1

    .line 219
    iget-object v0, v2, Lh3;->c:Lw3;

    .line 220
    iget-object v0, v0, Lw3;->q:Lz4;

    .line 221
    invoke-virtual {v0}, Lz4;->g()Ljava/util/Map;

    move-result-object v0

    .line 222
    iget-object v1, v2, Lh3;->d:Lx2;

    if-eqz v0, :cond_29

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_27

    goto/16 :goto_1a

    .line 223
    :cond_27
    invoke-virtual {v2}, Lh3;->k()I

    move-result v3

    const/16 v18, 0x4

    add-int/lit8 v3, v3, -0x4

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v6

    .line 224
    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, 0x0

    :goto_18
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_28

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    goto :goto_18

    .line 225
    :cond_28
    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 226
    iget-object v1, v1, Lx2;->g:Lu2;

    .line 227
    new-instance v6, Lz2;

    add-int/lit8 v3, v3, 0x3

    const/4 v15, 0x2

    invoke-direct {v6, v3, v15, v5}, Lz2;-><init>(IILy2;)V

    new-instance v5, Lz2;

    .line 228
    invoke-virtual {v2}, Lh3;->k()I

    move-result v7

    sub-int/2addr v7, v3

    invoke-direct {v5, v7, v15, v4}, Lz2;-><init>(IILy2;)V

    filled-new-array {v6, v5}, [Lz2;

    move-result-object v3

    .line 229
    new-instance v4, Lf3;

    .line 230
    invoke-static {v1}, Lh3;->g(Lu2;)Lx2;

    move-result-object v1

    invoke-direct {v4, v1, v3}, Lf3;-><init>(Lx2;[Lz2;)V

    .line 231
    invoke-virtual {v2}, Lh3;->a()Z

    move-result v1

    .line 232
    iput-boolean v1, v4, Lf3;->f:Z

    .line 233
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 234
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v11, 0x0

    new-array v5, v11, [Ljava/lang/Object;

    .line 235
    invoke-static {v3, v5}, Lz5;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 236
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v5, v11, [Ljava/lang/Object;

    .line 237
    invoke-static {v1, v5}, Lz5;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 238
    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lf3;->c([Ljava/lang/String;)V

    goto :goto_19

    .line 239
    :cond_29
    :goto_1a
    invoke-virtual {v2}, Lh3;->k()I

    move-result v0

    const/16 v3, 0xa

    sub-int/2addr v0, v3

    filled-new-array {v3, v0}, [I

    move-result-object v0

    invoke-static {v1, v0}, Lf3;->f(Lx2;[I)Lf3;

    move-result-object v4

    .line 240
    :cond_2a
    invoke-virtual {v4}, Lf3;->toString()Ljava/lang/String;

    move-result-object v13

    goto/16 :goto_16

    :pswitch_a
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move v11, v14

    move-object v2, v1

    .line 241
    new-array v0, v11, [Ljava/lang/Object;

    .line 242
    iget-object v1, v2, Lh3;->c:Lw3;

    .line 243
    iget-object v1, v1, Lw3;->q:Lz4;

    .line 244
    const-string v3, "usage.exitCodeListHeading"

    .line 245
    invoke-virtual {v1, v3}, Lz4;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 246
    iget-object v4, v1, Lz4;->y:Ljava/lang/String;

    invoke-virtual {v1, v3, v4, v13}, Lz4;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 247
    invoke-virtual {v2, v1, v0}, Lh3;->f(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    goto/16 :goto_16

    :pswitch_b
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move-object v2, v1

    .line 248
    iget-object v0, v2, Lh3;->f:Ljava/util/LinkedHashMap;

    .line 249
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 250
    iget-object v1, v2, Lh3;->d:Lx2;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2b

    goto/16 :goto_16

    .line 251
    :cond_2b
    invoke-virtual {v2}, Lh3;->k()I

    move-result v3

    const/16 v17, 0x2

    div-int/lit8 v3, v3, 0x2

    .line 252
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v6

    .line 253
    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, 0x0

    :goto_1b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    goto :goto_1b

    .line 254
    :cond_2c
    invoke-static {v7, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 255
    iget-object v6, v1, Lx2;->g:Lu2;

    .line 256
    new-instance v7, Lz2;

    const/4 v15, 0x2

    add-int/2addr v3, v15

    invoke-direct {v7, v3, v15, v5}, Lz2;-><init>(IILy2;)V

    new-instance v5, Lz2;

    .line 257
    invoke-virtual {v2}, Lh3;->k()I

    move-result v8

    sub-int/2addr v8, v3

    invoke-direct {v5, v8, v15, v4}, Lz2;-><init>(IILy2;)V

    filled-new-array {v7, v5}, [Lz2;

    move-result-object v3

    .line 258
    new-instance v4, Lf3;

    .line 259
    invoke-static {v6}, Lh3;->g(Lu2;)Lx2;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Lf3;-><init>(Lx2;[Lz2;)V

    .line 260
    invoke-virtual {v2}, Lh3;->a()Z

    move-result v3

    .line 261
    iput-boolean v3, v4, Lf3;->f:Z

    .line 262
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 263
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lh3;

    .line 264
    iget-object v5, v3, Lh3;->c:Lw3;

    .line 265
    iget-object v5, v5, Lw3;->q:Lz4;

    .line 266
    invoke-virtual {v5}, Lz4;->h()[Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2e

    .line 267
    array-length v6, v6

    if-nez v6, :cond_2f

    :cond_2e
    const/4 v11, 0x0

    goto :goto_1c

    .line 268
    :cond_2f
    invoke-virtual {v5}, Lz4;->h()[Ljava/lang/String;

    move-result-object v5

    const/4 v11, 0x0

    aget-object v5, v5, v11

    goto :goto_1e

    .line 269
    :goto_1c
    invoke-virtual {v5}, Lz4;->e()[Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_31

    .line 270
    array-length v6, v6

    if-nez v6, :cond_30

    goto :goto_1d

    .line 271
    :cond_30
    invoke-virtual {v5}, Lz4;->e()[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v11

    goto :goto_1e

    :cond_31
    :goto_1d
    move-object v5, v13

    .line 272
    :goto_1e
    new-array v6, v11, [Ljava/lang/Object;

    .line 273
    invoke-static {v5, v6}, Lz5;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 274
    new-instance v6, Lt2;

    .line 275
    iget-object v7, v1, Lx2;->g:Lu2;

    .line 276
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v6, v7, v5, v1}, Lt2;-><init>(Lu2;Ljava/lang/String;Lx2;)V

    .line 277
    invoke-virtual {v6}, Lt2;->d()[Lt2;

    move-result-object v5

    const/4 v6, 0x0

    .line 278
    :goto_1f
    array-length v7, v5

    if-ge v6, v7, :cond_2d

    if-nez v6, :cond_32

    .line 279
    iget-object v7, v3, Lh3;->d:Lx2;

    .line 280
    iget-object v8, v3, Lh3;->g:Ljava/util/List;

    invoke-static {v8}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v8

    const/4 v11, 0x0

    .line 281
    invoke-interface {v8, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 282
    iget-object v9, v7, Lx2;->a:Ljava/util/List;

    .line 283
    invoke-virtual {v7, v8, v9}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    move-result-object v8

    move-object v9, v8

    const/4 v8, 0x1

    .line 284
    :goto_20
    iget-object v10, v3, Lh3;->g:Ljava/util/List;

    invoke-static {v10}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    .line 285
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-ge v8, v10, :cond_33

    .line 286
    const-string v10, ", "

    invoke-virtual {v9, v10}, Lt2;->b(Ljava/lang/String;)Lt2;

    move-result-object v9

    .line 287
    iget-object v10, v3, Lh3;->g:Ljava/util/List;

    invoke-static {v10}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    .line 288
    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 289
    iget-object v11, v7, Lx2;->a:Ljava/util/List;

    .line 290
    invoke-virtual {v7, v10, v11}, Lx2;->a(Ljava/lang/String;Ljava/util/List;)Lt2;

    move-result-object v10

    .line 291
    invoke-virtual {v9, v10}, Lt2;->a(Lt2;)Lt2;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_20

    .line 292
    :cond_32
    sget-object v9, Lu2;->d:Lt2;

    :cond_33
    aget-object v7, v5, v6

    filled-new-array {v9, v7}, [Lt2;

    move-result-object v7

    invoke-virtual {v4, v7}, Lf3;->b([Lt2;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1f

    .line 293
    :cond_34
    invoke-virtual {v4}, Lf3;->toString()Ljava/lang/String;

    move-result-object v13

    goto/16 :goto_16

    :pswitch_c
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move v11, v14

    move-object v2, v1

    .line 294
    new-array v0, v11, [Ljava/lang/Object;

    .line 295
    iget-object v1, v2, Lh3;->f:Ljava/util/LinkedHashMap;

    .line 296
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_35

    goto/16 :goto_16

    :cond_35
    iget-object v1, v2, Lh3;->c:Lw3;

    .line 297
    iget-object v1, v1, Lw3;->q:Lz4;

    .line 298
    const-string v3, "usage.commandListHeading"

    .line 299
    invoke-virtual {v1, v3}, Lz4;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 300
    iget-object v4, v1, Lz4;->w:Ljava/lang/String;

    const-string v5, "Commands:%n"

    invoke-virtual {v1, v3, v4, v5}, Lz4;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 301
    invoke-virtual {v2, v1, v0}, Lh3;->f(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    goto/16 :goto_16

    :pswitch_d
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move-object v2, v1

    .line 302
    iget-object v0, v2, Lh3;->c:Lw3;

    .line 303
    iget-object v1, v0, Lw3;->q:Lz4;

    iget-object v3, v0, Lw3;->o:Lp4;

    .line 304
    invoke-virtual {v1}, Lz4;->j()Z

    move-result v1

    if-nez v1, :cond_36

    goto/16 :goto_16

    .line 305
    :cond_36
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 306
    iget-object v1, v2, Lh3;->b:Lo4;

    .line 307
    iput-object v0, v1, Lt3;->j:Lw3;

    .line 308
    :try_start_0
    iget-object v0, v0, Lw3;->q:Lz4;

    .line 309
    iget-object v0, v0, Lz4;->F:Li4;

    .line 310
    iput-object v0, v1, Lt3;->i:Li4;

    .line 311
    invoke-virtual {v2}, Lh3;->c()Lc3;

    move-result-object v0

    iget-object v3, v0, Lc3;->c:Ljava/lang/Object;

    check-cast v3, Lf3;

    .line 312
    iget-object v4, v2, Lh3;->h:Li0;

    .line 313
    iget-object v5, v0, Lc3;->d:Ljava/lang/Object;

    check-cast v5, La3;

    iget-object v0, v0, Lc3;->b:Ljava/lang/Object;

    check-cast v0, Lx2;

    invoke-virtual {v5, v1, v4, v0}, La3;->e(Lo4;Li0;Lx2;)[[Lt2;

    move-result-object v0

    .line 314
    array-length v4, v0

    const/4 v14, 0x0

    :goto_21
    if-ge v14, v4, :cond_37

    aget-object v5, v0, v14

    .line 315
    invoke-virtual {v3, v5}, Lf3;->b([Lt2;)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_21

    .line 316
    :cond_37
    invoke-virtual {v3}, Lf3;->toString()Ljava/lang/String;

    move-result-object v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x0

    .line 317
    iput-object v3, v1, Lt3;->j:Lw3;

    goto/16 :goto_16

    :catchall_0
    move-exception v0

    const/4 v3, 0x0

    iput-object v3, v1, Lt3;->j:Lw3;

    .line 318
    throw v0

    :pswitch_e
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    const/4 v3, 0x0

    move-object v2, v1

    .line 319
    invoke-virtual {v2}, Lh3;->c()Lc3;

    move-result-object v0

    iget-object v1, v0, Lc3;->c:Ljava/lang/Object;

    check-cast v1, Lf3;

    .line 320
    iget-object v4, v2, Lh3;->c:Lw3;

    .line 321
    iget-object v5, v4, Lw3;->q:Lz4;

    .line 322
    iget-object v5, v5, Lz4;->i:Ljava/lang/Boolean;

    if-nez v5, :cond_38

    .line 323
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_38
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_39

    .line 324
    new-instance v5, Lx0;

    .line 325
    invoke-direct {v5, v9}, Lx0;-><init>(B)V

    goto :goto_22

    .line 326
    :cond_39
    iget-object v5, v4, Lw3;->i:Ljava/util/ArrayList;

    .line 327
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    .line 328
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo4;

    .line 329
    iget v6, v6, Lo4;->X:I

    const/4 v14, -0x1

    if-eq v6, v14, :cond_3a

    .line 330
    new-instance v5, Lx0;

    const/4 v6, 0x5

    .line 331
    invoke-direct {v5, v6}, Lx0;-><init>(B)V

    goto :goto_22

    :cond_3b
    move-object v5, v3

    .line 332
    :goto_22
    iget-object v6, v2, Lh3;->h:Li0;

    .line 333
    iget-object v7, v4, Lw3;->i:Ljava/util/ArrayList;

    .line 334
    invoke-static {v7}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    .line 335
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 336
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 337
    iget-object v10, v4, Lw3;->n:Ljava/util/ArrayList;

    .line 338
    invoke-static {v10}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    .line 339
    invoke-static {v10, v7}, Lh3;->j(Ljava/util/List;Ljava/util/ArrayList;)V

    .line 340
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, 0x0

    :goto_23
    if-ge v11, v10, :cond_3c

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v11, v11, 0x1

    check-cast v12, Lr3;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 341
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v12, v13}, Lr3;->a(Ljava/util/ArrayList;)V

    .line 342
    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    goto :goto_23

    .line 343
    :cond_3c
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_3d
    :goto_24
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3e

    .line 344
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lo4;

    .line 345
    iget-boolean v10, v10, Lt3;->c:Z

    if-eqz v10, :cond_3d

    .line 346
    invoke-interface {v7}, Ljava/util/Iterator;->remove()V

    goto :goto_24

    .line 347
    :cond_3e
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 348
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz v5, :cond_3f

    .line 349
    invoke-static {v10, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 350
    :cond_3f
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v8, 0x0

    :cond_40
    if-ge v8, v5, :cond_41

    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v8, v8, 0x1

    check-cast v11, Lo4;

    .line 351
    iget-object v12, v0, Lc3;->d:Ljava/lang/Object;

    check-cast v12, La3;

    iget-object v13, v0, Lc3;->b:Ljava/lang/Object;

    check-cast v13, Lx2;

    invoke-virtual {v12, v11, v6, v13}, La3;->e(Lo4;Li0;Lx2;)[[Lt2;

    move-result-object v11

    .line 352
    array-length v12, v11

    const/4 v13, 0x0

    :goto_25
    if-ge v13, v12, :cond_40

    aget-object v14, v11, v13

    .line 353
    invoke-virtual {v1, v14}, Lf3;->b([Lt2;)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_25

    .line 354
    :cond_41
    invoke-virtual {v1}, Lf3;->toString()Ljava/lang/String;

    move-result-object v0

    .line 355
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 356
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 357
    iget-object v1, v4, Lw3;->n:Ljava/util/ArrayList;

    .line 358
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 359
    invoke-static {v1, v0}, Lh3;->j(Ljava/util/List;Ljava/util/ArrayList;)V

    .line 360
    iget-object v1, v4, Lw3;->q:Lz4;

    .line 361
    iget-object v1, v1, Lz4;->i:Ljava/lang/Boolean;

    if-nez v1, :cond_42

    .line 362
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_42
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_43

    .line 363
    new-instance v11, Lx0;

    .line 364
    invoke-direct {v11, v9}, Lx0;-><init>(B)V

    const/4 v9, 0x5

    goto :goto_26

    .line 365
    :cond_43
    iget-object v1, v4, Lw3;->i:Ljava/util/ArrayList;

    .line 366
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 367
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_44
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_45

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo4;

    .line 368
    iget v4, v4, Lo4;->X:I

    const/4 v14, -0x1

    if-eq v4, v14, :cond_44

    .line 369
    new-instance v11, Lx0;

    const/4 v9, 0x5

    .line 370
    invoke-direct {v11, v9}, Lx0;-><init>(B)V

    goto :goto_26

    :cond_45
    const/4 v9, 0x5

    move-object v11, v3

    .line 371
    :goto_26
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 372
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 373
    new-instance v0, Lx0;

    .line 374
    invoke-direct {v0, v9}, Lx0;-><init>(B)V

    .line 375
    invoke-static {v3, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 377
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v8, 0x0

    :goto_27
    if-ge v8, v4, :cond_4d

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v8, v8, 0x1

    check-cast v5, Lr3;

    .line 378
    new-instance v9, Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 379
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5, v10}, Lr3;->a(Ljava/util/ArrayList;)V

    .line 380
    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz v11, :cond_46

    .line 381
    invoke-static {v9, v11}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 382
    :cond_46
    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 383
    invoke-interface {v1, v9}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 384
    new-instance v10, Ljava/util/ArrayList;

    .line 385
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5, v12}, Lr3;->b(Ljava/util/ArrayList;)V

    .line 386
    invoke-direct {v10, v12}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 387
    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 388
    invoke-interface {v1, v10}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 389
    invoke-virtual {v2}, Lh3;->c()Lc3;

    move-result-object v12

    .line 390
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/4 v14, 0x0

    :goto_28
    if-ge v14, v13, :cond_48

    invoke-virtual {v10, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v14, v14, 0x1

    check-cast v15, Lt4;

    move-object/from16 p0, v1

    .line 391
    iget-boolean v1, v15, Lt3;->c:Z

    if-nez v1, :cond_47

    .line 392
    invoke-virtual {v12, v15, v6}, Lc3;->a(Lt4;Li0;)V

    :cond_47
    move-object/from16 v1, p0

    goto :goto_28

    :cond_48
    move-object/from16 p0, v1

    .line 393
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v10, 0x0

    :goto_29
    if-ge v10, v1, :cond_4a

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v10, v10, 0x1

    check-cast v13, Lo4;

    .line 394
    iget-boolean v14, v13, Lt3;->c:Z

    if-nez v14, :cond_49

    .line 395
    iget-object v14, v12, Lc3;->d:Ljava/lang/Object;

    check-cast v14, La3;

    iget-object v15, v12, Lc3;->b:Ljava/lang/Object;

    check-cast v15, Lx2;

    invoke-virtual {v14, v13, v6, v15}, La3;->e(Lo4;Li0;Lx2;)[[Lt2;

    move-result-object v13

    .line 396
    array-length v14, v13

    const/4 v15, 0x0

    :goto_2a
    if-ge v15, v14, :cond_49

    move/from16 v16, v1

    aget-object v1, v13, v15

    move-object/from16 v17, v3

    .line 397
    iget-object v3, v12, Lc3;->c:Ljava/lang/Object;

    check-cast v3, Lf3;

    invoke-virtual {v3, v1}, Lf3;->b([Lt2;)V

    add-int/lit8 v15, v15, 0x1

    move/from16 v1, v16

    move-object/from16 v3, v17

    goto :goto_2a

    :cond_49
    move/from16 v16, v1

    move-object/from16 v17, v3

    move/from16 v1, v16

    move-object/from16 v3, v17

    goto :goto_29

    :cond_4a
    move-object/from16 v17, v3

    .line 398
    iget-object v1, v5, Lr3;->a:Ljava/lang/String;

    .line 399
    iget-object v3, v5, Lr3;->m:Li4;

    if-eqz v3, :cond_4b

    .line 400
    iget-object v9, v5, Lr3;->b:Ljava/lang/String;

    .line 401
    invoke-virtual {v3, v9}, Li4;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4b

    move-object v1, v3

    .line 402
    :cond_4b
    iget-object v3, v5, Lr3;->n:Ls5;

    if-eqz v3, :cond_4c

    invoke-virtual {v3, v1}, Ls5;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_4c
    const/4 v3, 0x0

    .line 403
    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v5}, Lh3;->f(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-object/from16 v1, p0

    move-object/from16 v3, v17

    goto/16 :goto_27

    .line 405
    :cond_4d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 406
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto/16 :goto_16

    :pswitch_f
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move v3, v14

    move-object v2, v1

    .line 407
    new-array v0, v3, [Ljava/lang/Object;

    .line 408
    iget-object v1, v2, Lh3;->c:Lw3;

    .line 409
    iget-object v4, v1, Lw3;->i:Ljava/util/ArrayList;

    iget-object v1, v1, Lw3;->q:Lz4;

    .line 410
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    .line 411
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo4;

    .line 412
    iget-boolean v3, v3, Lt3;->c:Z

    const/16 v16, 0x1

    xor-int/lit8 v3, v3, 0x1

    or-int/2addr v14, v3

    goto :goto_2b

    .line 413
    :cond_4e
    invoke-virtual {v1}, Lz4;->j()Z

    move-result v3

    if-nez v3, :cond_4f

    if-eqz v14, :cond_25

    .line 414
    :cond_4f
    const-string v3, "usage.optionListHeading"

    invoke-virtual {v1, v3}, Lz4;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lz4;->v:Ljava/lang/String;

    invoke-virtual {v1, v3, v4, v13}, Lz4;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 415
    invoke-virtual {v2, v1, v0}, Lh3;->f(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    goto/16 :goto_16

    :pswitch_10
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move v3, v14

    move-object v2, v1

    .line 416
    iget-object v0, v2, Lh3;->c:Lw3;

    .line 417
    iget-object v0, v0, Lw3;->j:Ljava/util/ArrayList;

    .line 418
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 419
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 420
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 421
    iget-object v4, v2, Lh3;->c:Lw3;

    .line 422
    iget-object v4, v4, Lw3;->n:Ljava/util/ArrayList;

    .line 423
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    .line 424
    invoke-static {v4, v0}, Lh3;->j(Ljava/util/List;Ljava/util/ArrayList;)V

    .line 425
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v8, v3

    :goto_2c
    if-ge v8, v4, :cond_50

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v8, v8, 0x1

    check-cast v5, Lr3;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 426
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5, v6}, Lr3;->b(Ljava/util/ArrayList;)V

    .line 427
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    goto :goto_2c

    .line 428
    :cond_50
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_51
    :goto_2d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_52

    .line 429
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lt4;

    .line 430
    iget-boolean v4, v4, Lt3;->c:Z

    if-eqz v4, :cond_51

    .line 431
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_2d

    .line 432
    :cond_52
    invoke-virtual {v2}, Lh3;->c()Lc3;

    move-result-object v0

    .line 433
    iget-object v4, v2, Lh3;->h:Li0;

    .line 434
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v14, v3

    :goto_2e
    if-ge v14, v5, :cond_53

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v14, v14, 0x1

    check-cast v3, Lt4;

    invoke-virtual {v0, v3, v4}, Lc3;->a(Lt4;Li0;)V

    goto :goto_2e

    .line 435
    :cond_53
    iget-object v0, v0, Lc3;->c:Ljava/lang/Object;

    check-cast v0, Lf3;

    invoke-virtual {v0}, Lf3;->toString()Ljava/lang/String;

    move-result-object v13

    goto/16 :goto_16

    .line 436
    :goto_2f
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_30

    :cond_54
    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move-object/from16 v0, p1

    move-object v2, v1

    :goto_30
    move-object v1, v2

    move-object/from16 v0, v22

    move-object/from16 v2, v23

    goto/16 :goto_0

    :cond_55
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
