.class final Llocal/c17/groupedheader/CompatBridgeTest$Modern;
.super Ljava/lang/Object;
.source "CompatBridgeTest.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/CompatBridgeTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Modern"
.end annotation


# instance fields
.field args:[Ljava/lang/Object;

.field count:I

.field failure:Ljava/lang/Throwable;

.field receiver:Ljava/lang/Object;

.field site:Ljava/lang/reflect/Method;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 8
    iget v0, p0, Llocal/c17/groupedheader/CompatBridgeTest$Modern;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Llocal/c17/groupedheader/CompatBridgeTest$Modern;->count:I

    iput-object p1, p0, Llocal/c17/groupedheader/CompatBridgeTest$Modern;->receiver:Ljava/lang/Object;

    iput-object p2, p0, Llocal/c17/groupedheader/CompatBridgeTest$Modern;->site:Ljava/lang/reflect/Method;

    iput-object p3, p0, Llocal/c17/groupedheader/CompatBridgeTest$Modern;->args:[Ljava/lang/Object;

    iget-object p0, p0, Llocal/c17/groupedheader/CompatBridgeTest$Modern;->failure:Ljava/lang/Throwable;

    if-nez p0, :cond_14

    const/4 p0, 0x0

    aget-object p0, p3, p0

    return-object p0

    :cond_14
    throw p0
.end method
