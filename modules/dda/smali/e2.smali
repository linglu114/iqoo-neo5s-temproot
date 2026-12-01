.class public final Le2;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# instance fields
.field private helpRequested:Z
    .annotation runtime Lg5;
        description = {
            "Show this help message and exit."
        }
        descriptionKey = "mixinStandardHelpOptions.help"
        names = {
            "${picocli.help.name.0:--h}",
            "${picocli.help.name.1:---help}"
        }
        usageHelp = true
    .end annotation
.end field

.field private versionRequested:Z
    .annotation runtime Lg5;
        description = {
            "Print version information and exit."
        }
        descriptionKey = "mixinStandardHelpOptions.version"
        names = {
            "${picocli.version.name.0:--V}",
            "${picocli.version.name.1:---version}"
        }
        versionHelp = true
    .end annotation
.end field
