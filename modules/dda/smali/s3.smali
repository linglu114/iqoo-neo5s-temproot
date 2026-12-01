.class public abstract Ls3;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public A:Ld5;

.field public final B:Ljava/lang/String;

.field public final C:Lz3;

.field public final D:Ld4;

.field public final E:Lb4;

.field public F:Lt5;

.field public final G:Lv4;

.field public H:Ljava/lang/String;

.field public I:Ljava/lang/String;

.field public J:Ljava/lang/String;

.field public final a:Ljava/lang/Object;

.field public b:Lr5;

.field public c:[Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Z

.field public final f:Z

.field public g:Z

.field public h:Z

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Z

.field public l:Ljava/lang/String;

.field public m:Ljava/lang/String;

.field public n:Z

.field public final o:Lt3;

.field public p:Z

.field public final q:Ljava/lang/Class;

.field public final r:[Ljava/lang/Class;

.field public final s:Lu4;

.field public t:[Lj3;

.field public u:Ljava/lang/String;

.field public final v:Ljava/lang/Object;

.field public final w:Z

.field public final x:Le4;

.field public y:Lg3;

.field public z:Ljava/lang/Iterable;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 188
    iput-boolean v0, p0, Ls3;->w:Z

    .line 189
    sget-object v0, Le4;->c:Le4;

    iput-object v0, p0, Ls3;->x:Le4;

    .line 190
    new-instance v0, Ll4;

    .line 191
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 192
    iput-object v0, p0, Ls3;->C:Lz3;

    .line 193
    check-cast v0, Ld4;

    iput-object v0, p0, Ls3;->D:Ld4;

    .line 194
    new-instance v0, Lm4;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lm4;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ls3;->E:Lb4;

    .line 195
    sget-object v0, Lt5;->a:Lt5;

    iput-object v0, p0, Ls3;->F:Lt5;

    .line 196
    const-string v0, "__unspecified__"

    iput-object v0, p0, Ls3;->H:Ljava/lang/String;

    .line 197
    iput-object v0, p0, Ls3;->I:Ljava/lang/String;

    .line 198
    iput-object v0, p0, Ls3;->J:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lt3;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Ls3;->w:Z

    .line 6
    .line 7
    sget-object v0, Le4;->c:Le4;

    .line 8
    .line 9
    iput-object v0, p0, Ls3;->x:Le4;

    .line 10
    .line 11
    new-instance v0, Ll4;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Ls3;->C:Lz3;

    .line 17
    .line 18
    iput-object v0, p0, Ls3;->D:Ld4;

    .line 19
    .line 20
    new-instance v0, Lm4;

    .line 21
    .line 22
    const/4 v1, 0x0

    .line 23
    invoke-direct {v0, v1}, Lm4;-><init>(Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    iput-object v0, p0, Ls3;->E:Lb4;

    .line 27
    .line 28
    sget-object v0, Lt5;->a:Lt5;

    .line 29
    .line 30
    iput-object v0, p0, Ls3;->F:Lt5;

    .line 31
    .line 32
    const-string v0, "__unspecified__"

    .line 33
    .line 34
    iput-object v0, p0, Ls3;->H:Ljava/lang/String;

    .line 35
    .line 36
    iput-object v0, p0, Ls3;->I:Ljava/lang/String;

    .line 37
    .line 38
    iput-object v0, p0, Ls3;->J:Ljava/lang/String;

    .line 39
    .line 40
    iget-object v0, p1, Lt3;->l:Ljava/lang/Object;

    .line 41
    .line 42
    iput-object v0, p0, Ls3;->a:Ljava/lang/Object;

    .line 43
    .line 44
    iget-object v0, p1, Lt3;->K:Lr5;

    .line 45
    .line 46
    iput-object v0, p0, Ls3;->b:Lr5;

    .line 47
    .line 48
    iget-object v0, p1, Lt3;->f:[Ljava/lang/String;

    .line 49
    .line 50
    iput-object v0, p0, Ls3;->c:[Ljava/lang/String;

    .line 51
    .line 52
    iget-object v0, p1, Lt3;->g:Ljava/lang/String;

    .line 53
    .line 54
    iput-object v0, p0, Ls3;->d:Ljava/lang/String;

    .line 55
    .line 56
    iget-boolean v0, p1, Lt3;->m:Z

    .line 57
    .line 58
    iput-boolean v0, p0, Ls3;->e:Z

    .line 59
    .line 60
    iget-boolean v0, p1, Lt3;->n:Z

    .line 61
    .line 62
    iput-boolean v0, p0, Ls3;->f:Z

    .line 63
    .line 64
    iget-boolean v0, p1, Lt3;->o:Z

    .line 65
    .line 66
    iput-boolean v0, p0, Ls3;->g:Z

    .line 67
    .line 68
    iget-boolean v0, p1, Lt3;->p:Z

    .line 69
    .line 70
    iput-boolean v0, p0, Ls3;->h:Z

    .line 71
    .line 72
    iget-object v0, p1, Lt3;->q:Ljava/lang/String;

    .line 73
    .line 74
    iput-object v0, p0, Ls3;->i:Ljava/lang/String;

    .line 75
    .line 76
    iget-object v0, p1, Lt3;->d:Ljava/lang/String;

    .line 77
    .line 78
    iput-object v0, p0, Ls3;->j:Ljava/lang/String;

    .line 79
    .line 80
    iget-boolean v0, p1, Lt3;->e:Z

    .line 81
    .line 82
    iput-boolean v0, p0, Ls3;->k:Z

    .line 83
    .line 84
    iget-object v0, p1, Lt3;->r:Ljava/lang/String;

    .line 85
    .line 86
    iput-object v0, p0, Ls3;->l:Ljava/lang/String;

    .line 87
    .line 88
    iget-object v0, p1, Lt3;->s:Ljava/lang/String;

    .line 89
    .line 90
    iput-object v0, p0, Ls3;->m:Ljava/lang/String;

    .line 91
    .line 92
    iget-boolean v0, p1, Lt3;->c:Z

    .line 93
    .line 94
    iput-boolean v0, p0, Ls3;->n:Z

    .line 95
    .line 96
    iget-boolean v0, p1, Lt3;->a:Z

    .line 97
    .line 98
    iput-boolean v0, p0, Ls3;->p:Z

    .line 99
    .line 100
    iget-object v0, p1, Lt3;->b:Lt3;

    .line 101
    .line 102
    iput-object v0, p0, Ls3;->o:Lt3;

    .line 103
    .line 104
    iget-object v0, p1, Lt3;->t:Lu4;

    .line 105
    .line 106
    iput-object v0, p0, Ls3;->s:Lu4;

    .line 107
    .line 108
    if-eqz v0, :cond_0

    .line 109
    .line 110
    iget-object v1, v0, Lu4;->a:Ljava/lang/Class;

    .line 111
    .line 112
    iput-object v1, p0, Ls3;->q:Ljava/lang/Class;

    .line 113
    .line 114
    iget-object v0, v0, Lu4;->b:[Ljava/lang/Class;

    .line 115
    .line 116
    iput-object v0, p0, Ls3;->r:[Ljava/lang/Class;

    .line 117
    .line 118
    :cond_0
    iget-object v0, p1, Lt3;->u:[Lj3;

    .line 119
    .line 120
    iput-object v0, p0, Ls3;->t:[Lj3;

    .line 121
    .line 122
    iget-object v0, p1, Lt3;->y:Ljava/lang/String;

    .line 123
    .line 124
    iput-object v0, p0, Ls3;->u:Ljava/lang/String;

    .line 125
    .line 126
    iget-object v0, p1, Lt3;->F:Lv4;

    .line 127
    .line 128
    iput-object v0, p0, Ls3;->G:Lv4;

    .line 129
    .line 130
    iget-object v0, p1, Lt3;->B:Ljava/lang/Object;

    .line 131
    .line 132
    iput-object v0, p0, Ls3;->v:Ljava/lang/Object;

    .line 133
    .line 134
    iget-object v0, p1, Lt3;->D:Le4;

    .line 135
    .line 136
    iput-object v0, p0, Ls3;->x:Le4;

    .line 137
    .line 138
    iget-boolean v0, p1, Lt3;->C:Z

    .line 139
    .line 140
    iput-boolean v0, p0, Ls3;->w:Z

    .line 141
    .line 142
    iget-object v0, p1, Lt3;->h:Lg3;

    .line 143
    .line 144
    iput-object v0, p0, Ls3;->y:Lg3;

    .line 145
    .line 146
    iget-object v0, p1, Lt3;->v:Ljava/lang/Iterable;

    .line 147
    .line 148
    iput-object v0, p0, Ls3;->z:Ljava/lang/Iterable;

    .line 149
    .line 150
    iget-object v0, p1, Lt3;->w:Ld5;

    .line 151
    .line 152
    iput-object v0, p0, Ls3;->A:Ld5;

    .line 153
    .line 154
    iget-object v0, p1, Lt3;->N:Ljava/lang/String;

    .line 155
    .line 156
    iput-object v0, p0, Ls3;->B:Ljava/lang/String;

    .line 157
    .line 158
    iget-object v0, p1, Lt3;->G:Lz3;

    .line 159
    .line 160
    iput-object v0, p0, Ls3;->C:Lz3;

    .line 161
    .line 162
    iget-object v0, p1, Lt3;->H:Ld4;

    .line 163
    .line 164
    iput-object v0, p0, Ls3;->D:Ld4;

    .line 165
    .line 166
    iget-object v0, p1, Lt3;->I:Lb4;

    .line 167
    .line 168
    iput-object v0, p0, Ls3;->E:Lb4;

    .line 169
    .line 170
    iget-object v0, p1, Lt3;->J:Lt5;

    .line 171
    .line 172
    iput-object v0, p0, Ls3;->F:Lt5;

    .line 173
    .line 174
    iget-object v0, p1, Lt3;->x:Ljava/lang/String;

    .line 175
    .line 176
    iput-object v0, p0, Ls3;->H:Ljava/lang/String;

    .line 177
    .line 178
    iget-object v0, p1, Lt3;->z:Ljava/lang/String;

    .line 179
    .line 180
    iput-object v0, p0, Ls3;->I:Ljava/lang/String;

    .line 181
    .line 182
    iget-object p1, p1, Lt3;->A:Ljava/lang/String;

    .line 183
    .line 184
    iput-object p1, p0, Ls3;->J:Ljava/lang/String;

    .line 185
    .line 186
    return-void
.end method

.method public constructor <init>(Lv4;)V
    .locals 3

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 200
    iput-boolean v0, p0, Ls3;->w:Z

    .line 201
    sget-object v1, Le4;->c:Le4;

    iput-object v1, p0, Ls3;->x:Le4;

    .line 202
    new-instance v1, Ll4;

    .line 203
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 204
    iput-object v1, p0, Ls3;->C:Lz3;

    .line 205
    iput-object v1, p0, Ls3;->D:Ld4;

    .line 206
    new-instance v1, Lm4;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lm4;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Ls3;->E:Lb4;

    .line 207
    sget-object v1, Lt5;->a:Lt5;

    iput-object v1, p0, Ls3;->F:Lt5;

    .line 208
    const-string v1, "__unspecified__"

    iput-object v1, p0, Ls3;->H:Ljava/lang/String;

    .line 209
    iput-object v1, p0, Ls3;->I:Ljava/lang/String;

    .line 210
    iput-object v1, p0, Ls3;->J:Ljava/lang/String;

    .line 211
    iput-object p1, p0, Ls3;->G:Lv4;

    .line 212
    iget-object v1, p1, Lv4;->a:Ljava/lang/reflect/AccessibleObject;

    .line 213
    iput-object v1, p0, Ls3;->a:Ljava/lang/Object;

    .line 214
    iget-object v1, p1, Lv4;->c:Lu4;

    .line 215
    iput-object v1, p0, Ls3;->s:Lu4;

    if-eqz v1, :cond_0

    .line 216
    iget-object v2, v1, Lu4;->a:Ljava/lang/Class;

    .line 217
    iput-object v2, p0, Ls3;->q:Ljava/lang/Class;

    .line 218
    iget-object v1, v1, Lu4;->b:[Ljava/lang/Class;

    .line 219
    iput-object v1, p0, Ls3;->r:[Ljava/lang/Class;

    .line 220
    :cond_0
    invoke-virtual {p1}, Lv4;->b()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ls3;->B:Ljava/lang/String;

    .line 221
    iget-object v1, p1, Lv4;->f:Lz3;

    .line 222
    iput-object v1, p0, Ls3;->C:Lz3;

    .line 223
    iget-object v1, p1, Lv4;->g:Ld4;

    .line 224
    iput-object v1, p0, Ls3;->D:Ld4;

    .line 225
    iget-object v1, p1, Lv4;->e:Lb4;

    .line 226
    iput-object v1, p0, Ls3;->E:Lb4;

    .line 227
    iget-object p1, p1, Lv4;->d:Le4;

    sget-object v1, Le4;->a:Le4;

    if-eq p1, v1, :cond_2

    sget-object v1, Le4;->b:Le4;

    if-ne p1, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 228
    :cond_2
    :goto_0
    iput-boolean v0, p0, Ls3;->w:Z

    .line 229
    const-class v0, Le4;

    .line 230
    invoke-virtual {v0, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 231
    check-cast p1, Le4;

    iput-object p1, p0, Ls3;->x:Le4;

    return-void
.end method

.method public static a(Ljava/lang/String;Lv4;)Ljava/lang/String;
    .locals 3

    .line 1
    invoke-static {p0}, Lz5;->f(Ljava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    iget-object p0, p1, Lv4;->b:Ljava/lang/String;

    .line 13
    .line 14
    iget-object v0, p1, Lv4;->c:Lu4;

    .line 15
    .line 16
    const-class v1, Ljava/util/Map;

    .line 17
    .line 18
    iget-object v2, v0, Lu4;->a:Ljava/lang/Class;

    .line 19
    .line 20
    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    const/4 v2, 0x0

    .line 25
    if-eqz v1, :cond_3

    .line 26
    .line 27
    invoke-virtual {v0}, Lu4;->d()Ljava/util/ArrayList;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    const/4 v0, 0x2

    .line 36
    if-lt p1, v0, :cond_2

    .line 37
    .line 38
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-eqz p1, :cond_2

    .line 43
    .line 44
    const/4 p1, 0x1

    .line 45
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    if-nez v0, :cond_1

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 53
    .line 54
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    check-cast v1, Lu4;

    .line 59
    .line 60
    iget-object v1, v1, Lu4;->a:Ljava/lang/Class;

    .line 61
    .line 62
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    const-string v1, "="

    .line 70
    .line 71
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    check-cast p0, Lu4;

    .line 79
    .line 80
    iget-object p0, p0, Lu4;->a:Ljava/lang/Class;

    .line 81
    .line 82
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    goto :goto_1

    .line 94
    :cond_2
    :goto_0
    const-string p0, "String=String"

    .line 95
    .line 96
    goto :goto_1

    .line 97
    :cond_3
    const/16 v0, 0x24

    .line 98
    .line 99
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    .line 100
    .line 101
    .line 102
    move-result v0

    .line 103
    if-ltz v0, :cond_4

    .line 104
    .line 105
    iget-object p1, p1, Lv4;->a:Ljava/lang/reflect/AccessibleObject;

    .line 106
    .line 107
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 108
    .line 109
    .line 110
    move-result-object p1

    .line 111
    const-class v1, Ljava/lang/reflect/Method;

    .line 112
    .line 113
    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    move-result p1

    .line 117
    if-eqz p1, :cond_4

    .line 118
    .line 119
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    :cond_4
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    .line 124
    .line 125
    const-string v0, "<"

    .line 126
    .line 127
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    const-string p0, ">"

    .line 134
    .line 135
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object p0

    .line 142
    return-object p0
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Ls3;->B:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method
