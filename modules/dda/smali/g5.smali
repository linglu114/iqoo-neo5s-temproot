.class public interface abstract annotation Lg5;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lg5;
        arity = ""
        completionCandidates = La5;
        converter = {}
        defaultValue = "__no_default_value__"
        description = {}
        descriptionKey = ""
        echo = false
        fallbackValue = ""
        help = false
        hidden = false
        hideParamSyntax = false
        interactive = false
        mapFallbackValue = "__unspecified__"
        negatable = false
        order = -0x1
        paramLabel = ""
        parameterConsumer = Lf5;
        preprocessor = Ld5;
        prompt = ""
        required = false
        scope = .enum Lt5;->a:Lt5;
        showDefaultValue = .enum Lg3;->c:Lg3;
        split = ""
        splitSynopsisLabel = ""
        type = {}
        usageHelp = false
        versionHelp = false
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# virtual methods
.method public abstract arity()Ljava/lang/String;
.end method

.method public abstract completionCandidates()Ljava/lang/Class;
.end method

.method public abstract converter()[Ljava/lang/Class;
.end method

.method public abstract defaultValue()Ljava/lang/String;
.end method

.method public abstract description()[Ljava/lang/String;
.end method

.method public abstract descriptionKey()Ljava/lang/String;
.end method

.method public abstract echo()Z
.end method

.method public abstract fallbackValue()Ljava/lang/String;
.end method

.method public abstract help()Z
.end method

.method public abstract hidden()Z
.end method

.method public abstract hideParamSyntax()Z
.end method

.method public abstract interactive()Z
.end method

.method public abstract mapFallbackValue()Ljava/lang/String;
.end method

.method public abstract names()[Ljava/lang/String;
.end method

.method public abstract negatable()Z
.end method

.method public abstract order()I
.end method

.method public abstract paramLabel()Ljava/lang/String;
.end method

.method public abstract parameterConsumer()Ljava/lang/Class;
.end method

.method public abstract preprocessor()Ljava/lang/Class;
.end method

.method public abstract prompt()Ljava/lang/String;
.end method

.method public abstract required()Z
.end method

.method public abstract scope()Lt5;
.end method

.method public abstract showDefaultValue()Lg3;
.end method

.method public abstract split()Ljava/lang/String;
.end method

.method public abstract splitSynopsisLabel()Ljava/lang/String;
.end method

.method public abstract type()[Ljava/lang/Class;
.end method

.method public abstract usageHelp()Z
.end method

.method public abstract versionHelp()Z
.end method
