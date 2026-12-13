.class public final synthetic Llocal/c17/groupedheader/CompatBridgeTest$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Llocal/c17/groupedheader/WifiSpacing$Host;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/c17/groupedheader/CompatBridgeTest$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p2, p0, Llocal/c17/groupedheader/CompatBridgeTest$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public final hook(Ljava/lang/reflect/Executable;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Runnable;
    .registers 4

    .line 0
    iget-object v0, p0, Llocal/c17/groupedheader/CompatBridgeTest$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object p0, p0, Llocal/c17/groupedheader/CompatBridgeTest$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-static {v0, p0, p1, p2}, Llocal/c17/groupedheader/CompatBridgeTest;->lambda$main$1(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/reflect/Executable;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Runnable;

    move-result-object p0

    return-object p0
.end method
