.class public Lx0;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final b:Lx0;


# instance fields
.field public final synthetic a:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lx0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lx0;-><init>(B)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lx0;->b:Lx0;

    .line 8
    .line 9
    return-void
.end method

.method public synthetic constructor <init>(B)V
    .locals 0

    .line 1
    iput-byte p1, p0, Lx0;->a:B

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public a(Lo4;Lo4;)I
    .locals 3

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    goto :goto_1

    .line 4
    :cond_0
    if-nez p2, :cond_1

    .line 5
    .line 6
    goto :goto_0

    .line 7
    :cond_1
    invoke-virtual {p1}, Lo4;->x()[Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    new-instance v0, Lx0;

    .line 12
    .line 13
    const/4 v1, 0x4

    .line 14
    invoke-direct {v0, v1}, Lx0;-><init>(B)V

    .line 15
    .line 16
    .line 17
    invoke-static {p0, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p2}, Lo4;->x()[Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    new-instance v2, Lx0;

    .line 25
    .line 26
    invoke-direct {v2, v1}, Lx0;-><init>(B)V

    .line 27
    .line 28
    .line 29
    invoke-static {v0, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 30
    .line 31
    .line 32
    const/4 v1, 0x0

    .line 33
    aget-object p0, p0, v1

    .line 34
    .line 35
    invoke-static {p0}, Lw3;->y(Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    aget-object v0, v0, v1

    .line 40
    .line 41
    invoke-static {v0}, Lw3;->y(Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    invoke-virtual {v1, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    move-result v1

    .line 57
    if-nez v1, :cond_2

    .line 58
    .line 59
    invoke-virtual {p0, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 60
    .line 61
    .line 62
    move-result p0

    .line 63
    neg-int v1, p0

    .line 64
    :cond_2
    iget-boolean p0, p1, Lo4;->R:Z

    .line 65
    .line 66
    iget-boolean p1, p2, Lo4;->R:Z

    .line 67
    .line 68
    if-ne p0, p1, :cond_3

    .line 69
    .line 70
    return v1

    .line 71
    :cond_3
    if-eqz p1, :cond_4

    .line 72
    .line 73
    :goto_0
    const/4 p0, -0x1

    .line 74
    return p0

    .line 75
    :cond_4
    :goto_1
    const/4 p0, 0x1

    .line 76
    return p0
.end method

.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 4

    .line 1
    iget-byte v0, p0, Lx0;->a:B

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    packed-switch v0, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    check-cast p1, Lfa;

    .line 8
    .line 9
    check-cast p2, Lfa;

    .line 10
    .line 11
    iget-object p0, p1, Lfa;->a:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Ljava/lang/Integer;

    .line 14
    .line 15
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    iget-object p1, p2, Lfa;->a:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast p1, Ljava/lang/Integer;

    .line 22
    .line 23
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    sub-int/2addr p0, p1

    .line 28
    return p0

    .line 29
    :pswitch_0
    check-cast p1, Lo4;

    .line 30
    .line 31
    check-cast p2, Lo4;

    .line 32
    .line 33
    invoke-virtual {p0, p1, p2}, Lx0;->a(Lo4;Lo4;)I

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    return p0

    .line 38
    :pswitch_1
    check-cast p1, La4;

    .line 39
    .line 40
    check-cast p2, La4;

    .line 41
    .line 42
    invoke-interface {p1}, La4;->order()I

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    invoke-interface {p2}, La4;->order()I

    .line 47
    .line 48
    .line 49
    move-result p1

    .line 50
    sub-int/2addr p0, p1

    .line 51
    invoke-static {p0}, Ljava/lang/Integer;->signum(I)I

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    return p0

    .line 56
    :pswitch_2
    check-cast p1, Ljava/lang/String;

    .line 57
    .line 58
    check-cast p2, Ljava/lang/String;

    .line 59
    .line 60
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 61
    .line 62
    .line 63
    move-result p0

    .line 64
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    sub-int/2addr p0, p1

    .line 69
    return p0

    .line 70
    :pswitch_3
    check-cast p1, Ljava/lang/reflect/Method;

    .line 71
    .line 72
    check-cast p2, Ljava/lang/reflect/Method;

    .line 73
    .line 74
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 83
    .line 84
    .line 85
    move-result p0

    .line 86
    return p0

    .line 87
    :pswitch_4
    check-cast p1, Lm1;

    .line 88
    .line 89
    check-cast p2, Lm1;

    .line 90
    .line 91
    iget-wide p0, p1, Lm1;->f:J

    .line 92
    .line 93
    iget-wide v2, p2, Lm1;->f:J

    .line 94
    .line 95
    cmp-long p0, p0, v2

    .line 96
    .line 97
    if-lez p0, :cond_0

    .line 98
    .line 99
    const/4 v1, 0x1

    .line 100
    goto :goto_0

    .line 101
    :cond_0
    if-gez p0, :cond_1

    .line 102
    .line 103
    const/4 v1, -0x1

    .line 104
    :cond_1
    :goto_0
    return v1

    .line 105
    :pswitch_5
    check-cast p1, Lfa;

    .line 106
    .line 107
    check-cast p2, Lfa;

    .line 108
    .line 109
    iget-object p0, p1, Lfa;->a:Ljava/lang/Object;

    .line 110
    .line 111
    check-cast p0, Ljava/lang/Character;

    .line 112
    .line 113
    invoke-virtual {p0}, Ljava/lang/Character;->charValue()C

    .line 114
    .line 115
    .line 116
    move-result p0

    .line 117
    iget-object p1, p2, Lfa;->a:Ljava/lang/Object;

    .line 118
    .line 119
    check-cast p1, Ljava/lang/Character;

    .line 120
    .line 121
    invoke-virtual {p1}, Ljava/lang/Character;->charValue()C

    .line 122
    .line 123
    .line 124
    move-result p1

    .line 125
    sub-int/2addr p0, p1

    .line 126
    return p0

    .line 127
    :pswitch_6
    check-cast p1, [B

    .line 128
    .line 129
    check-cast p2, [B

    .line 130
    .line 131
    array-length p0, p1

    .line 132
    array-length v0, p2

    .line 133
    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    .line 134
    .line 135
    .line 136
    move-result p0

    .line 137
    :goto_1
    if-ge v1, p0, :cond_3

    .line 138
    .line 139
    aget-byte v0, p1, v1

    .line 140
    .line 141
    and-int/lit16 v0, v0, 0xff

    .line 142
    .line 143
    aget-byte v2, p2, v1

    .line 144
    .line 145
    and-int/lit16 v2, v2, 0xff

    .line 146
    .line 147
    sub-int/2addr v0, v2

    .line 148
    if-eqz v0, :cond_2

    .line 149
    .line 150
    goto :goto_2

    .line 151
    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 152
    .line 153
    goto :goto_1

    .line 154
    :cond_3
    array-length p0, p1

    .line 155
    array-length p1, p2

    .line 156
    sub-int v0, p0, p1

    .line 157
    .line 158
    :goto_2
    return v0

    .line 159
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
