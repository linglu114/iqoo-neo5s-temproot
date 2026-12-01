.class public final synthetic Lq1;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic a:B


# direct methods
.method public synthetic constructor <init>(B)V
    .locals 0

    .line 1
    iput-byte p1, p0, Lq1;->a:B

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    iget-byte p0, p0, Lq1;->a:B

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-instance p0, Lta;

    .line 7
    .line 8
    check-cast p1, Ljava/lang/String;

    .line 9
    .line 10
    invoke-direct {p0, p1}, Lta;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    return-object p0

    .line 14
    :pswitch_0
    new-instance p0, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 15
    .line 16
    check-cast p1, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 17
    .line 18
    invoke-direct {p0, p1}, Lorg/lsposed/lspd/models/ModuleInfo;-><init>(Lorg/lsposed/lspd/models/ModuleInfo;)V

    .line 19
    .line 20
    .line 21
    return-object p0

    .line 22
    :pswitch_1
    check-cast p1, Ljava/lang/String;

    .line 23
    .line 24
    sget p0, Lb9;->e:I

    .line 25
    .line 26
    add-int/lit8 p1, p0, 0x1

    .line 27
    .line 28
    sput p1, Lb9;->e:I

    .line 29
    .line 30
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0

    .line 35
    :pswitch_2
    new-instance p0, Lz8;

    .line 36
    .line 37
    check-cast p1, Lt9;

    .line 38
    .line 39
    invoke-direct {p0, p1}, Lz8;-><init>(Lt9;)V

    .line 40
    .line 41
    .line 42
    return-object p0

    .line 43
    :pswitch_3
    check-cast p1, Lo8;

    .line 44
    .line 45
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    return-object p0

    .line 50
    :pswitch_4
    check-cast p1, Lh7;

    .line 51
    .line 52
    new-instance p0, Ljava/util/LinkedList;

    .line 53
    .line 54
    invoke-direct {p0}, Ljava/util/LinkedList;-><init>()V

    .line 55
    .line 56
    .line 57
    return-object p0

    .line 58
    :pswitch_5
    check-cast p1, Ljava/lang/Integer;

    .line 59
    .line 60
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    return-object p0

    .line 65
    :pswitch_6
    check-cast p1, Ljava/lang/String;

    .line 66
    .line 67
    new-instance p0, Ljava/util/HashMap;

    .line 68
    .line 69
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 70
    .line 71
    .line 72
    return-object p0

    .line 73
    :pswitch_7
    check-cast p1, Ljava/lang/Integer;

    .line 74
    .line 75
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    return-object p0

    .line 80
    :pswitch_8
    check-cast p1, Ljava/lang/Integer;

    .line 81
    .line 82
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    return-object p0

    .line 87
    :pswitch_9
    check-cast p1, Ljava/lang/String;

    .line 88
    .line 89
    new-instance p0, Ljava/util/HashMap;

    .line 90
    .line 91
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 92
    .line 93
    .line 94
    return-object p0

    .line 95
    :pswitch_a
    check-cast p1, Lr0;

    .line 96
    .line 97
    iget-object p0, p1, Lr0;->a:Ljava/lang/String;

    .line 98
    .line 99
    return-object p0

    .line 100
    :pswitch_b
    check-cast p1, Lorg/lsposed/lspd/models/ModuleInfo;

    .line 101
    .line 102
    iget-object p0, p1, Lorg/lsposed/lspd/models/ModuleInfo;->a:Ljava/lang/String;

    .line 103
    .line 104
    return-object p0

    .line 105
    :pswitch_data_0
    .packed-switch 0x0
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
