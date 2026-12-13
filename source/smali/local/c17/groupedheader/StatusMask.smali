.class final Llocal/c17/groupedheader/StatusMask;
.super Ljava/lang/Object;
.source "StatusMask.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static whiten(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)V
    .registers 10

    .line 9
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v7

    if-lez v3, :cond_2d

    if-lez v7, :cond_2d

    .line 10
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_2d

    :cond_13
    mul-int v0, v3, v7

    .line 12
    :try_start_15
    new-array v1, v0, [I

    .line 13
    iget v4, p1, Landroid/graphics/Rect;->left:I

    iget v5, p1, Landroid/graphics/Rect;->top:I

    const/4 v2, 0x0

    move v6, v3

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 14
    invoke-static {v1}, Llocal/c17/groupedheader/StatusMask;->whiten([I)V

    .line 15
    iget v4, p1, Landroid/graphics/Rect;->left:I

    iget v5, p1, Landroid/graphics/Rect;->top:I

    const/4 v2, 0x0

    move v6, v3

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_2d
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_2d} :catch_2d

    :catch_2d
    :cond_2d
    :goto_2d
    return-void
.end method

.method static whiten([I)V
    .registers 6

    .line 23
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_4
    if-ge v2, v0, :cond_11

    aget v4, p0, v2

    ushr-int/lit8 v4, v4, 0x18

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_11
    if-nez v3, :cond_14

    goto :goto_31

    :cond_14
    move v0, v1

    .line 25
    :goto_15
    array-length v2, p0

    if-ge v0, v2, :cond_31

    .line 26
    aget v2, p0, v0

    ushr-int/lit8 v2, v2, 0x18

    mul-int/lit16 v2, v2, 0xff

    .line 28
    div-int/lit8 v4, v3, 0x2

    add-int/2addr v2, v4

    div-int/2addr v2, v3

    if-nez v2, :cond_26

    move v2, v1

    goto :goto_2c

    :cond_26
    shl-int/lit8 v2, v2, 0x18

    const v4, 0xffffff

    or-int/2addr v2, v4

    .line 29
    :goto_2c
    aput v2, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    :cond_31
    :goto_31
    return-void
.end method
