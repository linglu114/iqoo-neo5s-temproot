.class public final Lorg/lsposed/lspd/cli/CliCommand;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# annotations
.annotation runtime Lj2;
    description = {
        "Interactively debug LSPosed modules from a computer. Enable developer mode for full function."
    }
    footer = {
        "",
        "This CLI is intended for humans and AI agents debugging modules through ADB.",
        "It is not a stable control protocol. Everything may change without notice.",
        "Do not build apps or unattended integrations against it."
    }
    mixinStandardHelpOptions = true
    name = "lspctl"
    scope = .enum Lt5;->b:Lt5;
    subcommands = {
        Lorg/lsposed/lspd/cli/CliCommand$Status;,
        Lorg/lsposed/lspd/cli/CliCommand$Stop;,
        Lorg/lsposed/lspd/cli/CliCommand$Module;,
        Lorg/lsposed/lspd/cli/CliCommand$Scope;,
        Lorg/lsposed/lspd/cli/CliCommand$HookDebug;
    }
    synopsisSubcommandLabel = "COMMAND"
    versionProvider = Lorg/lsposed/lspd/cli/CliCommand$VersionProvider;
.end annotation


# instance fields
.field public json:Z
    .annotation runtime Lg5;
        description = {
            "Print JSON for the current interactive session."
        }
        names = {
            "--json"
        }
        scope = .enum Lt5;->b:Lt5;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static parse([Ljava/lang/String;Z)Lorg/lsposed/lspd/cli/CliCommand$Parsed;
    .locals 20

    .line 1
    move-object/from16 v3, p0

    .line 2
    .line 3
    new-instance v7, Lorg/lsposed/lspd/cli/CliCommand;

    .line 4
    .line 5
    invoke-direct {v7}, Lorg/lsposed/lspd/cli/CliCommand;-><init>()V

    .line 6
    .line 7
    .line 8
    new-instance v0, Lz5;

    .line 9
    .line 10
    invoke-direct {v0, v7}, Lz5;-><init>(Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    if-nez p1, :cond_0

    .line 14
    .line 15
    invoke-static {v0}, Lorg/lsposed/lspd/cli/CliCommand;->removeDeveloperCommands(Lz5;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    iget-object v1, v0, Lz5;->a:Lw3;

    .line 19
    .line 20
    iget-object v1, v1, Lw3;->o:Lp4;

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    iput-boolean v2, v1, Lp4;->a:Z

    .line 24
    .line 25
    invoke-virtual {v0}, Lz5;->q()V

    .line 26
    .line 27
    .line 28
    iget-object v0, v0, Lz5;->b:Ln3;

    .line 29
    .line 30
    iget-object v1, v0, Ln3;->g:Lz5;

    .line 31
    .line 32
    const-string v4, "argument array"

    .line 33
    .line 34
    invoke-static {v3, v4}, Lc5;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    invoke-static {}, Lz5;->s()Ln5;

    .line 38
    .line 39
    .line 40
    move-result-object v4

    .line 41
    invoke-virtual {v4}, Ln5;->c()Z

    .line 42
    .line 43
    .line 44
    move-result v5

    .line 45
    const/4 v6, 0x3

    .line 46
    if-eqz v5, :cond_1

    .line 47
    .line 48
    const-string v5, "java.version"

    .line 49
    .line 50
    invoke-static {v5}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v5

    .line 54
    const-string v8, "java.vendor"

    .line 55
    .line 56
    invoke-static {v8}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v8

    .line 60
    const-string v9, "java.vm.name"

    .line 61
    .line 62
    invoke-static {v9}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v9

    .line 66
    const-string v10, "java.vm.version"

    .line 67
    .line 68
    invoke-static {v10}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v10

    .line 72
    const-string v11, "os.name"

    .line 73
    .line 74
    invoke-static {v11}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v11

    .line 78
    const-string v12, "os.version"

    .line 79
    .line 80
    invoke-static {v12}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v12

    .line 84
    const-string v13, "os.arch"

    .line 85
    .line 86
    invoke-static {v13}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v13

    .line 90
    new-instance v14, Ljava/lang/StringBuilder;

    .line 91
    .line 92
    const-string v15, "4.7.7, JVM: "

    .line 93
    .line 94
    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    const-string v5, " ("

    .line 101
    .line 102
    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    const-string v5, " "

    .line 109
    .line 110
    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    const-string v8, "), OS: "

    .line 123
    .line 124
    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    .line 138
    .line 139
    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v5

    .line 146
    filled-new-array {v5}, [Ljava/lang/Object;

    .line 147
    .line 148
    .line 149
    move-result-object v5

    .line 150
    const-string v8, "Picocli version: %s"

    .line 151
    .line 152
    invoke-static {v6, v4, v8, v5}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 153
    .line 154
    .line 155
    :cond_1
    invoke-virtual {v4}, Ln5;->c()Z

    .line 156
    .line 157
    .line 158
    move-result v5

    .line 159
    if-eqz v5, :cond_2

    .line 160
    .line 161
    array-length v5, v3

    .line 162
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 163
    .line 164
    .line 165
    move-result-object v5

    .line 166
    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v8

    .line 170
    filled-new-array {v5, v8}, [Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    move-result-object v5

    .line 174
    const-string v8, "Parsing %d command line args %s"

    .line 175
    .line 176
    invoke-static {v6, v4, v8, v5}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 177
    .line 178
    .line 179
    :cond_2
    invoke-virtual {v4}, Ln5;->b()Z

    .line 180
    .line 181
    .line 182
    move-result v5

    .line 183
    const/4 v6, 0x4

    .line 184
    if-eqz v5, :cond_3

    .line 185
    .line 186
    iget-object v5, v1, Lz5;->a:Lw3;

    .line 187
    .line 188
    iget-object v5, v5, Lw3;->b:Lv3;

    .line 189
    .line 190
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 191
    .line 192
    .line 193
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 194
    .line 195
    iget-object v1, v1, Lz5;->a:Lw3;

    .line 196
    .line 197
    iget-object v1, v1, Lw3;->a:Lv3;

    .line 198
    .line 199
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 200
    .line 201
    .line 202
    invoke-virtual {v0}, Ln3;->n()Lp4;

    .line 203
    .line 204
    .line 205
    move-result-object v1

    .line 206
    filled-new-array {v5, v5, v1}, [Ljava/lang/Object;

    .line 207
    .line 208
    .line 209
    move-result-object v1

    .line 210
    const-string v5, "Parser configuration: optionsCaseInsensitive=%s, subcommandsCaseInsensitive=%s, %s"

    .line 211
    .line 212
    invoke-static {v6, v4, v5, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 213
    .line 214
    .line 215
    :cond_3
    invoke-virtual {v4}, Ln5;->b()Z

    .line 216
    .line 217
    .line 218
    move-result v1

    .line 219
    if-eqz v1, :cond_5

    .line 220
    .line 221
    sget-object v1, Lu2;->a:Lu2;

    .line 222
    .line 223
    invoke-virtual {v1}, Lu2;->a()Z

    .line 224
    .line 225
    .line 226
    move-result v1

    .line 227
    if-eqz v1, :cond_4

    .line 228
    .line 229
    const-string v1, "enabled"

    .line 230
    .line 231
    :goto_0
    move-object v8, v1

    .line 232
    goto :goto_1

    .line 233
    :cond_4
    const-string v1, "disabled"

    .line 234
    .line 235
    goto :goto_0

    .line 236
    :goto_1
    const-string v1, "picocli.ansi"

    .line 237
    .line 238
    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 239
    .line 240
    .line 241
    move-result-object v9

    .line 242
    invoke-static {}, Lu2;->d()Z

    .line 243
    .line 244
    .line 245
    move-result v1

    .line 246
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 247
    .line 248
    .line 249
    move-result-object v10

    .line 250
    const-string v1, "TERM"

    .line 251
    .line 252
    invoke-static {v1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    .line 253
    .line 254
    .line 255
    move-result-object v11

    .line 256
    const-string v1, "OSTYPE"

    .line 257
    .line 258
    invoke-static {v1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object v12

    .line 262
    invoke-static {}, Lu2;->e()Z

    .line 263
    .line 264
    .line 265
    move-result v1

    .line 266
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 267
    .line 268
    .line 269
    move-result-object v13

    .line 270
    invoke-static {}, Lu2;->b()Z

    .line 271
    .line 272
    .line 273
    move-result v1

    .line 274
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 275
    .line 276
    .line 277
    move-result-object v14

    .line 278
    const-string v1, "ANSICON"

    .line 279
    .line 280
    invoke-static {v1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    .line 281
    .line 282
    .line 283
    move-result-object v15

    .line 284
    const-string v1, "ConEmuANSI"

    .line 285
    .line 286
    invoke-static {v1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    .line 287
    .line 288
    .line 289
    move-result-object v16

    .line 290
    const-string v1, "NO_COLOR"

    .line 291
    .line 292
    invoke-static {v1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    .line 293
    .line 294
    .line 295
    move-result-object v17

    .line 296
    const-string v1, "CLICOLOR"

    .line 297
    .line 298
    invoke-static {v1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    .line 299
    .line 300
    .line 301
    move-result-object v18

    .line 302
    const-string v1, "CLICOLOR_FORCE"

    .line 303
    .line 304
    invoke-static {v1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    .line 305
    .line 306
    .line 307
    move-result-object v19

    .line 308
    filled-new-array/range {v8 .. v19}, [Ljava/lang/Object;

    .line 309
    .line 310
    .line 311
    move-result-object v1

    .line 312
    const-string v5, "(ANSI is %s by default: systemproperty[picocli.ansi]=%s, isatty=%s, TERM=%s, OSTYPE=%s, isWindows=%s, JansiConsoleInstalled=%s, ANSICON=%s, ConEmuANSI=%s, NO_COLOR=%s, CLICOLOR=%s, CLICOLOR_FORCE=%s)"

    .line 313
    .line 314
    invoke-static {v6, v4, v5, v1}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 315
    .line 316
    .line 317
    :cond_5
    new-instance v1, Ljava/util/ArrayList;

    .line 318
    .line 319
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 320
    .line 321
    .line 322
    array-length v4, v3

    .line 323
    :goto_2
    if-ge v2, v4, :cond_6

    .line 324
    .line 325
    aget-object v5, v3, v2

    .line 326
    .line 327
    new-instance v6, Ljava/util/LinkedHashSet;

    .line 328
    .line 329
    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    .line 330
    .line 331
    .line 332
    invoke-virtual {v0, v5, v1, v6}, Ln3;->a(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;)V

    .line 333
    .line 334
    .line 335
    add-int/lit8 v2, v2, 0x1

    .line 336
    .line 337
    goto :goto_2

    .line 338
    :cond_6
    new-instance v2, Ljava/util/Stack;

    .line 339
    .line 340
    invoke-direct {v2}, Ljava/util/Stack;-><init>()V

    .line 341
    .line 342
    .line 343
    invoke-static {v1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 344
    .line 345
    .line 346
    invoke-virtual {v2, v1}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    .line 347
    .line 348
    .line 349
    new-instance v1, Ljava/util/ArrayList;

    .line 350
    .line 351
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 352
    .line 353
    .line 354
    new-instance v4, Ljava/util/ArrayList;

    .line 355
    .line 356
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 357
    .line 358
    .line 359
    new-instance v5, Ljava/util/HashSet;

    .line 360
    .line 361
    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 362
    .line 363
    .line 364
    new-instance v6, Ljava/util/LinkedHashSet;

    .line 365
    .line 366
    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    .line 367
    .line 368
    .line 369
    invoke-virtual/range {v0 .. v6}, Ln3;->D(Ljava/util/ArrayList;Ljava/util/Stack;[Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/AbstractCollection;Ljava/util/LinkedHashSet;)V

    .line 370
    .line 371
    .line 372
    iget-object v0, v0, Ln3;->f:Lk5;

    .line 373
    .line 374
    if-nez v0, :cond_7

    .line 375
    .line 376
    const/4 v0, 0x0

    .line 377
    goto :goto_3

    .line 378
    :cond_7
    new-instance v1, Lo5;

    .line 379
    .line 380
    invoke-direct {v1, v0}, Lo5;-><init>(Lk5;)V

    .line 381
    .line 382
    .line 383
    move-object v0, v1

    .line 384
    :goto_3
    move-object v1, v0

    .line 385
    :goto_4
    invoke-virtual {v1}, Lo5;->b()Lo5;

    .line 386
    .line 387
    .line 388
    move-result-object v2

    .line 389
    if-eqz v2, :cond_8

    .line 390
    .line 391
    invoke-virtual {v1}, Lo5;->b()Lo5;

    .line 392
    .line 393
    .line 394
    move-result-object v1

    .line 395
    goto :goto_4

    .line 396
    :cond_8
    new-instance v2, Lorg/lsposed/lspd/cli/CliCommand$Parsed;

    .line 397
    .line 398
    iget-object v1, v1, Lo5;->a:Lw3;

    .line 399
    .line 400
    iget-object v3, v1, Lw3;->t:Lz5;

    .line 401
    .line 402
    iget-object v1, v1, Lw3;->s:Lx3;

    .line 403
    .line 404
    invoke-virtual {v1}, Lx3;->a()Ljava/lang/Object;

    .line 405
    .line 406
    .line 407
    move-result-object v1

    .line 408
    invoke-direct {v2, v7, v0, v3, v1}, Lorg/lsposed/lspd/cli/CliCommand$Parsed;-><init>(Lorg/lsposed/lspd/cli/CliCommand;Lo5;Lz5;Ljava/lang/Object;)V

    .line 409
    .line 410
    .line 411
    return-object v2
.end method

.method private static removeDeveloperCommands(Lz5;)V
    .locals 12

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    new-instance v1, Lv3;

    .line 7
    .line 8
    iget-object v2, p0, Lz5;->a:Lw3;

    .line 9
    .line 10
    iget-object v2, v2, Lw3;->a:Lv3;

    .line 11
    .line 12
    invoke-direct {v1, v2}, Lv3;-><init>(Lv3;)V

    .line 13
    .line 14
    .line 15
    iget-object v1, v1, Lv3;->a:Ljava/util/LinkedHashMap;

    .line 16
    .line 17
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    const/4 v2, 0x0

    .line 29
    move v3, v2

    .line 30
    :cond_0
    :goto_0
    if-ge v3, v1, :cond_2

    .line 31
    .line 32
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    add-int/lit8 v3, v3, 0x1

    .line 37
    .line 38
    check-cast v4, Lz5;

    .line 39
    .line 40
    invoke-static {v4}, Lorg/lsposed/lspd/cli/CliCommand;->removeDeveloperCommands(Lz5;)V

    .line 41
    .line 42
    .line 43
    iget-object v5, v4, Lz5;->a:Lw3;

    .line 44
    .line 45
    iget-object v5, v5, Lw3;->s:Lx3;

    .line 46
    .line 47
    invoke-virtual {v5}, Lx3;->a()Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v5

    .line 51
    instance-of v5, v5, Lorg/lsposed/lspd/cli/CliCommand$Public;

    .line 52
    .line 53
    if-nez v5, :cond_0

    .line 54
    .line 55
    iget-object v5, p0, Lz5;->a:Lw3;

    .line 56
    .line 57
    iget-object v4, v4, Lz5;->a:Lw3;

    .line 58
    .line 59
    invoke-virtual {v4}, Lw3;->u()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v4

    .line 63
    iget-object v6, v5, Lw3;->a:Lv3;

    .line 64
    .line 65
    iget-object v7, v5, Lw3;->o:Lp4;

    .line 66
    .line 67
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    new-instance v7, Ljava/util/TreeSet;

    .line 71
    .line 72
    invoke-direct {v7}, Ljava/util/TreeSet;-><init>()V

    .line 73
    .line 74
    .line 75
    iget-object v8, v6, Lv3;->a:Ljava/util/LinkedHashMap;

    .line 76
    .line 77
    invoke-virtual {v8, v4}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v8

    .line 81
    check-cast v8, Lz5;

    .line 82
    .line 83
    if-eqz v8, :cond_1

    .line 84
    .line 85
    invoke-virtual {v7, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    iget-object v9, v8, Lz5;->a:Lw3;

    .line 89
    .line 90
    invoke-virtual {v9}, Lw3;->u()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v9

    .line 94
    invoke-virtual {v6, v9}, Lv3;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    iget-object v9, v8, Lz5;->a:Lw3;

    .line 98
    .line 99
    invoke-virtual {v9}, Lw3;->u()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v9

    .line 103
    invoke-virtual {v7, v9}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    iget-object v8, v8, Lz5;->a:Lw3;

    .line 107
    .line 108
    invoke-virtual {v8}, Lw3;->j()[Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v8

    .line 112
    array-length v9, v8

    .line 113
    move v10, v2

    .line 114
    :goto_1
    if-ge v10, v9, :cond_1

    .line 115
    .line 116
    aget-object v11, v8, v10

    .line 117
    .line 118
    invoke-virtual {v6, v11}, Lv3;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v7, v11}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    add-int/lit8 v10, v10, 0x1

    .line 125
    .line 126
    goto :goto_1

    .line 127
    :cond_1
    invoke-static {}, Lz5;->s()Ln5;

    .line 128
    .line 129
    .line 130
    move-result-object v6

    .line 131
    invoke-virtual {v6}, Ln5;->b()Z

    .line 132
    .line 133
    .line 134
    move-result v8

    .line 135
    if-eqz v8, :cond_0

    .line 136
    .line 137
    invoke-virtual {v7}, Ljava/util/TreeSet;->size()I

    .line 138
    .line 139
    .line 140
    move-result v8

    .line 141
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 142
    .line 143
    .line 144
    move-result-object v8

    .line 145
    const-string v9, " "

    .line 146
    .line 147
    invoke-virtual {v5, v9}, Lw3;->v(Ljava/lang/String;)Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v5

    .line 151
    filled-new-array {v8, v7, v4, v5}, [Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    move-result-object v4

    .line 155
    const/4 v5, 0x4

    .line 156
    const-string v7, "Removed %d subcommand entries %s for key \'%s\' from \'%s\'"

    .line 157
    .line 158
    invoke-static {v5, v6, v7, v4}, Lh0;->b(ILn5;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 159
    .line 160
    .line 161
    goto/16 :goto_0

    .line 162
    .line 163
    :cond_2
    return-void
.end method
