.class public final synthetic Llocal/c17/groupedheader/CrashGuard$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>([ZLjava/util/concurrent/CountDownLatch;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/c17/groupedheader/CrashGuard$$ExternalSyntheticLambda0;->f$0:[Z

    iput-object p2, p0, Llocal/c17/groupedheader/CrashGuard$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Llocal/c17/groupedheader/CrashGuard$$ExternalSyntheticLambda0;->f$0:[Z

    iget-object p0, p0, Llocal/c17/groupedheader/CrashGuard$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/CountDownLatch;

    invoke-static {v0, p0}, Llocal/c17/groupedheader/CrashGuard;->lambda$stop$0([ZLjava/util/concurrent/CountDownLatch;)V

    return-void
.end method
