.class final Llocal/c17/groupedheader/DualNetwork;
.super Ljava/lang/Object;
.source "DualNetwork.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/c17/groupedheader/DualNetwork$Row;
    }
.end annotation


# static fields
.field private static final BAR_H:[F

.field private static final BAR_X:[F

.field private static final CELL_GAP:F = 9.0f

.field static final CELL_WIDTH:F = 31.0f

.field static final ROW_PITCH:F = 36.0f


# instance fields
.field private final badge:Landroid/graphics/Paint;

.field private badgeLeft:I

.field private badgeTop:I

.field private badgeWidth:F

.field private final bounds:Landroid/graphics/Rect;

.field private chinese:Z

.field private firstEnd:F

.field private firstScale:F

.field private final rows:[Llocal/c17/groupedheader/DualNetwork$Row;

.field private final shapes:Landroid/graphics/Paint;

.field private final signalBox:Landroid/graphics/RectF;

.field private final signalPaint:Landroid/graphics/Paint;

.field private final text:Landroid/text/TextPaint;

.field private traditional:Z

.field private twoRows:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x4

    .line 26
    new-array v1, v0, [F

    fill-array-data v1, :array_10

    sput-object v1, Llocal/c17/groupedheader/DualNetwork;->BAR_X:[F

    .line 27
    new-array v0, v0, [F

    fill-array-data v0, :array_1c

    sput-object v0, Llocal/c17/groupedheader/DualNetwork;->BAR_H:[F

    return-void

    :array_10
    .array-data 4
        0x0
        0x4104cccd    # 8.3f
        0x4184cccd    # 16.6f
        0x41c73333    # 24.9f
    .end array-data

    :array_1c
    .array-data 4
        0x40f00000    # 7.5f
        0x4134cccd    # 11.3f
        0x41733333    # 15.2f
        0x41980000    # 19.0f
    .end array-data
.end method

.method constructor <init>()V
    .registers 6

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 18
    iput v0, p0, Llocal/c17/groupedheader/DualNetwork;->firstScale:F

    .line 28
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Llocal/c17/groupedheader/DualNetwork;->text:Landroid/text/TextPaint;

    .line 29
    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Llocal/c17/groupedheader/DualNetwork;->shapes:Landroid/graphics/Paint;

    .line 30
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Llocal/c17/groupedheader/DualNetwork;->badge:Landroid/graphics/Paint;

    .line 31
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    .line 32
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/DualNetwork;->signalBox:Landroid/graphics/RectF;

    .line 33
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Llocal/c17/groupedheader/DualNetwork;->signalPaint:Landroid/graphics/Paint;

    const/4 v0, 0x2

    .line 36
    new-array v0, v0, [Llocal/c17/groupedheader/DualNetwork$Row;

    new-instance v2, Llocal/c17/groupedheader/DualNetwork$Row;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Llocal/c17/groupedheader/DualNetwork$Row;-><init>(Llocal/c17/groupedheader/DualNetwork$1;)V

    const/4 v4, 0x0

    aput-object v2, v0, v4

    new-instance v2, Llocal/c17/groupedheader/DualNetwork$Row;

    invoke-direct {v2, v3}, Llocal/c17/groupedheader/DualNetwork$Row;-><init>(Llocal/c17/groupedheader/DualNetwork$1;)V

    aput-object v2, v0, v1

    iput-object v0, p0, Llocal/c17/groupedheader/DualNetwork;->rows:[Llocal/c17/groupedheader/DualNetwork$Row;

    return-void
.end method

.method private static badgeLeftEdge()F
    .registers 1

    const/high16 v0, 0x42200000    # 40.0f

    return v0
.end method

.method static carrierForSlot(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_3

    return-object p1

    :cond_3
    const/4 p1, 0x1

    if-ne p0, p1, :cond_7

    return-object p2

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method private drawRow(Landroid/graphics/Canvas;Llocal/c17/groupedheader/DualNetwork$Row;Llocal/c17/groupedheader/DualSubscriptions$Line;II)V
    .registers 20

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move/from16 v10, p4

    move/from16 v11, p5

    .line 167
    const-string v1, "mobile"

    invoke-static {v1}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_18

    iget v2, v9, Llocal/c17/groupedheader/DualSubscriptions$Line;->level:I

    invoke-static {v2}, Llocal/c17/groupedheader/HeaderArtwork;->cell(I)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_19

    :cond_18
    move-object v2, v3

    :goto_19
    const/high16 v12, 0x40000000    # 2.0f

    if-eqz v2, :cond_40

    .line 169
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v4, 0x41f80000    # 31.0f

    mul-float/2addr v1, v4

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v1, v5

    div-float/2addr v1, v12

    .line 170
    iget-object v5, p0, Llocal/c17/groupedheader/DualNetwork;->signalBox:Landroid/graphics/RectF;

    const/4 v6, 0x0

    neg-float v7, v1

    invoke-virtual {v5, v6, v7, v4, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 171
    iget-object v1, p0, Llocal/c17/groupedheader/DualNetwork;->signalPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 172
    iget-object v1, p0, Llocal/c17/groupedheader/DualNetwork;->signalBox:Landroid/graphics/RectF;

    iget-object v4, p0, Llocal/c17/groupedheader/DualNetwork;->signalPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_8c

    .line 173
    :cond_40
    invoke-static {v1}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8c

    .line 174
    iget-object v1, p0, Llocal/c17/groupedheader/DualNetwork;->shapes:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 175
    iget-object v1, p0, Llocal/c17/groupedheader/DualNetwork;->shapes:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v1, 0x0

    move v13, v1

    :goto_54
    const/4 v1, 0x4

    if-ge v13, v1, :cond_8c

    .line 177
    iget-object v1, p0, Llocal/c17/groupedheader/DualNetwork;->shapes:Landroid/graphics/Paint;

    iget v2, v9, Llocal/c17/groupedheader/DualSubscriptions$Line;->level:I

    if-ge v13, v2, :cond_5f

    move v2, v11

    goto :goto_68

    :cond_5f
    int-to-float v2, v11

    const v3, 0x3e570a3d    # 0.21f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    :goto_68
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 178
    sget-object v1, Llocal/c17/groupedheader/DualNetwork;->BAR_X:[F

    aget v1, v1, v13

    sget-object v2, Llocal/c17/groupedheader/DualNetwork;->BAR_H:[F

    aget v2, v2, v13

    const/high16 v3, 0x41180000    # 9.5f

    sub-float v2, v3, v2

    const v3, 0x40b9999a    # 5.8f

    add-float/2addr v3, v1

    const v6, 0x3fe66666    # 1.8f

    iget-object v7, p0, Llocal/c17/groupedheader/DualNetwork;->shapes:Landroid/graphics/Paint;

    const/high16 v4, 0x41180000    # 9.5f

    const v5, 0x3fe66666    # 1.8f

    move-object v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_54

    .line 181
    :cond_8c
    :goto_8c
    iget-boolean v0, p0, Llocal/c17/groupedheader/DualNetwork;->twoRows:Z

    if-eqz v0, :cond_f0

    .line 182
    invoke-static {}, Llocal/c17/groupedheader/DualNetwork;->badgeLeftEdge()F

    move-result v1

    .line 183
    iget-object v0, p0, Llocal/c17/groupedheader/DualNetwork;->shapes:Landroid/graphics/Paint;

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 184
    iget-object v0, p0, Llocal/c17/groupedheader/DualNetwork;->shapes:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 185
    iget-object v0, p0, Llocal/c17/groupedheader/DualNetwork;->shapes:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 186
    iget-object v0, p0, Llocal/c17/groupedheader/DualNetwork;->shapes:Landroid/graphics/Paint;

    const v2, 0x3fb9999a    # 1.45f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 187
    iget v0, p0, Llocal/c17/groupedheader/DualNetwork;->badgeWidth:F

    add-float v3, v1, v0

    const v6, 0x40466666    # 3.1f

    iget-object v7, p0, Llocal/c17/groupedheader/DualNetwork;->shapes:Landroid/graphics/Paint;

    const v2, -0x3ef66666    # -8.6f

    const v4, 0x4109999a    # 8.6f

    const v5, 0x40466666    # 3.1f

    move-object v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 188
    iget-object v2, p0, Llocal/c17/groupedheader/DualNetwork;->shapes:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 189
    iget-object v2, p0, Llocal/c17/groupedheader/DualNetwork;->badge:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 190
    iget-object v2, p0, Llocal/c17/groupedheader/DualNetwork;->badge:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 191
    iget-object v2, v8, Llocal/c17/groupedheader/DualNetwork$Row;->label:Ljava/lang/String;

    iget v3, p0, Llocal/c17/groupedheader/DualNetwork;->badgeWidth:F

    iget-object v4, p0, Llocal/c17/groupedheader/DualNetwork;->badge:Landroid/graphics/Paint;

    iget-object v5, v8, Llocal/c17/groupedheader/DualNetwork$Row;->label:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    sub-float/2addr v3, v4

    div-float/2addr v3, v12

    add-float/2addr v1, v3

    iget v3, p0, Llocal/c17/groupedheader/DualNetwork;->badgeLeft:I

    int-to-float v3, v3

    sub-float/2addr v1, v3

    iget v3, p0, Llocal/c17/groupedheader/DualNetwork;->badgeTop:I

    neg-int v3, v3

    int-to-float v3, v3

    iget-object v4, p0, Llocal/c17/groupedheader/DualNetwork;->badge:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 193
    :cond_f0
    iget-object v1, p0, Llocal/c17/groupedheader/DualNetwork;->text:Landroid/text/TextPaint;

    invoke-virtual {v1, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 194
    iget-object v1, p0, Llocal/c17/groupedheader/DualNetwork;->text:Landroid/text/TextPaint;

    invoke-virtual {v1, v11}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 195
    invoke-direct {p0}, Llocal/c17/groupedheader/DualNetwork;->textLeft()F

    move-result v1

    .line 196
    iget-object v2, v8, Llocal/c17/groupedheader/DualNetwork$Row;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_115

    .line 197
    iget-object v2, v8, Llocal/c17/groupedheader/DualNetwork$Row;->name:Ljava/lang/String;

    iget v3, v8, Llocal/c17/groupedheader/DualNetwork$Row;->textLeft:I

    int-to-float v3, v3

    sub-float/2addr v1, v3

    iget v3, v8, Llocal/c17/groupedheader/DualNetwork$Row;->textTop:I

    neg-int v3, v3

    int-to-float v3, v3

    iget-object v4, p0, Llocal/c17/groupedheader/DualNetwork;->text:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v1, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 199
    :cond_115
    iget-object v1, v8, Llocal/c17/groupedheader/DualNetwork$Row;->technology:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_12e

    .line 200
    iget-object v1, v8, Llocal/c17/groupedheader/DualNetwork$Row;->technology:Ljava/lang/String;

    iget v2, v8, Llocal/c17/groupedheader/DualNetwork$Row;->technologyLeft:F

    iget v3, v8, Llocal/c17/groupedheader/DualNetwork$Row;->technologyInkLeft:I

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iget v3, v8, Llocal/c17/groupedheader/DualNetwork$Row;->technologyTop:I

    neg-int v3, v3

    int-to-float v3, v3

    iget-object p0, p0, Llocal/c17/groupedheader/DualNetwork;->text:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v2, v3, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_12e
    return-void
.end method

.method private static join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 140
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-object p0

    .line 143
    :cond_7
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    return-object p1

    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private prepareRow(Llocal/c17/groupedheader/DualNetwork$Row;Llocal/c17/groupedheader/DualSubscriptions$Line;Ljava/lang/String;ZF)V
    .registers 12

    .line 83
    iget v0, p2, Llocal/c17/groupedheader/DualSubscriptions$Line;->slot:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_8

    move v0, v1

    goto :goto_9

    :cond_8
    move v0, v2

    .line 84
    :goto_9
    iget-boolean v3, p0, Llocal/c17/groupedheader/DualNetwork;->chinese:Z

    if-nez v3, :cond_15

    if-eqz v0, :cond_12

    .line 85
    const-string v0, "P"

    goto :goto_2a

    :cond_12
    const-string v0, "S"

    goto :goto_2a

    :cond_15
    if-eqz v0, :cond_21

    .line 87
    iget-boolean v0, p0, Llocal/c17/groupedheader/DualNetwork;->traditional:Z

    if-eqz v0, :cond_1e

    const-string v0, "\u4e3b\u865f"

    goto :goto_2a

    :cond_1e
    const-string v0, "\u4e3b\u53f7"

    goto :goto_2a

    .line 89
    :cond_21
    iget-boolean v0, p0, Llocal/c17/groupedheader/DualNetwork;->traditional:Z

    if-eqz v0, :cond_28

    const-string v0, "\u526f\u865f"

    goto :goto_2a

    :cond_28
    const-string v0, "\u526f\u53f7"

    .line 91
    :goto_2a
    iput-object v0, p1, Llocal/c17/groupedheader/DualNetwork$Row;->label:Ljava/lang/String;

    iget v0, p2, Llocal/c17/groupedheader/DualSubscriptions$Line;->slot:I

    if-nez v0, :cond_33

    sget-object v0, Llocal/c17/groupedheader/PanelGroups;->slotOneLabel:Ljava/lang/String;

    goto :goto_34

    :cond_33
    sget-object v0, Llocal/c17/groupedheader/PanelGroups;->slotTwoLabel:Ljava/lang/String;

    :goto_34
    if-eqz v0, :cond_37

    iput-object v0, p1, Llocal/c17/groupedheader/DualNetwork$Row;->label:Ljava/lang/String;

    :cond_37
    if-nez p3, :cond_30

    .line 93
    iget-object p3, p2, Llocal/c17/groupedheader/DualSubscriptions$Line;->operator:Ljava/lang/String;

    .line 95
    :cond_30
    iget v0, p2, Llocal/c17/groupedheader/DualSubscriptions$Line;->service:I

    const/4 v3, 0x2

    if-ne v0, v1, :cond_46

    .line 96
    iget-boolean p3, p0, Llocal/c17/groupedheader/DualNetwork;->chinese:Z

    if-eqz p3, :cond_43

    .line 97
    iget-boolean p3, p0, Llocal/c17/groupedheader/DualNetwork;->traditional:Z

    if-eqz p3, :cond_40

    const-string p3, "\u6c92\u6709\u670d\u52d9"

    goto :goto_7e

    :cond_40
    const-string p3, "\u65e0\u670d\u52a1"

    goto :goto_7e

    .line 99
    :cond_43
    const-string p3, "No Service"

    goto :goto_7e

    .line 102
    :cond_46
    iget v0, p2, Llocal/c17/groupedheader/DualSubscriptions$Line;->service:I

    if-ne v0, v3, :cond_5b

    .line 103
    iget-boolean p3, p0, Llocal/c17/groupedheader/DualNetwork;->chinese:Z

    if-eqz p3, :cond_58

    .line 104
    iget-boolean p3, p0, Llocal/c17/groupedheader/DualNetwork;->traditional:Z

    if-eqz p3, :cond_55

    const-string p3, "\u50c5\u9650\u7dca\u6025\u901a\u8a71"

    goto :goto_7e

    :cond_55
    const-string p3, "\u4ec5\u9650\u7d27\u6025\u547c\u53eb"

    goto :goto_7e

    .line 106
    :cond_58
    const-string p3, "SOS only"

    goto :goto_7e

    .line 109
    :cond_5b
    iget v0, p2, Llocal/c17/groupedheader/DualSubscriptions$Line;->ims:I

    if-ne v0, v3, :cond_74

    .line 110
    iget-boolean v0, p0, Llocal/c17/groupedheader/DualNetwork;->chinese:Z

    if-eqz v0, :cond_6d

    .line 111
    iget-boolean v0, p0, Llocal/c17/groupedheader/DualNetwork;->traditional:Z

    if-eqz v0, :cond_6a

    const-string v0, "\u6b63\u5728\u4f7f\u7528\u884c\u52d5\u6578\u64da"

    goto :goto_6f

    :cond_6a
    const-string v0, "\u6b63\u5728\u4f7f\u7528\u8702\u7a9d\u6570\u636e"

    goto :goto_6f

    .line 113
    :cond_6d
    const-string v0, "using cellular data"

    .line 115
    :goto_6f
    invoke-static {p3, v0}, Llocal/c17/groupedheader/DualNetwork;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_7e

    .line 116
    :cond_74
    iget v0, p2, Llocal/c17/groupedheader/DualSubscriptions$Line;->ims:I

    if-ne v0, v1, :cond_7e

    .line 117
    const-string v0, "WiFi"

    invoke-static {p3, v0}, Llocal/c17/groupedheader/DualNetwork;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :cond_7e
    :goto_7e
    if-eqz p4, :cond_8b

    .line 120
    iget p4, p2, Llocal/c17/groupedheader/DualSubscriptions$Line;->service:I

    if-nez p4, :cond_8b

    iget-object p4, p2, Llocal/c17/groupedheader/DualSubscriptions$Line;->technology:Ljava/lang/String;

    if-eqz p4, :cond_8b

    iget-object p2, p2, Llocal/c17/groupedheader/DualSubscriptions$Line;->technology:Ljava/lang/String;

    goto :goto_8d

    :cond_8b
    const-string p2, ""

    :goto_8d
    iput-object p2, p1, Llocal/c17/groupedheader/DualNetwork$Row;->technology:Ljava/lang/String;

    .line 121
    invoke-direct {p0}, Llocal/c17/groupedheader/DualNetwork;->textLeft()F

    move-result p2

    .line 122
    iget-object p4, p1, Llocal/c17/groupedheader/DualNetwork$Row;->technology:Ljava/lang/String;

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    const/high16 v0, 0x41100000    # 9.0f

    const/4 v1, 0x0

    if-eqz p4, :cond_a0

    move p4, v1

    goto :goto_a9

    :cond_a0
    iget-object p4, p0, Llocal/c17/groupedheader/DualNetwork;->text:Landroid/text/TextPaint;

    iget-object v4, p1, Llocal/c17/groupedheader/DualNetwork$Row;->technology:Ljava/lang/String;

    invoke-virtual {p4, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p4

    add-float/2addr p4, v0

    :goto_a9
    const/16 v4, 0xa

    const/16 v5, 0x20

    .line 123
    invoke-virtual {p3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p3

    const/16 v4, 0xd

    invoke-virtual {p3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p3

    iget-object v4, p0, Llocal/c17/groupedheader/DualNetwork;->text:Landroid/text/TextPaint;

    sub-float/2addr p5, p2

    sub-float/2addr p5, p4

    .line 124
    invoke-static {v1, p5}, Ljava/lang/Math;->max(FF)F

    move-result p4

    sget-object p5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 123
    invoke-static {p3, v4, p4, p5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object p3

    .line 124
    invoke-interface {p3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p1, Llocal/c17/groupedheader/DualNetwork$Row;->name:Ljava/lang/String;

    .line 125
    iget-object p3, p0, Llocal/c17/groupedheader/DualNetwork;->text:Landroid/text/TextPaint;

    iget-object p4, p1, Llocal/c17/groupedheader/DualNetwork$Row;->name:Ljava/lang/String;

    iget-object p5, p1, Llocal/c17/groupedheader/DualNetwork$Row;->name:Ljava/lang/String;

    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p5

    iget-object v4, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p3, p4, v2, p5, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 126
    iget-object p3, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->left:I

    iput p3, p1, Llocal/c17/groupedheader/DualNetwork$Row;->textLeft:I

    .line 127
    iget-object p3, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->top:I

    iget-object p4, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    iget p4, p4, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p3, p4

    div-int/2addr p3, v3

    iput p3, p1, Llocal/c17/groupedheader/DualNetwork$Row;->textTop:I

    .line 128
    iget-object p3, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result p3

    iget-object p4, p0, Llocal/c17/groupedheader/DualNetwork;->text:Landroid/text/TextPaint;

    iget-object p5, p1, Llocal/c17/groupedheader/DualNetwork$Row;->name:Ljava/lang/String;

    invoke-virtual {p4, p5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p4

    float-to-double p4, p4

    invoke-static {p4, p5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p4

    double-to-int p4, p4

    invoke-static {p3, p4}, Ljava/lang/Math;->max(II)I

    move-result p3

    iput p3, p1, Llocal/c17/groupedheader/DualNetwork$Row;->textWidth:I

    .line 129
    iget-object p3, p1, Llocal/c17/groupedheader/DualNetwork$Row;->name:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_10f

    goto :goto_114

    :cond_10f
    iget p3, p1, Llocal/c17/groupedheader/DualNetwork$Row;->textWidth:I

    int-to-float p3, p3

    add-float v1, p3, v0

    :goto_114
    add-float/2addr p2, v1

    iput p2, p1, Llocal/c17/groupedheader/DualNetwork$Row;->technologyLeft:F

    .line 130
    iget-object p2, p0, Llocal/c17/groupedheader/DualNetwork;->text:Landroid/text/TextPaint;

    iget-object p3, p1, Llocal/c17/groupedheader/DualNetwork$Row;->technology:Ljava/lang/String;

    iget-object p4, p1, Llocal/c17/groupedheader/DualNetwork$Row;->technology:Ljava/lang/String;

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p4

    iget-object p5, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p2, p3, v2, p4, p5}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 131
    iget-object p2, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->left:I

    iput p2, p1, Llocal/c17/groupedheader/DualNetwork$Row;->technologyInkLeft:I

    .line 132
    iget-object p2, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->top:I

    iget-object p0, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p2, p0

    div-int/2addr p2, v3

    iput p2, p1, Llocal/c17/groupedheader/DualNetwork$Row;->technologyTop:I

    return-void
.end method

.method static scale(I)F
    .registers 2

    int-to-float p0, p0

    const v0, 0x43e78000    # 463.0f

    div-float/2addr p0, v0

    return p0
.end method

.method private textLeft()F
    .registers 2

    .line 147
    iget-boolean v0, p0, Llocal/c17/groupedheader/DualNetwork;->twoRows:Z

    if-eqz v0, :cond_f

    invoke-static {}, Llocal/c17/groupedheader/DualNetwork;->badgeLeftEdge()F

    move-result v0

    iget p0, p0, Llocal/c17/groupedheader/DualNetwork;->badgeWidth:F

    add-float/2addr v0, p0

    const/high16 p0, 0x41100000    # 9.0f

    add-float/2addr v0, p0

    return v0

    :cond_f
    const/high16 p0, 0x42200000    # 40.0f

    return p0
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Llocal/c17/groupedheader/DualSubscriptions$Pair;FFIIF)V
    .registers 16

    .line 151
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/4 v0, 0x0

    .line 152
    invoke-virtual {p1, v0, p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 153
    invoke-virtual {p1, p3, p3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 154
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    div-float/2addr p7, p3

    const/high16 p3, 0x41600000    # 14.0f

    const/high16 p4, -0x3ea00000    # -14.0f

    .line 155
    invoke-virtual {p1, v0, p4, p7, p3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 156
    iget p3, p0, Llocal/c17/groupedheader/DualNetwork;->firstScale:F

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-virtual {p1, p3, p4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 157
    iget-object p3, p0, Llocal/c17/groupedheader/DualNetwork;->rows:[Llocal/c17/groupedheader/DualNetwork$Row;

    const/4 p4, 0x0

    aget-object v3, p3, p4

    iget-object v4, p2, Llocal/c17/groupedheader/DualSubscriptions$Pair;->first:Llocal/c17/groupedheader/DualSubscriptions$Line;

    move-object v1, p0

    move-object v2, p1

    move v5, p5

    move v6, p6

    invoke-direct/range {v1 .. v6}, Llocal/c17/groupedheader/DualNetwork;->drawRow(Landroid/graphics/Canvas;Llocal/c17/groupedheader/DualNetwork$Row;Llocal/c17/groupedheader/DualSubscriptions$Line;II)V

    move p4, v5

    move p5, v6

    .line 158
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 159
    iget-boolean p3, p0, Llocal/c17/groupedheader/DualNetwork;->twoRows:Z

    if-eqz p3, :cond_45

    const/high16 p3, 0x42100000    # 36.0f

    .line 160
    invoke-virtual {p1, v0, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 161
    iget-object p3, p0, Llocal/c17/groupedheader/DualNetwork;->rows:[Llocal/c17/groupedheader/DualNetwork$Row;

    const/4 p6, 0x1

    aget-object p3, p3, p6

    iget-object p2, p2, Llocal/c17/groupedheader/DualSubscriptions$Pair;->second:Llocal/c17/groupedheader/DualSubscriptions$Line;

    move-object v7, p3

    move-object p3, p2

    move-object p2, v7

    invoke-direct/range {p0 .. p5}, Llocal/c17/groupedheader/DualNetwork;->drawRow(Landroid/graphics/Canvas;Llocal/c17/groupedheader/DualNetwork$Row;Llocal/c17/groupedheader/DualSubscriptions$Line;II)V

    .line 163
    :cond_45
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method firstEnd()F
    .registers 1

    .line 148
    iget p0, p0, Llocal/c17/groupedheader/DualNetwork;->firstEnd:F

    return p0
.end method

.method prepare(Llocal/c17/groupedheader/DualSubscriptions$Pair;Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;FFZ)V
    .registers 16

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p7, :cond_a

    .line 59
    iget-object p7, p1, Llocal/c17/groupedheader/DualSubscriptions$Pair;->second:Llocal/c17/groupedheader/DualSubscriptions$Line;

    if-eqz p7, :cond_a

    move p7, v0

    goto :goto_b

    :cond_a
    move p7, v1

    :goto_b
    iput-boolean p7, p0, Llocal/c17/groupedheader/DualNetwork;->twoRows:Z

    .line 60
    const-string p7, "zh"

    invoke-virtual {p2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p7

    iput-boolean p7, p0, Llocal/c17/groupedheader/DualNetwork;->chinese:Z

    if-eqz p7, :cond_41

    .line 61
    const-string p7, "Hant"

    invoke-virtual {p2}, Ljava/util/Locale;->getScript()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p7

    if-nez p7, :cond_3f

    const-string p7, "TW"

    invoke-virtual {p2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p7

    if-nez p7, :cond_3f

    const-string p7, "HK"

    invoke-virtual {p2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_41

    :cond_3f
    move p2, v0

    goto :goto_42

    :cond_41
    move p2, v1

    :goto_42
    iput-boolean p2, p0, Llocal/c17/groupedheader/DualNetwork;->traditional:Z

    .line 62
    iget-object p2, p0, Llocal/c17/groupedheader/DualNetwork;->text:Landroid/text/TextPaint;

    const/high16 p7, 0x41b00000    # 22.0f

    invoke-virtual {p2, p7}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 63
    iget-object p2, p0, Llocal/c17/groupedheader/DualNetwork;->badge:Landroid/graphics/Paint;

    sget-object p7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p2, p7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 64
    iget-object p2, p0, Llocal/c17/groupedheader/DualNetwork;->badge:Landroid/graphics/Paint;

    iget-boolean p7, p0, Llocal/c17/groupedheader/DualNetwork;->chinese:Z

    if-eqz p7, :cond_5c

    const p7, 0x41433333    # 12.2f

    goto :goto_5e

    :cond_5c
    const/high16 p7, 0x41400000    # 12.0f

    :goto_5e
    invoke-virtual {p2, p7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 65
    iget-boolean p2, p0, Llocal/c17/groupedheader/DualNetwork;->chinese:Z

    if-eqz p2, :cond_68

    const/high16 p2, 0x42040000    # 33.0f

    goto :goto_6a

    :cond_68
    const/high16 p2, 0x41900000    # 18.0f

    :goto_6a
    iput p2, p0, Llocal/c17/groupedheader/DualNetwork;->badgeWidth:F

    .line 66
    iget-object p2, p0, Llocal/c17/groupedheader/DualNetwork;->rows:[Llocal/c17/groupedheader/DualNetwork$Row;

    aget-object v3, p2, v1

    iget-object v4, p1, Llocal/c17/groupedheader/DualSubscriptions$Pair;->first:Llocal/c17/groupedheader/DualSubscriptions$Line;

    iget-object p2, p1, Llocal/c17/groupedheader/DualSubscriptions$Pair;->first:Llocal/c17/groupedheader/DualSubscriptions$Line;

    iget p2, p2, Llocal/c17/groupedheader/DualSubscriptions$Line;->slot:I

    invoke-static {p2, p3, p4}, Llocal/c17/groupedheader/DualNetwork;->carrierForSlot(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sub-float v7, p5, p6

    const/4 v6, 0x1

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Llocal/c17/groupedheader/DualNetwork;->prepareRow(Llocal/c17/groupedheader/DualNetwork$Row;Llocal/c17/groupedheader/DualSubscriptions$Line;Ljava/lang/String;ZF)V

    .line 67
    iget-boolean p2, p0, Llocal/c17/groupedheader/DualNetwork;->twoRows:Z

    if-eqz p2, :cond_99

    iget-object p2, p0, Llocal/c17/groupedheader/DualNetwork;->rows:[Llocal/c17/groupedheader/DualNetwork$Row;

    aget-object p2, p2, v0

    move-object p6, p1

    move-object p1, p2

    iget-object p2, p6, Llocal/c17/groupedheader/DualSubscriptions$Pair;->second:Llocal/c17/groupedheader/DualSubscriptions$Line;

    iget-object p6, p6, Llocal/c17/groupedheader/DualSubscriptions$Pair;->second:Llocal/c17/groupedheader/DualSubscriptions$Line;

    iget p6, p6, Llocal/c17/groupedheader/DualSubscriptions$Line;->slot:I

    invoke-static {p6, p3, p4}, Llocal/c17/groupedheader/DualNetwork;->carrierForSlot(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x0

    invoke-direct/range {p0 .. p5}, Llocal/c17/groupedheader/DualNetwork;->prepareRow(Llocal/c17/groupedheader/DualNetwork$Row;Llocal/c17/groupedheader/DualSubscriptions$Line;Ljava/lang/String;ZF)V

    .line 68
    :cond_99
    iget-object p1, p0, Llocal/c17/groupedheader/DualNetwork;->badge:Landroid/graphics/Paint;

    iget-object p2, p0, Llocal/c17/groupedheader/DualNetwork;->rows:[Llocal/c17/groupedheader/DualNetwork$Row;

    aget-object p2, p2, v1

    iget-object p2, p2, Llocal/c17/groupedheader/DualNetwork$Row;->label:Ljava/lang/String;

    iget-object p3, p0, Llocal/c17/groupedheader/DualNetwork;->rows:[Llocal/c17/groupedheader/DualNetwork$Row;

    aget-object p3, p3, v1

    iget-object p3, p3, Llocal/c17/groupedheader/DualNetwork$Row;->label:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    iget-object p4, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1, p2, v1, p3, p4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 69
    iget-object p1, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    iget-object p2, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p1, p2

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Llocal/c17/groupedheader/DualNetwork;->badgeTop:I

    .line 70
    iget-object p1, p0, Llocal/c17/groupedheader/DualNetwork;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    iput p1, p0, Llocal/c17/groupedheader/DualNetwork;->badgeLeft:I

    .line 71
    iget-object p1, p0, Llocal/c17/groupedheader/DualNetwork;->rows:[Llocal/c17/groupedheader/DualNetwork$Row;

    aget-object p1, p1, v1

    .line 72
    iget-object p2, p1, Llocal/c17/groupedheader/DualNetwork$Row;->technology:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_ee

    iget-object p2, p1, Llocal/c17/groupedheader/DualNetwork$Row;->name:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_e6

    iget-boolean p1, p0, Llocal/c17/groupedheader/DualNetwork;->twoRows:Z

    if-eqz p1, :cond_e3

    invoke-static {}, Llocal/c17/groupedheader/DualNetwork;->badgeLeftEdge()F

    move-result p1

    iget p2, p0, Llocal/c17/groupedheader/DualNetwork;->badgeWidth:F

    add-float/2addr p1, p2

    goto :goto_f9

    :cond_e3
    const/high16 p1, 0x41f80000    # 31.0f

    goto :goto_f9

    :cond_e6
    invoke-direct {p0}, Llocal/c17/groupedheader/DualNetwork;->textLeft()F

    move-result p2

    iget p1, p1, Llocal/c17/groupedheader/DualNetwork$Row;->textWidth:I

    int-to-float p1, p1

    goto :goto_f8

    .line 73
    :cond_ee
    iget p2, p1, Llocal/c17/groupedheader/DualNetwork$Row;->technologyLeft:F

    iget-object p3, p0, Llocal/c17/groupedheader/DualNetwork;->text:Landroid/text/TextPaint;

    iget-object p1, p1, Llocal/c17/groupedheader/DualNetwork$Row;->technology:Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p1

    :goto_f8
    add-float/2addr p1, p2

    .line 74
    :goto_f9
    invoke-static {p1, v7}, Llocal/c17/groupedheader/HeaderLayout;->rowScale(FF)F

    move-result p2

    sget v3, Llocal/c17/groupedheader/PanelGroups;->mobileScale:F

    mul-float/2addr p2, v3

    iput p2, p0, Llocal/c17/groupedheader/DualNetwork;->firstScale:F

    mul-float/2addr p1, p2

    .line 75
    iput p1, p0, Llocal/c17/groupedheader/DualNetwork;->firstEnd:F

    return-void
.end method
