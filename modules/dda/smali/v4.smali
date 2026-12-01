.class public final Lv4;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final a:Ljava/lang/reflect/AccessibleObject;

.field public final b:Ljava/lang/String;

.field public final c:Lu4;

.field public final d:Le4;

.field public final e:Lb4;

.field public final f:Lz3;

.field public final g:Ld4;


# direct methods
.method public constructor <init>(Lb4;Ljava/lang/reflect/Field;)V
    .locals 2

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 225
    iput-object p2, p0, Lv4;->a:Ljava/lang/reflect/AccessibleObject;

    const/4 v0, 0x1

    .line 226
    invoke-virtual {p2, v0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 227
    invoke-virtual {p2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lv4;->b:Ljava/lang/String;

    .line 228
    invoke-virtual {p2}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lv4;->a(Ljava/lang/Class;Ljava/lang/reflect/Type;)Lu4;

    move-result-object v0

    iput-object v0, p0, Lv4;->c:Lu4;

    .line 229
    sget-object v0, Le4;->b:Le4;

    iput-object v0, p0, Lv4;->d:Le4;

    .line 230
    invoke-static {p1}, Lm4;->a(Lb4;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 231
    new-instance v0, Ly3;

    invoke-direct {v0, p1, p2}, Ly3;-><init>(Lb4;Ljava/lang/reflect/Field;)V

    .line 232
    iput-object v0, p0, Lv4;->f:Lz3;

    iput-object v0, p0, Lv4;->g:Ld4;

    .line 233
    iput-object p1, p0, Lv4;->e:Lb4;

    return-void

    .line 234
    :cond_0
    new-instance p0, Ll3;

    const-string p1, "Invalid picocli annotation on interface field"

    .line 235
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 236
    throw p0
.end method

.method public constructor <init>(Lk4;Lx3;)V
    .locals 2

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 238
    iput-object p2, p0, Lv4;->e:Lb4;

    .line 239
    iput-object p1, p0, Lv4;->a:Ljava/lang/reflect/AccessibleObject;

    const/4 p2, 0x1

    .line 240
    invoke-virtual {p1, p2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 241
    iget-object p2, p1, Lk4;->c:Ljava/lang/String;

    .line 242
    iput-object p2, p0, Lv4;->b:Ljava/lang/String;

    .line 243
    iget-object p2, p1, Lk4;->a:Ljava/lang/reflect/Method;

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    iget v1, p1, Lk4;->b:I

    aget-object v0, v0, v1

    .line 244
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getGenericParameterTypes()[Ljava/lang/reflect/Type;

    move-result-object p2

    aget-object p2, p2, v1

    .line 245
    invoke-virtual {p0, v0, p2}, Lv4;->a(Ljava/lang/Class;Ljava/lang/reflect/Type;)Lu4;

    move-result-object p2

    iput-object p2, p0, Lv4;->c:Lu4;

    .line 246
    new-instance p2, Ll4;

    .line 247
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 248
    iput-object p2, p0, Lv4;->f:Lz3;

    iput-object p2, p0, Lv4;->g:Ld4;

    .line 249
    invoke-virtual {p0, p1}, Lv4;->c(Ljava/lang/Object;)V

    .line 250
    sget-object p1, Le4;->b:Le4;

    iput-object p1, p0, Lv4;->d:Le4;

    return-void
.end method

.method public constructor <init>(Lw3;Lb4;Ljava/lang/reflect/Method;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lv4;->e:Lb4;

    .line 5
    .line 6
    iput-object p3, p0, Lv4;->a:Ljava/lang/reflect/AccessibleObject;

    .line 7
    .line 8
    const/4 v0, 0x1

    .line 9
    invoke-virtual {p3, v0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    const/4 v2, 0x0

    .line 21
    const/4 v3, 0x3

    .line 22
    if-le v1, v3, :cond_2

    .line 23
    .line 24
    const-string v1, "get"

    .line 25
    .line 26
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-nez v1, :cond_0

    .line 31
    .line 32
    const-string v1, "set"

    .line 33
    .line 34
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-eqz v1, :cond_2

    .line 39
    .line 40
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    if-nez v1, :cond_1

    .line 49
    .line 50
    goto :goto_1

    .line 51
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    aget-char v1, v0, v2

    .line 56
    .line 57
    invoke-static {v1}, Ljava/lang/Character;->toLowerCase(C)C

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    aput-char v1, v0, v2

    .line 62
    .line 63
    new-instance v1, Ljava/lang/String;

    .line 64
    .line 65
    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    .line 66
    .line 67
    .line 68
    :goto_0
    move-object v0, v1

    .line 69
    goto :goto_1

    .line 70
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    if-nez v1, :cond_3

    .line 75
    .line 76
    goto :goto_1

    .line 77
    :cond_3
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    aget-char v1, v0, v2

    .line 82
    .line 83
    invoke-static {v1}, Ljava/lang/Character;->toLowerCase(C)C

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    aput-char v1, v0, v2

    .line 88
    .line 89
    new-instance v1, Ljava/lang/String;

    .line 90
    .line 91
    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    .line 92
    .line 93
    .line 94
    goto :goto_0

    .line 95
    :goto_1
    iput-object v0, p0, Lv4;->b:Ljava/lang/String;

    .line 96
    .line 97
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    array-length v1, v0

    .line 102
    if-lez v1, :cond_4

    .line 103
    .line 104
    aget-object v0, v0, v2

    .line 105
    .line 106
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getGenericParameterTypes()[Ljava/lang/reflect/Type;

    .line 107
    .line 108
    .line 109
    move-result-object v1

    .line 110
    aget-object v1, v1, v2

    .line 111
    .line 112
    invoke-virtual {p0, v0, v1}, Lv4;->a(Ljava/lang/Class;Ljava/lang/reflect/Type;)Lu4;

    .line 113
    .line 114
    .line 115
    move-result-object v0

    .line 116
    iput-object v0, p0, Lv4;->c:Lu4;

    .line 117
    .line 118
    new-instance v0, Lj4;

    .line 119
    .line 120
    invoke-direct {v0, p1, p2, p3}, Lj4;-><init>(Lw3;Lb4;Ljava/lang/reflect/Method;)V

    .line 121
    .line 122
    .line 123
    iput-object v0, p0, Lv4;->f:Lz3;

    .line 124
    .line 125
    iput-object v0, p0, Lv4;->g:Ld4;

    .line 126
    .line 127
    sget-object p1, Le4;->c:Le4;

    .line 128
    .line 129
    iput-object p1, p0, Lv4;->d:Le4;

    .line 130
    .line 131
    return-void

    .line 132
    :cond_4
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    .line 137
    .line 138
    if-eq v0, v1, :cond_6

    .line 139
    .line 140
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    .line 141
    .line 142
    .line 143
    move-result-object v0

    .line 144
    const-class v1, Ljava/lang/Void;

    .line 145
    .line 146
    if-eq v0, v1, :cond_6

    .line 147
    .line 148
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    .line 149
    .line 150
    .line 151
    move-result-object v0

    .line 152
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getGenericReturnType()Ljava/lang/reflect/Type;

    .line 153
    .line 154
    .line 155
    move-result-object v1

    .line 156
    invoke-virtual {p0, v0, v1}, Lv4;->a(Ljava/lang/Class;Ljava/lang/reflect/Type;)Lu4;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    iput-object v0, p0, Lv4;->c:Lu4;

    .line 161
    .line 162
    invoke-static {p2}, Lm4;->a(Lb4;)Z

    .line 163
    .line 164
    .line 165
    move-result v0

    .line 166
    if-eqz v0, :cond_5

    .line 167
    .line 168
    :try_start_0
    invoke-interface {p2}, Lz3;->get()Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 172
    invoke-static {p1}, Ljava/lang/reflect/Proxy;->getInvocationHandler(Ljava/lang/Object;)Ljava/lang/reflect/InvocationHandler;

    .line 173
    .line 174
    .line 175
    move-result-object p1

    .line 176
    check-cast p1, Lr4;

    .line 177
    .line 178
    new-instance p2, Lq4;

    .line 179
    .line 180
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 181
    .line 182
    .line 183
    invoke-direct {p2, p1, p3}, Lq4;-><init>(Lr4;Ljava/lang/reflect/Method;)V

    .line 184
    .line 185
    .line 186
    iput-object p2, p0, Lv4;->f:Lz3;

    .line 187
    .line 188
    iput-object p2, p0, Lv4;->g:Ld4;

    .line 189
    .line 190
    invoke-virtual {p0, p3}, Lv4;->c(Ljava/lang/Object;)V

    .line 191
    .line 192
    .line 193
    goto :goto_2

    .line 194
    :catch_0
    move-exception p0

    .line 195
    new-instance p1, Ll3;

    .line 196
    .line 197
    const-string p2, "Could not get scope value"

    .line 198
    .line 199
    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 200
    .line 201
    .line 202
    throw p1

    .line 203
    :cond_5
    new-instance v0, Lj4;

    .line 204
    .line 205
    invoke-direct {v0, p1, p2, p3}, Lj4;-><init>(Lw3;Lb4;Ljava/lang/reflect/Method;)V

    .line 206
    .line 207
    .line 208
    iput-object v0, p0, Lv4;->f:Lz3;

    .line 209
    .line 210
    iput-object v0, p0, Lv4;->g:Ld4;

    .line 211
    .line 212
    :goto_2
    sget-object p1, Le4;->b:Le4;

    .line 213
    .line 214
    iput-object p1, p0, Lv4;->d:Le4;

    .line 215
    .line 216
    return-void

    .line 217
    :cond_6
    const-string p0, "Invalid method, must be either getter or setter: "

    .line 218
    .line 219
    invoke-static {p3, p0}, Lc;->k(Ljava/lang/Object;Ljava/lang/String;)V

    .line 220
    .line 221
    .line 222
    const/4 p0, 0x0

    .line 223
    throw p0
.end method

.method public static d(Ljava/lang/reflect/AccessibleObject;)Z
    .locals 1

    .line 1
    const-class v0, Lg5;

    .line 2
    .line 3
    invoke-interface {p0, v0}, Ljava/lang/reflect/AnnotatedElement;->isAnnotationPresent(Ljava/lang/Class;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_1

    .line 8
    .line 9
    const-class v0, Li5;

    .line 10
    .line 11
    invoke-interface {p0, v0}, Ljava/lang/reflect/AnnotatedElement;->isAnnotationPresent(Ljava/lang/Class;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_1

    .line 16
    .line 17
    const-class v0, Ld2;

    .line 18
    .line 19
    invoke-interface {p0, v0}, Ljava/lang/reflect/AnnotatedElement;->isAnnotationPresent(Ljava/lang/Class;)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-nez v0, :cond_1

    .line 24
    .line 25
    const-class v0, Lx5;

    .line 26
    .line 27
    invoke-interface {p0, v0}, Ljava/lang/reflect/AnnotatedElement;->isAnnotationPresent(Ljava/lang/Class;)Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-nez v0, :cond_1

    .line 32
    .line 33
    const-class v0, Lp3;

    .line 34
    .line 35
    invoke-interface {p0, v0}, Ljava/lang/reflect/AnnotatedElement;->isAnnotationPresent(Ljava/lang/Class;)Z

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    if-nez v0, :cond_1

    .line 40
    .line 41
    const-class v0, Lv5;

    .line 42
    .line 43
    invoke-interface {p0, v0}, Ljava/lang/reflect/AnnotatedElement;->isAnnotationPresent(Ljava/lang/Class;)Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-nez v0, :cond_1

    .line 48
    .line 49
    const-class v0, Lj5;

    .line 50
    .line 51
    invoke-interface {p0, v0}, Ljava/lang/reflect/AnnotatedElement;->isAnnotationPresent(Ljava/lang/Class;)Z

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    if-eqz p0, :cond_0

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_0
    const/4 p0, 0x0

    .line 59
    return p0

    .line 60
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 61
    return p0
.end method


# virtual methods
.method public final a(Ljava/lang/Class;Ljava/lang/reflect/Type;)Lu4;
    .locals 11

    .line 1
    invoke-virtual {p0}, Lv4;->f()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-class v1, Lg5;

    .line 6
    .line 7
    iget-object v2, p0, Lv4;->a:Ljava/lang/reflect/AccessibleObject;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-virtual {v2, v1}, Ljava/lang/reflect/AccessibleObject;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Lg5;

    .line 16
    .line 17
    invoke-interface {v0}, Lg5;->arity()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-static {v0}, Lr5;->l(Ljava/lang/String;)Lr5;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const/4 v0, 0x0

    .line 27
    :goto_0
    invoke-virtual {p0}, Lv4;->g()Z

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    const-class v4, Li5;

    .line 32
    .line 33
    if-eqz v3, :cond_1

    .line 34
    .line 35
    invoke-virtual {v2, v4}, Ljava/lang/reflect/AccessibleObject;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    check-cast v0, Li5;

    .line 40
    .line 41
    invoke-interface {v0}, Li5;->arity()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-static {v0}, Lr5;->l(Ljava/lang/String;)Lr5;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    :cond_1
    if-eqz v0, :cond_3

    .line 50
    .line 51
    iget-boolean v3, v0, Lr5;->d:Z

    .line 52
    .line 53
    if-eqz v3, :cond_2

    .line 54
    .line 55
    goto :goto_2

    .line 56
    :cond_2
    :goto_1
    move-object v8, v0

    .line 57
    goto :goto_5

    .line 58
    :cond_3
    :goto_2
    invoke-virtual {p0}, Lv4;->f()Z

    .line 59
    .line 60
    .line 61
    move-result v0

    .line 62
    const-string v3, "1"

    .line 63
    .line 64
    if-eqz v0, :cond_6

    .line 65
    .line 66
    if-eqz p1, :cond_5

    .line 67
    .line 68
    invoke-static {p1}, Lz5;->h(Ljava/lang/Class;)Z

    .line 69
    .line 70
    .line 71
    move-result v0

    .line 72
    if-eqz v0, :cond_4

    .line 73
    .line 74
    goto :goto_3

    .line 75
    :cond_4
    invoke-static {v3}, Lr5;->l(Ljava/lang/String;)Lr5;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    goto :goto_4

    .line 80
    :cond_5
    :goto_3
    const-string v0, "0"

    .line 81
    .line 82
    invoke-static {v0}, Lr5;->l(Ljava/lang/String;)Lr5;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    goto :goto_4

    .line 87
    :cond_6
    invoke-static {v3}, Lr5;->l(Ljava/lang/String;)Lr5;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    :goto_4
    invoke-virtual {v0}, Lr5;->k()Lr5;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    goto :goto_1

    .line 96
    :goto_5
    invoke-virtual {p0}, Lv4;->f()Z

    .line 97
    .line 98
    .line 99
    move-result v0

    .line 100
    if-eqz v0, :cond_7

    .line 101
    .line 102
    invoke-virtual {v2, v1}, Ljava/lang/reflect/AccessibleObject;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    check-cast v0, Lg5;

    .line 107
    .line 108
    invoke-interface {v0}, Lg5;->type()[Ljava/lang/Class;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    :goto_6
    move-object v6, v0

    .line 113
    goto :goto_7

    .line 114
    :cond_7
    invoke-virtual {p0}, Lv4;->g()Z

    .line 115
    .line 116
    .line 117
    move-result v0

    .line 118
    if-eqz v0, :cond_8

    .line 119
    .line 120
    invoke-virtual {v2, v4}, Ljava/lang/reflect/AccessibleObject;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    .line 121
    .line 122
    .line 123
    move-result-object v0

    .line 124
    check-cast v0, Li5;

    .line 125
    .line 126
    invoke-interface {v0}, Li5;->type()[Ljava/lang/Class;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    goto :goto_6

    .line 131
    :cond_8
    const/4 v0, 0x0

    .line 132
    new-array v0, v0, [Ljava/lang/Class;

    .line 133
    .line 134
    goto :goto_6

    .line 135
    :goto_7
    invoke-virtual {p0}, Lv4;->f()Z

    .line 136
    .line 137
    .line 138
    move-result v0

    .line 139
    if-eqz v0, :cond_9

    .line 140
    .line 141
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 142
    .line 143
    :goto_8
    move-object v9, v0

    .line 144
    goto :goto_9

    .line 145
    :cond_9
    const-class v0, Ljava/lang/String;

    .line 146
    .line 147
    goto :goto_8

    .line 148
    :goto_9
    invoke-virtual {p0}, Lv4;->e()Z

    .line 149
    .line 150
    .line 151
    move-result v10

    .line 152
    move-object v5, p1

    .line 153
    move-object v7, p2

    .line 154
    invoke-static/range {v5 .. v10}, Lu4;->a(Ljava/lang/Class;[Ljava/lang/Class;Ljava/lang/reflect/Type;Lr5;Ljava/lang/Class;Z)Lu4;

    .line 155
    .line 156
    .line 157
    move-result-object p0

    .line 158
    return-object p0
.end method

.method public final b()Ljava/lang/String;
    .locals 8

    .line 1
    const-class v0, Lp3;

    .line 2
    .line 3
    iget-object p0, p0, Lv4;->a:Ljava/lang/reflect/AccessibleObject;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Ljava/lang/reflect/AccessibleObject;->isAnnotationPresent(Ljava/lang/Class;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const-string v1, "java.lang."

    .line 10
    .line 11
    const-string v2, "public "

    .line 12
    .line 13
    const-string v3, "protected "

    .line 14
    .line 15
    const-string v4, ""

    .line 16
    .line 17
    const-string v5, "private "

    .line 18
    .line 19
    if-eqz v0, :cond_2

    .line 20
    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    .line 22
    .line 23
    const-string v6, "mixin from member "

    .line 24
    .line 25
    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    instance-of v6, p0, Ljava/lang/reflect/Field;

    .line 29
    .line 30
    if-eqz v6, :cond_0

    .line 31
    .line 32
    check-cast p0, Ljava/lang/reflect/Field;

    .line 33
    .line 34
    invoke-virtual {p0}, Ljava/lang/reflect/Field;->toGenericString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    goto :goto_0

    .line 39
    :cond_0
    instance-of v6, p0, Ljava/lang/reflect/Method;

    .line 40
    .line 41
    if-eqz v6, :cond_1

    .line 42
    .line 43
    check-cast p0, Ljava/lang/reflect/Method;

    .line 44
    .line 45
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->toGenericString()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    goto :goto_0

    .line 50
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    invoke-virtual {p0, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    invoke-virtual {p0, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    return-object p0

    .line 78
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    .line 79
    .line 80
    instance-of v6, p0, Ljava/lang/reflect/Field;

    .line 81
    .line 82
    if-eqz v6, :cond_3

    .line 83
    .line 84
    const-string v6, "field "

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_3
    instance-of v6, p0, Ljava/lang/reflect/Method;

    .line 88
    .line 89
    if-eqz v6, :cond_4

    .line 90
    .line 91
    const-string v6, "method "

    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    .line 96
    .line 97
    move-result-object v6

    .line 98
    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v6

    .line 102
    const-string v7, " "

    .line 103
    .line 104
    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v6

    .line 108
    :goto_1
    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    instance-of v6, p0, Ljava/lang/reflect/Field;

    .line 112
    .line 113
    if-eqz v6, :cond_5

    .line 114
    .line 115
    check-cast p0, Ljava/lang/reflect/Field;

    .line 116
    .line 117
    invoke-virtual {p0}, Ljava/lang/reflect/Field;->toGenericString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p0

    .line 121
    goto :goto_2

    .line 122
    :cond_5
    instance-of v6, p0, Ljava/lang/reflect/Method;

    .line 123
    .line 124
    if-eqz v6, :cond_6

    .line 125
    .line 126
    check-cast p0, Ljava/lang/reflect/Method;

    .line 127
    .line 128
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->toGenericString()Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    goto :goto_2

    .line 133
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    :goto_2
    invoke-virtual {p0, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    invoke-virtual {p0, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object p0

    .line 153
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    .line 155
    .line 156
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    return-object p0
.end method

.method public final c(Ljava/lang/Object;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lv4;->c:Lu4;

    .line 2
    .line 3
    iget-object v0, v0, Lu4;->a:Ljava/lang/Class;

    .line 4
    .line 5
    :try_start_0
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 6
    .line 7
    iget-object p0, p0, Lv4;->g:Ld4;

    .line 8
    .line 9
    if-ne v0, v1, :cond_0

    .line 10
    .line 11
    :try_start_1
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 12
    .line 13
    invoke-interface {p0, v0}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :catch_0
    move-exception p0

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 20
    .line 21
    const/4 v2, 0x0

    .line 22
    if-ne v0, v1, :cond_1

    .line 23
    .line 24
    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-interface {p0, v0}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :cond_1
    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    .line 33
    .line 34
    if-ne v0, v1, :cond_2

    .line 35
    .line 36
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    invoke-interface {p0, v0}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :cond_2
    sget-object v1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    .line 45
    .line 46
    if-ne v0, v1, :cond_3

    .line 47
    .line 48
    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    invoke-interface {p0, v0}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :cond_3
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 57
    .line 58
    if-ne v0, v1, :cond_4

    .line 59
    .line 60
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    invoke-interface {p0, v0}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    return-void

    .line 68
    :cond_4
    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 69
    .line 70
    if-ne v0, v1, :cond_5

    .line 71
    .line 72
    const-wide/16 v0, 0x0

    .line 73
    .line 74
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    invoke-interface {p0, v0}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    return-void

    .line 82
    :cond_5
    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 83
    .line 84
    if-ne v0, v1, :cond_6

    .line 85
    .line 86
    const/4 v0, 0x0

    .line 87
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    invoke-interface {p0, v0}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    return-void

    .line 95
    :cond_6
    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    .line 96
    .line 97
    if-ne v0, v1, :cond_7

    .line 98
    .line 99
    const-wide/16 v0, 0x0

    .line 100
    .line 101
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    invoke-interface {p0, v0}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    return-void

    .line 109
    :cond_7
    const/4 v0, 0x0

    .line 110
    invoke-interface {p0, v0}, Ld4;->set(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 111
    .line 112
    .line 113
    return-void

    .line 114
    :goto_0
    new-instance v0, Ll3;

    .line 115
    .line 116
    new-instance v1, Ljava/lang/StringBuilder;

    .line 117
    .line 118
    const-string v2, "Could not set initial value for "

    .line 119
    .line 120
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    const-string p1, ": "

    .line 127
    .line 128
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object p1

    .line 135
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object p1

    .line 142
    invoke-direct {v0, p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 143
    .line 144
    .line 145
    throw v0
.end method

.method public final e()Z
    .locals 2

    .line 1
    invoke-virtual {p0}, Lv4;->f()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Lv4;->a:Ljava/lang/reflect/AccessibleObject;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    const-class v0, Lg5;

    .line 10
    .line 11
    invoke-virtual {v1, v0}, Ljava/lang/reflect/AccessibleObject;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Lg5;

    .line 16
    .line 17
    invoke-interface {v0}, Lg5;->interactive()Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-nez v0, :cond_1

    .line 22
    .line 23
    :cond_0
    invoke-virtual {p0}, Lv4;->g()Z

    .line 24
    .line 25
    .line 26
    move-result p0

    .line 27
    if-eqz p0, :cond_2

    .line 28
    .line 29
    const-class p0, Li5;

    .line 30
    .line 31
    invoke-virtual {v1, p0}, Ljava/lang/reflect/AccessibleObject;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    check-cast p0, Li5;

    .line 36
    .line 37
    invoke-interface {p0}, Li5;->interactive()Z

    .line 38
    .line 39
    .line 40
    move-result p0

    .line 41
    if-eqz p0, :cond_2

    .line 42
    .line 43
    :cond_1
    const/4 p0, 0x1

    .line 44
    return p0

    .line 45
    :cond_2
    const/4 p0, 0x0

    .line 46
    return p0
.end method

.method public final f()Z
    .locals 1

    .line 1
    const-class v0, Lg5;

    .line 2
    .line 3
    iget-object p0, p0, Lv4;->a:Ljava/lang/reflect/AccessibleObject;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Ljava/lang/reflect/AccessibleObject;->isAnnotationPresent(Ljava/lang/Class;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final g()Z
    .locals 1

    .line 1
    const-class v0, Li5;

    .line 2
    .line 3
    iget-object p0, p0, Lv4;->a:Ljava/lang/reflect/AccessibleObject;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Ljava/lang/reflect/AccessibleObject;->isAnnotationPresent(Ljava/lang/Class;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lv4;->a:Ljava/lang/reflect/AccessibleObject;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method
