.class public final Lorg/lsposed/lspd/cli/CliCommand$Module;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# annotations
.annotation runtime Lj2;
    description = {
        "Inspect or change Xposed modules."
    }
    name = "module"
    subcommands = {
        Lorg/lsposed/lspd/cli/CliCommand$ModuleList;,
        Lorg/lsposed/lspd/cli/CliCommand$ModuleShow;,
        Lorg/lsposed/lspd/cli/CliCommand$ModuleEnable;,
        Lorg/lsposed/lspd/cli/CliCommand$ModuleDisable;,
        Lorg/lsposed/lspd/cli/CliCommand$ModuleDisableAll;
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
