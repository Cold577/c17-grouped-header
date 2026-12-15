.class Llocal/c17/groupedheader/DualSubscriptions$Watch$1;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "DualSubscriptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/c17/groupedheader/DualSubscriptions$Watch;->subscribe()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Llocal/c17/groupedheader/DualSubscriptions$Watch;


# direct methods
.method constructor <init>(Llocal/c17/groupedheader/DualSubscriptions$Watch;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 106
    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch$1;->this$1:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .registers 2

    :try_start_1629

    .line 107
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch$1;->this$1:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    invoke-virtual {v0}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->refresh()V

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
