.class final Llocal/c17/groupedheader/PanelGroups$Glyph;
.super Ljava/lang/Object;
.source "PanelGroups.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/PanelGroups;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Glyph"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final ink:Landroid/graphics/Rect;

.field final width:F

.field final x:F


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;Landroid/graphics/Rect;FF)V
    .registers 5

    .line 564
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups$Glyph;->image:Landroid/graphics/Bitmap;

    iput-object p2, p0, Llocal/c17/groupedheader/PanelGroups$Glyph;->ink:Landroid/graphics/Rect;

    iput p3, p0, Llocal/c17/groupedheader/PanelGroups$Glyph;->x:F

    iput p4, p0, Llocal/c17/groupedheader/PanelGroups$Glyph;->width:F

    return-void
.end method

.method constructor <init>(Llocal/c17/groupedheader/HeaderGlyph;FF)V
    .registers 5

    .line 563
    iget-object v0, p1, Llocal/c17/groupedheader/HeaderGlyph;->image:Landroid/graphics/Bitmap;

    iget-object p1, p1, Llocal/c17/groupedheader/HeaderGlyph;->ink:Landroid/graphics/Rect;

    invoke-direct {p0, v0, p1, p2, p3}, Llocal/c17/groupedheader/PanelGroups$Glyph;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Rect;FF)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 566
    instance-of v0, p1, Llocal/c17/groupedheader/PanelGroups$Glyph;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 567
    :cond_6
    check-cast p1, Llocal/c17/groupedheader/PanelGroups$Glyph;

    .line 568
    iget-object v0, p1, Llocal/c17/groupedheader/PanelGroups$Glyph;->image:Landroid/graphics/Bitmap;

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups$Glyph;->image:Landroid/graphics/Bitmap;

    if-ne v0, v2, :cond_2a

    iget-object v0, p1, Llocal/c17/groupedheader/PanelGroups$Glyph;->ink:Landroid/graphics/Rect;

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups$Glyph;->ink:Landroid/graphics/Rect;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget v0, p1, Llocal/c17/groupedheader/PanelGroups$Glyph;->x:F

    iget v2, p0, Llocal/c17/groupedheader/PanelGroups$Glyph;->x:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_2a

    iget p1, p1, Llocal/c17/groupedheader/PanelGroups$Glyph;->width:F

    iget p0, p0, Llocal/c17/groupedheader/PanelGroups$Glyph;->width:F

    cmpl-float p0, p1, p0

    if-nez p0, :cond_2a

    const/4 p0, 0x1

    return p0

    :cond_2a
    return v1
.end method

.method public hashCode()I
    .registers 4

    .line 570
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Glyph;->image:Landroid/graphics/Bitmap;

    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups$Glyph;->ink:Landroid/graphics/Rect;

    iget v2, p0, Llocal/c17/groupedheader/PanelGroups$Glyph;->x:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget p0, p0, Llocal/c17/groupedheader/PanelGroups$Glyph;->width:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
