.class Llocal/c17/groupedheader/WifiSpacing$1;
.super Ljava/lang/Object;
.source "WifiSpacing.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/c17/groupedheader/WifiSpacing;->track(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 3

    :try_start_1629

    .line 293
    invoke-static {p1}, Llocal/c17/groupedheader/WifiSpacing;->access$000(Landroid/view/View;)V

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

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 3

    :try_start_1629

    .line 294
    invoke-static {p1}, Llocal/c17/groupedheader/WifiSpacing;->access$100(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Llocal/c17/groupedheader/WifiSpacing;->access$200(Landroid/view/View;)V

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
