.class Llocal/c17/groupedheader/DualSubscriptions$Radio$1;
.super Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
.source "DualSubscriptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/DualSubscriptions$Radio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Llocal/c17/groupedheader/DualSubscriptions$Radio;


# direct methods
.method constructor <init>(Llocal/c17/groupedheader/DualSubscriptions$Radio;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 196
    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio$1;->this$0:Llocal/c17/groupedheader/DualSubscriptions$Radio;

    invoke-direct {p0}, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onRegistered(Landroid/telephony/ims/ImsRegistrationAttributes;)V
    .registers 6

    :try_start_1629

    .line 198
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio$1;->this$0:Llocal/c17/groupedheader/DualSubscriptions$Radio;

    invoke-virtual {p1}, Landroid/telephony/ims/ImsRegistrationAttributes;->getAttributeFlags()I

    move-result v1

    const/4 v2, 0x1

    and-int/2addr v1, v2

    const/4 v3, 0x2

    if-eqz v1, :cond_d

    .line 199
    move v2, v3

    goto :goto_15

    :cond_d
    invoke-virtual {p1}, Landroid/telephony/ims/ImsRegistrationAttributes;->getTransportType()I

    move-result p1

    if-ne p1, v3, :cond_14

    .line 200
    goto :goto_15

    :cond_14
    const/4 v2, 0x0

    :goto_15
    iput v2, v0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->imsTransport:I

    .line 201
    iget-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio$1;->this$0:Llocal/c17/groupedheader/DualSubscriptions$Radio;

    iget-object p1, p1, Llocal/c17/groupedheader/DualSubscriptions$Radio;->owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    invoke-virtual {p1}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->emit()V

    .line 202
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

.method public onUnregistered(Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 3

    :try_start_1629

    .line 204
    iget-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio$1;->this$0:Llocal/c17/groupedheader/DualSubscriptions$Radio;

    const/4 v0, 0x0

    iput v0, p1, Llocal/c17/groupedheader/DualSubscriptions$Radio;->imsTransport:I

    .line 205
    iget-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio$1;->this$0:Llocal/c17/groupedheader/DualSubscriptions$Radio;

    iget-object p1, p1, Llocal/c17/groupedheader/DualSubscriptions$Radio;->owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    invoke-virtual {p1}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->emit()V

    .line 206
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
