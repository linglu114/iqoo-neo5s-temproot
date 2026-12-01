.class public final Ly4;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:[Ljava/lang/String;

.field public final synthetic b:Ln5;

.field public final synthetic c:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>([Ljava/lang/String;Ln5;Ljava/util/concurrent/atomic/AtomicInteger;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ly4;->a:[Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Ly4;->b:Ln5;

    .line 7
    .line 8
    iput-object p3, p0, Ly4;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 1
    iget-object v0, p0, Ly4;->b:Ln5;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    const/4 v2, 0x0

    .line 5
    :try_start_0
    new-instance v3, Ljava/lang/ProcessBuilder;

    .line 6
    .line 7
    iget-object v4, p0, Ly4;->a:[Ljava/lang/String;

    .line 8
    .line 9
    invoke-direct {v3, v4}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    const-string v4, "getTerminalWidth() executing command %s"

    .line 13
    .line 14
    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->command()Ljava/util/List;

    .line 15
    .line 16
    .line 17
    move-result-object v5

    .line 18
    filled-new-array {v5}, [Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v5

    .line 22
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    invoke-static {v1, v0, v4, v5}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    const-string v4, "java.lang.ProcessBuilder$Redirect"

    .line 29
    .line 30
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    const-string v5, "INHERIT"

    .line 35
    .line 36
    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 37
    .line 38
    .line 39
    move-result-object v5

    .line 40
    invoke-virtual {v5, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v5

    .line 44
    const-class v6, Ljava/lang/ProcessBuilder;

    .line 45
    .line 46
    const-string v7, "redirectError"

    .line 47
    .line 48
    filled-new-array {v4}, [Ljava/lang/Class;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    invoke-virtual {v6, v7, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    filled-new-array {v5}, [Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v5

    .line 60
    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    .line 64
    .line 65
    .line 66
    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 67
    :try_start_1
    new-instance v4, Ljava/io/BufferedReader;

    .line 68
    .line 69
    new-instance v5, Ljava/io/InputStreamReader;

    .line 70
    .line 71
    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    .line 72
    .line 73
    .line 74
    move-result-object v6

    .line 75
    invoke-direct {v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 76
    .line 77
    .line 78
    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 79
    .line 80
    .line 81
    :try_start_2
    const-string v2, ""

    .line 82
    .line 83
    :goto_0
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v5

    .line 87
    if-eqz v5, :cond_0

    .line 88
    .line 89
    new-instance v6, Ljava/lang/StringBuilder;

    .line 90
    .line 91
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    const-string v2, " "

    .line 98
    .line 99
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v2

    .line 109
    goto :goto_0

    .line 110
    :catchall_0
    move-exception p0

    .line 111
    :goto_1
    move-object v2, v3

    .line 112
    goto/16 :goto_5

    .line 113
    .line 114
    :catch_0
    move-exception p0

    .line 115
    :goto_2
    move-object v2, v3

    .line 116
    goto/16 :goto_4

    .line 117
    .line 118
    :cond_0
    const-string v5, "getTerminalWidth() parsing output: %s"

    .line 119
    .line 120
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object v6

    .line 124
    invoke-static {v1, v0, v5, v6}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    invoke-static {}, Lu2;->e()Z

    .line 128
    .line 129
    .line 130
    move-result v5

    .line 131
    const/16 v6, 0x20

    .line 132
    .line 133
    if-eqz v5, :cond_1

    .line 134
    .line 135
    invoke-static {}, Lu2;->c()Z

    .line 136
    .line 137
    .line 138
    move-result v5

    .line 139
    if-nez v5, :cond_1

    .line 140
    .line 141
    const-string v5, ".*?:\\s*(\\d+)\\D.*?:\\s*(\\d+)\\D.*"

    .line 142
    .line 143
    invoke-static {v5, v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    .line 144
    .line 145
    .line 146
    move-result-object v5

    .line 147
    goto :goto_3

    .line 148
    :cond_1
    const-string v5, "os.name"

    .line 149
    .line 150
    invoke-static {v5}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v5

    .line 154
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v5

    .line 158
    const-string v7, "mac"

    .line 159
    .line 160
    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 161
    .line 162
    .line 163
    move-result v5

    .line 164
    if-eqz v5, :cond_2

    .line 165
    .line 166
    const-string v5, "(\\s*)(\\d+)\\s*"

    .line 167
    .line 168
    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 169
    .line 170
    .line 171
    move-result-object v5

    .line 172
    goto :goto_3

    .line 173
    :cond_2
    const-string v5, ".*olumns(:)?\\s+(\\d+)\\D.*"

    .line 174
    .line 175
    invoke-static {v5, v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    .line 176
    .line 177
    .line 178
    move-result-object v5

    .line 179
    :goto_3
    invoke-virtual {v5, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 180
    .line 181
    .line 182
    move-result-object v2

    .line 183
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    .line 184
    .line 185
    .line 186
    move-result v5

    .line 187
    if-eqz v5, :cond_3

    .line 188
    .line 189
    iget-object p0, p0, Ly4;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 190
    .line 191
    const/4 v5, 0x2

    .line 192
    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v2

    .line 196
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 197
    .line 198
    .line 199
    move-result v2

    .line 200
    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 201
    .line 202
    .line 203
    :cond_3
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    .line 204
    .line 205
    .line 206
    invoke-static {v4}, Lz5;->d(Ljava/io/BufferedReader;)V

    .line 207
    .line 208
    .line 209
    return-void

    .line 210
    :catchall_1
    move-exception p0

    .line 211
    move-object v4, v2

    .line 212
    goto :goto_1

    .line 213
    :catch_1
    move-exception p0

    .line 214
    move-object v4, v2

    .line 215
    goto :goto_2

    .line 216
    :catchall_2
    move-exception p0

    .line 217
    move-object v4, v2

    .line 218
    goto :goto_5

    .line 219
    :catch_2
    move-exception p0

    .line 220
    move-object v4, v2

    .line 221
    :goto_4
    :try_start_3
    const-string v3, "getTerminalWidth() ERROR: %s"

    .line 222
    .line 223
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 224
    .line 225
    .line 226
    move-result-object p0

    .line 227
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 228
    .line 229
    .line 230
    invoke-static {v1, v0, v3, p0}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 231
    .line 232
    .line 233
    if-eqz v2, :cond_4

    .line 234
    .line 235
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    .line 236
    .line 237
    .line 238
    :cond_4
    invoke-static {v4}, Lz5;->d(Ljava/io/BufferedReader;)V

    .line 239
    .line 240
    .line 241
    return-void

    .line 242
    :catchall_3
    move-exception p0

    .line 243
    :goto_5
    if-eqz v2, :cond_5

    .line 244
    .line 245
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    .line 246
    .line 247
    .line 248
    :cond_5
    invoke-static {v4}, Lz5;->d(Ljava/io/BufferedReader;)V

    .line 249
    .line 250
    .line 251
    throw p0
.end method
