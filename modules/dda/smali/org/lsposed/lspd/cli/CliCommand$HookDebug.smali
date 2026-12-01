.class public final Lorg/lsposed/lspd/cli/CliCommand$HookDebug;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# annotations
.annotation runtime Lj2;
    description = {
        "Inspect, configure, or dump hook debugging information."
    }
    name = "hook-debug"
    subcommands = {
        Lorg/lsposed/lspd/cli/CliCommand$HookDebugEnable;,
        Lorg/lsposed/lspd/cli/CliCommand$HookDebugDisable;,
        Lorg/lsposed/lspd/cli/CliCommand$HookDebugDump;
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
