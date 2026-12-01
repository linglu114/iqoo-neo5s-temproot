.class public final synthetic Lg7;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Lc3;

.field public final synthetic c:Lr0;


# direct methods
.method public synthetic constructor <init>(Lc3;Lr0;B)V
    .locals 0

    .line 1
    iput-byte p3, p0, Lg7;->a:B

    .line 2
    .line 3
    iput-object p1, p0, Lg7;->b:Lc3;

    .line 4
    .line 5
    iput-object p2, p0, Lg7;->c:Lr0;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 1
    iget-byte v0, p0, Lg7;->a:B

    .line 2
    .line 3
    iget-object v1, p0, Lg7;->c:Lr0;

    .line 4
    .line 5
    iget-object p0, p0, Lg7;->b:Lc3;

    .line 6
    .line 7
    check-cast p1, Landroid/util/Pair;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    :try_start_0
    iget-object p0, p0, Lc3;->d:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Landroid/content/pm/ActivityInfo;

    .line 15
    .line 16
    invoke-static {v1, p0}, Lk7;->s(Lr0;Landroid/content/pm/ActivityInfo;)Ljava/util/ArrayList;

    .line 17
    .line 18
    .line 19
    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 20
    goto :goto_0

    .line 21
    :catch_0
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 22
    .line 23
    :goto_0
    return-object p0

    .line 24
    :pswitch_0
    :try_start_1
    iget-object p0, p0, Lc3;->d:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p0, Landroid/content/pm/ActivityInfo;

    .line 27
    .line 28
    invoke-static {v1, p0}, Lk7;->s(Lr0;Landroid/content/pm/ActivityInfo;)Ljava/util/ArrayList;

    .line 29
    .line 30
    .line 31
    move-result-object p0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 32
    goto :goto_1

    .line 33
    :catch_1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 34
    .line 35
    :goto_1
    return-object p0

    .line 36
    nop

    .line 37
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
