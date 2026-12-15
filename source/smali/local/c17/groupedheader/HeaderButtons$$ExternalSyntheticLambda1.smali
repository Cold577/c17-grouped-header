.class public final synthetic Llocal/c17/groupedheader/HeaderButtons$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Llocal/c17/groupedheader/HeaderButtons;


# direct methods
.method public synthetic constructor <init>(Llocal/c17/groupedheader/HeaderButtons;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/c17/groupedheader/HeaderButtons$$ExternalSyntheticLambda1;->f$0:Llocal/c17/groupedheader/HeaderButtons;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    :try_start_1629

    .line 0
    iget-object p0, p0, Llocal/c17/groupedheader/HeaderButtons$$ExternalSyntheticLambda1;->f$0:Llocal/c17/groupedheader/HeaderButtons;

    invoke-virtual {p0, p1}, Llocal/c17/groupedheader/HeaderButtons;->lambda$mount$1$local-c17-groupedheader-HeaderButtons(Landroid/view/View;)V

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
