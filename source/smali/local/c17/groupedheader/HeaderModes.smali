.class final Llocal/c17/groupedheader/HeaderModes;
.super Ljava/lang/Object;
.source "HeaderModes.java"


# static fields
.field private static final OPLUS_HIGH_PERFORMANCE:Ljava/lang/String; = "high_performance_mode_on"


# instance fields
.field private againAt:J

.field dnd:Z

.field flight:Z

.field interruptionFilter:I

.field nfc:Z

.field notificationBlock:Z

.field private owner:Landroid/content/Context;

.field performance:Z

.field ringer:I

.field zenMode:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 17
    iput v0, p0, Llocal/c17/groupedheader/HeaderModes;->ringer:I

    .line 18
    iput v0, p0, Llocal/c17/groupedheader/HeaderModes;->interruptionFilter:I

    iput v0, p0, Llocal/c17/groupedheader/HeaderModes;->zenMode:I

    return-void
.end method


# virtual methods
.method read(Landroid/content/Context;)V
    .registers 8

    .line 21
    const-string v0, "high_performance_mode_on"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 22
    iget-object v3, p0, Llocal/c17/groupedheader/HeaderModes;->owner:Landroid/content/Context;

    if-ne v3, p1, :cond_12

    iget-wide v3, p0, Llocal/c17/groupedheader/HeaderModes;->againAt:J

    cmp-long v3, v1, v3

    if-gez v3, :cond_12

    goto/16 :goto_b1

    .line 23
    :cond_12
    iput-object p1, p0, Llocal/c17/groupedheader/HeaderModes;->owner:Landroid/content/Context;

    const-wide/16 v3, 0x3e8

    add-long/2addr v1, v3

    .line 24
    iput-wide v1, p0, Llocal/c17/groupedheader/HeaderModes;->againAt:J

    const/4 v1, 0x0

    .line 25
    iput-boolean v1, p0, Llocal/c17/groupedheader/HeaderModes;->notificationBlock:Z

    iput-boolean v1, p0, Llocal/c17/groupedheader/HeaderModes;->performance:Z

    iput-boolean v1, p0, Llocal/c17/groupedheader/HeaderModes;->dnd:Z

    iput-boolean v1, p0, Llocal/c17/groupedheader/HeaderModes;->nfc:Z

    iput-boolean v1, p0, Llocal/c17/groupedheader/HeaderModes;->flight:Z

    const/4 v2, -0x1

    .line 26
    iput v2, p0, Llocal/c17/groupedheader/HeaderModes;->ringer:I

    .line 27
    iput v2, p0, Llocal/c17/groupedheader/HeaderModes;->zenMode:I

    iput v2, p0, Llocal/c17/groupedheader/HeaderModes;->interruptionFilter:I

    const/4 v3, 0x1

    .line 29
    :try_start_2c
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 30
    const-string v5, "airplane_mode_on"

    invoke-static {v4, v5, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v3, :cond_3a

    move v4, v3

    goto :goto_3b

    :cond_3a
    move v4, v1

    :goto_3b
    iput-boolean v4, p0, Llocal/c17/groupedheader/HeaderModes;->flight:Z
    :try_end_3d
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_3d} :catch_3d

    .line 33
    :catch_3d
    :try_start_3d
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 34
    invoke-static {v4, v0, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v5

    if-gez v5, :cond_4b

    .line 35
    invoke-static {v4, v0, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v5

    :cond_4b
    if-ne v5, v3, :cond_4f

    move v0, v3

    goto :goto_50

    :cond_4f
    move v0, v1

    .line 36
    :goto_50
    iput-boolean v0, p0, Llocal/c17/groupedheader/HeaderModes;->performance:Z
    :try_end_52
    .catch Ljava/lang/RuntimeException; {:try_start_3d .. :try_end_52} :catch_52

    .line 39
    :catch_52
    :try_start_52
    invoke-static {p1}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    move-result-object v0

    if-eqz v0, :cond_60

    .line 40
    invoke-virtual {v0}, Landroid/nfc/NfcAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_60

    move v0, v3

    goto :goto_61

    :cond_60
    move v0, v1

    :goto_61
    iput-boolean v0, p0, Llocal/c17/groupedheader/HeaderModes;->nfc:Z
    :try_end_63
    .catch Ljava/lang/RuntimeException; {:try_start_52 .. :try_end_63} :catch_63

    .line 43
    :catch_63
    :try_start_63
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_82

    .line 45
    invoke-virtual {v0}, Landroid/app/NotificationManager;->getCurrentInterruptionFilter()I

    move-result v0

    iput v0, p0, Llocal/c17/groupedheader/HeaderModes;->interruptionFilter:I

    const/4 v4, 0x2

    if-eq v0, v4, :cond_7f

    const/4 v4, 0x4

    if-eq v0, v4, :cond_7f

    const/4 v4, 0x3

    if-ne v0, v4, :cond_7d

    goto :goto_7f

    :cond_7d
    move v0, v1

    goto :goto_80

    :cond_7f
    :goto_7f
    move v0, v3

    .line 46
    :goto_80
    iput-boolean v0, p0, Llocal/c17/groupedheader/HeaderModes;->dnd:Z
    :try_end_82
    .catch Ljava/lang/RuntimeException; {:try_start_63 .. :try_end_82} :catch_82

    .line 52
    :catch_82
    :cond_82
    :try_start_82
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "zen_mode"

    invoke-static {v0, v4, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Llocal/c17/groupedheader/HeaderModes;->zenMode:I

    if-lez v0, :cond_92

    .line 53
    iput-boolean v3, p0, Llocal/c17/groupedheader/HeaderModes;->dnd:Z
    :try_end_92
    .catch Ljava/lang/RuntimeException; {:try_start_82 .. :try_end_92} :catch_92

    .line 56
    :catch_92
    :cond_92
    :try_start_92
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "qs_no_disturb"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_9f

    move v1, v3

    :cond_9f
    iput-boolean v1, p0, Llocal/c17/groupedheader/HeaderModes;->notificationBlock:Z
    :try_end_a1
    .catch Ljava/lang/RuntimeException; {:try_start_92 .. :try_end_a1} :catch_a1

    .line 59
    :catch_a1
    :try_start_a1
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    if-eqz p1, :cond_b1

    .line 60
    invoke-virtual {p1}, Landroid/media/AudioManager;->getRingerMode()I

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/HeaderModes;->ringer:I
    :try_end_b1
    .catch Ljava/lang/RuntimeException; {:try_start_a1 .. :try_end_b1} :catch_b1

    :catch_b1
    :cond_b1
    :goto_b1
    return-void
.end method

.method reset()V
    .registers 3

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Llocal/c17/groupedheader/HeaderModes;->owner:Landroid/content/Context;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Llocal/c17/groupedheader/HeaderModes;->againAt:J

    return-void
.end method
