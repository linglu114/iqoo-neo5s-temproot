.class public final Lq3;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public final a:Lz3;

.field public final b:Ld4;

.field public final c:Lb4;

.field public final d:Lu4;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Z

.field public h:Lr5;

.field public i:Z

.field public j:I

.field public final k:Ljava/util/ArrayList;

.field public final l:Ljava/util/ArrayList;

.field public final m:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lv4;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lq3;->g:Z

    .line 6
    .line 7
    const-string v1, "0..1"

    .line 8
    .line 9
    invoke-static {v1}, Lr5;->l(Ljava/lang/String;)Lr5;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    iput-object v1, p0, Lq3;->h:Lr5;

    .line 14
    .line 15
    iput-boolean v0, p0, Lq3;->i:Z

    .line 16
    .line 17
    const/4 v0, -0x1

    .line 18
    iput v0, p0, Lq3;->j:I

    .line 19
    .line 20
    new-instance v0, Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object v0, p0, Lq3;->k:Ljava/util/ArrayList;

    .line 26
    .line 27
    new-instance v0, Ljava/util/ArrayList;

    .line 28
    .line 29
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 30
    .line 31
    .line 32
    iput-object v0, p0, Lq3;->l:Ljava/util/ArrayList;

    .line 33
    .line 34
    new-instance v0, Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 37
    .line 38
    .line 39
    iput-object v0, p0, Lq3;->m:Ljava/util/ArrayList;

    .line 40
    .line 41
    new-instance v0, Ljava/util/ArrayList;

    .line 42
    .line 43
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 44
    .line 45
    .line 46
    iget-object v0, p1, Lv4;->c:Lu4;

    .line 47
    .line 48
    iput-object v0, p0, Lq3;->d:Lu4;

    .line 49
    .line 50
    iget-object v0, p1, Lv4;->f:Lz3;

    .line 51
    .line 52
    iput-object v0, p0, Lq3;->a:Lz3;

    .line 53
    .line 54
    iget-object v0, p1, Lv4;->g:Ld4;

    .line 55
    .line 56
    iput-object v0, p0, Lq3;->b:Ld4;

    .line 57
    .line 58
    iget-object p1, p1, Lv4;->e:Lb4;

    .line 59
    .line 60
    iput-object p1, p0, Lq3;->c:Lb4;

    .line 61
    .line 62
    return-void
.end method
