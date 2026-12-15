.class final Llocal/c17/groupedheader/DualSubscriptions$Watch;
.super Ljava/lang/Object;
.source "DualSubscriptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/DualSubscriptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Watch"
.end annotation


# instance fields
.field closed:Z

.field final context:Landroid/content/Context;

.field dataId:I

.field observer:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

.field final phones:Landroid/telephony/TelephonyManager;

.field final radios:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Llocal/c17/groupedheader/DualSubscriptions$Radio;",
            ">;"
        }
    .end annotation
.end field

.field final subscriptions:Landroid/telephony/SubscriptionManager;

.field final synthetic this$0:Llocal/c17/groupedheader/DualSubscriptions;

.field final thread:Landroid/os/HandlerThread;

.field final worker:Landroid/os/Handler;


# direct methods
.method constructor <init>(Llocal/c17/groupedheader/DualSubscriptions;Landroid/content/Context;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 96
    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->this$0:Llocal/c17/groupedheader/DualSubscriptions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "C17 dual SIM"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->thread:Landroid/os/HandlerThread;

    .line 91
    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->radios:Ljava/util/ArrayList;

    .line 97
    iput-object p2, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->context:Landroid/content/Context;

    .line 98
    const-class p1, Landroid/telephony/SubscriptionManager;

    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/SubscriptionManager;

    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->subscriptions:Landroid/telephony/SubscriptionManager;

    .line 99
    const-class p1, Landroid/telephony/TelephonyManager;

    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->phones:Landroid/telephony/TelephonyManager;

    .line 100
    iget-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 101
    new-instance p1, Landroid/os/Handler;

    iget-object p2, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->worker:Landroid/os/Handler;

    .line 102
    return-void
.end method


# virtual methods
.method clearRadios()V
    .registers 3

    .line 171
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->radios:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llocal/c17/groupedheader/DualSubscriptions$Radio;

    invoke-virtual {v1}, Llocal/c17/groupedheader/DualSubscriptions$Radio;->stop()V

    goto :goto_6

    .line 172
    :cond_16
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->radios:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 173
    return-void
.end method

.method close()V
    .registers 3

    .line 176
    const/4 v0, 0x1

    iput-boolean v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->closed:Z

    .line 177
    invoke-virtual {p0}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->clearRadios()V

    .line 179
    :try_start_6
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->observer:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    if-eqz v0, :cond_13

    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->subscriptions:Landroid/telephony/SubscriptionManager;

    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->observer:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    invoke-virtual {v0, v1}, Landroid/telephony/SubscriptionManager;->removeOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_11} :catch_12

    goto :goto_13

    .line 180
    :catch_12
    move-exception v0

    :cond_13
    :goto_13
    nop

    .line 181
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 182
    return-void
.end method

.method emit()V
    .registers 9

    .line 154
    iget-boolean v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->closed:Z

    if-nez v0, :cond_54

    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->radios:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_55

    const/4 v1, 0x2

    if-eq v0, v1, :cond_11

    goto :goto_54

    .line 155
    :cond_11
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->radios:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llocal/c17/groupedheader/DualSubscriptions$Radio;

    iget-object v2, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->radios:Ljava/util/ArrayList;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llocal/c17/groupedheader/DualSubscriptions$Radio;

    .line 156
    iget v4, v2, Llocal/c17/groupedheader/DualSubscriptions$Radio;->id:I

    iget v5, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->dataId:I

    if-ne v4, v5, :cond_2b

    move v4, v3

    goto :goto_2c

    :cond_2b
    move v4, v1

    .line 157
    :goto_2c
    new-instance v5, Llocal/c17/groupedheader/DualSubscriptions$Pair;

    if-eqz v4, :cond_32

    move-object v6, v2

    goto :goto_33

    :cond_32
    move-object v6, v0

    :goto_33
    invoke-virtual {v6}, Llocal/c17/groupedheader/DualSubscriptions$Radio;->line()Llocal/c17/groupedheader/DualSubscriptions$Line;

    move-result-object v6

    if-eqz v4, :cond_3b

    move-object v4, v0

    goto :goto_3c

    :cond_3b
    move-object v4, v2

    :goto_3c
    invoke-virtual {v4}, Llocal/c17/groupedheader/DualSubscriptions$Radio;->line()Llocal/c17/groupedheader/DualSubscriptions$Line;

    move-result-object v4

    iget v0, v0, Llocal/c17/groupedheader/DualSubscriptions$Radio;->id:I

    iget v7, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->dataId:I

    if-eq v0, v7, :cond_4c

    iget v0, v2, Llocal/c17/groupedheader/DualSubscriptions$Radio;->id:I

    iget v2, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->dataId:I

    if-ne v0, v2, :cond_4d

    :cond_4c
    move v1, v3

    :cond_4d
    invoke-direct {v5, v6, v4, v1}, Llocal/c17/groupedheader/DualSubscriptions$Pair;-><init>(Llocal/c17/groupedheader/DualSubscriptions$Line;Llocal/c17/groupedheader/DualSubscriptions$Line;Z)V

    invoke-virtual {p0, v5}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->publish(Llocal/c17/groupedheader/DualSubscriptions$Pair;)V

    .line 159
    return-void

    .line 154
    :cond_54
    :goto_54
    return-void

    :cond_55
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->radios:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llocal/c17/groupedheader/DualSubscriptions$Radio;

    invoke-virtual {v0}, Llocal/c17/groupedheader/DualSubscriptions$Radio;->line()Llocal/c17/groupedheader/DualSubscriptions$Line;

    move-result-object v0

    new-instance v2, Llocal/c17/groupedheader/DualSubscriptions$Pair;

    const/4 v3, 0x1

    invoke-direct {v2, v0, v1, v3}, Llocal/c17/groupedheader/DualSubscriptions$Pair;-><init>(Llocal/c17/groupedheader/DualSubscriptions$Line;Llocal/c17/groupedheader/DualSubscriptions$Line;Z)V

    invoke-virtual {p0, v2}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->publish(Llocal/c17/groupedheader/DualSubscriptions$Pair;)V

    return-void
.end method

.method synthetic lambda$publish$0$local-c17-groupedheader-DualSubscriptions$Watch(Llocal/c17/groupedheader/DualSubscriptions$Pair;)V
    .registers 3

    :try_start_1629

    .line 163
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->this$0:Llocal/c17/groupedheader/DualSubscriptions;

    invoke-static {v0}, Llocal/c17/groupedheader/DualSubscriptions;->access$100(Llocal/c17/groupedheader/DualSubscriptions;)Llocal/c17/groupedheader/DualSubscriptions$Watch;

    move-result-object v0

    if-ne v0, p0, :cond_27

    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->this$0:Llocal/c17/groupedheader/DualSubscriptions;

    iget-object v0, v0, Llocal/c17/groupedheader/DualSubscriptions;->pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    if-eq v0, p1, :cond_27

    if-eqz p1, :cond_1a

    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->this$0:Llocal/c17/groupedheader/DualSubscriptions;

    iget-object v0, v0, Llocal/c17/groupedheader/DualSubscriptions;->pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    invoke-virtual {p1, v0}, Llocal/c17/groupedheader/DualSubscriptions$Pair;->same(Llocal/c17/groupedheader/DualSubscriptions$Pair;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 164
    :cond_1a
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->this$0:Llocal/c17/groupedheader/DualSubscriptions;

    iput-object p1, v0, Llocal/c17/groupedheader/DualSubscriptions;->pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    .line 165
    iget-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->this$0:Llocal/c17/groupedheader/DualSubscriptions;

    invoke-static {p1}, Llocal/c17/groupedheader/DualSubscriptions;->access$200(Llocal/c17/groupedheader/DualSubscriptions;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 167
    :cond_27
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

.method publish(Llocal/c17/groupedheader/DualSubscriptions$Pair;)V
    .registers 4

    .line 162
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->this$0:Llocal/c17/groupedheader/DualSubscriptions;

    invoke-static {v0}, Llocal/c17/groupedheader/DualSubscriptions;->access$000(Llocal/c17/groupedheader/DualSubscriptions;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llocal/c17/groupedheader/DualSubscriptions$Watch$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Llocal/c17/groupedheader/DualSubscriptions$Watch$$ExternalSyntheticLambda0;-><init>(Llocal/c17/groupedheader/DualSubscriptions$Watch;Llocal/c17/groupedheader/DualSubscriptions$Pair;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 168
    return-void
.end method

.method refresh()V
    .registers 9

    .line 119
    iget-boolean v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->closed:Z

    if-eqz v0, :cond_5

    return-void

    .line 121
    :cond_5
    const/4 v0, 0x0

    :try_start_6
    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->subscriptions:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v1}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v1

    .line 122
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getActiveDataSubscriptionId()I

    move-result v2

    iput v2, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->dataId:I

    .line 123
    iget v2, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->dataId:I

    if-gez v2, :cond_1c

    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v2

    iput v2, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->dataId:I

    .line 124
    :cond_1c
    new-instance v2, Llocal/c17/groupedheader/DualSubscriptions$Watch$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Llocal/c17/groupedheader/DualSubscriptions$Watch$$ExternalSyntheticLambda1;-><init>()V

    new-instance v3, Llocal/c17/groupedheader/DualSubscriptions$Watch$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Llocal/c17/groupedheader/DualSubscriptions$Watch$$ExternalSyntheticLambda2;-><init>()V

    new-instance v4, Llocal/c17/groupedheader/DualSubscriptions$Watch$$ExternalSyntheticLambda3;

    invoke-direct {v4}, Llocal/c17/groupedheader/DualSubscriptions$Watch$$ExternalSyntheticLambda3;-><init>()V

    iget v5, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->dataId:I

    invoke-static {v1, v2, v3, v4, v5}, Llocal/c17/groupedheader/SimLines;->select(Ljava/util/List;Ljava/util/function/ToIntFunction;Ljava/util/function/ToIntFunction;Ljava/util/function/Predicate;I)Ljava/util/List;

    move-result-object v1

    .line 126
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v3}, Llocal/c17/groupedheader/HeaderDiagnostics;->subscriptionCount(I)V

    if-nez v3, :cond_41

    .line 127
    invoke-virtual {p0}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->clearRadios()V

    .line 128
    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->publish(Llocal/c17/groupedheader/DualSubscriptions$Pair;)V

    .line 129
    return-void

    .line 131
    :cond_41
    iget-object v2, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->radios:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v2, v3, :cond_4d

    move v2, v4

    goto :goto_4e

    :cond_4d
    move v2, v5

    .line 132
    :goto_4e
    move v6, v5

    :goto_4f
    if-eqz v2, :cond_85

    if-ge v6, v3, :cond_85

    .line 133
    iget-object v2, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->radios:Ljava/util/ArrayList;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llocal/c17/groupedheader/DualSubscriptions$Radio;

    iget v2, v2, Llocal/c17/groupedheader/DualSubscriptions$Radio;->id:I

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/telephony/SubscriptionInfo;

    invoke-virtual {v7}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v7

    if-ne v2, v7, :cond_81

    iget-object v2, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->radios:Ljava/util/ArrayList;

    .line 134
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llocal/c17/groupedheader/DualSubscriptions$Radio;

    iget v2, v2, Llocal/c17/groupedheader/DualSubscriptions$Radio;->slot:I

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/telephony/SubscriptionInfo;

    invoke-virtual {v7}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v7

    if-ne v2, v7, :cond_81

    move v2, v4

    goto :goto_82

    :cond_81
    move v2, v5

    .line 132
    :goto_82
    add-int/lit8 v6, v6, 0x1

    goto :goto_4f

    .line 136
    :cond_85
    if-nez v2, :cond_a3

    .line 137
    invoke-virtual {p0}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->clearRadios()V

    .line 138
    nop

    :goto_8b
    if-ge v5, v3, :cond_b9

    .line 139
    new-instance v2, Llocal/c17/groupedheader/DualSubscriptions$Radio;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/SubscriptionInfo;

    invoke-direct {v2, p0, v4}, Llocal/c17/groupedheader/DualSubscriptions$Radio;-><init>(Llocal/c17/groupedheader/DualSubscriptions$Watch;Landroid/telephony/SubscriptionInfo;)V

    .line 140
    iget-object v4, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->radios:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 141
    invoke-virtual {v2}, Llocal/c17/groupedheader/DualSubscriptions$Radio;->start()V

    .line 138
    add-int/lit8 v5, v5, 0x1

    goto :goto_8b

    .line 144
    :cond_a3
    nop

    :goto_a4
    if-ge v5, v3, :cond_b9

    iget-object v2, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->radios:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llocal/c17/groupedheader/DualSubscriptions$Radio;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/SubscriptionInfo;

    iput-object v4, v2, Llocal/c17/groupedheader/DualSubscriptions$Radio;->subscription:Landroid/telephony/SubscriptionInfo;

    add-int/lit8 v5, v5, 0x1

    goto :goto_a4

    .line 146
    :cond_b9
    invoke-virtual {p0}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->emit()V
    :try_end_bc
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_bc} :catch_bd
    .catch Ljava/lang/LinkageError; {:try_start_6 .. :try_end_bc} :catch_bd
    .catch Ljava/lang/AssertionError; {:try_start_6 .. :try_end_bc} :catch_bd

    .line 150
    goto :goto_c7

    .line 147
    :catch_bd
    move-exception v1

    invoke-static {v1}, Llocal/c17/groupedheader/HeaderDiagnostics;->subscriptionFailure(Ljava/lang/Throwable;)V

    .line 148
    invoke-virtual {p0}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->clearRadios()V

    .line 149
    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->publish(Llocal/c17/groupedheader/DualSubscriptions$Pair;)V

    .line 151
    :goto_c7
    return-void
.end method

.method subscribe()V
    .registers 4

    .line 105
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->subscriptions:Landroid/telephony/SubscriptionManager;

    if-eqz v0, :cond_31

    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->phones:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_9

    goto :goto_31

    .line 106
    :cond_9
    new-instance v0, Llocal/c17/groupedheader/DualSubscriptions$Watch$1;

    invoke-direct {v0, p0}, Llocal/c17/groupedheader/DualSubscriptions$Watch$1;-><init>(Llocal/c17/groupedheader/DualSubscriptions$Watch;)V

    iput-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->observer:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    .line 110
    :try_start_10
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->subscriptions:Landroid/telephony/SubscriptionManager;

    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->worker:Landroid/os/Handler;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Llocal/c17/groupedheader/DualSubscriptions$Radio$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Llocal/c17/groupedheader/DualSubscriptions$Radio$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch;->observer:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    invoke-virtual {v0, v2, v1}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Ljava/util/concurrent/Executor;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 111
    invoke-virtual {p0}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->refresh()V
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_24} :catch_25
    .catch Ljava/lang/LinkageError; {:try_start_10 .. :try_end_24} :catch_25
    .catch Ljava/lang/AssertionError; {:try_start_10 .. :try_end_24} :catch_25

    .line 115
    goto :goto_30

    .line 112
    :catch_25
    move-exception v0

    invoke-static {v0}, Llocal/c17/groupedheader/HeaderDiagnostics;->subscriptionFailure(Ljava/lang/Throwable;)V

    .line 113
    invoke-virtual {p0}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->clearRadios()V

    .line 114
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->publish(Llocal/c17/groupedheader/DualSubscriptions$Pair;)V

    .line 116
    :goto_30
    return-void

    .line 105
    :cond_31
    :goto_31
    return-void
.end method
