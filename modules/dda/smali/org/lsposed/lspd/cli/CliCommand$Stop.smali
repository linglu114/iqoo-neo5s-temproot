.class public final Lorg/lsposed/lspd/cli/CliCommand$Stop;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Lorg/lsposed/lspd/cli/CliCommand$Public;


# annotations
.annotation runtime Lj2;
    description = {
        "Stop the LSPosed daemon."
    }
    name = "stop"
.end annotation


# instance fields
.field public emulatedSoftReboot:Z
    .annotation runtime Lg5;
        description = {
            "Clean up modifications before emulated soft reboot."
        }
        names = {
            "--emulated-soft-reboot"
        }
    .end annotation
.end field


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
