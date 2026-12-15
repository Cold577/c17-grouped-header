.class Llocal/c17/groupedheader/HeaderButtons$1;
.super Ljava/lang/Object;
.source "HeaderButtons.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/HeaderButtons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Llocal/c17/groupedheader/HeaderButtons;


# direct methods
.method constructor <init>(Llocal/c17/groupedheader/HeaderButtons;)V
    .registers 2

    .line 32
    iput-object p1, p0, Llocal/c17/groupedheader/HeaderButtons$1;->this$0:Llocal/c17/groupedheader/HeaderButtons;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 3

    :try_start_1629

    .line 34
    iget-object p0, p0, Llocal/c17/groupedheader/HeaderButtons$1;->this$0:Llocal/c17/groupedheader/HeaderButtons;

    invoke-virtual {p0}, Llocal/c17/groupedheader/HeaderButtons;->clear()V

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
