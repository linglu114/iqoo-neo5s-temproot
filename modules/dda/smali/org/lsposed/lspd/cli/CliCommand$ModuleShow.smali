.class public final Lorg/lsposed/lspd/cli/CliCommand$ModuleShow;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Lorg/lsposed/lspd/cli/CliCommand$Action;


# annotations
.annotation runtime Lj2;
    description = {
        "Show details for an Xposed module."
    }
    name = "show"
.end annotation


# instance fields
.field public packageName:Ljava/lang/String;
    .annotation runtime Li5;
        index = "0"
        paramLabel = "PACKAGE"
    .end annotation
.end field

.field public userId:Ljava/lang/Integer;
    .annotation runtime Lg5;
        description = {
            "Show state for one Android user."
        }
        names = {
            "--user"
        }
        paramLabel = "ID"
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
