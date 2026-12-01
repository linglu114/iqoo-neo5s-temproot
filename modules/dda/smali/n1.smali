.class public abstract Ln1;
.super Ljava/lang/Object;
.source "r8-map-id-84e3801d5a969bd4b0f64bf5d87f6bba6b6e6102b6dcfbdc6012d1d806c9a196"


# static fields
.field public static a:Landroid/app/IActivityManager;

.field public static b:Landroid/os/IBinder;

.field public static c:Landroid/app/IApplicationThread;

.field public static d:Landroid/os/IBinder;

.field public static final e:Lb;

.field public static final f:[Ljava/lang/String;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lb;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lb;-><init>(B)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Ln1;->e:Lb;

    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    new-array v0, v0, [Ljava/lang/String;

    .line 11
    .line 12
    sput-object v0, Ln1;->f:[Ljava/lang/String;

    .line 13
    .line 14
    const-string v2, "\uffeb\uff8f\uff9a\uff8d\uff8c\uff96\uff8c\uff8b\uffd1\uff8c\uff86\uff8c\uffd1\uff8b\uff96\uff92\uff9a\uff85\uff90\uff91\uff9a\ufffc\uffb8\uffb2\uffab\uffe8\uff8d\uff90\uffd1\uff92\uff96\uff8a\uff96\uffd1\uff8a\uff96\uffd1\uff89\uff9a\uff8d\uff8c\uff96\uff90\uff91\uffd1\uff91\uff9e\uff92\uff9a\uffef\uff8d\uff90\uffd1\uff93\uff9a\uff91\uff90\uff89\uff90\uffd1\uff8d\uff9a\uff98\uff96\uff90\uff91\uffd3\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffbe\uff98\uff9a\uff91\uff8b\uffd3\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffbe\uff98\uff9a\uff91\uff8b\uffd3\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffbe\uff98\uff9a\uff91\uff8b\uffd6\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffbd\uff8d\uff90\uff9e\uff9b\uff9c\uff9e\uff8c\uff8b\uffad\uff9a\uff9c\uff9a\uff96\uff89\uff9a\uff8d\uffd6\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffbd\uff8d\uff90\uff9e\uff9b\uff9c\uff9e\uff8c\uff8b\uffad\uff9a\uff9c\uff9a\uff96\uff89\uff9a\uff8d\uffd3\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffbe\uff98\uff9a\uff91\uff8b\uffd3\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffbe\uff98\uff9a\uff91\uff8b\uffd3\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffbe\uff98\uff9a\uff91\uff8b\uffd3\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffbe\uff98\uff9a\uff91\uff8b\uffd3\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffbe\uff98\uff9a\uff91\uff8b\uffd3\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffbe\uff98\uff9a\uff91\uff8b\uffd3\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffbe\uff98\uff9a\uff91\uff8b\uffd3\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffbe\uff98\uff9a\uff91\uff8b\uffd6\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffbd\uff8d\uff90\uff9e\uff9b\uff9c\uff9e\uff8c\uff8b\uffad\uff9a\uff9c\uff9a\uff96\uff89\uff9a\uff8d\uffd6\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffbd\uff8d\uff90\uff9e\uff9b\uff9c\uff9e\uff8c\uff8b\uffad\uff9a\uff9c\uff9a\uff96\uff89\uff9a\uff8d\uffd6\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff9e\uff98\uff9a\uff91\uff8b\uffd1\uffb6\uffbd\uff8d\uff90\uff9e\uff9b\uff9c\uff9e\uff8c\uff8b\uffad\uff9a\uff9c\uff9a\uff96\uff89\uff9a\uff8d\uffeb\uffaf\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdf\uff8b\uff90\uff90\uffdf\uff8c\uff92\uff9e\uff93\uff93\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffeb\uffaf\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdf\uff8b\uff90\uff90\uffdf\uff8c\uff92\uff9e\uff93\uff93\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffeb\uffaf\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdf\uff8b\uff90\uff90\uffdf\uff8c\uff92\uff9e\uff93\uff93\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffdd\uffb0\uff89\uff9a\uff8d\uff99\uff93\uff90\uff88\uffdf\uff96\uff91\uffdf\uff8b\uff97\uff9a\uffdf\uff8c\uff96\uff85\uff9a\uffdf\uff90\uff99\uffdf\uff8f\uff9e\uff8d\uff9c\uff9a\uff93\uff9e\uff9d\uff93\uff9a\uffcf\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffbc\uff9e\uff93\uff93\uff9d\uff9e\uff9c\uff94\uffcf\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffbc\uff9e\uff93\uff93\uff9d\uff9e\uff9c\uff94\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffb6\uff91\uff95\uff9a\uff9c\uff8b\uff9a\uff9b\uffb2\uff90\uff9b\uff8a\uff93\uff9a\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffb6\uff91\uff95\uff9a\uff9c\uff8b\uff9a\uff9b\uffb2\uff90\uff9b\uff8a\uff93\uff9a\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffb6\uff91\uff95\uff9a\uff9c\uff8b\uff9a\uff9b\uffb2\uff90\uff9b\uff8a\uff93\uff9a\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffb6\uff91\uff95\uff9a\uff9c\uff8b\uff9a\uff9b\uffb2\uff90\uff9b\uff8a\uff93\uff9a\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffb6\uff91\uff95\uff9a\uff9c\uff8b\uff9a\uff9b\uffb2\uff90\uff9b\uff8a\uff93\uff9a\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffb6\uff91\uff95\uff9a\uff9c\uff8b\uff9a\uff9b\uffb2\uff90\uff9b\uff8a\uff93\uff9a\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd7\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uff90\uff8c\uff9a\uff9b\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd7\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uff90\uff8c\uff9a\uff9b\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd7\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uff90\uff8c\uff9a\uff9b\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffad\uff9a\uff92\uff90\uff8b\uff9a\uffaf\uff8d\uff9a\uff99\uff9a\uff8d\uff9a\uff91\uff9c\uff9a\uffbc\uff9e\uff93\uff93\uff9d\uff9e\uff9c\uff94\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffad\uff9a\uff92\uff90\uff8b\uff9a\uffaf\uff8d\uff9a\uff99\uff9a\uff8d\uff9a\uff91\uff9c\uff9a\uffbc\uff9e\uff93\uff93\uff9d\uff9e\uff9c\uff94\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffad\uff9a\uff92\uff90\uff8b\uff9a\uffaf\uff8d\uff9a\uff99\uff9a\uff8d\uff9a\uff91\uff9c\uff9a\uffbc\uff9e\uff93\uff93\uff9d\uff9e\uff9c\uff94\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffad\uff9a\uff92\uff90\uff8b\uff9a\uffaf\uff8d\uff9a\uff99\uff9a\uff8d\uff9a\uff91\uff9c\uff9a\uffbc\uff9e\uff93\uff93\uff9d\uff9e\uff9c\uff94\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffad\uff9a\uff92\uff90\uff8b\uff9a\uffaf\uff8d\uff9a\uff99\uff9a\uff8d\uff9a\uff91\uff9c\uff9a\uffbc\uff9e\uff93\uff93\uff9d\uff9e\uff9c\uff94\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffb6\uff91\uff95\uff9a\uff9c\uff8b\uff9a\uff9b\uffb2\uff90\uff9b\uff8a\uff93\uff9a\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffb6\uff91\uff95\uff9a\uff9c\uff8b\uff9a\uff9b\uffb2\uff90\uff9b\uff8a\uff93\uff9a\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcd\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffb6\uff91\uff95\uff9a\uff9c\uff8b\uff9a\uff9b\uffb2\uff90\uff9b\uff8a\uff93\uff9a\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcf\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcf\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcf\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcf\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcf\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffac\uff86\uff8c\uff8b\uff9a\uff92\uffac\uff9a\uff8d\uff89\uff9a\uff8d\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd0\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffcf\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffbc\uff9e\uff93\uff93\uff9d\uff9e\uff9c\uff94\uffcf\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffbc\uff9e\uff93\uff93\uff9d\uff9e\uff9c\uff94\uffcf\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uffbe\uff8f\uff8f\uff93\uff96\uff9c\uff9e\uff8b\uff96\uff90\uff91\uffbc\uff9e\uff93\uff93\uff9d\uff9e\uff9c\uff94\uffd7\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uff90\uff8c\uff9a\uff9b\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd7\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uff90\uff8c\uff9a\uff9b\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd7\uff90\uff8d\uff98\uffd1\uff93\uff8c\uff8f\uff90\uff8c\uff9a\uff9b\uffd1\uff93\uff8c\uff8f\uff9b\uffd1\uff8c\uff9a\uff8d\uff89\uff96\uff9c\uff9a\uffd1\uffb6\uffb3\uffac\uffaf\uff90\uff8c\uff9a\uff9b\uffac\uff9a\uff8d\uff89\uff96\uff9c\uff9a"

    .line 15
    .line 16
    aput-object v2, v0, v1

    .line 17
    .line 18
    return-void
.end method

.method public static a(Lt7;Lz;)La0;
    .locals 11

    .line 1
    iget-wide v0, p1, Lz;->a:J

    .line 2
    .line 3
    iget-wide v2, p1, Lz;->b:J

    .line 4
    .line 5
    add-long/2addr v2, v0

    .line 6
    iget-wide v4, p1, Lz;->d:J

    .line 7
    .line 8
    cmp-long p1, v2, v4

    .line 9
    .line 10
    if-nez p1, :cond_5

    .line 11
    .line 12
    const-wide/16 v2, 0x20

    .line 13
    .line 14
    cmp-long p1, v0, v2

    .line 15
    .line 16
    if-ltz p1, :cond_4

    .line 17
    .line 18
    const-wide/16 v2, 0x18

    .line 19
    .line 20
    sub-long v2, v0, v2

    .line 21
    .line 22
    const/16 p1, 0x18

    .line 23
    .line 24
    invoke-virtual {p0, v2, v3, p1}, Lt7;->a(JI)Ljava/nio/ByteBuffer;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 29
    .line 30
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 31
    .line 32
    .line 33
    const/16 v3, 0x8

    .line 34
    .line 35
    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->getLong(I)J

    .line 36
    .line 37
    .line 38
    move-result-wide v4

    .line 39
    const-wide v6, 0x20676953204b5041L

    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    cmp-long v4, v4, v6

    .line 45
    .line 46
    if-nez v4, :cond_3

    .line 47
    .line 48
    const/16 v4, 0x10

    .line 49
    .line 50
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->getLong(I)J

    .line 51
    .line 52
    .line 53
    move-result-wide v4

    .line 54
    const-wide v6, 0x3234206b636f6c42L    # 7.465385175170059E-67

    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    cmp-long v4, v4, v6

    .line 60
    .line 61
    if-nez v4, :cond_3

    .line 62
    .line 63
    const/4 v4, 0x0

    .line 64
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->getLong(I)J

    .line 65
    .line 66
    .line 67
    move-result-wide v5

    .line 68
    invoke-virtual {p1}, Ljava/nio/Buffer;->capacity()I

    .line 69
    .line 70
    .line 71
    move-result p1

    .line 72
    int-to-long v7, p1

    .line 73
    cmp-long p1, v5, v7

    .line 74
    .line 75
    if-ltz p1, :cond_2

    .line 76
    .line 77
    const-wide/32 v7, 0x7ffffff7

    .line 78
    .line 79
    .line 80
    cmp-long p1, v5, v7

    .line 81
    .line 82
    if-gtz p1, :cond_2

    .line 83
    .line 84
    const-wide/16 v7, 0x8

    .line 85
    .line 86
    add-long/2addr v7, v5

    .line 87
    long-to-int p1, v7

    .line 88
    int-to-long v7, p1

    .line 89
    sub-long/2addr v0, v7

    .line 90
    const-wide/16 v9, 0x0

    .line 91
    .line 92
    cmp-long p1, v0, v9

    .line 93
    .line 94
    if-ltz p1, :cond_1

    .line 95
    .line 96
    invoke-virtual {p0, v0, v1, v3}, Lt7;->a(JI)Ljava/nio/ByteBuffer;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 101
    .line 102
    .line 103
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->getLong(I)J

    .line 104
    .line 105
    .line 106
    move-result-wide v2

    .line 107
    cmp-long p1, v2, v5

    .line 108
    .line 109
    if-nez p1, :cond_0

    .line 110
    .line 111
    new-instance p1, La0;

    .line 112
    .line 113
    invoke-virtual {p0, v0, v1, v7, v8}, Lt7;->e(JJ)Lo7;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    invoke-direct {p1, v0, v1, p0}, La0;-><init>(JLo7;)V

    .line 118
    .line 119
    .line 120
    return-object p1

    .line 121
    :cond_0
    new-instance p0, Lk;

    .line 122
    .line 123
    new-instance p1, Ljava/lang/StringBuilder;

    .line 124
    .line 125
    const-string v0, "APK Signing Block sizes in header and footer do not match: "

    .line 126
    .line 127
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    const-string v0, " vs "

    .line 134
    .line 135
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 139
    .line 140
    .line 141
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object p1

    .line 145
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    throw p0

    .line 149
    :cond_1
    new-instance p0, Lk;

    .line 150
    .line 151
    new-instance p1, Ljava/lang/StringBuilder;

    .line 152
    .line 153
    const-string v2, "APK Signing Block offset out of range: "

    .line 154
    .line 155
    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object p1

    .line 165
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    throw p0

    .line 169
    :cond_2
    new-instance p0, Lk;

    .line 170
    .line 171
    new-instance p1, Ljava/lang/StringBuilder;

    .line 172
    .line 173
    const-string v0, "APK Signing Block size out of range: "

    .line 174
    .line 175
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 176
    .line 177
    .line 178
    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 179
    .line 180
    .line 181
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object p1

    .line 185
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 186
    .line 187
    .line 188
    throw p0

    .line 189
    :cond_3
    new-instance p0, Lk;

    .line 190
    .line 191
    const-string p1, "No APK Signing Block before ZIP Central Directory"

    .line 192
    .line 193
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 194
    .line 195
    .line 196
    throw p0

    .line 197
    :cond_4
    new-instance p0, Lk;

    .line 198
    .line 199
    new-instance p1, Ljava/lang/StringBuilder;

    .line 200
    .line 201
    const-string v2, "APK too small for APK Signing Block. ZIP Central Directory offset: "

    .line 202
    .line 203
    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 207
    .line 208
    .line 209
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object p1

    .line 213
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 214
    .line 215
    .line 216
    throw p0

    .line 217
    :cond_5
    new-instance p0, Lk;

    .line 218
    .line 219
    new-instance p1, Ljava/lang/StringBuilder;

    .line 220
    .line 221
    const-string v0, "ZIP Central Directory is not immediately followed by End of Central Directory. CD end: "

    .line 222
    .line 223
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 224
    .line 225
    .line 226
    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 227
    .line 228
    .line 229
    const-string v0, ", EoCD start: "

    .line 230
    .line 231
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 232
    .line 233
    .line 234
    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 235
    .line 236
    .line 237
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 238
    .line 239
    .line 240
    move-result-object p1

    .line 241
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 242
    .line 243
    .line 244
    throw p0
.end method

.method public static b()Landroid/app/IActivityManager;
    .locals 5

    .line 1
    sget-object v0, Ln1;->b:Landroid/os/IBinder;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-object v0, Ln1;->a:Landroid/app/IActivityManager;

    .line 6
    .line 7
    if-nez v0, :cond_2

    .line 8
    .line 9
    :cond_0
    const-wide v0, -0xc82fffffc05L

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 15
    .line 16
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    sput-object v0, Ln1;->b:Landroid/os/IBinder;

    .line 25
    .line 26
    if-nez v0, :cond_1

    .line 27
    .line 28
    const/4 v0, 0x0

    .line 29
    return-object v0

    .line 30
    :cond_1
    :try_start_0
    sget-object v1, Ln1;->e:Lb;

    .line 31
    .line 32
    const/4 v3, 0x0

    .line 33
    invoke-interface {v0, v1, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 34
    .line 35
    .line 36
    sget-object v0, Ln1;->b:Landroid/os/IBinder;

    .line 37
    .line 38
    invoke-static {v0}, Landroid/app/IActivityManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/IActivityManager;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    sput-object v0, Ln1;->a:Landroid/app/IActivityManager;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :catch_0
    move-exception v0

    .line 46
    const-wide v3, -0xc8bfffffc05L

    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    invoke-static {v3, v4, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    .line 61
    .line 62
    :cond_2
    :goto_0
    sget-object v0, Ln1;->a:Landroid/app/IActivityManager;

    .line 63
    .line 64
    return-object v0
.end method

.method public static c(Ljava/lang/String;I)Landroid/content/IContentProvider;
    .locals 4

    .line 1
    invoke-static {}, Ln1;->b()Landroid/app/IActivityManager;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    goto :goto_1

    .line 9
    :cond_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 10
    .line 11
    const/16 v3, 0x1d

    .line 12
    .line 13
    if-lt v2, v3, :cond_1

    .line 14
    .line 15
    sget-object v2, Ln1;->d:Landroid/os/IBinder;

    .line 16
    .line 17
    invoke-interface {v0, p0, p1, v2, v1}, Landroid/app/IActivityManager;->getContentProviderExternal(Ljava/lang/String;ILandroid/os/IBinder;Ljava/lang/String;)Landroid/app/ContentProviderHolder;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    goto :goto_0

    .line 22
    :cond_1
    sget-object v2, Ln1;->d:Landroid/os/IBinder;

    .line 23
    .line 24
    invoke-interface {v0, p0, p1, v2}, Landroid/app/IActivityManager;->getContentProviderExternal(Ljava/lang/String;ILandroid/os/IBinder;)Landroid/app/ContentProviderHolder;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    :goto_0
    if-nez v0, :cond_2

    .line 29
    .line 30
    :goto_1
    return-object v1

    .line 31
    :cond_2
    iget-object v0, v0, Landroid/app/ContentProviderHolder;->provider:Landroid/content/IContentProvider;

    .line 32
    .line 33
    if-nez v0, :cond_3

    .line 34
    .line 35
    invoke-static {p0, p1}, Ln1;->g(Ljava/lang/String;I)V

    .line 36
    .line 37
    .line 38
    return-object v1

    .line 39
    :cond_3
    return-object v0
.end method

.method public static d(Ljava/io/InputStream;)[Ljava/lang/String;
    .locals 8

    .line 1
    new-instance v0, Ljava/io/DataInputStream;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 4
    .line 5
    .line 6
    invoke-static {v0}, Ln1;->h(Ljava/io/DataInputStream;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    sget-object v1, Lab;->a:[Ljava/lang/String;

    .line 14
    .line 15
    if-ltz p0, :cond_3

    .line 16
    .line 17
    const/16 v2, 0x40

    .line 18
    .line 19
    if-gt p0, v2, :cond_3

    .line 20
    .line 21
    new-array v2, p0, [Ljava/lang/String;

    .line 22
    .line 23
    const/4 v3, 0x0

    .line 24
    move v4, v3

    .line 25
    :goto_0
    if-ge v3, p0, :cond_2

    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    .line 28
    .line 29
    .line 30
    move-result v5

    .line 31
    if-ltz v5, :cond_1

    .line 32
    .line 33
    const/16 v6, 0x1000

    .line 34
    .line 35
    if-gt v5, v6, :cond_1

    .line 36
    .line 37
    add-int/lit8 v6, v5, 0x4

    .line 38
    .line 39
    add-int/2addr v4, v6

    .line 40
    const/high16 v6, 0x10000

    .line 41
    .line 42
    if-gt v4, v6, :cond_0

    .line 43
    .line 44
    new-instance v6, Ljava/lang/String;

    .line 45
    .line 46
    new-array v5, v5, [B

    .line 47
    .line 48
    invoke-virtual {v0, v5}, Ljava/io/DataInputStream;->readFully([B)V

    .line 49
    .line 50
    .line 51
    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 52
    .line 53
    invoke-direct {v6, v5, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 54
    .line 55
    .line 56
    aput-object v6, v2, v3

    .line 57
    .line 58
    add-int/lit8 v3, v3, 0x1

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 62
    .line 63
    const-wide v2, -0x21efffffc05L

    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    throw p0

    .line 76
    :cond_1
    new-instance p0, Ljava/io/IOException;

    .line 77
    .line 78
    const-wide v2, -0x206fffffc05L

    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    throw p0

    .line 91
    :cond_2
    return-object v2

    .line 92
    :cond_3
    new-instance p0, Ljava/io/IOException;

    .line 93
    .line 94
    const-wide v2, -0x1effffffc05L

    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    invoke-static {v2, v3, v1}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    throw p0
.end method

.method public static e(Ljava/nio/ByteBuffer;)Ljava/util/ArrayList;
    .locals 18

    .line 1
    const-string v1, " when parsing SourceStampCertificateLineage object"

    .line 2
    .line 3
    new-instance v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6
    .line 7
    .line 8
    if-eqz p0, :cond_0

    .line 9
    .line 10
    invoke-virtual/range {p0 .. p0}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 11
    .line 12
    .line 13
    move-result v3

    .line 14
    if-nez v3, :cond_1

    .line 15
    .line 16
    :cond_0
    const/16 v17, 0x0

    .line 17
    .line 18
    goto/16 :goto_8

    .line 19
    .line 20
    :cond_1
    invoke-virtual/range {p0 .. p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 25
    .line 26
    if-ne v3, v4, :cond_a

    .line 27
    .line 28
    :try_start_0
    const-string v3, "X.509"

    .line 29
    .line 30
    invoke-static {v3}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    .line 31
    .line 32
    .line 33
    move-result-object v3
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_c

    .line 34
    const/4 v4, 0x0

    .line 35
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 36
    .line 37
    .line 38
    move-result v5

    .line 39
    const/4 v6, 0x1

    .line 40
    if-ne v5, v6, :cond_9

    .line 41
    .line 42
    new-instance v5, Ljava/util/HashSet;

    .line 43
    .line 44
    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 45
    .line 46
    .line 47
    move v6, v4

    .line 48
    const/4 v7, 0x0

    .line 49
    :goto_0
    invoke-virtual/range {p0 .. p0}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 50
    .line 51
    .line 52
    move-result v8

    .line 53
    if-eqz v8, :cond_8

    .line 54
    .line 55
    add-int/lit8 v4, v4, 0x1

    .line 56
    .line 57
    invoke-static/range {p0 .. p0}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 58
    .line 59
    .line 60
    move-result-object v8

    .line 61
    invoke-static {v8}, Lc5;->h(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 62
    .line 63
    .line 64
    move-result-object v9

    .line 65
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->getInt()I

    .line 66
    .line 67
    .line 68
    move-result v15

    .line 69
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->getInt()I

    .line 70
    .line 71
    .line 72
    move-result v16

    .line 73
    invoke-static {v6}, Lva;->a(I)Lva;

    .line 74
    .line 75
    .line 76
    move-result-object v10

    .line 77
    invoke-static {v8}, Lc5;->m(Ljava/nio/ByteBuffer;)[B

    .line 78
    .line 79
    .line 80
    move-result-object v14
    :try_end_1
    .catch Li; {:try_start_1 .. :try_end_1} :catch_b
    .catch Ljava/nio/BufferUnderflowException; {:try_start_1 .. :try_end_1} :catch_b
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_a
    .catch Ljava/security/InvalidKeyException; {:try_start_1 .. :try_end_1} :catch_9
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_1 .. :try_end_1} :catch_8
    .catch Ljava/security/SignatureException; {:try_start_1 .. :try_end_1} :catch_7
    .catch Ljava/security/cert/CertificateException; {:try_start_1 .. :try_end_1} :catch_6

    .line 81
    const-string v11, " when verifying SourceStampCertificateLineage object"

    .line 82
    .line 83
    if-eqz v7, :cond_4

    .line 84
    .line 85
    :try_start_2
    iget-object v10, v10, Lva;->d:Lfa;

    .line 86
    .line 87
    iget-object v12, v10, Lfa;->a:Ljava/lang/Object;

    .line 88
    .line 89
    check-cast v12, Ljava/lang/String;

    .line 90
    .line 91
    iget-object v10, v10, Lfa;->b:Ljava/lang/Object;

    .line 92
    .line 93
    check-cast v10, Ljava/security/spec/AlgorithmParameterSpec;
    :try_end_2
    .catch Li; {:try_start_2 .. :try_end_2} :catch_b
    .catch Ljava/nio/BufferUnderflowException; {:try_start_2 .. :try_end_2} :catch_b
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_2} :catch_a
    .catch Ljava/security/InvalidKeyException; {:try_start_2 .. :try_end_2} :catch_9
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_2 .. :try_end_2} :catch_8
    .catch Ljava/security/SignatureException; {:try_start_2 .. :try_end_2} :catch_7
    .catch Ljava/security/cert/CertificateException; {:try_start_2 .. :try_end_2} :catch_6

    .line 94
    .line 95
    :try_start_3
    iget-object v13, v7, Lu7;->a:Ljava/security/cert/X509Certificate;

    .line 96
    .line 97
    invoke-virtual {v13}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    .line 98
    .line 99
    .line 100
    move-result-object v13
    :try_end_3
    .catch Li; {:try_start_3 .. :try_end_3} :catch_b
    .catch Ljava/nio/BufferUnderflowException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3 .. :try_end_3} :catch_a
    .catch Ljava/security/InvalidKeyException; {:try_start_3 .. :try_end_3} :catch_9
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_3 .. :try_end_3} :catch_8
    .catch Ljava/security/SignatureException; {:try_start_3 .. :try_end_3} :catch_7
    .catch Ljava/security/cert/CertificateException; {:try_start_3 .. :try_end_3} :catch_6

    .line 101
    const/16 v17, 0x0

    .line 102
    .line 103
    :try_start_4
    invoke-static {v12}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    .line 104
    .line 105
    .line 106
    move-result-object v2

    .line 107
    invoke-virtual {v2, v13}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    .line 108
    .line 109
    .line 110
    if-eqz v10, :cond_2

    .line 111
    .line 112
    invoke-virtual {v2, v10}, Ljava/security/Signature;->setParameter(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 113
    .line 114
    .line 115
    goto :goto_1

    .line 116
    :catch_0
    move-exception v0

    .line 117
    goto/16 :goto_5

    .line 118
    .line 119
    :catch_1
    move-exception v0

    .line 120
    goto/16 :goto_6

    .line 121
    .line 122
    :catch_2
    move-exception v0

    .line 123
    goto/16 :goto_6

    .line 124
    .line 125
    :catch_3
    move-exception v0

    .line 126
    goto/16 :goto_6

    .line 127
    .line 128
    :catch_4
    move-exception v0

    .line 129
    goto/16 :goto_6

    .line 130
    .line 131
    :cond_2
    :goto_1
    invoke-virtual {v2, v9}, Ljava/security/Signature;->update(Ljava/nio/ByteBuffer;)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {v2, v14}, Ljava/security/Signature;->verify([B)Z

    .line 135
    .line 136
    .line 137
    move-result v2

    .line 138
    if-eqz v2, :cond_3

    .line 139
    .line 140
    goto :goto_3

    .line 141
    :cond_3
    new-instance v0, Ljava/lang/SecurityException;

    .line 142
    .line 143
    new-instance v2, Ljava/lang/StringBuilder;

    .line 144
    .line 145
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 146
    .line 147
    .line 148
    const-string v3, "Unable to verify signature of certificate #"

    .line 149
    .line 150
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 154
    .line 155
    .line 156
    const-string v3, " using "

    .line 157
    .line 158
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    .line 163
    .line 164
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v2

    .line 171
    invoke-direct {v0, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    throw v0

    .line 175
    :catch_5
    move-exception v0

    .line 176
    goto/16 :goto_7

    .line 177
    .line 178
    :catch_6
    move-exception v0

    .line 179
    const/16 v17, 0x0

    .line 180
    .line 181
    goto/16 :goto_5

    .line 182
    .line 183
    :catch_7
    move-exception v0

    .line 184
    :goto_2
    const/16 v17, 0x0

    .line 185
    .line 186
    goto/16 :goto_6

    .line 187
    .line 188
    :catch_8
    move-exception v0

    .line 189
    goto :goto_2

    .line 190
    :catch_9
    move-exception v0

    .line 191
    goto :goto_2

    .line 192
    :catch_a
    move-exception v0

    .line 193
    goto :goto_2

    .line 194
    :cond_4
    const/16 v17, 0x0

    .line 195
    .line 196
    :goto_3
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 197
    .line 198
    .line 199
    invoke-static {v9}, Lc5;->m(Ljava/nio/ByteBuffer;)[B

    .line 200
    .line 201
    .line 202
    move-result-object v2

    .line 203
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->getInt()I

    .line 204
    .line 205
    .line 206
    move-result v9

    .line 207
    if-eqz v7, :cond_6

    .line 208
    .line 209
    if-ne v6, v9, :cond_5

    .line 210
    .line 211
    goto :goto_4

    .line 212
    :cond_5
    new-instance v0, Ljava/lang/SecurityException;

    .line 213
    .line 214
    new-instance v2, Ljava/lang/StringBuilder;

    .line 215
    .line 216
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 217
    .line 218
    .line 219
    const-string v3, "Signing algorithm ID mismatch for certificate #"

    .line 220
    .line 221
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    .line 223
    .line 224
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 225
    .line 226
    .line 227
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    .line 229
    .line 230
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object v2

    .line 234
    invoke-direct {v0, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 235
    .line 236
    .line 237
    throw v0

    .line 238
    :cond_6
    :goto_4
    new-instance v6, Ljava/io/ByteArrayInputStream;

    .line 239
    .line 240
    invoke-direct {v6, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 241
    .line 242
    .line 243
    invoke-virtual {v3, v6}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    .line 244
    .line 245
    .line 246
    move-result-object v6

    .line 247
    check-cast v6, Ljava/security/cert/X509Certificate;

    .line 248
    .line 249
    new-instance v11, Lu7;

    .line 250
    .line 251
    invoke-direct {v11, v6, v2}, Lu7;-><init>(Ljava/security/cert/X509Certificate;[B)V

    .line 252
    .line 253
    .line 254
    invoke-virtual {v5, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 255
    .line 256
    .line 257
    move-result v2

    .line 258
    if-nez v2, :cond_7

    .line 259
    .line 260
    invoke-virtual {v5, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 261
    .line 262
    .line 263
    new-instance v10, Lza;

    .line 264
    .line 265
    invoke-static {v9}, Lva;->a(I)Lva;

    .line 266
    .line 267
    .line 268
    move-result-object v12

    .line 269
    invoke-static/range {v16 .. v16}, Lva;->a(I)Lva;

    .line 270
    .line 271
    .line 272
    move-result-object v13

    .line 273
    invoke-direct/range {v10 .. v15}, Lza;-><init>(Lu7;Lva;Lva;[BI)V

    .line 274
    .line 275
    .line 276
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 277
    .line 278
    .line 279
    move-object v7, v11

    .line 280
    move/from16 v6, v16

    .line 281
    .line 282
    goto/16 :goto_0

    .line 283
    .line 284
    :cond_7
    new-instance v0, Ljava/lang/SecurityException;

    .line 285
    .line 286
    new-instance v2, Ljava/lang/StringBuilder;

    .line 287
    .line 288
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 289
    .line 290
    .line 291
    const-string v3, "Encountered duplicate entries in SigningCertificateLineage at certificate #"

    .line 292
    .line 293
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 294
    .line 295
    .line 296
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 297
    .line 298
    .line 299
    const-string v3, ".  All signing certificates should be unique"

    .line 300
    .line 301
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    .line 303
    .line 304
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 305
    .line 306
    .line 307
    move-result-object v2

    .line 308
    invoke-direct {v0, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 309
    .line 310
    .line 311
    throw v0

    .line 312
    :cond_8
    return-object v0

    .line 313
    :cond_9
    const/16 v17, 0x0

    .line 314
    .line 315
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 316
    .line 317
    const-string v2, "Encoded SigningCertificateLineage has a version different than any of which we are aware"

    .line 318
    .line 319
    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 320
    .line 321
    .line 322
    throw v0
    :try_end_4
    .catch Li; {:try_start_4 .. :try_end_4} :catch_b
    .catch Ljava/nio/BufferUnderflowException; {:try_start_4 .. :try_end_4} :catch_b
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/security/InvalidKeyException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/security/SignatureException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/security/cert/CertificateException; {:try_start_4 .. :try_end_4} :catch_0

    .line 323
    :goto_5
    const-string v2, "Failed to decode certificate #"

    .line 324
    .line 325
    invoke-static {v2, v4, v1, v0}, Lc;->f(Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Throwable;)V

    .line 326
    .line 327
    .line 328
    return-object v17

    .line 329
    :goto_6
    const-string v2, "Failed to verify signature over signed data for certificate #"

    .line 330
    .line 331
    invoke-static {v2, v4, v1, v0}, Lc;->f(Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Throwable;)V

    .line 332
    .line 333
    .line 334
    return-object v17

    .line 335
    :catch_b
    move-exception v0

    .line 336
    :goto_7
    new-instance v1, Ljava/io/IOException;

    .line 337
    .line 338
    const-string v2, "Failed to parse SourceStampCertificateLineage object"

    .line 339
    .line 340
    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 341
    .line 342
    .line 343
    throw v1

    .line 344
    :catch_c
    move-exception v0

    .line 345
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 346
    .line 347
    const-string v2, "Failed to obtain X.509 CertificateFactory"

    .line 348
    .line 349
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 350
    .line 351
    .line 352
    throw v1

    .line 353
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 354
    .line 355
    const-string v1, "ByteBuffer byte order must be little endian"

    .line 356
    .line 357
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 358
    .line 359
    .line 360
    throw v0

    .line 361
    :goto_8
    return-object v17
.end method

.method public static f(Ljava/io/DataInputStream;)Ljava/lang/String;
    .locals 3

    .line 1
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-ltz v0, :cond_0

    .line 6
    .line 7
    new-instance v1, Ljava/lang/String;

    .line 8
    .line 9
    new-array v0, v0, [B

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Ljava/io/DataInputStream;->readFully([B)V

    .line 12
    .line 13
    .line 14
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 15
    .line 16
    invoke-direct {v1, v0, p0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 17
    .line 18
    .line 19
    return-object v1

    .line 20
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 21
    .line 22
    const-wide v0, -0x25ffffffc05L

    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 28
    .line 29
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    throw p0
.end method

.method public static g(Ljava/lang/String;I)V
    .locals 3

    .line 1
    invoke-static {}, Ln1;->b()Landroid/app/IActivityManager;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 9
    .line 10
    const/16 v2, 0x1d

    .line 11
    .line 12
    if-lt v1, v2, :cond_1

    .line 13
    .line 14
    sget-object v1, Ln1;->d:Landroid/os/IBinder;

    .line 15
    .line 16
    invoke-interface {v0, p0, v1, p1}, Landroid/app/IActivityManager;->removeContentProviderExternalAsUser(Ljava/lang/String;Landroid/os/IBinder;I)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :cond_1
    sget-object p1, Ln1;->d:Landroid/os/IBinder;

    .line 21
    .line 22
    invoke-interface {v0, p0, p1}, Landroid/app/IActivityManager;->removeContentProviderExternal(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static h(Ljava/io/DataInputStream;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const v1, 0x4c535043    # 5.5394572E7f

    .line 6
    .line 7
    .line 8
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 9
    .line 10
    if-ne v0, v1, :cond_1

    .line 11
    .line 12
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    const/16 v0, 0x1f12

    .line 17
    .line 18
    if-ne p0, v0, :cond_0

    .line 19
    .line 20
    return-void

    .line 21
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 22
    .line 23
    const-wide v0, -0x247fffffc05L

    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    throw p0

    .line 36
    :cond_1
    new-instance p0, Ljava/io/IOException;

    .line 37
    .line 38
    const-wide v0, -0x230fffffc05L

    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    throw p0
.end method

.method public static i(Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;I)I
    .locals 13

    .line 1
    invoke-static {}, Ln1;->b()Landroid/app/IActivityManager;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_2

    .line 6
    .line 7
    sget-object v1, Ln1;->c:Landroid/app/IApplicationThread;

    .line 8
    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/high16 v1, 0x10000000

    .line 13
    .line 14
    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 15
    .line 16
    .line 17
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 18
    .line 19
    const/16 v2, 0x1e

    .line 20
    .line 21
    const/4 v5, 0x0

    .line 22
    const/4 v6, 0x0

    .line 23
    const/4 v7, 0x0

    .line 24
    const/4 v8, 0x0

    .line 25
    const/4 v9, 0x0

    .line 26
    const/4 v10, 0x0

    .line 27
    if-lt v1, v2, :cond_1

    .line 28
    .line 29
    sget-object v1, Ln1;->c:Landroid/app/IApplicationThread;

    .line 30
    .line 31
    const/4 v3, 0x0

    .line 32
    move-object v2, p0

    .line 33
    move-object v4, p1

    .line 34
    move/from16 v12, p3

    .line 35
    .line 36
    move-object v11, v10

    .line 37
    move-object v10, v9

    .line 38
    move v9, v8

    .line 39
    move v8, v7

    .line 40
    move-object v7, v6

    .line 41
    move-object v6, v5

    .line 42
    move-object v5, p2

    .line 43
    invoke-interface/range {v0 .. v12}, Landroid/app/IActivityManager;->startActivityAsUserWithFeature(Landroid/app/IApplicationThread;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IILandroid/app/ProfilerInfo;Landroid/os/Bundle;I)I

    .line 44
    .line 45
    .line 46
    move-result p0

    .line 47
    return p0

    .line 48
    :cond_1
    sget-object v1, Ln1;->c:Landroid/app/IApplicationThread;

    .line 49
    .line 50
    move-object v2, p0

    .line 51
    move-object v3, p1

    .line 52
    move-object v4, p2

    .line 53
    move/from16 v11, p3

    .line 54
    .line 55
    invoke-interface/range {v0 .. v11}, Landroid/app/IActivityManager;->startActivityAsUser(Landroid/app/IApplicationThread;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IILandroid/app/ProfilerInfo;Landroid/os/Bundle;I)I

    .line 56
    .line 57
    .line 58
    move-result p0

    .line 59
    return p0

    .line 60
    :cond_2
    :goto_0
    const/4 p0, -0x1

    .line 61
    return p0
.end method

.method public static j(Ljava/io/OutputStream;[Ljava/lang/String;)V
    .locals 7

    .line 1
    array-length v0, p1

    .line 2
    const/16 v1, 0x40

    .line 3
    .line 4
    sget-object v2, Lab;->a:[Ljava/lang/String;

    .line 5
    .line 6
    if-gt v0, v1, :cond_3

    .line 7
    .line 8
    new-instance v0, Ljava/io/DataOutputStream;

    .line 9
    .line 10
    invoke-direct {v0, p0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 11
    .line 12
    .line 13
    const p0, 0x4c535043    # 5.5394572E7f

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 17
    .line 18
    .line 19
    const/16 p0, 0x1f12

    .line 20
    .line 21
    invoke-virtual {v0, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 22
    .line 23
    .line 24
    array-length p0, p1

    .line 25
    invoke-virtual {v0, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 26
    .line 27
    .line 28
    array-length p0, p1

    .line 29
    const/4 v1, 0x0

    .line 30
    move v3, v1

    .line 31
    :goto_0
    if-ge v1, p0, :cond_2

    .line 32
    .line 33
    aget-object v4, p1, v1

    .line 34
    .line 35
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 36
    .line 37
    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 38
    .line 39
    .line 40
    move-result-object v4

    .line 41
    array-length v5, v4

    .line 42
    const/16 v6, 0x1000

    .line 43
    .line 44
    if-gt v5, v6, :cond_1

    .line 45
    .line 46
    array-length v5, v4

    .line 47
    add-int/lit8 v5, v5, 0x4

    .line 48
    .line 49
    add-int/2addr v3, v5

    .line 50
    const/high16 v5, 0x10000

    .line 51
    .line 52
    if-gt v3, v5, :cond_0

    .line 53
    .line 54
    array-length v5, v4

    .line 55
    invoke-virtual {v0, v5}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0, v4}, Ljava/io/OutputStream;->write([B)V

    .line 59
    .line 60
    .line 61
    add-int/lit8 v1, v1, 0x1

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 65
    .line 66
    const-wide v0, -0x1ddfffffc05L

    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    throw p0

    .line 79
    :cond_1
    new-instance p0, Ljava/io/IOException;

    .line 80
    .line 81
    const-wide v0, -0x1cbfffffc05L

    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    throw p0

    .line 94
    :cond_2
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V

    .line 95
    .line 96
    .line 97
    return-void

    .line 98
    :cond_3
    new-instance p0, Ljava/io/IOException;

    .line 99
    .line 100
    const-wide v0, -0x1b8fffffc05L

    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    invoke-static {v0, v1, v2}, Lab;->h(J[Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    throw p0
.end method

.method public static k(Ljava/io/OutputStream;Lf;)V
    .locals 3

    .line 1
    new-instance v0, Ljava/io/DataOutputStream;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 4
    .line 5
    .line 6
    const p0, 0x4c535043    # 5.5394572E7f

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 10
    .line 11
    .line 12
    const/16 p0, 0x1f12

    .line 13
    .line 14
    invoke-virtual {v0, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 15
    .line 16
    .line 17
    iget p0, p1, Lf;->a:I

    .line 18
    .line 19
    invoke-virtual {v0, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 20
    .line 21
    .line 22
    iget-object p0, p1, Lf;->c:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast p0, Ljava/lang/String;

    .line 25
    .line 26
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 27
    .line 28
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    array-length v2, p0

    .line 33
    invoke-virtual {v0, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, p0}, Ljava/io/OutputStream;->write([B)V

    .line 37
    .line 38
    .line 39
    iget-object p0, p1, Lf;->d:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast p0, Ljava/lang/String;

    .line 42
    .line 43
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    array-length v2, p0

    .line 48
    invoke-virtual {v0, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0, p0}, Ljava/io/OutputStream;->write([B)V

    .line 52
    .line 53
    .line 54
    iget-object p0, p1, Lf;->e:Ljava/io/Serializable;

    .line 55
    .line 56
    check-cast p0, Ljava/lang/String;

    .line 57
    .line 58
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    array-length p1, p0

    .line 63
    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, p0}, Ljava/io/OutputStream;->write([B)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V

    .line 70
    .line 71
    .line 72
    return-void
.end method

.method public static l(Landroid/os/Parcel;Ljava/util/List;)V
    .locals 5

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const/4 p1, -0x1

    .line 4
    invoke-virtual {p0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5
    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 13
    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    move v2, v1

    .line 17
    :goto_0
    if-ge v2, v0, :cond_2

    .line 18
    .line 19
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v3

    .line 23
    check-cast v3, Landroid/os/Parcelable;

    .line 24
    .line 25
    if-eqz v3, :cond_1

    .line 26
    .line 27
    const/4 v4, 0x1

    .line 28
    invoke-virtual {p0, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 29
    .line 30
    .line 31
    invoke-interface {v3, p0, v4}, Landroid/os/Parcelable;->writeToParcel(Landroid/os/Parcel;I)V

    .line 32
    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_1
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 36
    .line 37
    .line 38
    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_2
    return-void
.end method
