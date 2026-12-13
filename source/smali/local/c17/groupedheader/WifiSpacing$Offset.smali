.class final Llocal/c17/groupedheader/WifiSpacing$Offset;
.super Ljava/lang/Object;
.source "WifiSpacing.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/WifiSpacing;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Offset"
.end annotation


# instance fields
.field final base:F

.field final delta:I


# direct methods
.method constructor <init>(FI)V
    .registers 3

    .line 511
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 512
    iput p1, p0, Llocal/c17/groupedheader/WifiSpacing$Offset;->base:F

    .line 513
    iput p2, p0, Llocal/c17/groupedheader/WifiSpacing$Offset;->delta:I

    .line 514
    return-void
.end method


# virtual methods
.method matches(Landroid/view/View;)Z
    .registers 4

    .line 517
    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p1

    iget v0, p0, Llocal/c17/groupedheader/WifiSpacing$Offset;->base:F

    iget v1, p0, Llocal/c17/groupedheader/WifiSpacing$Offset;->delta:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    cmpl-float p1, p1, v0

    if-nez p1, :cond_10

    const/4 p1, 0x1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    return p1
.end method

.method restore(Landroid/view/View;)V
    .registers 3

    .line 521
    invoke-virtual {p0, p1}, Llocal/c17/groupedheader/WifiSpacing$Offset;->matches(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget v0, p0, Llocal/c17/groupedheader/WifiSpacing$Offset;->base:F

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 522
    :cond_b
    return-void
.end method
