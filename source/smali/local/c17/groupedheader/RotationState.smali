.class final Llocal/c17/groupedheader/RotationState;
.super Ljava/lang/Object;
.source "RotationState.java"


# instance fields
.field private final observer:Landroid/database/ContentObserver;

.field private final onChange:Ljava/lang/Runnable;

.field private refreshAt:J

.field private registered:Z

.field private resolver:Landroid/content/ContentResolver;

.field private state:I


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .registers 4

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 18
    iput v0, p0, Llocal/c17/groupedheader/RotationState;->state:I

    .line 21
    iput-object p1, p0, Llocal/c17/groupedheader/RotationState;->onChange:Ljava/lang/Runnable;

    .line 22
    new-instance p1, Llocal/c17/groupedheader/RotationState$1;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p1, p0, v0}, Llocal/c17/groupedheader/RotationState$1;-><init>(Llocal/c17/groupedheader/RotationState;Landroid/os/Handler;)V

    iput-object p1, p0, Llocal/c17/groupedheader/RotationState;->observer:Landroid/database/ContentObserver;

    return-void
.end method

.method static synthetic access$000(Llocal/c17/groupedheader/RotationState;)Landroid/content/ContentResolver;
    .registers 1

    .line 12
    iget-object p0, p0, Llocal/c17/groupedheader/RotationState;->resolver:Landroid/content/ContentResolver;

    return-object p0
.end method

.method static synthetic access$102(Llocal/c17/groupedheader/RotationState;J)J
    .registers 3

    .line 12
    iput-wide p1, p0, Llocal/c17/groupedheader/RotationState;->refreshAt:J

    return-wide p1
.end method

.method static synthetic access$200(Llocal/c17/groupedheader/RotationState;)Ljava/lang/Runnable;
    .registers 1

    .line 12
    iget-object p0, p0, Llocal/c17/groupedheader/RotationState;->onChange:Ljava/lang/Runnable;

    return-object p0
.end method


# virtual methods
.method read(Landroid/content/Context;)I
    .registers 8

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 33
    iget-object v0, p0, Llocal/c17/groupedheader/RotationState;->resolver:Landroid/content/ContentResolver;

    const-string v1, "accelerometer_rotation"

    if-eq v0, p1, :cond_1c

    .line 34
    invoke-virtual {p0}, Llocal/c17/groupedheader/RotationState;->stop()V

    .line 35
    iput-object p1, p0, Llocal/c17/groupedheader/RotationState;->resolver:Landroid/content/ContentResolver;

    .line 37
    :try_start_f
    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v2, p0, Llocal/c17/groupedheader/RotationState;->observer:Landroid/database/ContentObserver;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    const/4 p1, 0x1

    .line 39
    iput-boolean p1, p0, Llocal/c17/groupedheader/RotationState;->registered:Z
    :try_end_1c
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_1c} :catch_1c

    .line 42
    :catch_1c
    :cond_1c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 43
    iget-wide v4, p0, Llocal/c17/groupedheader/RotationState;->refreshAt:J

    cmp-long p1, v2, v4

    if-ltz p1, :cond_37

    const-wide/16 v4, 0x3e8

    add-long/2addr v2, v4

    .line 44
    iput-wide v2, p0, Llocal/c17/groupedheader/RotationState;->refreshAt:J

    const/4 p1, -0x1

    .line 45
    :try_start_2c
    iget-object v0, p0, Llocal/c17/groupedheader/RotationState;->resolver:Landroid/content/ContentResolver;

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Llocal/c17/groupedheader/RotationState;->state:I
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_34} :catch_35

    goto :goto_37

    .line 46
    :catch_35
    iput p1, p0, Llocal/c17/groupedheader/RotationState;->state:I

    .line 48
    :cond_37
    :goto_37
    iget p0, p0, Llocal/c17/groupedheader/RotationState;->state:I

    return p0
.end method

.method stop()V
    .registers 4

    .line 52
    iget-object v0, p0, Llocal/c17/groupedheader/RotationState;->resolver:Landroid/content/ContentResolver;

    const/4 v1, 0x0

    .line 53
    iput-object v1, p0, Llocal/c17/groupedheader/RotationState;->resolver:Landroid/content/ContentResolver;

    const/4 v1, -0x1

    .line 54
    iput v1, p0, Llocal/c17/groupedheader/RotationState;->state:I

    const-wide/16 v1, 0x0

    .line 55
    iput-wide v1, p0, Llocal/c17/groupedheader/RotationState;->refreshAt:J

    .line 56
    iget-boolean v1, p0, Llocal/c17/groupedheader/RotationState;->registered:Z

    if-eqz v1, :cond_17

    if-eqz v0, :cond_17

    .line 57
    :try_start_12
    iget-object v1, p0, Llocal/c17/groupedheader/RotationState;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_17} :catch_17

    :catch_17
    :cond_17
    const/4 v0, 0x0

    .line 60
    iput-boolean v0, p0, Llocal/c17/groupedheader/RotationState;->registered:Z

    return-void
.end method
