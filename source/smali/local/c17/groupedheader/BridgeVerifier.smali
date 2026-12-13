.class final Llocal/c17/groupedheader/BridgeVerifier;
.super Ljava/lang/Object;
.source "BridgeVerifier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/c17/groupedheader/BridgeVerifier$Probe;
    }
.end annotation


# static fields
.field private static volatile compatible:Ljava/lang/Boolean;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$verify$0(Llocal/c17/groupedheader/BridgeVerifier$Probe;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    if-ne p4, p0, :cond_45

    .line 22
    invoke-virtual {p1, p5}, Ljava/lang/reflect/Method;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_45

    if-eqz p6, :cond_45

    array-length p4, p6

    const/4 p5, 0x3

    if-lt p4, p5, :cond_45

    const/4 p4, 0x0

    aget-object v1, p6, p4

    if-ne v1, p0, :cond_45

    const/4 p0, 0x1

    aget-object v1, p6, p0

    instance-of v1, v1, [Ljava/lang/Object;

    if-eqz v1, :cond_45

    const/4 v1, 0x2

    aget-object v1, p6, v1

    if-nez v1, :cond_21

    goto :goto_45

    .line 24
    :cond_21
    array-length v2, p6

    const/4 v3, 0x4

    if-lt v2, v3, :cond_32

    instance-of v1, v1, Ljava/lang/reflect/InvocationHandler;

    if-eqz v1, :cond_31

    aget-object p5, p6, p5

    invoke-virtual {p1, p5}, Ljava/lang/reflect/Method;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_32

    :cond_31
    return-object v0

    .line 25
    :cond_32
    aget-object p1, p6, p0

    check-cast p1, [Ljava/lang/Object;

    .line 26
    array-length p5, p1

    if-ne p5, p0, :cond_45

    aget-object p0, p1, p4

    if-eq p0, p2, :cond_3e

    goto :goto_45

    .line 27
    :cond_3e
    aput-object p3, p1, p4

    .line 28
    invoke-static {p6}, Llocal/c17/groupedheader/CompatBridge;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_45
    :goto_45
    return-object v0
.end method

.method static declared-synchronized verify(Llocal/c17/groupedheader/WifiSpacing$Host;)Z
    .registers 11

    const-class v0, Llocal/c17/groupedheader/BridgeVerifier;

    monitor-enter v0

    .line 12
    :try_start_3
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Llocal/c17/groupedheader/BridgeVerifier;->compatible:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_6c

    const/4 v2, 0x1

    if-eqz v1, :cond_10

    monitor-exit v0

    return v2

    :cond_10
    const/4 v1, 0x0

    if-nez p0, :cond_15

    .line 13
    monitor-exit v0

    return v1

    .line 14
    :cond_15
    :try_start_15
    new-instance v3, Llocal/c17/groupedheader/BridgeVerifier$Probe;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Llocal/c17/groupedheader/BridgeVerifier$Probe;-><init>(Llocal/c17/groupedheader/BridgeVerifier$1;)V

    .line 15
    new-instance v5, Ljava/lang/Object;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    new-instance v6, Ljava/lang/Object;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V
    :try_end_25
    .catchall {:try_start_15 .. :try_end_25} :catchall_6c

    .line 19
    :try_start_25
    const-class v7, Llocal/c17/groupedheader/BridgeVerifier$Probe;

    const-string v8, "echo"

    const-class v9, Ljava/lang/Object;

    filled-new-array {v9}, [Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 20
    invoke-virtual {v7, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 21
    new-instance v8, Llocal/c17/groupedheader/BridgeVerifier$$ExternalSyntheticLambda0;

    invoke-direct {v8, v3, v7, v5, v6}, Llocal/c17/groupedheader/BridgeVerifier$$ExternalSyntheticLambda0;-><init>(Llocal/c17/groupedheader/BridgeVerifier$Probe;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p0, v7, v8}, Llocal/c17/groupedheader/WifiSpacing$Host;->hook(Ljava/lang/reflect/Executable;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Runnable;

    move-result-object v4

    if-eqz v4, :cond_50

    .line 30
    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v7, v3, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v6, :cond_50

    iget p0, v3, Llocal/c17/groupedheader/BridgeVerifier$Probe;->calls:I
    :try_end_4d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_25 .. :try_end_4d} :catch_5f
    .catch Ljava/lang/RuntimeException; {:try_start_25 .. :try_end_4d} :catch_5f
    .catch Ljava/lang/LinkageError; {:try_start_25 .. :try_end_4d} :catch_5f
    .catch Ljava/lang/AssertionError; {:try_start_25 .. :try_end_4d} :catch_5f
    .catchall {:try_start_25 .. :try_end_4d} :catchall_58

    if-ne p0, v2, :cond_50

    goto :goto_51

    :cond_50
    move v2, v1

    :goto_51
    if-eqz v4, :cond_56

    .line 34
    :try_start_53
    invoke-interface {v4}, Ljava/lang/Runnable;->run()V
    :try_end_56
    .catch Ljava/lang/RuntimeException; {:try_start_53 .. :try_end_56} :catch_64
    .catch Ljava/lang/LinkageError; {:try_start_53 .. :try_end_56} :catch_64
    .catch Ljava/lang/AssertionError; {:try_start_53 .. :try_end_56} :catch_64
    .catchall {:try_start_53 .. :try_end_56} :catchall_6c

    :cond_56
    move v1, v2

    goto :goto_64

    :catchall_58
    move-exception p0

    if-eqz v4, :cond_5e

    :try_start_5b
    invoke-interface {v4}, Ljava/lang/Runnable;->run()V
    :try_end_5e
    .catch Ljava/lang/RuntimeException; {:try_start_5b .. :try_end_5e} :catch_5e
    .catch Ljava/lang/LinkageError; {:try_start_5b .. :try_end_5e} :catch_5e
    .catch Ljava/lang/AssertionError; {:try_start_5b .. :try_end_5e} :catch_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_6c

    .line 36
    :catch_5e
    :cond_5e
    :try_start_5e
    throw p0
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_6c

    :catch_5f
    if-eqz v4, :cond_64

    .line 34
    :try_start_61
    invoke-interface {v4}, Ljava/lang/Runnable;->run()V
    :try_end_64
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_64} :catch_64
    .catch Ljava/lang/LinkageError; {:try_start_61 .. :try_end_64} :catch_64
    .catch Ljava/lang/AssertionError; {:try_start_61 .. :try_end_64} :catch_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_6c

    :catch_64
    :cond_64
    :goto_64
    if-eqz v1, :cond_6a

    .line 37
    :try_start_66
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sput-object p0, Llocal/c17/groupedheader/BridgeVerifier;->compatible:Ljava/lang/Boolean;
    :try_end_6a
    .catchall {:try_start_66 .. :try_end_6a} :catchall_6c

    .line 38
    :cond_6a
    monitor-exit v0

    return v1

    :catchall_6c
    move-exception p0

    :try_start_6d
    monitor-exit v0
    :try_end_6e
    .catchall {:try_start_6d .. :try_end_6e} :catchall_6c

    throw p0
.end method
