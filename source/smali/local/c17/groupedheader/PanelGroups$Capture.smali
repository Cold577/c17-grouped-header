.class final Llocal/c17/groupedheader/PanelGroups$Capture;
.super Ljava/lang/Object;
.source "PanelGroups.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/PanelGroups;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Capture"
.end annotation


# instance fields
.field final at:J

.field final glyph:Llocal/c17/groupedheader/HeaderGlyph;

.field final spacing:I


# direct methods
.method constructor <init>(Llocal/c17/groupedheader/HeaderGlyph;IJ)V
    .registers 5

    .line 425
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups$Capture;->glyph:Llocal/c17/groupedheader/HeaderGlyph;

    iput p2, p0, Llocal/c17/groupedheader/PanelGroups$Capture;->spacing:I

    iput-wide p3, p0, Llocal/c17/groupedheader/PanelGroups$Capture;->at:J

    return-void
.end method
