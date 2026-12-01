.class public interface abstract annotation Ld2;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Ld2;
        exclusive = true
        heading = "__no_heading__"
        headingKey = "__no_heading_key__"
        multiplicity = "0..1"
        order = -0x1
        validate = true
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# virtual methods
.method public abstract exclusive()Z
.end method

.method public abstract heading()Ljava/lang/String;
.end method

.method public abstract headingKey()Ljava/lang/String;
.end method

.method public abstract multiplicity()Ljava/lang/String;
.end method

.method public abstract order()I
.end method

.method public abstract validate()Z
.end method
