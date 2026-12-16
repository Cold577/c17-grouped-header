.class final Llocal/c17/groupedheader/PanelGroups$Strip;
.super Landroid/view/View;
.source "PanelGroups.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/PanelGroups;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Strip"
.end annotation


# instance fields
.field private final bitmap:Landroid/graphics/Paint;

.field private final bolt:Landroid/graphics/Path;

.field private final bounds:Landroid/graphics/Rect;

.field private final chargeBolt:Landroid/graphics/Paint;

.field private final dest:Landroid/graphics/RectF;

.field private final dual:Llocal/c17/groupedheader/DualNetwork;

.field private frame:Llocal/c17/groupedheader/PanelGroups$Frame;

.field private final networkRefresh:Ljava/lang/Runnable;

.field private networkRefreshPending:Z

.field private final pole:Landroid/graphics/Path;

.field private revision:I

.field private final shapes:Landroid/graphics/Paint;

.field private singleName:Ljava/lang/String;

.field private tailScale:F

.field private tailWidth:F

.field private final text:Landroid/text/TextPaint;

.field private final vpnOutline:Landroid/graphics/Paint;

.field private vpnActualScale:F

.field private vpnOffsetPx:F

.field private vpnOffsetYPx:F

.field private wifiActualScale:F

.field private wifiOffsetPx:F

.field private wifiOffsetYPx:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 642
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 622
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->shapes:Landroid/graphics/Paint;

    .line 623
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->chargeBolt:Landroid/graphics/Paint;

    .line 624
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->vpnOutline:Landroid/graphics/Paint;

    .line 625
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->bitmap:Landroid/graphics/Paint;

    .line 626
    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->text:Landroid/text/TextPaint;

    .line 627
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->bounds:Landroid/graphics/Rect;

    .line 628
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->dest:Landroid/graphics/RectF;

    .line 629
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->bolt:Landroid/graphics/Path;

    .line 630
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->pole:Landroid/graphics/Path;

    .line 631
    new-instance v0, Llocal/c17/groupedheader/DualNetwork;

    invoke-direct {v0}, Llocal/c17/groupedheader/DualNetwork;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->dual:Llocal/c17/groupedheader/DualNetwork;

    .line 633
    const-string v0, ""

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->singleName:Ljava/lang/String;

    .line 636
    new-instance v0, Llocal/c17/groupedheader/PanelGroups$Strip$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Llocal/c17/groupedheader/PanelGroups$Strip$$ExternalSyntheticLambda0;-><init>(Llocal/c17/groupedheader/PanelGroups$Strip;)V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->networkRefresh:Ljava/lang/Runnable;

    .line 643
    invoke-static {}, Llocal/c17/groupedheader/PanelGroups;->access$000()Landroid/graphics/PorterDuffColorFilter;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 644
    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 645
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const/4 p1, -0x1

    .line 646
    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 647
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p1, 0x0

    .line 648
    invoke-virtual {p0, p1}, Llocal/c17/groupedheader/PanelGroups$Strip;->setWillNotDraw(Z)V

    .line 649
    invoke-virtual {p0, p1}, Llocal/c17/groupedheader/PanelGroups$Strip;->setClickable(Z)V

    const/4 p1, 0x2

    .line 650
    invoke-virtual {p0, p1}, Llocal/c17/groupedheader/PanelGroups$Strip;->setImportantForAccessibility(I)V

    return-void
.end method

.method private drawBattery(Landroid/graphics/Canvas;Llocal/c17/groupedheader/PanelGroups$Frame;)V
    .registers 26

    sget-boolean v1, Llocal/c17/groupedheader/PanelGroups;->hostBattery:Z

    if-eqz v1, :draw_if_sample

    sget-boolean v1, Llocal/c17/groupedheader/PanelGroups;->hostBatteryActive:Z

    if-eqz v1, :draw_if_sample

    return-void

    :draw_if_sample
    move-object/from16 v1, p2

    iget-object v1, v1, Llocal/c17/groupedheader/PanelGroups$Frame;->battery:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    if-eqz v1, :battery_done

    goto :cond_draw_battery

    :battery_done
    return-void

    :cond_draw_battery
    move-object/from16 v0, p0

    move-object/from16 v9, p2

    .line 768
    iget v10, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->scale:F

    iget v11, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->center:F

    .line 769
    iget v1, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->right:F

    const/high16 v2, 0x42300000    # 44.0f

    mul-float/2addr v2, v10

    sub-float v2, v1, v2

    iget v1, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->right:F

    const v3, 0x40666666    # 3.6f

    mul-float/2addr v3, v10

    sub-float v4, v1, v3

    const v1, 0x4125999a    # 10.35f

    mul-float v12, v10, v1

    const/high16 v1, 0x40e00000    # 7.0f

    mul-float v6, v10, v1

    .line 771
    iget-object v1, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->shapes:Landroid/graphics/Paint;

    const/4 v13, -0x1

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 772
    iget-object v1, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->shapes:Landroid/graphics/Paint;

    iget v3, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->batteryAlpha:I

    int-to-float v3, v3

    const v5, 0x3eeb851f    # 0.46f

    mul-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 773
    const-string v14, "battery"

    invoke-static {v14}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4b

    sub-float v3, v11, v12

    add-float v5, v11, v12

    iget-object v8, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->shapes:Landroid/graphics/Paint;

    move v7, v6

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_4d

    :cond_4b
    move-object/from16 v1, p1

    :goto_4d
    const v3, 0x3f866666    # 1.05f

    mul-float/2addr v3, v10

    add-float/2addr v3, v4

    .line 775
    iget v5, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->right:F

    sub-float/2addr v5, v3

    .line 776
    iget-object v7, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->pole:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->reset()V

    .line 777
    iget-object v7, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->pole:Landroid/graphics/Path;

    const v8, 0x4039999a    # 2.9f

    mul-float/2addr v8, v10

    sub-float v15, v11, v8

    invoke-virtual {v7, v3, v15}, Landroid/graphics/Path;->moveTo(FF)V

    move/from16 v17, v15

    .line 778
    iget-object v15, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->pole:Landroid/graphics/Path;

    sub-float v16, v3, v5

    iget v3, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->right:F

    add-float v19, v11, v8

    const/high16 v21, 0x43340000    # 180.0f

    const/16 v22, 0x0

    const/high16 v20, -0x3d4c0000    # -90.0f

    move/from16 v18, v3

    invoke-virtual/range {v15 .. v22}, Landroid/graphics/Path;->arcTo(FFFFFFZ)V

    .line 779
    iget-object v3, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->pole:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 780
    invoke-static {v14}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8c

    iget-object v3, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->pole:Landroid/graphics/Path;

    iget-object v5, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->shapes:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 781
    :cond_8c
    invoke-static {v14}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_ce

    iget-object v3, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->battery:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    iget v3, v3, Llocal/c17/groupedheader/BatteryPresentation$Sample;->level:I

    if-lez v3, :cond_ce

    .line 782
    iget-object v3, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->shapes:Landroid/graphics/Paint;

    iget-object v5, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->battery:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    iget-boolean v5, v5, Llocal/c17/groupedheader/BatteryPresentation$Sample;->charging:Z

    if-eqz v5, :cond_a4

    const v5, -0xd438a5

    goto :goto_a5

    :cond_a4
    move v5, v13

    :goto_a5
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 783
    iget-object v3, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->shapes:Landroid/graphics/Paint;

    iget v5, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->batteryAlpha:I

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 784
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    sub-float v3, v11, v12

    sub-float v5, v4, v2

    .line 785
    iget-object v7, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->battery:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    iget v7, v7, Llocal/c17/groupedheader/BatteryPresentation$Sample;->level:I

    int-to-float v7, v7

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v7, v8

    mul-float/2addr v5, v7

    add-float/2addr v5, v2

    add-float/2addr v12, v11

    invoke-virtual {v1, v2, v3, v5, v12}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 786
    iget-object v8, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->shapes:Landroid/graphics/Paint;

    move v7, v6

    move v5, v12

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 787
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 789
    :cond_ce
    invoke-static {v14}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_17b

    iget-object v3, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->battery:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    iget-boolean v3, v3, Llocal/c17/groupedheader/BatteryPresentation$Sample;->charging:Z

    if-eqz v3, :cond_17b

    add-float/2addr v2, v4

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 792
    iget-object v4, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->bolt:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 793
    iget-object v4, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->bolt:Landroid/graphics/Path;

    const v5, 0x40133333    # 2.3f

    mul-float/2addr v5, v10

    add-float v6, v2, v5

    const/high16 v7, 0x41200000    # 10.0f

    mul-float/2addr v7, v10

    sub-float v8, v11, v7

    invoke-virtual {v4, v6, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 794
    iget-object v4, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->bolt:Landroid/graphics/Path;

    const v6, 0x40cccccd    # 6.4f

    mul-float/2addr v6, v10

    sub-float v6, v2, v6

    mul-float/2addr v3, v10

    add-float/2addr v3, v11

    invoke-virtual {v4, v6, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 795
    iget-object v4, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->bolt:Landroid/graphics/Path;

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v6, v10

    sub-float v6, v2, v6

    invoke-virtual {v4, v6, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 796
    iget-object v3, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->bolt:Landroid/graphics/Path;

    const v4, 0x404ccccd    # 3.2f

    mul-float/2addr v4, v10

    sub-float v4, v2, v4

    add-float/2addr v7, v11

    invoke-virtual {v3, v4, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 797
    iget-object v3, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->bolt:Landroid/graphics/Path;

    const v4, 0x40d9999a    # 6.8f

    mul-float/2addr v4, v10

    add-float/2addr v4, v2

    sub-float v5, v11, v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 798
    iget-object v3, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->bolt:Landroid/graphics/Path;

    const v4, 0x3fb33333    # 1.4f

    mul-float/2addr v4, v10

    add-float/2addr v4, v2

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 799
    iget-object v3, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->bolt:Landroid/graphics/Path;

    const v4, 0x40833333    # 4.1f

    mul-float/2addr v4, v10

    add-float/2addr v2, v4

    invoke-virtual {v3, v2, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 800
    iget-object v2, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->bolt:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 801
    iget-object v2, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->chargeBolt:Landroid/graphics/Paint;

    const v3, -0xc3c3c4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 802
    iget-object v2, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->chargeBolt:Landroid/graphics/Paint;

    iget v3, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->batteryAlpha:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 803
    iget-object v2, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->chargeBolt:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 804
    iget-object v2, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->chargeBolt:Landroid/graphics/Paint;

    const v3, 0x400ccccd    # 2.2f

    mul-float/2addr v3, v10

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 805
    iget-object v2, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->bolt:Landroid/graphics/Path;

    iget-object v3, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->chargeBolt:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 806
    iget-object v2, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->chargeBolt:Landroid/graphics/Paint;

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 807
    iget-object v2, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->chargeBolt:Landroid/graphics/Paint;

    iget v3, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->batteryAlpha:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 808
    iget-object v2, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->chargeBolt:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 809
    iget-object v2, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->bolt:Landroid/graphics/Path;

    iget-object v3, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->chargeBolt:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 811
    :cond_17b
    iget-object v2, v0, Llocal/c17/groupedheader/PanelGroups$Strip;->text:Landroid/text/TextPaint;

    const/high16 v3, 0x41b80000    # 23.0f

    mul-float/2addr v10, v3

    invoke-virtual {v2, v10}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 812
    iget-object v2, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->battery:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    iget-object v2, v2, Llocal/c17/groupedheader/BatteryPresentation$Sample;->percent:Ljava/lang/String;

    iget v3, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->percentLeft:F

    iget v5, v9, Llocal/c17/groupedheader/PanelGroups$Frame;->batteryAlpha:I

    move v4, v11

    invoke-direct/range {v0 .. v5}, Llocal/c17/groupedheader/PanelGroups$Strip;->drawText(Landroid/graphics/Canvas;Ljava/lang/String;FFI)V

    return-void
.end method

.method private drawGlyph(Landroid/graphics/Canvas;Llocal/c17/groupedheader/PanelGroups$Glyph;FI)V
    .registers 13

    .line 752
    iget-object v2, p2, Llocal/c17/groupedheader/PanelGroups$Glyph;->image:Landroid/graphics/Bitmap;

    iget-object v3, p2, Llocal/c17/groupedheader/PanelGroups$Glyph;->ink:Landroid/graphics/Rect;

    iget v4, p2, Llocal/c17/groupedheader/PanelGroups$Glyph;->x:F

    iget v5, p2, Llocal/c17/groupedheader/PanelGroups$Glyph;->width:F

    move-object v0, p0

    move-object v1, p1

    move v6, p3

    move v7, p4

    invoke-direct/range {v0 .. v7}, Llocal/c17/groupedheader/PanelGroups$Strip;->drawImage(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Rect;FFFI)V

    return-void
.end method

.method private drawImage(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Rect;FFFI)V
    .registers 11

    const/4 v0, 0x0

    cmpg-float v0, p5, v0

    if-gtz v0, :cond_6

    return-void

    :cond_6
    if-nez p3, :cond_d

    .line 756
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    goto :goto_11

    :cond_d
    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result v0

    :goto_11
    int-to-float v0, v0

    mul-float/2addr v0, p5

    if-nez p3, :cond_1a

    .line 757
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    goto :goto_1e

    :cond_1a
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result v1

    :goto_1e
    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 758
    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->dest:Landroid/graphics/RectF;

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    sub-float v2, p6, v0

    add-float/2addr p5, p4

    add-float/2addr p6, v0

    invoke-virtual {v1, p4, v2, p5, p6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 759
    iget-object p4, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->bitmap:Landroid/graphics/Paint;

    invoke-virtual {p4, p7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 760
    iget-object p4, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->dest:Landroid/graphics/RectF;

    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->bitmap:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawLock(Landroid/graphics/Canvas;Llocal/c17/groupedheader/PanelGroups$LockMark;FI)V
    .registers 13

    .line 749
    iget-object v2, p2, Llocal/c17/groupedheader/PanelGroups$LockMark;->image:Landroid/graphics/Bitmap;

    iget v4, p2, Llocal/c17/groupedheader/PanelGroups$LockMark;->x:F

    iget v5, p2, Llocal/c17/groupedheader/PanelGroups$LockMark;->width:F

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v6, p3

    move v7, p4

    invoke-direct/range {v0 .. v7}, Llocal/c17/groupedheader/PanelGroups$Strip;->drawImage(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Rect;FFFI)V

    return-void
.end method

.method private drawText(Landroid/graphics/Canvas;Ljava/lang/String;FFI)V
    .registers 9

    .line 763
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->text:Landroid/text/TextPaint;

    invoke-virtual {v0, p5}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 764
    iget-object p5, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->text:Landroid/text/TextPaint;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->bounds:Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {p5, p2, v2, v0, v1}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 765
    iget-object p5, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->bounds:Landroid/graphics/Rect;

    iget p5, p5, Landroid/graphics/Rect;->top:I

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->bounds:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p5, v0

    int-to-float p5, p5

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p5, v0

    sub-float/2addr p4, p5

    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->text:Landroid/text/TextPaint;

    invoke-virtual {p1, p2, p3, p4, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawVpn(Landroid/graphics/Canvas;FFFI)V
    .registers 16

    const/4 v0, 0x0

    cmpg-float v0, p4, v0

    if-gtz v0, :cond_6

    return-void

    .line 740
    :cond_6
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->vpnOutline:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 741
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->vpnOutline:Landroid/graphics/Paint;

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float/2addr v1, p4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v0, 0x42280000    # 42.0f

    mul-float/2addr v0, p4

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v1, p4

    add-float v3, p2, v1

    const/high16 v2, 0x41140000    # 9.25f

    mul-float/2addr v2, p4

    sub-float v4, p3, v2

    add-float v5, p2, v0

    sub-float/2addr v5, v1

    add-float v6, p3, v2

    const/high16 v1, 0x40900000    # 4.5f

    mul-float v7, p4, v1

    .line 743
    iget-object v9, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->vpnOutline:Landroid/graphics/Paint;

    move v8, v7

    move-object v2, p1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 745
    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->text:Landroid/text/TextPaint;

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr p4, v2

    invoke-virtual {v1, p4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 746
    iget-object p4, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->text:Landroid/text/TextPaint;

    const-string v1, "VPN"

    invoke-virtual {p4, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p4

    sub-float/2addr v0, p4

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr v0, p4

    add-float/2addr p2, v0

    move p4, p3

    move p3, p2

    const-string p2, "VPN"

    invoke-direct/range {p0 .. p5}, Llocal/c17/groupedheader/PanelGroups$Strip;->drawText(Landroid/graphics/Canvas;Ljava/lang/String;FFI)V

    return-void
.end method

.method private guardedOriginal$onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    iget-object v8, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->frame:Llocal/c17/groupedheader/PanelGroups$Frame;

    if-eqz v8, :done

    iget v9, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->scale:F

    sget v13, Llocal/c17/groupedheader/PanelGroups;->mobileScale:F

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->text:Landroid/text/TextPaint;

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v3, v9

    mul-float/2addr v3, v13

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->text:Landroid/text/TextPaint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    iget v2, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->networkAlpha:I

    if-lez v2, :draw_battery

    iget v12, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->networkRight:F

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->tailWidth:F

    sub-float/2addr v12, v0

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    sget v1, Llocal/c17/groupedheader/PanelGroups;->mobileOffsetDp:F

    mul-float/2addr v1, v0

    move v10, v1

    sget v1, Llocal/c17/groupedheader/PanelGroups;->mobileOffsetYDp:F

    mul-float/2addr v1, v0

    move v11, v1

    iget-object v0, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    if-eqz v0, :single_mobile

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v12, v2}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    iget v0, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->left:F

    add-float/2addr v0, v10

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->dual:Llocal/c17/groupedheader/DualNetwork;

    move-object v1, p1

    iget-object v2, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    mul-float v3, v9, v13

    iget v4, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->center:F

    add-float/2addr v4, v11

    const/4 v5, -0x1

    iget v6, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->networkAlpha:I

    iget v7, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->left:F

    add-float/2addr v7, v10

    sub-float v7, v12, v7

    invoke-virtual/range {v0 .. v7}, Llocal/c17/groupedheader/DualNetwork;->draw(Landroid/graphics/Canvas;Llocal/c17/groupedheader/DualSubscriptions$Pair;FFIIF)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->dual:Llocal/c17/groupedheader/DualNetwork;

    invoke-virtual {v0}, Llocal/c17/groupedheader/DualNetwork;->firstEnd()F

    move-result v0

    mul-float/2addr v0, v9

    mul-float/2addr v0, v13

    iget v1, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->left:F

    add-float/2addr v0, v1

    move v7, v0

    goto :tail_draw

    :single_mobile
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v12, v2}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    iget v7, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->left:F

    add-float/2addr v7, v10

    iget-object v0, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->airplane:Landroid/graphics/Bitmap;

    if-eqz v0, :single_no_airplane

    const/high16 v5, 0x41c00000    # 24.0f

    mul-float/2addr v5, v9

    mul-float/2addr v5, v13

    iget v6, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->center:F

    add-float/2addr v6, v11

    move v4, v7

    iget v7, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->networkAlpha:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->airplane:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v7}, Llocal/c17/groupedheader/PanelGroups$Strip;->drawImage(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Rect;FFFI)V

    add-float v7, v4, v5

    :single_no_airplane
    iget-object v0, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->network:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :single_glyph_loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :single_glyphs_done

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llocal/c17/groupedheader/HeaderGlyph;

    iget v2, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->left:F

    add-float/2addr v2, v10

    cmpl-float v3, v7, v2

    if-eqz v3, :single_glyph_no_gap

    const/high16 v2, 0x41100000    # 9.0f

    mul-float/2addr v2, v9

    mul-float/2addr v2, v13

    add-float/2addr v7, v2

    :single_glyph_no_gap
    iget-object v2, v1, Llocal/c17/groupedheader/HeaderGlyph;->ink:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v13

    new-instance v3, Llocal/c17/groupedheader/PanelGroups$Glyph;

    invoke-direct {v3, v1, v7, v2}, Llocal/c17/groupedheader/PanelGroups$Glyph;-><init>(Llocal/c17/groupedheader/HeaderGlyph;FF)V

    iget v4, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->center:F

    add-float/2addr v4, v11

    iget v5, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->networkAlpha:I

    invoke-direct {p0, p1, v3, v4, v5}, Llocal/c17/groupedheader/PanelGroups$Strip;->drawGlyph(Landroid/graphics/Canvas;Llocal/c17/groupedheader/PanelGroups$Glyph;FI)V

    iget v2, v3, Llocal/c17/groupedheader/PanelGroups$Glyph;->width:F

    add-float/2addr v7, v2

    goto :single_glyph_loop

    :single_glyphs_done
    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->singleName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :single_no_text

    iget v2, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->left:F

    add-float/2addr v2, v10

    cmpl-float v3, v7, v2

    if-eqz v3, :single_text_no_gap

    const/high16 v2, 0x41100000    # 9.0f

    mul-float/2addr v2, v9

    mul-float/2addr v2, v13

    add-float/2addr v7, v2

    :single_text_no_gap
    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->singleName:Ljava/lang/String;

    move v3, v7

    iget v4, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->center:F

    add-float/2addr v4, v11

    iget v5, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->networkAlpha:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Llocal/c17/groupedheader/PanelGroups$Strip;->drawText(Landroid/graphics/Canvas;Ljava/lang/String;FFI)V

    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->text:Landroid/text/TextPaint;

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->singleName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    add-float/2addr v7, v1

    :single_no_text
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    sub-float v7, v7, v10

    goto :tail_draw

    :tail_draw
    invoke-static {v7, v12}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->left:F

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    move v7, v0

    iget-object v0, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->wifi:Landroid/graphics/Bitmap;

    if-eqz v0, :tail_no_wifi

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->tailScale:F

    const/high16 v1, 0x41100000    # 9.0f

    mul-float/2addr v0, v1

    add-float/2addr v0, v7

    iget v1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->wifiOffsetPx:F

    add-float v1, v0, v1

    move v11, v1

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->wifiActualScale:F

    const/high16 v1, 0x41c80000    # 25.0f

    mul-float/2addr v0, v1

    move v13, v0

    iget-object v2, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->wifi:Landroid/graphics/Bitmap;

    iget v6, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->center:F

    iget v1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->wifiOffsetYPx:F

    add-float/2addr v6, v1

    iget v7, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->networkAlpha:I

    const/4 v3, 0x0

    move v4, v11

    move v5, v13

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Llocal/c17/groupedheader/PanelGroups$Strip;->drawImage(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Rect;FFFI)V

    add-float v7, v11, v13

    :tail_no_wifi
    iget-boolean v0, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->vpn:Z

    if-eqz v0, :after_tail

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->tailScale:F

    const/high16 v1, 0x41100000    # 9.0f

    mul-float/2addr v0, v1

    add-float/2addr v0, v7

    iget v1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->vpnOffsetPx:F

    add-float/2addr v0, v1

    move v2, v0

    iget v3, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->center:F

    iget v1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->vpnOffsetYPx:F

    add-float/2addr v3, v1

    iget v4, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->vpnActualScale:F

    iget v5, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->networkAlpha:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Llocal/c17/groupedheader/PanelGroups$Strip;->drawVpn(Landroid/graphics/Canvas;FFFI)V

    :after_tail
    :draw_battery
    invoke-direct {p0, p1, v8}, Llocal/c17/groupedheader/PanelGroups$Strip;->drawBattery(Landroid/graphics/Canvas;Llocal/c17/groupedheader/PanelGroups$Frame;)V

    iget-object v0, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->rotate:Llocal/c17/groupedheader/PanelGroups$LockMark;

    if-eqz v0, :no_lock

    iget v1, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->center:F

    iget-boolean v2, v0, Llocal/c17/groupedheader/PanelGroups$LockMark;->below:Z

    if-eqz v2, :lock_y_ready

    iget v2, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->pitch:F

    add-float/2addr v1, v2

    :lock_y_ready
    iget v2, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->batteryAlpha:I

    invoke-direct {p0, p1, v0, v1, v2}, Llocal/c17/groupedheader/PanelGroups$Strip;->drawLock(Landroid/graphics/Canvas;Llocal/c17/groupedheader/PanelGroups$LockMark;FI)V

    :no_lock
    iget-object v0, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->below:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :below_loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :done

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llocal/c17/groupedheader/PanelGroups$Glyph;

    iget v2, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->center:F

    iget v3, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->pitch:F

    add-float/2addr v2, v3

    iget v3, v8, Llocal/c17/groupedheader/PanelGroups$Frame;->batteryAlpha:I

    invoke-direct {p0, p1, v1, v2, v3}, Llocal/c17/groupedheader/PanelGroups$Strip;->drawGlyph(Landroid/graphics/Canvas;Llocal/c17/groupedheader/PanelGroups$Glyph;FI)V

    goto :below_loop

    :done
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$local-c17-groupedheader-PanelGroups$Strip()V
    .registers 2

    .line 0
    const/4 v0, 0x0

    .line 637
    iput-boolean v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->networkRefreshPending:Z

    .line 638
    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->invalidate()V

    :cond_c
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 660
    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->stopNetworkRefresh()V

    .line 661
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 5

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    :try_start_4
    invoke-direct {p0, p1}, Llocal/c17/groupedheader/PanelGroups$Strip;->guardedOriginal$onDraw(Landroid/graphics/Canvas;)V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_7} :catch_8
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_7} :catch_8
    .catch Ljava/lang/AssertionError; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_c

    :catch_8
    move-exception v1

    invoke-static {v1}, Llocal/c17/groupedheader/CrashGuard;->fault(Ljava/lang/Throwable;)V

    :goto_c
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method scheduleNetworkRefresh()V
    .registers 4

    .line 653
    iget-boolean v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->networkRefreshPending:Z

    if-nez v0, :cond_14

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->networkRefresh:Ljava/lang/Runnable;

    const-wide/16 v1, 0x41a

    invoke-virtual {p0, v0, v1, v2}, Llocal/c17/groupedheader/PanelGroups$Strip;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v0

    iput-boolean v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->networkRefreshPending:Z

    :cond_14
    return-void
.end method

.method stopNetworkRefresh()V
    .registers 2

    .line 656
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->networkRefresh:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/PanelGroups$Strip;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 657
    iput-boolean v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->networkRefreshPending:Z

    return-void
.end method

.method private applyGroupTransform(Llocal/c17/groupedheader/PanelGroups$Frame;)V
    .registers 7

    iget v0, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->right:F

    iget v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->scale:F

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/PanelGroups$Strip;->setPivotX(F)V

    iget v0, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->center:F

    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/PanelGroups$Strip;->setPivotY(F)V

    sget v0, Llocal/c17/groupedheader/PanelGroups;->groupScale:F

    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/PanelGroups$Strip;->setScaleX(F)V

    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/PanelGroups$Strip;->setScaleY(F)V

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    sget v1, Llocal/c17/groupedheader/PanelGroups;->groupOffsetYDp:F

    mul-float/2addr v0, v1

    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/PanelGroups$Strip;->setTranslationY(F)V

    return-void
.end method

.method update(Llocal/c17/groupedheader/PanelGroups$Frame;)V
    .registers 16

    invoke-direct {p0, p1}, Llocal/c17/groupedheader/PanelGroups$Strip;->applyGroupTransform(Llocal/c17/groupedheader/PanelGroups$Frame;)V

    sget v0, Llocal/c17/groupedheader/PanelGroups;->layoutRevision:I

    iget v1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->revision:I

    if-ne v0, v1, :recompute

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->frame:Llocal/c17/groupedheader/PanelGroups$Frame;

    invoke-virtual {p1, v0}, Llocal/c17/groupedheader/PanelGroups$Frame;->same(Llocal/c17/groupedheader/PanelGroups$Frame;)Z

    move-result v0

    if-eqz v0, :recompute

    return-void

    :recompute
    sget v0, Llocal/c17/groupedheader/PanelGroups;->layoutRevision:I

    iput v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->revision:I

    iget v0, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->networkRight:F

    iget v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->left:F

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sget v8, Llocal/c17/groupedheader/PanelGroups;->mobileScale:F

    const/4 v2, 0x0

    invoke-virtual {p1}, Llocal/c17/groupedheader/PanelGroups$Frame;->hasWifi()Z

    move-result v1

    if-eqz v1, :no_wifi_pref

    const/high16 v3, 0x42080000    # 34.0f

    sget v4, Llocal/c17/groupedheader/PanelGroups;->wifiScale:F

    mul-float/2addr v3, v4

    move v2, v3

    :no_wifi_pref
    iget-boolean v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->vpn:Z

    if-eqz v1, :no_vpn_pref

    const/high16 v3, 0x424c0000    # 51.0f

    sget v4, Llocal/c17/groupedheader/PanelGroups;->vpnScale:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    :no_vpn_pref
    iget v4, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->scale:F

    mul-float/2addr v2, v4

    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    if-eqz v1, :single_network_width

    iget-boolean v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->twoSims:Z

    const/high16 v3, 0x42ee0000    # 119.0f

    if-nez v1, :dual_width

    const/high16 v3, 0x42980000    # 76.0f

    :dual_width
    iget v4, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->scale:F

    mul-float/2addr v3, v4

    mul-float/2addr v3, v8

    goto :network_width_ready

    :single_network_width
    const/4 v3, 0x0

    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->airplane:Landroid/graphics/Bitmap;

    if-eqz v1, :no_airplane_width

    const/high16 v4, 0x41c00000    # 24.0f

    iget v5, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->scale:F

    mul-float/2addr v4, v5

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    :no_airplane_width
    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->network:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :width_loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :network_width_ready

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Llocal/c17/groupedheader/HeaderGlyph;

    iget-object v4, v4, Llocal/c17/groupedheader/HeaderGlyph;->ink:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v8

    const/high16 v5, 0x41100000    # 9.0f

    iget v6, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->scale:F

    mul-float/2addr v5, v6

    mul-float/2addr v5, v8

    add-float/2addr v4, v5

    add-float/2addr v3, v4

    goto :width_loop

    :network_width_ready
    invoke-static {v2, v0, v3}, Llocal/c17/groupedheader/HeaderLayout;->tailScale(FFF)F

    move-result v2

    iget v4, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->scale:F

    mul-float/2addr v2, v4

    iput v2, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->tailScale:F

    sget v4, Llocal/c17/groupedheader/PanelGroups;->wifiScale:F

    mul-float v5, v2, v4

    iput v5, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->wifiActualScale:F

    sget v4, Llocal/c17/groupedheader/PanelGroups;->vpnScale:F

    mul-float v5, v2, v4

    iput v5, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->vpnActualScale:F

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    sget v5, Llocal/c17/groupedheader/PanelGroups;->wifiOffsetDp:F

    mul-float/2addr v5, v4

    iput v5, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->wifiOffsetPx:F

    sget v5, Llocal/c17/groupedheader/PanelGroups;->wifiOffsetYDp:F

    mul-float/2addr v5, v4

    iput v5, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->wifiOffsetYPx:F

    sget v5, Llocal/c17/groupedheader/PanelGroups;->vpnOffsetDp:F

    mul-float/2addr v5, v4

    iput v5, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->vpnOffsetPx:F

    sget v5, Llocal/c17/groupedheader/PanelGroups;->vpnOffsetYDp:F

    mul-float/2addr v5, v4

    iput v5, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->vpnOffsetYPx:F

    const/4 v5, 0x0

    invoke-virtual {p1}, Llocal/c17/groupedheader/PanelGroups$Frame;->hasWifi()Z

    move-result v4

    if-eqz v4, :no_tail_wifi

    const/high16 v4, 0x41100000    # 9.0f

    mul-float/2addr v4, v2

    add-float/2addr v5, v4

    const/high16 v4, 0x41c80000    # 25.0f

    iget v6, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->wifiActualScale:F

    mul-float/2addr v4, v6

    add-float/2addr v5, v4

    iget v4, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->wifiOffsetPx:F

    const/4 v6, 0x0

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    add-float/2addr v5, v4

    :no_tail_wifi
    iget-boolean v4, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->vpn:Z

    if-eqz v4, :no_tail_vpn

    const/high16 v4, 0x41100000    # 9.0f

    mul-float/2addr v4, v2

    add-float/2addr v5, v4

    const/high16 v4, 0x42280000    # 42.0f

    iget v6, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->vpnActualScale:F

    mul-float/2addr v4, v6

    add-float/2addr v5, v4

    iget v4, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->vpnOffsetPx:F

    const/4 v6, 0x0

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    add-float/2addr v5, v4

    :no_tail_vpn
    iput v5, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->tailWidth:F

    iget-object v4, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    if-eqz v4, :single_prepare

    iget v7, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->scale:F

    mul-float/2addr v7, v8

    div-float v9, v0, v7

    div-float v10, v5, v7

    iget-object v4, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->dual:Llocal/c17/groupedheader/DualNetwork;

    iget-object v5, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    iget-object v6, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->locale:Ljava/util/Locale;

    iget-object v7, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->carrier:Ljava/lang/String;

    iget-object v8, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->carrier2:Ljava/lang/String;

    iget-boolean v11, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->twoSims:Z

    invoke-virtual/range {v4 .. v11}, Llocal/c17/groupedheader/DualNetwork;->prepare(Llocal/c17/groupedheader/DualSubscriptions$Pair;Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;FFZ)V

    goto :finish

    :single_prepare
    sub-float/2addr v0, v5

    sub-float/2addr v0, v3

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x41a00000    # 20.0f

    iget v4, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->scale:F

    mul-float/2addr v1, v4

    mul-float/2addr v1, v8

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->text:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->carrier:Ljava/lang/String;

    const/16 v4, 0xa

    const/16 v5, 0x20

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xd

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->text:Landroid/text/TextPaint;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v1, v2, v0, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->singleName:Ljava/lang/String;

    :finish
    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups$Strip;->frame:Llocal/c17/groupedheader/PanelGroups$Frame;

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->invalidate()V

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->postInvalidateOnAnimation()V

    return-void
.end method
