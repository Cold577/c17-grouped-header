.class final Llocal/c17/groupedheader/PanelGroups$Icon;
.super Ljava/lang/Object;
.source "PanelGroups.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/PanelGroups;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Icon"
.end annotation


# instance fields
.field final art:Landroid/graphics/Bitmap;

.field final glyph:Llocal/c17/groupedheader/HeaderGlyph;

.field final radio:Z

.field final view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Llocal/c17/groupedheader/HeaderGlyph;Landroid/graphics/Bitmap;Z)V
    .registers 5

    .line 429
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 430
    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups$Icon;->view:Landroid/view/View;

    iput-object p2, p0, Llocal/c17/groupedheader/PanelGroups$Icon;->glyph:Llocal/c17/groupedheader/HeaderGlyph;

    iput-object p3, p0, Llocal/c17/groupedheader/PanelGroups$Icon;->art:Landroid/graphics/Bitmap;

    iput-boolean p4, p0, Llocal/c17/groupedheader/PanelGroups$Icon;->radio:Z

    return-void
.end method


# virtual methods
.method placeInBox(FF)Llocal/c17/groupedheader/PanelGroups$Glyph;
    .registers 5

    .line 433
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Icon;->art:Landroid/graphics/Bitmap;

    if-nez v0, :cond_d

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Icon;->glyph:Llocal/c17/groupedheader/HeaderGlyph;

    iget-object v0, v0, Llocal/c17/groupedheader/HeaderGlyph;->ink:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    goto :goto_11

    :cond_d
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 434
    :goto_11
    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups$Icon;->art:Landroid/graphics/Bitmap;

    if-nez v1, :cond_1e

    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups$Icon;->glyph:Llocal/c17/groupedheader/HeaderGlyph;

    iget-object v1, v1, Llocal/c17/groupedheader/HeaderGlyph;->ink:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    goto :goto_22

    :cond_1e
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 435
    :goto_22
    invoke-static {v0, v1, p2}, Llocal/c17/groupedheader/HeaderLayout;->statusIconWidth(IIF)F

    move-result v0

    sub-float/2addr p2, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p2, v1

    add-float/2addr p1, p2

    .line 437
    iget-object p2, p0, Llocal/c17/groupedheader/PanelGroups$Icon;->art:Landroid/graphics/Bitmap;

    if-nez p2, :cond_37

    new-instance p2, Llocal/c17/groupedheader/PanelGroups$Glyph;

    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups$Icon;->glyph:Llocal/c17/groupedheader/HeaderGlyph;

    invoke-direct {p2, p0, p1, v0}, Llocal/c17/groupedheader/PanelGroups$Glyph;-><init>(Llocal/c17/groupedheader/HeaderGlyph;FF)V

    return-object p2

    :cond_37
    new-instance p2, Llocal/c17/groupedheader/PanelGroups$Glyph;

    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups$Icon;->art:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-direct {p2, p0, v1, p1, v0}, Llocal/c17/groupedheader/PanelGroups$Glyph;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Rect;FF)V

    return-object p2
.end method
