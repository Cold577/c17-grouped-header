.class final Llocal/c17/groupedheader/CrashGuard;
.super Ljava/lang/Object;
.source "CrashGuard.java"


# static fields
.field private static volatile enabled:Z

.field private static volatile failed:Z

.field private static volatile restored:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x1

    sput-boolean v0, Llocal/c17/groupedheader/CrashGuard;->enabled:Z

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static failed()Z
    .registers 1

    .line 16
    sget-boolean v0, Llocal/c17/groupedheader/CrashGuard;->failed:Z

    return v0
.end method

.method static enabled()Z
    .registers 1

    sget-boolean v0, Llocal/c17/groupedheader/CrashGuard;->enabled:Z

    return v0
.end method

.method static setEnabled(Z)V
    .registers 1

    sput-boolean p0, Llocal/c17/groupedheader/CrashGuard;->enabled:Z

    return-void
.end method

.method static fault(Ljava/lang/Throwable;)V
    .registers 3

    sget-boolean v0, Llocal/c17/groupedheader/CrashGuard;->enabled:Z

    if-nez v0, :cond_10

    const-string v0, "C17HeaderGuard"

    const-string v1, "Callback failure logged with crash guard disabled"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_10
    .line 11
    sget-boolean v0, Llocal/c17/groupedheader/CrashGuard;->failed:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 12
    sput-boolean v0, Llocal/c17/groupedheader/CrashGuard;->failed:Z

    .line 13
    const-string v0, "C17HeaderGuard"

    const-string v1, "Plugin paused after a callback failure"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 14
    invoke-static {}, Llocal/c17/groupedheader/CrashGuard;->stop()Z

    return-void
.end method

.method static synthetic lambda$stop$0([ZLjava/util/concurrent/CountDownLatch;)V
    .registers 5

    const/4 v0, 0x1

    .line 27
    :try_start_1
    sget-boolean v1, Llocal/c17/groupedheader/CrashGuard;->restored:Z

    if-nez v1, :cond_8

    invoke-static {}, Llocal/c17/groupedheader/WifiSpacing;->lambda$release$7()V

    :cond_8
    sput-boolean v0, Llocal/c17/groupedheader/CrashGuard;->restored:Z

    sget-boolean v1, Llocal/c17/groupedheader/CrashGuard;->failed:Z

    const/4 v2, 0x0

    xor-int/2addr v1, v0

    aput-boolean v1, p0, v2
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_10} :catch_16
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_10} :catch_16
    .catch Ljava/lang/AssertionError; {:try_start_1 .. :try_end_10} :catch_16
    .catchall {:try_start_1 .. :try_end_10} :catchall_14

    .line 29
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void

    :catchall_14
    move-exception p0

    goto :goto_1c

    .line 28
    :catch_16
    :try_start_16
    sput-boolean v0, Llocal/c17/groupedheader/CrashGuard;->failed:Z
    :try_end_18
    .catchall {:try_start_16 .. :try_end_18} :catchall_14

    .line 29
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void

    :goto_1c
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    throw p0
.end method

.method static stop()Z
    .registers 7

    .line 18
    sget-boolean v0, Llocal/c17/groupedheader/CrashGuard;->restored:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_9

    sget-boolean v0, Llocal/c17/groupedheader/CrashGuard;->failed:Z

    xor-int/2addr v0, v1

    return v0

    .line 19
    :cond_9
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    const/4 v3, 0x0

    if-ne v0, v2, :cond_20

    .line 20
    :try_start_14
    invoke-static {}, Llocal/c17/groupedheader/WifiSpacing;->lambda$release$7()V

    sput-boolean v1, Llocal/c17/groupedheader/CrashGuard;->restored:Z

    sget-boolean v0, Llocal/c17/groupedheader/CrashGuard;->failed:Z
    :try_end_1b
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_1b} :catch_1d
    .catch Ljava/lang/LinkageError; {:try_start_14 .. :try_end_1b} :catch_1d
    .catch Ljava/lang/AssertionError; {:try_start_14 .. :try_end_1b} :catch_1d

    xor-int/2addr v0, v1

    return v0

    .line 21
    :catch_1d
    sput-boolean v1, Llocal/c17/groupedheader/CrashGuard;->failed:Z

    return v3

    .line 23
    :cond_20
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 24
    new-array v2, v1, [Z

    aput-boolean v3, v2, v3

    .line 25
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 26
    new-instance v5, Llocal/c17/groupedheader/CrashGuard$$ExternalSyntheticLambda0;

    invoke-direct {v5, v2, v0}, Llocal/c17/groupedheader/CrashGuard$$ExternalSyntheticLambda0;-><init>([ZLjava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    move-result v4

    if-nez v4, :cond_3e

    return v3

    .line 31
    :cond_3e
    :try_start_3e
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x190

    invoke-virtual {v0, v5, v6, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_4d

    aget-boolean v0, v2, v3
    :try_end_4a
    .catch Ljava/lang/InterruptedException; {:try_start_3e .. :try_end_4a} :catch_4e

    if-eqz v0, :cond_4d

    return v1

    :cond_4d
    return v3

    .line 32
    :catch_4e
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return v3
.end method
