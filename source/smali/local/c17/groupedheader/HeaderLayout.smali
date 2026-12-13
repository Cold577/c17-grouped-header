.class final Llocal/c17/groupedheader/HeaderLayout;
.super Ljava/lang/Object;
.source "HeaderLayout.java"


# static fields
.field static final BATTERY_HALF_HEIGHT:F = 10.35f

.field static final BATTERY_WIDTH:F = 44.0f

.field static final BUTTON_FACE_RADIUS:F = 19.5f

.field static final BUTTON_RISE:F = 78.0f

.field static final DEFAULT_INSET:I = 0x8

.field static final DUAL_CELL_FLOOR:F = 119.0f

.field static final EDIT_CENTER_INSET:F = 12.0f

.field static final MAX_INSET:I = 0x20

.field static final PERCENT_SIZE:F = 23.0f

.field static final POWER_CENTER_INSET:F = 13.0f

.field static final SINGLE_CELL_FLOOR:F = 76.0f

.field static final STATUS_GAP:F = 8.0f

.field static final STATUS_ICON_BOX:F = 18.0f

.field static final TAIL_GAP:F = 9.0f

.field static final VPN_WIDTH:F = 42.0f

.field static final WIFI_WIDTH:F = 25.0f


# direct methods
.method constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static buttonCenter(IFZ)I
    .registers 3

    if-eqz p2, :cond_5

    const/high16 p2, -0x3eb00000    # -13.0f

    goto :goto_7

    :cond_5
    const/high16 p2, 0x41400000    # 12.0f

    :goto_7
    mul-float/2addr p2, p1

    .line 51
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method static buttonLeft(III)I
    .registers 3

    sub-int/2addr p1, p2

    .line 60
    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static buttonTop(IFII)I
    .registers 6

    const/high16 v0, 0x429c0000    # 78.0f

    mul-float/2addr v0, p1

    .line 55
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sub-int v0, p0, v0

    div-int/lit8 v1, p2, 0x2

    sub-int/2addr v0, v1

    add-int/2addr v0, p3

    const/high16 p3, 0x41400000    # 12.0f

    mul-float/2addr p1, p3

    .line 56
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    sub-int/2addr p0, p1

    sub-int/2addr p0, p2

    .line 55
    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method static clamp(F)F
    .registers 2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 7
    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static fitsTop(FFFFF)Z
    .registers 6

    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_11

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p3, v0

    sub-float/2addr p2, p3

    sub-float/2addr p2, p0

    sub-float/2addr p2, p1

    cmpl-float p0, p2, p4

    if-ltz p0, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method static handoff(FF)F
    .registers 5

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    const v2, 0x3f0f5c29    # 0.56f

    if-gtz v1, :cond_10

    cmpl-float p0, p0, v2

    if-ltz p0, :cond_f

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    :cond_f
    return v0

    :cond_10
    sub-float/2addr p0, v2

    const v0, 0x3f23d70a    # 0.64f

    mul-float/2addr p1, v0

    const v0, 0x3dcccccd    # 0.1f

    add-float/2addr p1, v0

    div-float/2addr p0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    .line 77
    invoke-static {p0}, Llocal/c17/groupedheader/HeaderLayout;->clamp(F)F

    move-result p0

    return p0
.end method

.method static insetPx(IFI)I
    .registers 3

    int-to-float p0, p0

    mul-float/2addr p0, p1

    .line 14
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    div-int/lit8 p2, p2, 0x8

    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method static insetSetting(D)I
    .registers 4

    .line 10
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_18

    const-wide/high16 v0, 0x4040000000000000L    # 32.0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p0, p0

    return p0

    :cond_18
    const/16 p0, 0x8

    return p0
.end method

.method static isRotationSlot(Ljava/lang/String;)Z
    .registers 2

    .line 66
    const-string v0, "rotate"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "rotation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "rotation_lock"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "orientation_lock"

    .line 67
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "rotate_lock"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "auto_rotate"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_31

    goto :goto_33

    :cond_31
    const/4 p0, 0x0

    return p0

    :cond_33
    :goto_33
    const/4 p0, 0x1

    return p0
.end method

.method static isVpnSlot(Ljava/lang/String;)Z
    .registers 2

    .line 47
    const-string v0, "vpn"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "vpn_branded"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method static isWifi(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 4

    if-nez p2, :cond_29

    .line 71
    const-string p2, "wifi"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_29

    const-string v0, "wi-fi"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_29

    const-string v0, "wlan"

    .line 72
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29

    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_27

    goto :goto_29

    :cond_27
    const/4 p0, 0x0

    return p0

    :cond_29
    :goto_29
    const/4 p0, 0x1

    return p0
.end method

.method static networkOpacity(F)F
    .registers 3

    const v0, 0x3f23d70a    # 0.64f

    div-float/2addr p0, v0

    .line 81
    invoke-static {p0}, Llocal/c17/groupedheader/HeaderLayout;->clamp(F)F

    move-result p0

    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0
.end method

.method static offset(I)I
    .registers 2

    const/16 v0, 0x30

    .line 17
    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, -0x30

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static rotationLocked(I)Z
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method static rowScale(FF)F
    .registers 4

    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-lez v1, :cond_b

    div-float/2addr p1, p0

    .line 91
    invoke-static {p1}, Llocal/c17/groupedheader/HeaderLayout;->clamp(F)F

    move-result p0

    return p0

    :cond_b
    return v0
.end method

.method static statusIconWidth(IIF)F
    .registers 4

    int-to-float v0, p0

    mul-float/2addr p2, v0

    .line 35
    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p2, p0

    return p2
.end method

.method static tailScale(FFF)F
    .registers 4

    const v0, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, p1

    sub-float/2addr p1, p2

    .line 43
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p0, p1}, Llocal/c17/groupedheader/HeaderLayout;->rowScale(FF)F

    move-result p0

    return p0
.end method

.method static tailWidth(ZZ)F
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    const/high16 p0, 0x42080000    # 34.0f

    goto :goto_7

    :cond_6
    move p0, v0

    :goto_7
    if-eqz p1, :cond_b

    const/high16 v0, 0x424c0000    # 51.0f

    :cond_b
    add-float/2addr p0, v0

    return p0
.end method
