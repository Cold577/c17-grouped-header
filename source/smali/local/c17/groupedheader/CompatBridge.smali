.class final Llocal/c17/groupedheader/CompatBridge;
.super Ljava/lang/Object;
.source "CompatBridge.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static proceed([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    if-eqz p0, :cond_52

    .line 7
    array-length v0, p0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_52

    const/4 v0, 0x1

    aget-object v2, p0, v0

    instance-of v3, v2, [Ljava/lang/Object;

    if-eqz v3, :cond_52

    const/4 v3, 0x2

    aget-object v3, p0, v3

    if-eqz v3, :cond_52

    .line 10
    check-cast v2, [Ljava/lang/Object;

    .line 12
    array-length v4, p0

    const/4 v5, 0x4

    if-lt v4, v5, :cond_30

    instance-of v4, v3, Ljava/lang/reflect/InvocationHandler;

    if-eqz v4, :cond_30

    .line 13
    aget-object v0, p0, v1

    instance-of v1, v0, Ljava/lang/reflect/Method;

    if-eqz v1, :cond_25

    check-cast v0, Ljava/lang/reflect/Method;

    goto :goto_26

    :cond_25
    const/4 v0, 0x0

    .line 14
    :goto_26
    check-cast v3, Ljava/lang/reflect/InvocationHandler;

    const/4 v1, 0x0

    aget-object p0, p0, v1

    invoke-interface {v3, p0, v0, v2}, Ljava/lang/reflect/InvocationHandler;->invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 17
    :cond_30
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-class v1, [Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v4, "proceed"

    invoke-virtual {p0, v4, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 18
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 19
    :try_start_43
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4b
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_43 .. :try_end_4b} :catch_4c

    return-object p0

    :catch_4c
    move-exception p0

    .line 20
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    throw p0

    .line 8
    :cond_52
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unsupported C17 callback arguments"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
