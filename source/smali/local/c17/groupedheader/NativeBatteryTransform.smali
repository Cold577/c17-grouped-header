.class final Llocal/c17/groupedheader/NativeBatteryTransform;
.super Ljava/lang/Object;
.source "NativeBatteryTransform.java"


# instance fields
.field private appliedScaleX:F

.field private appliedScaleY:F

.field private appliedTranslationY:F

.field private originalScaleX:F

.field private originalScaleY:F

.field private originalTranslationY:F

.field private view:Landroid/view/View;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method apply(Landroid/view/View;FF)V
    .registers 5

    .line 16
    iget-object v0, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    if-eq v0, p1, :cond_2c

    .line 17
    invoke-virtual {p0}, Llocal/c17/groupedheader/NativeBatteryTransform;->restore()V

    .line 18
    iput-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    .line 19
    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    if-nez p1, :cond_e

    return-void

    .line 20
    :cond_e
    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedScaleX:F

    iput p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->originalScaleX:F

    .line 21
    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedScaleY:F

    iput p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->originalScaleY:F

    .line 22
    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedTranslationY:F

    iput p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->originalTranslationY:F

    .line 24
    :cond_2c
    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    if-nez p1, :cond_31

    return-void

    .line 28
    :cond_31
    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result p1

    iget v0, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedScaleX:F

    invoke-static {p1, v0}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_47

    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->originalScaleX:F

    .line 29
    :cond_47
    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p1

    iget v0, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedScaleY:F

    invoke-static {p1, v0}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_5d

    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->originalScaleY:F

    .line 30
    :cond_5d
    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    iget v0, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedTranslationY:F

    invoke-static {p1, v0}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_73

    .line 31
    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->originalTranslationY:F

    .line 34
    :cond_73
    iget p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->originalScaleX:F

    mul-float/2addr p1, p2

    iput p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedScaleX:F

    .line 35
    iget p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->originalScaleY:F

    mul-float/2addr p1, p2

    iput p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedScaleY:F

    .line 36
    iget p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->originalTranslationY:F

    iget-object p2, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p3, p2

    add-float/2addr p1, p3

    iput p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedTranslationY:F

    .line 37
    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result p1

    iget p2, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedScaleX:F

    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_a4

    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    iget p2, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedScaleX:F

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleX(F)V

    .line 38
    :cond_a4
    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p1

    iget p2, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedScaleY:F

    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_b9

    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    iget p2, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedScaleY:F

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    .line 39
    :cond_b9
    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    iget p2, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedTranslationY:F

    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_ce

    iget-object p1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    iget p2, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedTranslationY:F

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    .line 40
    :cond_ce
    return-void
.end method

.method restore()V
    .registers 3

    .line 43
    iget-object v0, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 44
    :cond_5
    iget-object v0, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getScaleX()F

    move-result v0

    iget v1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedScaleX:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    iget v1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->originalScaleX:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 45
    :cond_1a
    iget-object v0, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getScaleY()F

    move-result v0

    iget v1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedScaleY:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-nez v0, :cond_2f

    iget-object v0, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    iget v1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->originalScaleY:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 46
    :cond_2f
    iget-object v0, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v0

    iget v1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->appliedTranslationY:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-nez v0, :cond_44

    iget-object v0, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    iget v1, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->originalTranslationY:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 47
    :cond_44
    const/4 v0, 0x0

    iput-object v0, p0, Llocal/c17/groupedheader/NativeBatteryTransform;->view:Landroid/view/View;

    .line 48
    return-void
.end method
