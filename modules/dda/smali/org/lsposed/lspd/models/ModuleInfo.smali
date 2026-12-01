.class public Lorg/lsposed/lspd/models/ModuleInfo;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"

# interfaces
.implements Landroid/os/Parcelable;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public c:I

.field public final d:I

.field public final e:I

.field public final f:Z

.field public final g:Z

.field public final h:Landroid/util/SparseBooleanArray;

.field public i:Z

.field public j:Landroid/content/pm/PackageInfo;

.field public final k:Ljava/util/Set;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/util/Set;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lorg/lsposed/lspd/models/ModuleInfo;->a:Ljava/lang/String;

    .line 55
    iput-object p2, p0, Lorg/lsposed/lspd/models/ModuleInfo;->b:Ljava/lang/String;

    .line 56
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lorg/lsposed/lspd/models/ModuleInfo;->d:I

    .line 57
    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lorg/lsposed/lspd/models/ModuleInfo;->e:I

    .line 58
    invoke-virtual {p5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lorg/lsposed/lspd/models/ModuleInfo;->f:Z

    .line 59
    invoke-virtual {p6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lorg/lsposed/lspd/models/ModuleInfo;->g:Z

    .line 60
    new-instance p1, Landroid/util/SparseBooleanArray;

    invoke-direct {p1}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object p1, p0, Lorg/lsposed/lspd/models/ModuleInfo;->h:Landroid/util/SparseBooleanArray;

    .line 61
    iput-object p7, p0, Lorg/lsposed/lspd/models/ModuleInfo;->k:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lorg/lsposed/lspd/models/ModuleInfo;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lorg/lsposed/lspd/models/ModuleInfo;->a:Ljava/lang/String;

    .line 5
    .line 6
    iput-object v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->a:Ljava/lang/String;

    .line 7
    .line 8
    iget-object v0, p1, Lorg/lsposed/lspd/models/ModuleInfo;->b:Ljava/lang/String;

    .line 9
    .line 10
    iput-object v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->b:Ljava/lang/String;

    .line 11
    .line 12
    iget v0, p1, Lorg/lsposed/lspd/models/ModuleInfo;->c:I

    .line 13
    .line 14
    iput v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->c:I

    .line 15
    .line 16
    iget v0, p1, Lorg/lsposed/lspd/models/ModuleInfo;->d:I

    .line 17
    .line 18
    iput v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->d:I

    .line 19
    .line 20
    iget v0, p1, Lorg/lsposed/lspd/models/ModuleInfo;->e:I

    .line 21
    .line 22
    iput v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->e:I

    .line 23
    .line 24
    iget-boolean v0, p1, Lorg/lsposed/lspd/models/ModuleInfo;->f:Z

    .line 25
    .line 26
    iput-boolean v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->f:Z

    .line 27
    .line 28
    iget-boolean v0, p1, Lorg/lsposed/lspd/models/ModuleInfo;->g:Z

    .line 29
    .line 30
    iput-boolean v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->g:Z

    .line 31
    .line 32
    iget-object v0, p1, Lorg/lsposed/lspd/models/ModuleInfo;->k:Ljava/util/Set;

    .line 33
    .line 34
    iput-object v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->k:Ljava/util/Set;

    .line 35
    .line 36
    iget-object v0, p1, Lorg/lsposed/lspd/models/ModuleInfo;->j:Landroid/content/pm/PackageInfo;

    .line 37
    .line 38
    iput-object v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->j:Landroid/content/pm/PackageInfo;

    .line 39
    .line 40
    iget-object v0, p1, Lorg/lsposed/lspd/models/ModuleInfo;->h:Landroid/util/SparseBooleanArray;

    .line 41
    .line 42
    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->clone()Landroid/util/SparseBooleanArray;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    iput-object v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->h:Landroid/util/SparseBooleanArray;

    .line 47
    .line 48
    iget-boolean p1, p1, Lorg/lsposed/lspd/models/ModuleInfo;->i:Z

    .line 49
    .line 50
    iput-boolean p1, p0, Lorg/lsposed/lspd/models/ModuleInfo;->i:Z

    .line 51
    .line 52
    return-void
.end method

.method public static b(I)Z
    .locals 1

    .line 1
    const/16 v0, 0x64

    .line 2
    .line 3
    if-ge p0, v0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method


# virtual methods
.method public final a()Z
    .locals 1

    .line 1
    iget p0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->e:I

    .line 2
    .line 3
    const/16 v0, 0x64

    .line 4
    .line 5
    if-ge p0, v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public final describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->a:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->b:Ljava/lang/String;

    .line 7
    .line 8
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    iget v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->c:I

    .line 12
    .line 13
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 14
    .line 15
    .line 16
    iget v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->d:I

    .line 17
    .line 18
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 19
    .line 20
    .line 21
    iget v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->e:I

    .line 22
    .line 23
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 24
    .line 25
    .line 26
    iget-boolean v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->f:Z

    .line 27
    .line 28
    int-to-byte v0, v0

    .line 29
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 30
    .line 31
    .line 32
    iget-boolean v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->g:Z

    .line 33
    .line 34
    int-to-byte v0, v0

    .line 35
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 36
    .line 37
    .line 38
    iget-object v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->h:Landroid/util/SparseBooleanArray;

    .line 39
    .line 40
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeSparseBooleanArray(Landroid/util/SparseBooleanArray;)V

    .line 41
    .line 42
    .line 43
    iget-boolean v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->i:Z

    .line 44
    .line 45
    int-to-byte v0, v0

    .line 46
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 47
    .line 48
    .line 49
    iget-object v0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->j:Landroid/content/pm/PackageInfo;

    .line 50
    .line 51
    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 52
    .line 53
    .line 54
    iget-object p0, p0, Lorg/lsposed/lspd/models/ModuleInfo;->k:Ljava/util/Set;

    .line 55
    .line 56
    if-nez p0, :cond_0

    .line 57
    .line 58
    const/4 p0, 0x0

    .line 59
    goto :goto_0

    .line 60
    :cond_0
    new-instance p2, Ljava/util/ArrayList;

    .line 61
    .line 62
    invoke-direct {p2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 63
    .line 64
    .line 65
    move-object p0, p2

    .line 66
    :goto_0
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 67
    .line 68
    .line 69
    return-void
.end method
