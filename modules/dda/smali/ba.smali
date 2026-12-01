.class public final synthetic Lba;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Landroid/content/pm/UserInfo;


# direct methods
.method public synthetic constructor <init>(Landroid/content/pm/UserInfo;B)V
    .locals 0

    .line 1
    iput-byte p2, p0, Lba;->a:B

    .line 2
    .line 3
    iput-object p1, p0, Lba;->b:Landroid/content/pm/UserInfo;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 3

    .line 1
    iget-byte v0, p0, Lba;->a:B

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    iget-object p0, p0, Lba;->b:Landroid/content/pm/UserInfo;

    .line 6
    .line 7
    check-cast p1, Landroid/content/pm/PackageInfo;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 13
    .line 14
    iget p0, p0, Landroid/content/pm/UserInfo;->id:I

    .line 15
    .line 16
    invoke-static {p1, p0}, Lf5;->l(Ljava/lang/String;I)Lea;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    sget-object p1, Lea;->b:Lea;

    .line 21
    .line 22
    if-eq p0, p1, :cond_0

    .line 23
    .line 24
    move v1, v2

    .line 25
    :cond_0
    return v1

    .line 26
    :pswitch_0
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 27
    .line 28
    if-eqz p1, :cond_1

    .line 29
    .line 30
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 31
    .line 32
    const v0, 0x186a0

    .line 33
    .line 34
    .line 35
    div-int/2addr p1, v0

    .line 36
    iget p0, p0, Landroid/content/pm/UserInfo;->id:I

    .line 37
    .line 38
    if-ne p1, p0, :cond_1

    .line 39
    .line 40
    move v1, v2

    .line 41
    :cond_1
    return v1

    .line 42
    nop

    .line 43
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
