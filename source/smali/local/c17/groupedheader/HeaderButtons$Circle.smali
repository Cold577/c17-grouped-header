.class final Llocal/c17/groupedheader/HeaderButtons$Circle;
.super Landroid/view/View;
.source "HeaderButtons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/HeaderButtons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Circle"
.end annotation


# instance fields
.field private faceRadius:F

.field private final paint:Landroid/graphics/Paint;

.field private final power:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .registers 4

    .line 245
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 241
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Llocal/c17/groupedheader/HeaderButtons$Circle;->paint:Landroid/graphics/Paint;

    .line 246
    iput-boolean p2, p0, Llocal/c17/groupedheader/HeaderButtons$Circle;->power:Z

    if-eqz p2, :cond_12

    .line 247
    const-string p1, "\u6253\u5f00\u7cfb\u7edf\u7535\u6e90\u83dc\u5355"

    goto :goto_14

    :cond_12
    const-string p1, "\u7f16\u8f91\u63a7\u5236\u4e2d\u5fc3"

    :goto_14
    invoke-virtual {p0, p1}, Llocal/c17/groupedheader/HeaderButtons$Circle;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 248
    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/HeaderButtons$Circle;->setFocusable(Z)V

    return-void
.end method


# virtual methods
.method protected drawableStateChanged()V
    .registers 1

    .line 253
    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    invoke-virtual {p0}, Llocal/c17/groupedheader/HeaderButtons$Circle;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 19

    move-object/from16 v0, p0

    .line 255
    invoke-virtual {v0}, Llocal/c17/groupedheader/HeaderButtons$Circle;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v4, v1, v2

    invoke-virtual {v0}, Llocal/c17/groupedheader/HeaderButtons$Circle;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v7, v1, v2

    .line 256
    iget v1, v0, Llocal/c17/groupedheader/HeaderButtons$Circle;->faceRadius:F

    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_22

    return-void

    .line 258
    :cond_22
    iget-object v2, v0, Llocal/c17/groupedheader/HeaderButtons$Circle;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 259
    iget-object v2, v0, Llocal/c17/groupedheader/HeaderButtons$Circle;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Llocal/c17/groupedheader/HeaderButtons$Circle;->isPressed()Z

    move-result v3

    if-eqz v3, :cond_35

    const v3, 0x56ffffff

    goto :goto_38

    :cond_35
    const v3, 0x35ffffff

    :goto_38
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 260
    iget-object v2, v0, Llocal/c17/groupedheader/HeaderButtons$Circle;->paint:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    invoke-virtual {v3, v4, v7, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 261
    iget-object v2, v0, Llocal/c17/groupedheader/HeaderButtons$Circle;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 262
    iget-object v2, v0, Llocal/c17/groupedheader/HeaderButtons$Circle;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 263
    iget-object v2, v0, Llocal/c17/groupedheader/HeaderButtons$Circle;->paint:Landroid/graphics/Paint;

    const v5, 0x3deb851f    # 0.115f

    mul-float/2addr v5, v1

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 264
    iget-object v2, v0, Llocal/c17/groupedheader/HeaderButtons$Circle;->paint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 265
    iget-boolean v2, v0, Llocal/c17/groupedheader/HeaderButtons$Circle;->power:Z

    if-eqz v2, :cond_67

    const v5, 0x3ef0a3d7    # 0.47f

    goto :goto_6a

    :cond_67
    const v5, 0x3eb851ec    # 0.36f

    :goto_6a
    mul-float v11, v1, v5

    if-eqz v2, :cond_98

    sub-float v9, v4, v11

    sub-float v10, v7, v11

    move v2, v11

    add-float v11, v4, v2

    add-float v12, v7, v2

    const/4 v15, 0x0

    .line 267
    iget-object v2, v0, Llocal/c17/groupedheader/HeaderButtons$Circle;->paint:Landroid/graphics/Paint;

    const/high16 v13, -0x3da00000    # -56.0f

    const/high16 v14, 0x43920000    # 292.0f

    move-object/from16 v16, v2

    move-object v8, v3

    invoke-virtual/range {v8 .. v16}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    const v2, 0x3ef5c28f    # 0.48f

    mul-float/2addr v2, v1

    sub-float v5, v7, v2

    const v2, 0x3d3851ec    # 0.045f

    mul-float/2addr v1, v2

    sub-float/2addr v7, v1

    .line 268
    iget-object v8, v0, Llocal/c17/groupedheader/HeaderButtons$Circle;->paint:Landroid/graphics/Paint;

    move v6, v4

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void

    :cond_98
    move v2, v11

    sub-float v6, v4, v2

    add-float v8, v4, v2

    .line 270
    iget-object v10, v0, Llocal/c17/groupedheader/HeaderButtons$Circle;->paint:Landroid/graphics/Paint;

    move v9, v7

    move-object/from16 v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v5, v7, v2

    add-float/2addr v7, v2

    .line 271
    iget-object v8, v0, Llocal/c17/groupedheader/HeaderButtons$Circle;->paint:Landroid/graphics/Paint;

    move v6, v4

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method setFaceRadius(F)V
    .registers 3

    .line 251
    iget v0, p0, Llocal/c17/groupedheader/HeaderButtons$Circle;->faceRadius:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_b

    iput p1, p0, Llocal/c17/groupedheader/HeaderButtons$Circle;->faceRadius:F

    invoke-virtual {p0}, Llocal/c17/groupedheader/HeaderButtons$Circle;->invalidate()V

    :cond_b
    return-void
.end method
