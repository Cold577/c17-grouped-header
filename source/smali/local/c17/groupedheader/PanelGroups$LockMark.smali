.class final Llocal/c17/groupedheader/PanelGroups$LockMark;
.super Ljava/lang/Object;
.source "PanelGroups.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/PanelGroups;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LockMark"
.end annotation


# instance fields
.field final below:Z

.field final image:Landroid/graphics/Bitmap;

.field final width:F

.field final x:F


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;FFZ)V
    .registers 5

    .line 576
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 577
    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups$LockMark;->image:Landroid/graphics/Bitmap;

    iput p2, p0, Llocal/c17/groupedheader/PanelGroups$LockMark;->x:F

    iput p3, p0, Llocal/c17/groupedheader/PanelGroups$LockMark;->width:F

    iput-boolean p4, p0, Llocal/c17/groupedheader/PanelGroups$LockMark;->below:Z

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 580
    instance-of v0, p1, Llocal/c17/groupedheader/PanelGroups$LockMark;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 581
    :cond_6
    check-cast p1, Llocal/c17/groupedheader/PanelGroups$LockMark;

    .line 582
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$LockMark;->image:Landroid/graphics/Bitmap;

    iget-object v2, p1, Llocal/c17/groupedheader/PanelGroups$LockMark;->image:Landroid/graphics/Bitmap;

    if-ne v0, v2, :cond_26

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$LockMark;->x:F

    iget v2, p1, Llocal/c17/groupedheader/PanelGroups$LockMark;->x:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_26

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$LockMark;->width:F

    iget v2, p1, Llocal/c17/groupedheader/PanelGroups$LockMark;->width:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_26

    iget-boolean p0, p0, Llocal/c17/groupedheader/PanelGroups$LockMark;->below:Z

    iget-boolean p1, p1, Llocal/c17/groupedheader/PanelGroups$LockMark;->below:Z

    if-ne p0, p1, :cond_26

    const/4 p0, 0x1

    return p0

    :cond_26
    return v1
.end method

.method public hashCode()I
    .registers 4

    .line 584
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$LockMark;->image:Landroid/graphics/Bitmap;

    iget v1, p0, Llocal/c17/groupedheader/PanelGroups$LockMark;->x:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget v2, p0, Llocal/c17/groupedheader/PanelGroups$LockMark;->width:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget-boolean p0, p0, Llocal/c17/groupedheader/PanelGroups$LockMark;->below:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
