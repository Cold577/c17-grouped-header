.class final Llocal/c17/groupedheader/HeaderGlyph;
.super Ljava/lang/Object;
.source "HeaderGlyph.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/c17/groupedheader/HeaderGlyph$IconCanvas;
    }
.end annotation


# instance fields
.field final color:I

.field final image:Landroid/graphics/Bitmap;

.field final ink:Landroid/graphics/Rect;

.field final time:J


# direct methods
.method private constructor <init>(Landroid/graphics/Bitmap;Landroid/graphics/Rect;JI)V
    .registers 6

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Llocal/c17/groupedheader/HeaderGlyph;->image:Landroid/graphics/Bitmap;

    .line 20
    iput-object p2, p0, Llocal/c17/groupedheader/HeaderGlyph;->ink:Landroid/graphics/Rect;

    .line 21
    iput-wide p3, p0, Llocal/c17/groupedheader/HeaderGlyph;->time:J

    .line 22
    iput p5, p0, Llocal/c17/groupedheader/HeaderGlyph;->color:I

    .line 23
    return-void
.end method

.method private static brightness(I)I
    .registers 3

    .line 116
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static capture(Landroid/view/View;J)Llocal/c17/groupedheader/HeaderGlyph;
    .registers 4

    .line 26
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Llocal/c17/groupedheader/HeaderGlyph;->capture(Landroid/view/View;JI)Llocal/c17/groupedheader/HeaderGlyph;

    move-result-object p0

    return-object p0
.end method

.method static capture(Landroid/view/View;JI)Llocal/c17/groupedheader/HeaderGlyph;
    .registers 5

    .line 30
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Llocal/c17/groupedheader/HeaderGlyph;->capture(Landroid/view/View;JIZ)Llocal/c17/groupedheader/HeaderGlyph;

    move-result-object p0

    return-object p0
.end method

.method private static capture(Landroid/view/View;JIZ)Llocal/c17/groupedheader/HeaderGlyph;
    .registers 25

    .line 38
    move/from16 v0, p3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v4

    .line 39
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v8

    .line 40
    const/4 v1, 0x2

    if-lt v4, v1, :cond_ee

    const/16 v2, 0x1f4

    if-gt v4, v2, :cond_ee

    if-lt v8, v1, :cond_ee

    const/16 v1, 0xc8

    if-le v8, v1, :cond_1b

    const/16 v18, 0x0

    goto/16 :goto_f0

    .line 41
    :cond_1b
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v8, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 43
    if-eqz p4, :cond_29

    :try_start_23
    new-instance v2, Llocal/c17/groupedheader/HeaderGlyph$IconCanvas;

    invoke-direct {v2, v1}, Llocal/c17/groupedheader/HeaderGlyph$IconCanvas;-><init>(Landroid/graphics/Bitmap;)V

    goto :goto_2e

    :cond_29
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    :goto_2e
    move-object/from16 v3, p0

    invoke-virtual {v3, v2}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_33
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_33} :catch_ea

    .line 46
    nop

    .line 47
    mul-int v10, v4, v8

    new-array v2, v10, [I

    .line 48
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move v7, v4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 49
    if-lez v0, :cond_44

    new-array v3, v4, [Z

    goto :goto_45

    :cond_44
    const/4 v3, 0x0

    .line 50
    :goto_45
    nop

    .line 51
    const/4 v6, -0x1

    move/from16 v16, v6

    move v7, v8

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move v6, v4

    :goto_4f
    const/16 v15, 0x3c

    const/16 v17, 0x1

    if-ge v11, v8, :cond_8c

    .line 52
    const/4 v9, 0x0

    const/16 v18, 0x0

    :goto_58
    if-ge v9, v4, :cond_89

    .line 53
    mul-int v19, v11, v4

    add-int v19, v19, v9

    aget v19, v2, v19

    .line 54
    ushr-int/lit8 v5, v19, 0x18

    .line 55
    if-gt v5, v15, :cond_65

    goto :goto_86

    .line 56
    :cond_65
    if-eqz v3, :cond_69

    aput-boolean v17, v3, v9

    .line 57
    :cond_69
    if-le v5, v14, :cond_70

    .line 58
    const/high16 v14, -0x1000000

    or-int v16, v19, v14

    .line 59
    move v14, v5

    .line 61
    :cond_70
    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 62
    invoke-static {v7, v11}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 63
    add-int/lit8 v5, v9, 0x1

    invoke-static {v12, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 64
    add-int/lit8 v12, v11, 0x1

    invoke-static {v13, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    move v13, v12

    move v12, v5

    .line 52
    :goto_86
    add-int/lit8 v9, v9, 0x1

    goto :goto_58

    .line 51
    :cond_89
    add-int/lit8 v11, v11, 0x1

    goto :goto_4f

    .line 67
    :cond_8c
    const/16 v18, 0x0

    if-ge v6, v12, :cond_e9

    if-lt v7, v13, :cond_93

    goto :goto_e9

    .line 68
    :cond_93
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v6, v7, v12, v13}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 69
    if-eqz v3, :cond_df

    .line 70
    nop

    .line 71
    const/4 v8, 0x0

    :goto_9c
    if-ge v8, v10, :cond_b3

    aget v9, v2, v8

    .line 72
    invoke-static {v9}, Llocal/c17/groupedheader/HeaderGlyph;->brightness(I)I

    move-result v11

    const/16 v14, 0x91

    if-lt v11, v14, :cond_b0

    ushr-int/lit8 v9, v9, 0x18

    if-lt v9, v14, :cond_b0

    .line 73
    nop

    .line 74
    move/from16 v8, v17

    goto :goto_b4

    .line 71
    :cond_b0
    add-int/lit8 v8, v8, 0x1

    goto :goto_9c

    :cond_b3
    const/4 v8, 0x0

    .line 77
    :goto_b4
    if-eqz v8, :cond_d9

    .line 78
    const/4 v8, 0x0

    invoke-static {v3, v8}, Ljava/util/Arrays;->fill([ZZ)V

    .line 79
    nop

    :goto_bb
    if-ge v7, v13, :cond_d9

    .line 80
    move v8, v6

    :goto_be
    if-ge v8, v12, :cond_d6

    .line 81
    mul-int v9, v7, v4

    add-int/2addr v9, v8

    aget v9, v2, v9

    .line 82
    ushr-int/lit8 v10, v9, 0x18

    if-le v10, v15, :cond_d3

    invoke-static {v9}, Llocal/c17/groupedheader/HeaderGlyph;->brightness(I)I

    move-result v9

    const/16 v10, 0x48

    if-le v9, v10, :cond_d3

    aput-boolean v17, v3, v8

    .line 80
    :cond_d3
    add-int/lit8 v8, v8, 0x1

    goto :goto_be

    .line 79
    :cond_d6
    add-int/lit8 v7, v7, 0x1

    goto :goto_bb

    .line 86
    :cond_d9
    invoke-static {v1, v5, v3, v0}, Llocal/c17/groupedheader/HeaderGlyph;->compactCellular(Landroid/graphics/Bitmap;Landroid/graphics/Rect;[ZI)Landroid/graphics/Bitmap;

    move-result-object v1

    move-object v12, v1

    goto :goto_e0

    .line 69
    :cond_df
    move-object v12, v1

    .line 88
    :goto_e0
    new-instance v11, Llocal/c17/groupedheader/HeaderGlyph;

    move-wide/from16 v14, p1

    move-object v13, v5

    invoke-direct/range {v11 .. v16}, Llocal/c17/groupedheader/HeaderGlyph;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Rect;JI)V

    return-object v11

    .line 67
    :cond_e9
    :goto_e9
    return-object v18

    .line 44
    :catch_ea
    move-exception v0

    const/16 v18, 0x0

    .line 45
    return-object v18

    .line 40
    :cond_ee
    const/16 v18, 0x0

    :goto_f0
    return-object v18
.end method

.method static captureWithoutText(Landroid/view/View;J)Llocal/c17/groupedheader/HeaderGlyph;
    .registers 5

    .line 34
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, p1, p2, v0, v1}, Llocal/c17/groupedheader/HeaderGlyph;->capture(Landroid/view/View;JIZ)Llocal/c17/groupedheader/HeaderGlyph;

    move-result-object p0

    return-object p0
.end method

.method private static compactCellular(Landroid/graphics/Bitmap;Landroid/graphics/Rect;[ZI)Landroid/graphics/Bitmap;
    .registers 14

    .line 120
    nop

    .line 121
    nop

    .line 122
    nop

    .line 123
    iget v0, p1, Landroid/graphics/Rect;->left:I

    .line 124
    iget v1, p1, Landroid/graphics/Rect;->left:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v6, v0

    move v7, v1

    move-object v4, v2

    move v9, v3

    :goto_d
    iget v0, p1, Landroid/graphics/Rect;->right:I

    if-ge v7, v0, :cond_4a

    .line 125
    aget-boolean v0, p2, v7

    if-eqz v0, :cond_18

    .line 126
    add-int/lit8 v7, v7, 0x1

    .line 127
    goto :goto_d

    .line 129
    :cond_18
    move v0, v7

    .line 130
    :goto_19
    iget v1, p1, Landroid/graphics/Rect;->right:I

    if-ge v0, v1, :cond_24

    aget-boolean v1, p2, v0

    if-nez v1, :cond_24

    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    .line 131
    :cond_24
    sub-int v1, v0, v7

    sub-int/2addr v1, p3

    .line 132
    if-gtz v1, :cond_2b

    move v7, v0

    goto :goto_d

    .line 133
    :cond_2b
    if-nez v2, :cond_40

    .line 134
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 136
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 138
    :cond_40
    move-object v5, p0

    move-object v8, p1

    invoke-static/range {v4 .. v9}, Llocal/c17/groupedheader/HeaderGlyph;->copySegment(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IILandroid/graphics/Rect;I)V

    .line 139
    nop

    .line 140
    add-int/2addr v9, v1

    .line 141
    move v6, v0

    move v7, v6

    goto :goto_d

    .line 142
    :cond_4a
    move-object v5, p0

    move-object v8, p1

    if-nez v2, :cond_4f

    return-object v5

    .line 143
    :cond_4f
    iget v7, v8, Landroid/graphics/Rect;->right:I

    invoke-static/range {v4 .. v9}, Llocal/c17/groupedheader/HeaderGlyph;->copySegment(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IILandroid/graphics/Rect;I)V

    .line 144
    iget p0, v8, Landroid/graphics/Rect;->right:I

    sub-int/2addr p0, v9

    iput p0, v8, Landroid/graphics/Rect;->right:I

    .line 145
    return-object v2
.end method

.method private static copySegment(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IILandroid/graphics/Rect;I)V
    .registers 8

    .line 150
    new-instance v0, Landroid/graphics/Rect;

    iget v1, p4, Landroid/graphics/Rect;->top:I

    iget p4, p4, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v0, p2, v1, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 151
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2, v0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 152
    neg-int p3, p5

    const/4 p4, 0x0

    invoke-virtual {p2, p3, p4}, Landroid/graphics/Rect;->offset(II)V

    .line 153
    const/4 p3, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 154
    return-void
.end method
