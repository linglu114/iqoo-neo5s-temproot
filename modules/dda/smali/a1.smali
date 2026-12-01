.class public interface abstract annotation La1;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation La1;
        cls = .enum Lc1;->c:Lc1;
        elementType = .enum Le1;->a:Le1;
        index = 0x0
        optional = false
        tagNumber = -0x1
        tagging = .enum Ld1;->a:Ld1;
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# virtual methods
.method public abstract cls()Lc1;
.end method

.method public abstract elementType()Le1;
.end method

.method public abstract index()I
.end method

.method public abstract optional()Z
.end method

.method public abstract tagNumber()I
.end method

.method public abstract tagging()Ld1;
.end method

.method public abstract type()Le1;
.end method
