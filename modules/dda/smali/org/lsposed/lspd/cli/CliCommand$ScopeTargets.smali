.class public final Lorg/lsposed/lspd/cli/CliCommand$ScopeTargets;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field public modulePackageName:Ljava/lang/String;
    .annotation runtime Li5;
        index = "0"
        paramLabel = "MODULE"
    .end annotation
.end field

.field public targets:Ljava/util/List;
    .annotation runtime Li5;
        arity = "1..*"
        index = "1..*"
        paramLabel = "TARGET"
    .end annotation
.end field

.field public userId:I
    .annotation runtime Lg5;
        names = {
            "--user"
        }
        paramLabel = "ID"
        required = true
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/lsposed/lspd/cli/CliCommand$ScopeTargets;->targets:Ljava/util/List;

    .line 10
    .line 11
    return-void
.end method
