.class final Llocal/c17/groupedheader/WifiIndicator;
.super Ljava/lang/Object;
.source "WifiIndicator.java"


# static fields
.field static final NOT_CONNECTED:I = -0x1

.field static final UNKNOWN_STRENGTH:I


# instance fields
.field private lastBlocked:Z

.field private lastNativeWifi:Z

.field private level:I

.field private owner:Landroid/content/Context;

.field private refreshAt:J

.field private vpn:Z


# direct methods
.method constructor <init>()V
    .registers 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 19
    iput v0, p0, Llocal/c17/groupedheader/WifiIndicator;->level:I

    return-void
.end method


# virtual methods
.method read(Landroid/content/Context;ZZ)I
    .registers 13

    .line 23
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 24
    iget-object v2, p0, Llocal/c17/groupedheader/WifiIndicator;->owner:Landroid/content/Context;

    if-ne p1, v2, :cond_19

    iget-boolean v2, p0, Llocal/c17/groupedheader/WifiIndicator;->lastNativeWifi:Z

    if-ne p2, v2, :cond_19

    iget-boolean v2, p0, Llocal/c17/groupedheader/WifiIndicator;->lastBlocked:Z

    if-ne p3, v2, :cond_19

    iget-wide v2, p0, Llocal/c17/groupedheader/WifiIndicator;->refreshAt:J

    cmp-long v2, v0, v2

    if-gez v2, :cond_19

    iget p0, p0, Llocal/c17/groupedheader/WifiIndicator;->level:I

    return p0

    .line 25
    :cond_19
    iput-object p1, p0, Llocal/c17/groupedheader/WifiIndicator;->owner:Landroid/content/Context;

    .line 26
    iput-boolean p2, p0, Llocal/c17/groupedheader/WifiIndicator;->lastNativeWifi:Z

    .line 27
    iput-boolean p3, p0, Llocal/c17/groupedheader/WifiIndicator;->lastBlocked:Z

    const-wide/16 v2, 0x3e8

    add-long/2addr v0, v2

    .line 28
    iput-wide v0, p0, Llocal/c17/groupedheader/WifiIndicator;->refreshAt:J

    const/4 v0, 0x0

    if-nez p3, :cond_2b

    if-eqz p2, :cond_2b

    move v1, v0

    goto :goto_2c

    :cond_2b
    const/4 v1, -0x1

    .line 29
    :goto_2c
    iput v1, p0, Llocal/c17/groupedheader/WifiIndicator;->level:I

    .line 30
    iput-boolean v0, p0, Llocal/c17/groupedheader/WifiIndicator;->vpn:Z

    .line 32
    :try_start_30
    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    const/4 v2, 0x0

    if-nez v1, :cond_3d

    move-object v3, v2

    goto :goto_41

    .line 33
    :cond_3d
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v3

    :goto_41
    if-nez v3, :cond_45

    move-object v3, v2

    goto :goto_49

    .line 34
    :cond_45
    invoke-virtual {v1, v3}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v3

    :goto_49
    const/4 v4, 0x1

    if-eqz v3, :cond_55

    const/4 v5, 0x4

    .line 35
    invoke-virtual {v3, v5}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v5

    if-eqz v5, :cond_55

    move v5, v4

    goto :goto_56

    :cond_55
    move v5, v0

    :goto_56
    iput-boolean v5, p0, Llocal/c17/groupedheader/WifiIndicator;->vpn:Z

    if-eqz p3, :cond_5d

    .line 36
    iget p0, p0, Llocal/c17/groupedheader/WifiIndicator;->level:I

    return p0

    :cond_5d
    if-eqz v3, :cond_66

    .line 37
    invoke-virtual {v3, v4}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p3

    if-eqz p3, :cond_66

    goto :goto_67

    :cond_66
    move-object v3, v2

    :goto_67
    if-nez v3, :cond_98

    if-nez p2, :cond_98

    if-eqz v1, :cond_98

    .line 40
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object p3

    array-length v5, p3

    move v6, v0

    :goto_73
    if-ge v6, v5, :cond_98

    aget-object v7, p3, v6

    .line 41
    invoke-virtual {v1, v7}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v7

    if-eqz v7, :cond_95

    .line 42
    invoke-virtual {v7, v4}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v8

    if-eqz v8, :cond_95

    const/16 v8, 0xc

    .line 43
    invoke-virtual {v7, v8}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v8

    if-eqz v8, :cond_95

    const/16 v8, 0xf

    .line 44
    invoke-virtual {v7, v8}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v8

    if-eqz v8, :cond_95

    move-object v3, v7

    goto :goto_98

    :cond_95
    add-int/lit8 v6, v6, 0x1

    goto :goto_73

    :cond_98
    :goto_98
    if-nez v3, :cond_9f

    if-nez p2, :cond_9f

    .line 50
    iget p0, p0, Llocal/c17/groupedheader/WifiIndicator;->level:I

    return p0

    .line 51
    :cond_9f
    iput v0, p0, Llocal/c17/groupedheader/WifiIndicator;->level:I

    if-nez v3, :cond_a5

    move-object p2, v2

    goto :goto_a9

    .line 52
    :cond_a5
    invoke-virtual {v3}, Landroid/net/NetworkCapabilities;->getTransportInfo()Landroid/net/TransportInfo;

    move-result-object p2

    .line 53
    :goto_a9
    instance-of p3, p2, Landroid/net/wifi/WifiInfo;

    const/16 v0, -0x7f

    if-eqz p3, :cond_b6

    check-cast p2, Landroid/net/wifi/WifiInfo;

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p2

    goto :goto_b7

    :cond_b6
    move p2, v0

    :goto_b7
    if-le p2, v0, :cond_bb

    if-ltz p2, :cond_db

    .line 55
    :cond_bb
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    if-nez p2, :cond_c2

    goto :goto_c3

    :cond_c2
    move-object p1, p2

    .line 56
    :goto_c3
    const-class p2, Landroid/net/wifi/WifiManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    if-nez p1, :cond_ce

    goto :goto_d2

    .line 57
    :cond_ce
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v2

    :goto_d2
    if-nez v2, :cond_d6

    move p2, v0

    goto :goto_db

    .line 58
    :cond_d6
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p1

    move p2, p1

    :cond_db
    :goto_db
    if-le p2, v0, :cond_e6

    if-gez p2, :cond_e6

    const/4 p1, 0x5

    .line 60
    invoke-static {p2, p1}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/WifiIndicator;->level:I
    :try_end_e6
    .catch Ljava/lang/RuntimeException; {:try_start_30 .. :try_end_e6} :catch_e6

    .line 62
    :catch_e6
    :cond_e6
    iget p0, p0, Llocal/c17/groupedheader/WifiIndicator;->level:I

    return p0
.end method

.method reset()V
    .registers 3

    const/4 v0, 0x0

    .line 66
    iput-object v0, p0, Llocal/c17/groupedheader/WifiIndicator;->owner:Landroid/content/Context;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Llocal/c17/groupedheader/WifiIndicator;->refreshAt:J

    const/4 v0, -0x1

    iput v0, p0, Llocal/c17/groupedheader/WifiIndicator;->level:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Llocal/c17/groupedheader/WifiIndicator;->vpn:Z

    return-void
.end method

.method vpnActive()Z
    .registers 1

    .line 65
    iget-boolean p0, p0, Llocal/c17/groupedheader/WifiIndicator;->vpn:Z

    return p0
.end method
