.class public Llocal/c17/groupedheader/CompatBridgeTest;
.super Ljava/lang/Object;
.source "CompatBridgeTest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/c17/groupedheader/CompatBridgeTest$Modern;,
        Llocal/c17/groupedheader/CompatBridgeTest$Legacy;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static check(ZLjava/lang/String;)V
    .registers 2

    if-eqz p0, :cond_3

    return-void

    .line 5
    :cond_3
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method static synthetic lambda$main$0(Ljava/util/concurrent/atomic/AtomicInteger;)V
    .registers 1

    .line 29
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    return-void
.end method

.method static synthetic lambda$main$1(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/reflect/Executable;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Runnable;
    .registers 4

    .line 29
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    new-instance p0, Llocal/c17/groupedheader/CompatBridgeTest$$ExternalSyntheticLambda0;

    invoke-direct {p0, p1}, Llocal/c17/groupedheader/CompatBridgeTest$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/atomic/AtomicInteger;)V

    return-object p0
.end method

.method public static main([Ljava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 16
    new-instance p0, Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-class v0, Ljava/lang/Object;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-class v1, Llocal/c17/groupedheader/CompatBridgeTest;

    const-string v2, "site"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 17
    new-instance v1, Llocal/c17/groupedheader/CompatBridgeTest$Modern;

    invoke-direct {v1}, Llocal/c17/groupedheader/CompatBridgeTest$Modern;-><init>()V

    const-string v2, "hello"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v3

    .line 18
    filled-new-array {p0, v3, v1, v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Llocal/c17/groupedheader/CompatBridge;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_40

    iget v4, v1, Llocal/c17/groupedheader/CompatBridgeTest$Modern;->count:I

    if-ne v4, v6, :cond_40

    iget-object v4, v1, Llocal/c17/groupedheader/CompatBridgeTest$Modern;->site:Ljava/lang/reflect/Method;

    if-ne v4, v0, :cond_40

    iget-object v4, v1, Llocal/c17/groupedheader/CompatBridgeTest$Modern;->receiver:Ljava/lang/Object;

    if-ne v4, p0, :cond_40

    iget-object v4, v1, Llocal/c17/groupedheader/CompatBridgeTest$Modern;->args:[Ljava/lang/Object;

    if-ne v4, v3, :cond_40

    move v4, v6

    goto :goto_41

    :cond_40
    move v4, v5

    :goto_41
    const-string v7, "modern invoke contract"

    invoke-static {v4, v7}, Llocal/c17/groupedheader/CompatBridgeTest;->check(ZLjava/lang/String;)V

    const/4 v4, 0x0

    .line 19
    filled-new-array {p0, v3, v1, v4}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Llocal/c17/groupedheader/CompatBridge;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5b

    iget-object v7, v1, Llocal/c17/groupedheader/CompatBridgeTest$Modern;->site:Ljava/lang/reflect/Method;

    if-nez v7, :cond_5b

    move v7, v6

    goto :goto_5c

    :cond_5b
    move v7, v5

    :goto_5c
    const-string v8, "constructor method may be null"

    invoke-static {v7, v8}, Llocal/c17/groupedheader/CompatBridgeTest;->check(ZLjava/lang/String;)V

    .line 20
    new-instance v7, Llocal/c17/groupedheader/CompatBridgeTest$Legacy;

    invoke-direct {v7}, Llocal/c17/groupedheader/CompatBridgeTest$Legacy;-><init>()V

    .line 21
    filled-new-array {p0, v3, v7}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Llocal/c17/groupedheader/CompatBridge;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7a

    iget v2, v7, Llocal/c17/groupedheader/CompatBridgeTest$Legacy;->count:I

    if-ne v2, v6, :cond_7a

    move v2, v6

    goto :goto_7b

    :cond_7a
    move v2, v5

    :goto_7b
    const-string v8, "legacy proceed contract"

    invoke-static {v2, v8}, Llocal/c17/groupedheader/CompatBridgeTest;->check(ZLjava/lang/String;)V

    .line 22
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v8, "original"

    invoke-direct {v2, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    iput-object v2, v1, Llocal/c17/groupedheader/CompatBridgeTest$Modern;->failure:Ljava/lang/Throwable;

    .line 23
    :try_start_89
    filled-new-array {p0, v3, v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Llocal/c17/groupedheader/CompatBridge;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
    :try_end_96
    .catch Ljava/lang/IllegalStateException; {:try_start_89 .. :try_end_96} :catch_96

    :catch_96
    move-exception v0

    if-ne v0, v2, :cond_a0

    .line 24
    iget v0, v1, Llocal/c17/groupedheader/CompatBridgeTest$Modern;->count:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_a0

    move v0, v6

    goto :goto_a1

    :cond_a0
    move v0, v5

    :goto_a1
    const-string v1, "modern exception not repeated or masked"

    invoke-static {v0, v1}, Llocal/c17/groupedheader/CompatBridgeTest;->check(ZLjava/lang/String;)V

    .line 25
    iput-object v2, v7, Llocal/c17/groupedheader/CompatBridgeTest$Legacy;->failure:Ljava/lang/Throwable;

    .line 26
    :try_start_a8
    filled-new-array {p0, v3, v7}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Llocal/c17/groupedheader/CompatBridge;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0
    :try_end_b5
    .catch Ljava/lang/IllegalStateException; {:try_start_a8 .. :try_end_b5} :catch_b5

    :catch_b5
    move-exception p0

    if-ne p0, v2, :cond_bf

    .line 27
    iget p0, v7, Llocal/c17/groupedheader/CompatBridgeTest$Legacy;->count:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_bf

    move p0, v6

    goto :goto_c0

    :cond_bf
    move p0, v5

    :goto_c0
    const-string v0, "legacy original exception unwrapped"

    invoke-static {p0, v0}, Llocal/c17/groupedheader/CompatBridgeTest;->check(ZLjava/lang/String;)V

    .line 28
    new-instance p0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    .line 29
    new-instance v1, Llocal/c17/groupedheader/CompatBridgeTest$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Llocal/c17/groupedheader/CompatBridgeTest$$ExternalSyntheticLambda1;-><init>(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;)V

    .line 30
    invoke-static {v1}, Llocal/c17/groupedheader/BridgeVerifier;->verify(Llocal/c17/groupedheader/WifiSpacing$Host;)Z

    move-result v1

    if-nez v1, :cond_e7

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    if-ne p0, v6, :cond_e7

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    if-ne p0, v6, :cond_e7

    move v5, v6

    :cond_e7
    const-string p0, "unhooked probe is rejected and cleaned up"

    invoke-static {v5, p0}, Llocal/c17/groupedheader/CompatBridgeTest;->check(ZLjava/lang/String;)V

    .line 31
    invoke-static {v4}, Llocal/c17/groupedheader/BridgeVerifier;->verify(Llocal/c17/groupedheader/WifiSpacing$Host;)Z

    move-result p0

    xor-int/2addr p0, v6

    const-string v0, "missing host rejected"

    invoke-static {p0, v0}, Llocal/c17/groupedheader/CompatBridgeTest;->check(ZLjava/lang/String;)V

    .line 32
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "7 bridge scenarios passed: modern C17, old C17, original exceptions, and fail-closed bridge verification."

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public static site(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method
