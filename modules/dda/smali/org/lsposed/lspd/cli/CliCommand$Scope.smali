.class public final Lorg/lsposed/lspd/cli/CliCommand$Scope;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# annotations
.annotation runtime Lj2;
    description = {
        "Inspect or change Xposed module scopes."
    }
    name = "scope"
    subcommands = {
        Lorg/lsposed/lspd/cli/CliCommand$ScopeList;,
        Lorg/lsposed/lspd/cli/CliCommand$ScopeAdd;,
        Lorg/lsposed/lspd/cli/CliCommand$ScopeRemove;,
        Lorg/lsposed/lspd/cli/CliCommand$ScopeSet;,
        Lorg/lsposed/lspd/cli/CliCommand$ScopeClear;
    }
.end annotation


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
