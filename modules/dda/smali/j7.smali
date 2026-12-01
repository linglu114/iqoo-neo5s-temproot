.class public final synthetic Lj7;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Landroid/os/Parcelable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/os/Parcelable;B)V
    .locals 0

    .line 1
    iput-byte p3, p0, Lj7;->a:B

    .line 2
    .line 3
    iput-object p1, p0, Lj7;->b:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p2, p0, Lj7;->c:Landroid/os/Parcelable;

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
    iget-byte v0, p0, Lj7;->a:B

    .line 2
    .line 3
    iget-object v1, p0, Lj7;->c:Landroid/os/Parcelable;

    .line 4
    .line 5
    iget-object p0, p0, Lj7;->b:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p0, Li8;

    .line 11
    .line 12
    check-cast v1, Lt9;

    .line 13
    .line 14
    check-cast p1, Ljava/lang/String;

    .line 15
    .line 16
    new-instance p1, Lj8;

    .line 17
    .line 18
    invoke-direct {p1, p0, v1}, Lj8;-><init>(Li8;Lt9;)V

    .line 19
    .line 20
    .line 21
    return-object p1

    .line 22
    :pswitch_0
    check-cast p0, Lw2;

    .line 23
    .line 24
    check-cast v1, Lr0;

    .line 25
    .line 26
    check-cast p1, Landroid/util/Pair;

    .line 27
    .line 28
    :try_start_0
    iget-object p0, p0, Lw2;->g:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast p0, Landroid/content/pm/ActivityInfo;

    .line 31
    .line 32
    invoke-static {v1, p0}, Lk7;->s(Lr0;Landroid/content/pm/ActivityInfo;)Ljava/util/ArrayList;

    .line 33
    .line 34
    .line 35
    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 36
    goto :goto_0

    .line 37
    :catch_0
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 38
    .line 39
    :goto_0
    return-object p0

    .line 40
    nop

    .line 41
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
