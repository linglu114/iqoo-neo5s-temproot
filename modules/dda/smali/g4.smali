.class public final Lg4;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Lh4;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Lw3;


# direct methods
.method public synthetic constructor <init>(Lw3;B)V
    .locals 0

    .line 1
    iput-byte p2, p0, Lg4;->a:B

    .line 2
    .line 3
    iput-object p1, p0, Lg4;->b:Lw3;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    iget-byte v0, p0, Lg4;->a:B

    .line 2
    .line 3
    iget-object p0, p0, Lg4;->b:Lw3;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    const-string v0, "COMMAND-NAME"

    .line 10
    .line 11
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-virtual {p0}, Lw3;->u()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    goto :goto_1

    .line 22
    :cond_0
    const-string v0, "COMMAND-FULL-NAME"

    .line 23
    .line 24
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    const-string v2, " "

    .line 29
    .line 30
    if-eqz v0, :cond_1

    .line 31
    .line 32
    invoke-virtual {p0, v2}, Lw3;->v(Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    goto :goto_1

    .line 37
    :cond_1
    const-string v0, "PARENT-COMMAND-NAME"

    .line 38
    .line 39
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-eqz v0, :cond_2

    .line 44
    .line 45
    iget-object v0, p0, Lw3;->u:Lw3;

    .line 46
    .line 47
    if-eqz v0, :cond_2

    .line 48
    .line 49
    invoke-virtual {v0}, Lw3;->u()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    goto :goto_1

    .line 54
    :cond_2
    const-string v0, "PARENT-COMMAND-FULL-NAME"

    .line 55
    .line 56
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    if-eqz v0, :cond_3

    .line 61
    .line 62
    iget-object v0, p0, Lw3;->u:Lw3;

    .line 63
    .line 64
    if-eqz v0, :cond_3

    .line 65
    .line 66
    invoke-virtual {v0, v2}, Lw3;->v(Ljava/lang/String;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    goto :goto_1

    .line 71
    :cond_3
    const-string v0, "ROOT-COMMAND-NAME"

    .line 72
    .line 73
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    if-eqz v0, :cond_5

    .line 78
    .line 79
    move-object v0, p0

    .line 80
    :goto_0
    iget-object v2, v0, Lw3;->u:Lw3;

    .line 81
    .line 82
    if-eqz v2, :cond_4

    .line 83
    .line 84
    move-object v0, v2

    .line 85
    goto :goto_0

    .line 86
    :cond_4
    invoke-virtual {v0}, Lw3;->u()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    goto :goto_1

    .line 91
    :cond_5
    move-object v0, v1

    .line 92
    :goto_1
    if-nez v0, :cond_6

    .line 93
    .line 94
    invoke-static {p1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    :cond_6
    if-nez v0, :cond_7

    .line 99
    .line 100
    invoke-static {p1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    :cond_7
    if-nez v0, :cond_9

    .line 105
    .line 106
    iget-object p0, p0, Lw3;->q:Lz4;

    .line 107
    .line 108
    iget-object p0, p0, Lz4;->F:Li4;

    .line 109
    .line 110
    if-nez p0, :cond_8

    .line 111
    .line 112
    move-object p0, v1

    .line 113
    goto :goto_2

    .line 114
    :cond_8
    iget-object p0, p0, Li4;->c:Ljava/util/ResourceBundle;

    .line 115
    .line 116
    :goto_2
    if-eqz p0, :cond_a

    .line 117
    .line 118
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v1
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    goto :goto_3

    .line 123
    :cond_9
    move-object v1, v0

    .line 124
    :catch_0
    :cond_a
    :goto_3
    return-object v1

    .line 125
    :pswitch_0
    iget-object p0, p0, Lw3;->q:Lz4;

    .line 126
    .line 127
    iget-object p0, p0, Lz4;->F:Li4;

    .line 128
    .line 129
    if-nez p0, :cond_b

    .line 130
    .line 131
    move-object p0, v1

    .line 132
    goto :goto_4

    .line 133
    :cond_b
    iget-object p0, p0, Li4;->c:Ljava/util/ResourceBundle;

    .line 134
    .line 135
    :goto_4
    if-eqz p0, :cond_c

    .line 136
    .line 137
    :try_start_1
    invoke-virtual {p0, p1}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v1
    :try_end_1
    .catch Ljava/util/MissingResourceException; {:try_start_1 .. :try_end_1} :catch_1

    .line 141
    :catch_1
    :cond_c
    return-object v1

    .line 142
    nop

    .line 143
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
