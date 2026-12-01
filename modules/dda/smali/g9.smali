.class public final synthetic Lg9;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:Lk9;

.field public final synthetic b:J


# direct methods
.method public synthetic constructor <init>(Lk9;J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lg9;->a:Lk9;

    .line 5
    .line 6
    iput-wide p2, p0, Lg9;->b:J

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 1
    check-cast p1, Landroid/content/Intent;

    .line 2
    .line 3
    iget-object p1, p0, Lg9;->a:Lk9;

    .line 4
    .line 5
    iget-wide v0, p0, Lg9;->b:J

    .line 6
    .line 7
    invoke-virtual {p1, v0, v1}, Lk9;->c(J)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
