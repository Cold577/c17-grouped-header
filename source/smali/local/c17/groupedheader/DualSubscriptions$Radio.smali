.class final Llocal/c17/groupedheader/DualSubscriptions$Radio;
.super Landroid/telephony/TelephonyCallback;
.source "DualSubscriptions.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$ServiceStateListener;
.implements Landroid/telephony/TelephonyCallback$SignalStrengthsListener;
.implements Landroid/telephony/TelephonyCallback$DisplayInfoListener;
.implements Landroid/telephony/TelephonyCallback$ActiveDataSubscriptionIdListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/DualSubscriptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Radio"
.end annotation


# instance fields
.field final id:I

.field ims:Landroid/telephony/ims/ImsMmTelManager;

.field imsTransport:I

.field level:I

.field network:I

.field override:I

.field final owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

.field final phone:Landroid/telephony/TelephonyManager;

.field final registration:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

.field final slot:I

.field state:Landroid/telephony/ServiceState;

.field subscription:Landroid/telephony/SubscriptionInfo;


# direct methods
.method constructor <init>(Llocal/c17/groupedheader/DualSubscriptions$Watch;Landroid/telephony/SubscriptionInfo;)V
    .registers 4

    .line 209
    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    .line 195
    new-instance v0, Llocal/c17/groupedheader/DualSubscriptions$Radio$1;

    invoke-direct {v0, p0}, Llocal/c17/groupedheader/DualSubscriptions$Radio$1;-><init>(Llocal/c17/groupedheader/DualSubscriptions$Radio;)V

    iput-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->registration:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 210
    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    .line 211
    iput-object p2, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->subscription:Landroid/telephony/SubscriptionInfo;

    .line 212
    invoke-virtual {p2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v0

    iput v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->id:I

    .line 213
    invoke-virtual {p2}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result p2

    iput p2, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->slot:I

    .line 214
    iget-object p1, p1, Llocal/c17/groupedheader/DualSubscriptions$Watch;->phones:Landroid/telephony/TelephonyManager;

    iget p2, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->id:I

    invoke-virtual {p1, p2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p1

    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->phone:Landroid/telephony/TelephonyManager;

    .line 215
    return-void
.end method


# virtual methods
.method line()Llocal/c17/groupedheader/DualSubscriptions$Line;
    .registers 13

    .line 256
    nop

    .line 257
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->state:Landroid/telephony/ServiceState;

    if-nez v0, :cond_7

    const/4 v0, 0x0

    goto :goto_d

    :cond_7
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->state:Landroid/telephony/ServiceState;

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getOperatorAlphaLong()Ljava/lang/String;

    move-result-object v0

    .line 258
    :goto_d
    if-eqz v0, :cond_19

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_36

    .line 259
    :cond_19
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->subscription:Landroid/telephony/SubscriptionInfo;

    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getCarrierName()Ljava/lang/CharSequence;

    move-result-object v0

    .line 260
    if-eqz v0, :cond_27

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_2d

    :cond_27
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->subscription:Landroid/telephony/SubscriptionInfo;

    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v0

    .line 261
    :cond_2d
    if-nez v0, :cond_32

    const-string v0, ""

    goto :goto_36

    :cond_32
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 263
    :cond_36
    :goto_36
    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->state:Landroid/telephony/ServiceState;

    const/4 v2, 0x0

    if-eqz v1, :cond_77

    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->state:Landroid/telephony/ServiceState;

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    if-eqz v1, :cond_77

    iget v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->imsTransport:I

    if-nez v1, :cond_77

    .line 264
    nop

    .line 265
    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->state:Landroid/telephony/ServiceState;

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfoList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_52
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_68

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/NetworkRegistrationInfo;

    .line 266
    invoke-virtual {v3}, Landroid/telephony/NetworkRegistrationInfo;->isNetworkRegistered()Z

    move-result v3

    if-eqz v3, :cond_67

    move v1, v4

    goto :goto_69

    .line 267
    :cond_67
    goto :goto_52

    .line 265
    :cond_68
    move v1, v2

    .line 268
    :goto_69
    if-nez v1, :cond_77

    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->state:Landroid/telephony/ServiceState;

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_75

    move v4, v3

    :cond_75
    move v8, v4

    goto :goto_78

    .line 270
    :cond_77
    move v8, v2

    :goto_78
    new-instance v5, Llocal/c17/groupedheader/DualSubscriptions$Line;

    iget v6, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->slot:I

    if-nez v8, :cond_80

    iget v2, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->level:I

    :cond_80
    move v7, v2

    iget v9, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->imsTransport:I

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    iget v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->network:I

    iget v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->override:I

    .line 271
    invoke-static {v0, v1}, Llocal/c17/groupedheader/DualSubscriptions;->access$300(II)Ljava/lang/String;

    move-result-object v11

    invoke-direct/range {v5 .. v11}, Llocal/c17/groupedheader/DualSubscriptions$Line;-><init>(IIIILjava/lang/String;Ljava/lang/String;)V

    .line 270
    return-object v5
.end method

.method public onActiveDataSubscriptionIdChanged(I)V
    .registers 3

    :try_start_1629

    .line 249
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    iget-object v0, v0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->radios:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 250
    :cond_b
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    iput p1, v0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->dataId:I

    .line 251
    if-gez p1, :cond_19

    iget-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0

    iput v0, p1, Llocal/c17/groupedheader/DualSubscriptions$Watch;->dataId:I

    .line 252
    :cond_19
    iget-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    invoke-virtual {p1}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->emit()V

    .line 253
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

.method public onDisplayInfoChanged(Landroid/telephony/TelephonyDisplayInfo;)V
    .registers 3

    :try_start_1629

    .line 244
    invoke-virtual {p1}, Landroid/telephony/TelephonyDisplayInfo;->getNetworkType()I

    move-result v0

    iput v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->network:I

    .line 245
    invoke-virtual {p1}, Landroid/telephony/TelephonyDisplayInfo;->getOverrideNetworkType()I

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->override:I

    .line 246
    iget-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    invoke-virtual {p1}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->emit()V

    .line 247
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

.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 3

    :try_start_1629

    .line 241
    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->state:Landroid/telephony/ServiceState;

    iget-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    invoke-virtual {p1}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->emit()V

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

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .registers 3

    :try_start_1629

    .line 242
    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->level:I

    iget-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    invoke-virtual {p1}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->emit()V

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

.method start()V
    .registers 4

    .line 218
    :try_start_0
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->phone:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    iput-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->state:Landroid/telephony/ServiceState;
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_8} :catch_9

    goto :goto_a

    :catch_9
    move-exception v0

    .line 220
    :goto_a
    :try_start_a
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->phone:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object v0

    .line 221
    if-nez v0, :cond_14

    const/4 v0, 0x0

    goto :goto_18

    :cond_14
    invoke-virtual {v0}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v0

    :goto_18
    iput v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->level:I
    :try_end_1a
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_1a} :catch_1b

    goto :goto_1c

    .line 222
    :catch_1b
    move-exception v0

    :goto_1c
    nop

    .line 223
    :try_start_1d
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->phone:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getDataNetworkType()I

    move-result v0

    iput v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->network:I
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_25} :catch_26

    goto :goto_27

    :catch_26
    move-exception v0

    .line 224
    :goto_27
    :try_start_27
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->phone:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    iget-object v1, v1, Llocal/c17/groupedheader/DualSubscriptions$Watch;->worker:Landroid/os/Handler;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Llocal/c17/groupedheader/DualSubscriptions$Radio$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Llocal/c17/groupedheader/DualSubscriptions$Radio$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    invoke-virtual {v0, v2, p0}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V
    :try_end_38
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_38} :catch_39

    goto :goto_3a

    :catch_39
    move-exception v0

    .line 226
    :goto_3a
    :try_start_3a
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    iget-object v0, v0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->context:Landroid/content/Context;

    const-class v1, Landroid/telephony/ims/ImsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/ims/ImsManager;

    .line 227
    if-eqz v0, :cond_63

    .line 228
    iget v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->id:I

    invoke-virtual {v0, v1}, Landroid/telephony/ims/ImsManager;->getImsMmTelManager(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v0

    iput-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->ims:Landroid/telephony/ims/ImsMmTelManager;

    .line 229
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->ims:Landroid/telephony/ims/ImsMmTelManager;

    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->owner:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    iget-object v1, v1, Llocal/c17/groupedheader/DualSubscriptions$Watch;->worker:Landroid/os/Handler;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Llocal/c17/groupedheader/DualSubscriptions$Radio$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Llocal/c17/groupedheader/DualSubscriptions$Radio$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->registration:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    invoke-virtual {v0, v2, v1}, Landroid/telephony/ims/ImsMmTelManager;->registerImsRegistrationCallback(Ljava/util/concurrent/Executor;Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V
    :try_end_63
    .catch Landroid/telephony/ims/ImsException; {:try_start_3a .. :try_end_63} :catch_64
    .catch Ljava/lang/RuntimeException; {:try_start_3a .. :try_end_63} :catch_64

    .line 231
    :cond_63
    goto :goto_68

    :catch_64
    move-exception v0

    const/4 v0, 0x0

    iput-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->ims:Landroid/telephony/ims/ImsMmTelManager;

    .line 232
    :goto_68
    return-void
.end method

.method stop()V
    .registers 3

    .line 235
    :try_start_0
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->phone:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, p0}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_7

    :catch_6
    move-exception v0

    .line 237
    :goto_7
    :try_start_7
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->ims:Landroid/telephony/ims/ImsMmTelManager;

    if-eqz v0, :cond_14

    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->ims:Landroid/telephony/ims/ImsMmTelManager;

    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->registration:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    invoke-virtual {v0, v1}, Landroid/telephony/ims/ImsMmTelManager;->unregisterImsRegistrationCallback(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_12} :catch_13

    goto :goto_14

    .line 238
    :catch_13
    move-exception v0

    :cond_14
    :goto_14
    nop

    .line 239
    return-void
.end method
