.class final Llocal/c17/groupedheader/WifiSpacing$Padding;
.super Ljava/lang/Object;
.source "WifiSpacing.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/WifiSpacing;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Padding"
.end annotation


# instance fields
.field final addLeft:I

.field final addRight:I

.field final left:I

.field final right:I


# direct methods
.method constructor <init>(Landroid/view/View;II)V
    .registers 5

    .line 528
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 529
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    iput v0, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->left:I

    .line 530
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->right:I

    .line 531
    iput p2, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->addLeft:I

    .line 532
    iput p3, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->addRight:I

    .line 533
    return-void
.end method


# virtual methods
.method apply(Landroid/view/View;)V
    .registers 6

    .line 540
    iget v0, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->left:I

    iget v1, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->addLeft:I

    add-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    iget v2, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->right:I

    iget v3, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->addRight:I

    add-int/2addr v2, v3

    .line 541
    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    .line 540
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 542
    return-void
.end method

.method matches(Landroid/view/View;)Z
    .registers 5

    .line 536
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    iget v1, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->left:I

    iget v2, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->addLeft:I

    add-int/2addr v1, v2

    if-ne v0, v1, :cond_18

    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result p1

    iget v0, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->right:I

    iget v1, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->addRight:I

    add-int/2addr v0, v1

    if-ne p1, v0, :cond_18

    const/4 p1, 0x1

    goto :goto_19

    :cond_18
    const/4 p1, 0x0

    :goto_19
    return p1
.end method

.method restore(Landroid/view/View;)V
    .registers 6

    .line 545
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    .line 546
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    .line 547
    iget v2, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->left:I

    iget v3, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->addLeft:I

    add-int/2addr v2, v3

    if-ne v0, v2, :cond_11

    iget v0, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->left:I

    .line 548
    :cond_11
    iget v2, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->right:I

    iget v3, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->addRight:I

    add-int/2addr v2, v3

    if-ne v1, v2, :cond_1a

    iget v1, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->right:I

    .line 549
    :cond_1a
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    if-ne v0, v2, :cond_26

    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    if-eq v1, v2, :cond_31

    .line 550
    :cond_26
    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 552
    :cond_31
    return-void
.end method
