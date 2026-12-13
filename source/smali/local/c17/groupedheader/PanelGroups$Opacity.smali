.class final Llocal/c17/groupedheader/PanelGroups$Opacity;
.super Ljava/lang/Object;
.source "PanelGroups.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/PanelGroups;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Opacity"
.end annotation


# instance fields
.field applied:F

.field final stock:F


# direct methods
.method constructor <init>(F)V
    .registers 2

    .line 524
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Llocal/c17/groupedheader/PanelGroups$Opacity;->stock:F

    iput p1, p0, Llocal/c17/groupedheader/PanelGroups$Opacity;->applied:F

    return-void
.end method
