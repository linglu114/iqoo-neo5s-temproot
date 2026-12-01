.class public final Lorg/lsposed/lspd/cli/CliCommand$ScopeRemove;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Lorg/lsposed/lspd/cli/CliCommand$Action;


# annotations
.annotation runtime Lj2;
    description = {
        "Remove packages from a module\'s scope."
    }
    name = "remove"
.end annotation


# instance fields
.field public options:Lorg/lsposed/lspd/cli/CliCommand$ScopeTargets;
    .annotation runtime Lp3;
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
    new-instance v0, Lorg/lsposed/lspd/cli/CliCommand$ScopeTargets;

    .line 5
    .line 6
    invoke-direct {v0}, Lorg/lsposed/lspd/cli/CliCommand$ScopeTargets;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/lsposed/lspd/cli/CliCommand$ScopeRemove;->options:Lorg/lsposed/lspd/cli/CliCommand$ScopeTargets;

    .line 10
    .line 11
    return-void
.end method
