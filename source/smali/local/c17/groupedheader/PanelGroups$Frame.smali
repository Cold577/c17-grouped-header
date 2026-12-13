.class final Llocal/c17/groupedheader/PanelGroups$Frame;
.super Ljava/lang/Object;
.source "PanelGroups.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/PanelGroups;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Frame"
.end annotation


# instance fields
.field final airplane:Landroid/graphics/Bitmap;

.field final battery:Llocal/c17/groupedheader/BatteryPresentation$Sample;

.field final batteryAlpha:I

.field final below:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Llocal/c17/groupedheader/PanelGroups$Glyph;",
            ">;"
        }
    .end annotation
.end field

.field final blockLeft:F

.field final carrier:Ljava/lang/String;

.field final carrier2:Ljava/lang/String;

.field final center:F

.field final iconRevision:I

.field final left:F

.field final locale:Ljava/util/Locale;

.field final network:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Llocal/c17/groupedheader/HeaderGlyph;",
            ">;"
        }
    .end annotation
.end field

.field final networkAlpha:I

.field final networkRight:F

.field final pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

.field final percentLeft:F

.field final pitch:F

.field final right:F

.field final rotate:Llocal/c17/groupedheader/PanelGroups$LockMark;

.field final scale:F

.field final twoSims:Z

.field final vpn:Z

.field final wifi:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Llocal/c17/groupedheader/BatteryPresentation$Sample;Llocal/c17/groupedheader/DualSubscriptions$Pair;ZLandroid/graphics/Bitmap;Landroid/graphics/Bitmap;ZLlocal/c17/groupedheader/PanelGroups$LockMark;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Locale;FFFFFFFFII)V
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Llocal/c17/groupedheader/BatteryPresentation$Sample;",
            "Llocal/c17/groupedheader/DualSubscriptions$Pair;",
            "Z",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            "Z",
            "Llocal/c17/groupedheader/PanelGroups$LockMark;",
            "Ljava/util/List<",
            "Llocal/c17/groupedheader/HeaderGlyph;",
            ">;",
            "Ljava/util/List<",
            "Llocal/c17/groupedheader/PanelGroups$Glyph;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Locale;",
            "FFFFFFFFII)V"
        }
    .end annotation

    .line 603
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 604
    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->battery:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    iput-object p2, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    iput-object p7, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->rotate:Llocal/c17/groupedheader/PanelGroups$LockMark;

    iput-object p8, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->network:Ljava/util/List;

    .line 605
    sget p1, Llocal/c17/groupedheader/HeaderIconOptions;->revision:I

    iput p1, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->iconRevision:I

    .line 606
    iput-object p9, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->below:Ljava/util/List;

    iput-object p5, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->wifi:Landroid/graphics/Bitmap;

    iput-boolean p6, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->vpn:Z

    iput-boolean p3, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->twoSims:Z

    iput-object p4, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->airplane:Landroid/graphics/Bitmap;

    iput-object p10, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->carrier:Ljava/lang/String;

    iput-object p11, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->carrier2:Ljava/lang/String;

    iput-object p12, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->locale:Ljava/util/Locale;

    .line 607
    iput p13, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->center:F

    iput p14, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->left:F

    iput p15, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->right:F

    move/from16 p1, p16

    iput p1, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->percentLeft:F

    move/from16 p1, p17

    .line 608
    iput p1, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->blockLeft:F

    move/from16 p1, p18

    iput p1, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->networkRight:F

    move/from16 p1, p19

    iput p1, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->pitch:F

    move/from16 p1, p20

    iput p1, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->scale:F

    move/from16 p1, p21

    .line 609
    iput p1, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->batteryAlpha:I

    move/from16 p1, p22

    iput p1, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->networkAlpha:I

    return-void
.end method


# virtual methods
.method hasWifi()Z
    .registers 1

    .line 611
    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->wifi:Landroid/graphics/Bitmap;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method same(Llocal/c17/groupedheader/PanelGroups$Frame;)Z
    .registers 4

    if-eqz p1, :cond_b6

    .line 613
    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->iconRevision:I

    iget v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->iconRevision:I

    if-ne v0, v1, :cond_b6

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->battery:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->battery:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    if-ne v0, v1, :cond_b6

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    if-ne v0, v1, :cond_b6

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->rotate:Llocal/c17/groupedheader/PanelGroups$LockMark;

    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->rotate:Llocal/c17/groupedheader/PanelGroups$LockMark;

    .line 614
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->network:Ljava/util/List;

    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->network:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->below:Ljava/util/List;

    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->below:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    iget-boolean v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->twoSims:Z

    iget-boolean v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->twoSims:Z

    if-ne v0, v1, :cond_b6

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->airplane:Landroid/graphics/Bitmap;

    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->airplane:Landroid/graphics/Bitmap;

    if-ne v0, v1, :cond_b6

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->wifi:Landroid/graphics/Bitmap;

    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->wifi:Landroid/graphics/Bitmap;

    if-ne v0, v1, :cond_b6

    iget-boolean v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->vpn:Z

    iget-boolean v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->vpn:Z

    if-ne v0, v1, :cond_b6

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->carrier:Ljava/lang/String;

    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->carrier:Ljava/lang/String;

    .line 615
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->carrier2:Ljava/lang/String;

    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->carrier2:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->locale:Ljava/util/Locale;

    iget-object v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->locale:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->center:F

    iget v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->center:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_b6

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->left:F

    iget v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->left:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_b6

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->right:F

    iget v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->right:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_b6

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->percentLeft:F

    iget v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->percentLeft:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_b6

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->blockLeft:F

    iget v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->blockLeft:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_b6

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->networkRight:F

    iget v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->networkRight:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_b6

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->pitch:F

    iget v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->pitch:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_b6

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->scale:F

    iget v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->scale:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_b6

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->batteryAlpha:I

    iget v1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->batteryAlpha:I

    if-ne v0, v1, :cond_b6

    iget p0, p0, Llocal/c17/groupedheader/PanelGroups$Frame;->networkAlpha:I

    iget p1, p1, Llocal/c17/groupedheader/PanelGroups$Frame;->networkAlpha:I

    if-ne p0, p1, :cond_b6

    const/4 p0, 0x1

    return p0

    :cond_b6
    const/4 p0, 0x0

    return p0
.end method
