.class Llocal/c17/groupedheader/RotationState$1;
.super Landroid/database/ContentObserver;
.source "RotationState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/c17/groupedheader/RotationState;-><init>(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Llocal/c17/groupedheader/RotationState;


# direct methods
.method constructor <init>(Llocal/c17/groupedheader/RotationState;Landroid/os/Handler;)V
    .registers 3

    .line 22
    iput-object p1, p0, Llocal/c17/groupedheader/RotationState$1;->this$0:Llocal/c17/groupedheader/RotationState;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 4

    :try_start_1629

    .line 24
    iget-object p1, p0, Llocal/c17/groupedheader/RotationState$1;->this$0:Llocal/c17/groupedheader/RotationState;

    invoke-static {p1}, Llocal/c17/groupedheader/RotationState;->access$000(Llocal/c17/groupedheader/RotationState;)Landroid/content/ContentResolver;

    move-result-object p1

    if-nez p1, :cond_9

    return-void

    .line 25
    :cond_9
    iget-object p1, p0, Llocal/c17/groupedheader/RotationState$1;->this$0:Llocal/c17/groupedheader/RotationState;

    const-wide/16 v0, 0x0

    invoke-static {p1, v0, v1}, Llocal/c17/groupedheader/RotationState;->access$102(Llocal/c17/groupedheader/RotationState;J)J

    .line 26
    iget-object p0, p0, Llocal/c17/groupedheader/RotationState$1;->this$0:Llocal/c17/groupedheader/RotationState;

    invoke-static {p0}, Llocal/c17/groupedheader/RotationState;->access$200(Llocal/c17/groupedheader/RotationState;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :try_end_1629
    .catch Ljava/lang/RuntimeException; {:try_start_1629 .. :try_end_1629} :catch_1629
    .catch Ljava/lang/LinkageError; {:try_start_1629 .. :try_end_1629} :catch_1629
    .catch Ljava/lang/AssertionError; {:try_start_1629 .. :try_end_1629} :catch_1629

    return-void

    :catch_1629
    move-exception v0

    invoke-static {v0}, Llocal/c17/groupedheader/CrashGuard;->fault(Ljava/lang/Throwable;)V

    return-void

.end method
