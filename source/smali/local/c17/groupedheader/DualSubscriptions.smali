.class final Llocal/c17/groupedheader/DualSubscriptions;
.super Ljava/lang/Object;
.source "DualSubscriptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/c17/groupedheader/DualSubscriptions$Watch;,
        Llocal/c17/groupedheader/DualSubscriptions$Pair;,
        Llocal/c17/groupedheader/DualSubscriptions$Radio;,
        Llocal/c17/groupedheader/DualSubscriptions$Line;
    }
.end annotation


# static fields
.field static final EMERGENCY:I = 0x2

.field static final IMS_CELL:I = 0x0

.field static final IMS_CROSS_SIM:I = 0x2

.field static final IMS_WIFI:I = 0x1

.field static final NORMAL:I = 0x0

.field static final NO_SERVICE:I = 0x1


# instance fields
.field private final changed:Ljava/lang/Runnable;

.field private final main:Landroid/os/Handler;

.field pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

.field private watch:Llocal/c17/groupedheader/DualSubscriptions$Watch;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .registers 4

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions;->main:Landroid/os/Handler;

    .line 70
    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions;->changed:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Llocal/c17/groupedheader/DualSubscriptions;)Landroid/os/Handler;
    .registers 1

    .line 26
    iget-object p0, p0, Llocal/c17/groupedheader/DualSubscriptions;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$100(Llocal/c17/groupedheader/DualSubscriptions;)Llocal/c17/groupedheader/DualSubscriptions$Watch;
    .registers 1

    .line 26
    iget-object p0, p0, Llocal/c17/groupedheader/DualSubscriptions;->watch:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    return-object p0
.end method

.method static synthetic access$200(Llocal/c17/groupedheader/DualSubscriptions;)Ljava/lang/Runnable;
    .registers 1

    .line 26
    iget-object p0, p0, Llocal/c17/groupedheader/DualSubscriptions;->changed:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$300(II)Ljava/lang/String;
    .registers 2

    .line 26
    invoke-static {p0, p1}, Llocal/c17/groupedheader/DualSubscriptions;->networkName(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static networkName(II)Ljava/lang/String;
    .registers 3

    .line 276
    const/16 v0, 0x14

    if-eq p0, v0, :cond_23

    const/4 v0, 0x3

    if-eq p1, v0, :cond_23

    const/4 v0, 0x5

    if-eq p1, v0, :cond_23

    const/4 v0, 0x4

    if-ne p1, v0, :cond_e

    goto :goto_23

    .line 279
    :cond_e
    packed-switch p0, :pswitch_data_26

    .line 295
    :pswitch_11
    const-string p0, ""

    return-object p0

    .line 280
    :pswitch_14
    const-string p0, "4G"

    return-object p0

    .line 285
    :pswitch_17
    const-string p0, "2G"

    return-object p0

    .line 294
    :pswitch_1a
    const-string p0, "3G"

    return-object p0

    .line 282
    :pswitch_1d
    const-string p0, "E"

    return-object p0

    .line 281
    :pswitch_20
    const-string p0, "GPRS"

    return-object p0

    .line 278
    :cond_23
    :goto_23
    const-string p0, "5G"

    return-object p0

    :pswitch_data_26
    .packed-switch 0x1
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_1a
        :pswitch_1a
        :pswitch_17
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_11
        :pswitch_1a
        :pswitch_14
        :pswitch_11
        :pswitch_1a
        :pswitch_17
        :pswitch_1a
    .end packed-switch
.end method


# virtual methods
.method start(Landroid/content/Context;)V
    .registers 4

    .line 73
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions;->watch:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    if-nez v0, :cond_26

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_26

    .line 74
    new-instance v0, Llocal/c17/groupedheader/DualSubscriptions$Watch;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Llocal/c17/groupedheader/DualSubscriptions$Watch;-><init>(Llocal/c17/groupedheader/DualSubscriptions;Landroid/content/Context;)V

    iput-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions;->watch:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    .line 75
    iget-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions;->watch:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    iget-object p1, p1, Llocal/c17/groupedheader/DualSubscriptions$Watch;->worker:Landroid/os/Handler;

    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions;->watch:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Llocal/c17/groupedheader/DualSubscriptions$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Llocal/c17/groupedheader/DualSubscriptions$$ExternalSyntheticLambda0;-><init>(Llocal/c17/groupedheader/DualSubscriptions$Watch;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 77
    :cond_26
    return-void
.end method

.method stop()V
    .registers 4

    .line 80
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions;->watch:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    if-eqz v0, :cond_15

    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions;->watch:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    iget-object v0, v0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->worker:Landroid/os/Handler;

    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions;->watch:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Llocal/c17/groupedheader/DualSubscriptions$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Llocal/c17/groupedheader/DualSubscriptions$$ExternalSyntheticLambda1;-><init>(Llocal/c17/groupedheader/DualSubscriptions$Watch;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 81
    :cond_15
    const/4 v0, 0x0

    iput-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions;->watch:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    .line 82
    iput-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions;->pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    .line 83
    return-void
.end method
