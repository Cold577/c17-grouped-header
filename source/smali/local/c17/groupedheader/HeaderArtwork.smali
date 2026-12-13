.class final Llocal/c17/groupedheader/HeaderArtwork;
.super Ljava/lang/Object;
.source "HeaderArtwork.java"


# static fields
.field static final HIDE_RINGER:I = -0x2

.field private static final attempted:[Z

.field private static final cache:[Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 12
    sget-object v0, Llocal/c17/groupedheader/HeaderArtworkData;->PNG:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/graphics/Bitmap;

    sput-object v0, Llocal/c17/groupedheader/HeaderArtwork;->cache:[Landroid/graphics/Bitmap;

    .line 13
    sget-object v0, Llocal/c17/groupedheader/HeaderArtworkData;->PNG:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Z

    sput-object v0, Llocal/c17/groupedheader/HeaderArtwork;->attempted:[Z

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static asset(I)Landroid/graphics/Bitmap;
    .registers 1

    if-gez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 17
    :cond_4
    invoke-static {p0}, Llocal/c17/groupedheader/HeaderArtwork;->load(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static cell(I)Landroid/graphics/Bitmap;
    .registers 2

    const/4 v0, 0x5

    .line 16
    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    add-int/lit8 p0, p0, 0x10

    invoke-static {p0}, Llocal/c17/groupedheader/HeaderArtwork;->load(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static isFlight(Ljava/lang/String;)Z
    .registers 2

    .line 22
    const-string v0, "airplane"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "airplane_mode"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "flight_mode"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method

.method static isRinger(Ljava/lang/String;)Z
    .registers 5

    .line 25
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_ce

    goto/16 :goto_c8

    :sswitch_f
    const-string v0, "status_bar_qs_vibrate_inactive"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_19

    goto/16 :goto_c8

    :cond_19
    const/16 v3, 0xe

    goto/16 :goto_c8

    :sswitch_1d
    const-string v0, "vibrate"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_27

    goto/16 :goto_c8

    :cond_27
    const/16 v3, 0xd

    goto/16 :goto_c8

    :sswitch_2b
    const-string v0, "ring"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_35

    goto/16 :goto_c8

    :cond_35
    const/16 v3, 0xc

    goto/16 :goto_c8

    :sswitch_39
    const-string v0, "mute"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_43

    goto/16 :goto_c8

    :cond_43
    const/16 v3, 0xb

    goto/16 :goto_c8

    :sswitch_47
    const-string v0, "stat_sys_ringer_silent"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_51

    goto/16 :goto_c8

    :cond_51
    const/16 v3, 0xa

    goto/16 :goto_c8

    :sswitch_55
    const-string v0, "volume"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5f

    goto/16 :goto_c8

    :cond_5f
    const/16 v3, 0x9

    goto/16 :goto_c8

    :sswitch_63
    const-string v0, "ringer_silent"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6d

    goto/16 :goto_c8

    :cond_6d
    const/16 v3, 0x8

    goto/16 :goto_c8

    :sswitch_71
    const-string v0, "silent"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7a

    goto :goto_c8

    :cond_7a
    const/4 v3, 0x7

    goto :goto_c8

    :sswitch_7c
    const-string v0, "ringer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_85

    goto :goto_c8

    :cond_85
    const/4 v3, 0x6

    goto :goto_c8

    :sswitch_87
    const-string v0, "ringer_normal"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_90

    goto :goto_c8

    :cond_90
    const/4 v3, 0x5

    goto :goto_c8

    :sswitch_92
    const-string v0, "ringer_vibrate"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9b

    goto :goto_c8

    :cond_9b
    const/4 v3, 0x4

    goto :goto_c8

    :sswitch_9d
    const-string v0, "ringer_ring"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a6

    goto :goto_c8

    :cond_a6
    const/4 v3, 0x3

    goto :goto_c8

    :sswitch_a8
    const-string v0, "status_bar_qs_mute_inactive"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b1

    goto :goto_c8

    :cond_b1
    const/4 v3, 0x2

    goto :goto_c8

    :sswitch_b3
    const-string v0, "status_bar_qs_mute_active"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_bc

    goto :goto_c8

    :cond_bc
    move v3, v1

    goto :goto_c8

    :sswitch_be
    const-string v0, "stat_sys_flavor_one_ringer_vibrate"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c7

    goto :goto_c8

    :cond_c7
    move v3, v2

    :goto_c8
    packed-switch v3, :pswitch_data_10c

    return v2

    :pswitch_cc
    return v1

    nop

    :sswitch_data_ce
    .sparse-switch
        -0x6e735756 -> :sswitch_be
        -0x69b0c398 -> :sswitch_b3
        -0x5c61b6b3 -> :sswitch_a8
        -0x583a45ae -> :sswitch_9d
        -0x523c65f3 -> :sswitch_92
        -0x393c7377 -> :sswitch_87
        -0x377c5523 -> :sswitch_7c
        -0x35c86bab -> :sswitch_71
        -0x310b9c09 -> :sswitch_63
        -0x305518e6 -> :sswitch_55
        -0x1ce0f326 -> :sswitch_47
        0x335219 -> :sswitch_39
        0x356a30 -> :sswitch_2b
        0x1ae6756f -> :sswitch_1d
        0x3d2bc23f -> :sswitch_f
    .end sparse-switch

    :pswitch_data_10c
    .packed-switch 0x0
        :pswitch_cc
        :pswitch_cc
        :pswitch_cc
        :pswitch_cc
        :pswitch_cc
        :pswitch_cc
        :pswitch_cc
        :pswitch_cc
        :pswitch_cc
        :pswitch_cc
        :pswitch_cc
        :pswitch_cc
        :pswitch_cc
        :pswitch_cc
        :pswitch_cc
    .end packed-switch
.end method

.method private static load(I)Landroid/graphics/Bitmap;
    .registers 5

    .line 67
    sget-object v0, Llocal/c17/groupedheader/HeaderArtwork;->attempted:[Z

    aget-boolean v1, v0, p0

    if-nez v1, :cond_1b

    const/4 v1, 0x1

    .line 68
    aput-boolean v1, v0, p0

    .line 70
    :try_start_9
    sget-object v0, Llocal/c17/groupedheader/HeaderArtworkData;->PNG:[Ljava/lang/String;

    aget-object v0, v0, p0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    .line 71
    sget-object v2, Llocal/c17/groupedheader/HeaderArtwork;->cache:[Landroid/graphics/Bitmap;

    array-length v3, v0

    invoke-static {v0, v1, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    aput-object v0, v2, p0
    :try_end_1b
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_1b} :catch_1b

    .line 74
    :catch_1b
    :cond_1b
    sget-object v0, Llocal/c17/groupedheader/HeaderArtwork;->cache:[Landroid/graphics/Bitmap;

    aget-object p0, v0, p0

    return-object p0
.end method

.method static ringerArtwork(I)I
    .registers 2

    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    const/16 p0, 0xa

    return p0

    :cond_6
    if-nez p0, :cond_b

    const/16 p0, 0xc

    return p0

    :cond_b
    const/4 p0, -0x1

    return p0
.end method

.method static ringerArtwork(IZ)I
    .registers 2

    .line 42
    invoke-static {p0}, Llocal/c17/groupedheader/HeaderArtwork;->ringerArtwork(I)I

    move-result p0

    return p0
.end method

.method static rotation(I)Landroid/graphics/Bitmap;
    .registers 2

    if-nez p0, :cond_8

    const/4 p0, 0x5

    .line 19
    :goto_3
    invoke-static {p0}, Llocal/c17/groupedheader/HeaderArtwork;->load(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_8
    const/4 v0, 0x1

    if-ne p0, v0, :cond_d

    const/4 p0, 0x6

    goto :goto_3

    :cond_d
    const/4 p0, 0x0

    return-object p0
.end method

.method static statusId(Ljava/lang/String;I)I
    .registers 15

    .line 45
    invoke-static {p0}, Llocal/c17/groupedheader/HeaderArtwork;->isFlight(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0xd

    if-eqz v0, :cond_9

    return v1

    .line 46
    :cond_9
    invoke-static {p0}, Llocal/c17/groupedheader/HeaderArtwork;->isRinger(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, -0x2

    const/4 v3, 0x2

    if-eqz v0, :cond_1b

    if-ne p1, v3, :cond_14

    return v2

    .line 48
    :cond_14
    invoke-static {p1}, Llocal/c17/groupedheader/HeaderArtwork;->ringerArtwork(I)I

    move-result p1

    if-ltz p1, :cond_1b

    return p1

    .line 51
    :cond_1b
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p1

    const/16 v0, 0x16

    const/16 v4, 0xf

    const/16 v5, 0xe

    const/16 v6, 0xc

    const/16 v7, 0xb

    const/16 v8, 0xa

    const/16 v9, 0x9

    const/16 v10, 0x8

    const/4 v11, 0x7

    const/4 v12, -0x1

    sparse-switch p1, :sswitch_data_228

    :goto_37
    move v1, v12

    goto/16 :goto_21a

    :sswitch_3a
    const-string p1, "location"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_43

    goto :goto_37

    :cond_43
    const/16 v1, 0x24

    goto/16 :goto_21a

    :sswitch_47
    const-string p1, "connected_display"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_50

    goto :goto_37

    :cond_50
    const/16 v1, 0x23

    goto/16 :goto_21a

    :sswitch_54
    const-string p1, "stat_sys_location"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto :goto_37

    :cond_5d
    const/16 v1, 0x22

    goto/16 :goto_21a

    :sswitch_61
    const-string p1, "performance_mode"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6a

    goto :goto_37

    :cond_6a
    const/16 v1, 0x21

    goto/16 :goto_21a

    :sswitch_6e
    const-string p1, "stat_sys_tool_block_banner_on"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_77

    goto :goto_37

    :cond_77
    const/16 v1, 0x20

    goto/16 :goto_21a

    :sswitch_7b
    const-string p1, "status_bar_qs_vibrate_inactive"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_84

    goto :goto_37

    :cond_84
    const/16 v1, 0x1f

    goto/16 :goto_21a

    :sswitch_88
    const-string p1, "qs_no_disturb"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_91

    goto :goto_37

    :cond_91
    const/16 v1, 0x1e

    goto/16 :goto_21a

    :sswitch_95
    const-string p1, "vibrate"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9e

    goto :goto_37

    :cond_9e
    const/16 v1, 0x1d

    goto/16 :goto_21a

    :sswitch_a2
    const-string p1, "alarm_clock"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ab

    goto :goto_37

    :cond_ab
    const/16 v1, 0x1c

    goto/16 :goto_21a

    :sswitch_af
    const-string p1, "high_performance_mode"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b9

    goto/16 :goto_37

    :cond_b9
    const/16 v1, 0x1b

    goto/16 :goto_21a

    :sswitch_bd
    const-string p1, "alarm"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c7

    goto/16 :goto_37

    :cond_c7
    const/16 v1, 0x1a

    goto/16 :goto_21a

    :sswitch_cb
    const-string p1, "ring"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d5

    goto/16 :goto_37

    :cond_d5
    const/16 v1, 0x19

    goto/16 :goto_21a

    :sswitch_d9
    const-string p1, "mute"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e3

    goto/16 :goto_37

    :cond_e3
    const/16 v1, 0x18

    goto/16 :goto_21a

    :sswitch_e7
    const-string p1, "zen"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f1

    goto/16 :goto_37

    :cond_f1
    const/16 v1, 0x17

    goto/16 :goto_21a

    :sswitch_f5
    const-string p1, "nfc"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ff

    goto/16 :goto_37

    :cond_ff
    move v1, v0

    goto/16 :goto_21a

    :sswitch_102
    const-string p1, "dnd"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_10c

    goto/16 :goto_37

    :cond_10c
    const/16 v1, 0x15

    goto/16 :goto_21a

    :sswitch_110
    const-string p1, "stat_sys_ringer_silent"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_11a

    goto/16 :goto_37

    :cond_11a
    const/16 v1, 0x14

    goto/16 :goto_21a

    :sswitch_11e
    const-string p1, "location_active"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_128

    goto/16 :goto_37

    :cond_128
    const/16 v1, 0x13

    goto/16 :goto_21a

    :sswitch_12c
    const-string p1, "tool_block_banner"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_136

    goto/16 :goto_37

    :cond_136
    const/16 v1, 0x12

    goto/16 :goto_21a

    :sswitch_13a
    const-string p1, "stat_sys_nfc"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_144

    goto/16 :goto_37

    :cond_144
    const/16 v1, 0x11

    goto/16 :goto_21a

    :sswitch_148
    const-string p1, "stat_sys_dnd"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_152

    goto/16 :goto_37

    :cond_152
    const/16 v1, 0x10

    goto/16 :goto_21a

    :sswitch_156
    const-string p1, "ringer_silent"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_160

    goto/16 :goto_37

    :cond_160
    move v1, v4

    goto/16 :goto_21a

    :sswitch_163
    const-string p1, "silent"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_16d

    goto/16 :goto_37

    :cond_16d
    move v1, v5

    goto/16 :goto_21a

    :sswitch_170
    const-string p1, "ringer_normal"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_21a

    goto/16 :goto_37

    :sswitch_17a
    const-string p1, "high_performance"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_184

    goto/16 :goto_37

    :cond_184
    move v1, v6

    goto/16 :goto_21a

    :sswitch_187
    const-string p1, "nfc_on"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_191

    goto/16 :goto_37

    :cond_191
    move v1, v7

    goto/16 :goto_21a

    :sswitch_194
    const-string p1, "stat_sys_high_performance_mode"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_19e

    goto/16 :goto_37

    :cond_19e
    move v1, v8

    goto/16 :goto_21a

    :sswitch_1a1
    const-string p1, "stat_sys_alarm"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1ab

    goto/16 :goto_37

    :cond_1ab
    move v1, v9

    goto/16 :goto_21a

    :sswitch_1ae
    const-string p1, "stat_sys_nfc_on"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1b8

    goto/16 :goto_37

    :cond_1b8
    move v1, v10

    goto/16 :goto_21a

    :sswitch_1bb
    const-string p1, "ringer_vibrate"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1c5

    goto/16 :goto_37

    :cond_1c5
    move v1, v11

    goto :goto_21a

    :sswitch_1c7
    const-string p1, "stat_sys_connected_display"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1d1

    goto/16 :goto_37

    :cond_1d1
    const/4 v1, 0x6

    goto :goto_21a

    :sswitch_1d3
    const-string p1, "ringer_ring"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1dd

    goto/16 :goto_37

    :cond_1dd
    const/4 v1, 0x5

    goto :goto_21a

    :sswitch_1df
    const-string p1, "status_bar_qs_mute_inactive"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1e9

    goto/16 :goto_37

    :cond_1e9
    const/4 v1, 0x4

    goto :goto_21a

    :sswitch_1eb
    const-string p1, "stat_sys_high_performance"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1f5

    goto/16 :goto_37

    :cond_1f5
    const/4 v1, 0x3

    goto :goto_21a

    :sswitch_1f7
    const-string p1, "status_bar_qs_mute_active"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_201

    goto/16 :goto_37

    :cond_201
    move v1, v3

    goto :goto_21a

    :sswitch_203
    const-string p1, "stat_sys_flavor_one_ringer_vibrate"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_20d

    goto/16 :goto_37

    :cond_20d
    const/4 v1, 0x1

    goto :goto_21a

    :sswitch_20f
    const-string p1, "do_not_disturb"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_219

    goto/16 :goto_37

    :cond_219
    const/4 v1, 0x0

    :cond_21a
    :goto_21a
    packed-switch v1, :pswitch_data_2be

    return v12

    :pswitch_21e
    return v7

    :pswitch_21f
    return v0

    :pswitch_220
    return v11

    :pswitch_221
    return v4

    :pswitch_222
    return v10

    :pswitch_223
    return v2

    :pswitch_224
    return v5

    :pswitch_225
    return v6

    :pswitch_226
    return v8

    :pswitch_227
    return v9

    :sswitch_data_228
    .sparse-switch
        -0x7a4b3121 -> :sswitch_20f
        -0x6e735756 -> :sswitch_203
        -0x69b0c398 -> :sswitch_1f7
        -0x693d8eb0 -> :sswitch_1eb
        -0x5c61b6b3 -> :sswitch_1df
        -0x583a45ae -> :sswitch_1d3
        -0x5476e711 -> :sswitch_1c7
        -0x523c65f3 -> :sswitch_1bb
        -0x4e7eda90 -> :sswitch_1ae
        -0x4d8f49cc -> :sswitch_1a1
        -0x4bf22cce -> :sswitch_194
        -0x3e7f1b0d -> :sswitch_187
        -0x399916ed -> :sswitch_17a
        -0x393c7377 -> :sswitch_170
        -0x35c86bab -> :sswitch_163
        -0x310b9c09 -> :sswitch_156
        -0x2fc3a243 -> :sswitch_148
        -0x2fc37db2 -> :sswitch_13a
        -0x2455b99b -> :sswitch_12c
        -0x1e7c4930 -> :sswitch_11e
        -0x1ce0f326 -> :sswitch_110
        0x1851a -> :sswitch_102
        0x1a9ab -> :sswitch_f5
        0x1d6a3 -> :sswitch_e7
        0x335219 -> :sswitch_d9
        0x356a30 -> :sswitch_cb
        0x5897a51 -> :sswitch_bd
        0x85cbd4f -> :sswitch_af
        0x17a0f8a0 -> :sswitch_a2
        0x1ae6756f -> :sswitch_95
        0x2ef2efbe -> :sswitch_88
        0x3d2bc23f -> :sswitch_7b
        0x56ca77b6 -> :sswitch_6e
        0x5efd8052 -> :sswitch_61
        0x6241b4f2 -> :sswitch_54
        0x7073998c -> :sswitch_47
        0x714f9fb5 -> :sswitch_3a
    .end sparse-switch

    :pswitch_data_2be
    .packed-switch 0x0
        :pswitch_227
        :pswitch_226
        :pswitch_225
        :pswitch_224
        :pswitch_223
        :pswitch_223
        :pswitch_222
        :pswitch_226
        :pswitch_221
        :pswitch_220
        :pswitch_224
        :pswitch_221
        :pswitch_224
        :pswitch_223
        :pswitch_225
        :pswitch_225
        :pswitch_227
        :pswitch_221
        :pswitch_21f
        :pswitch_21e
        :pswitch_225
        :pswitch_227
        :pswitch_221
        :pswitch_227
        :pswitch_225
        :pswitch_223
        :pswitch_220
        :pswitch_224
        :pswitch_220
        :pswitch_226
        :pswitch_21f
        :pswitch_226
        :pswitch_21f
        :pswitch_224
        :pswitch_21e
        :pswitch_222
        :pswitch_21e
    .end packed-switch
.end method

.method static statusId(Ljava/lang/String;IZ)I
    .registers 3

    .line 39
    invoke-static {p0, p1}, Llocal/c17/groupedheader/HeaderArtwork;->statusId(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static wifi(I)Landroid/graphics/Bitmap;
    .registers 2

    if-ltz p0, :cond_a

    const/4 v0, 0x4

    if-gt p0, v0, :cond_a

    .line 15
    invoke-static {p0}, Llocal/c17/groupedheader/HeaderArtwork;->load(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_a
    const/4 p0, 0x0

    return-object p0
.end method
