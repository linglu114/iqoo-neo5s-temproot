.class public final synthetic Ll8;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic a:Lr6;


# direct methods
.method public synthetic constructor <init>(Lr6;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ll8;->a:Lr6;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final binderDied()V
    .locals 0

    .line 1
    iget-object p0, p0, Ll8;->a:Lr6;

    .line 2
    .line 3
    invoke-virtual {p0}, Lr6;->run()V

    .line 4
    .line 5
    .line 6
    return-void
.end method
