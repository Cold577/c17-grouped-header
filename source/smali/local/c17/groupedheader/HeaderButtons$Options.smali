.class final Llocal/c17/groupedheader/HeaderButtons$Options;
.super Ljava/lang/Object;
.source "HeaderButtons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/HeaderButtons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Options"
.end annotation


# instance fields
.field final edit:Z

.field final editX:I

.field final editY:I

.field final power:Z

.field final powerX:I

.field final powerY:I


# direct methods
.method constructor <init>(ZZIIII)V
    .registers 7

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-boolean p1, p0, Llocal/c17/groupedheader/HeaderButtons$Options;->edit:Z

    iput-boolean p2, p0, Llocal/c17/groupedheader/HeaderButtons$Options;->power:Z

    .line 55
    invoke-static {p3}, Llocal/c17/groupedheader/HeaderLayout;->offset(I)I

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/HeaderButtons$Options;->editX:I

    invoke-static {p4}, Llocal/c17/groupedheader/HeaderLayout;->offset(I)I

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/HeaderButtons$Options;->editY:I

    .line 56
    invoke-static {p5}, Llocal/c17/groupedheader/HeaderLayout;->offset(I)I

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/HeaderButtons$Options;->powerX:I

    invoke-static {p6}, Llocal/c17/groupedheader/HeaderLayout;->offset(I)I

    move-result p1

    iput p1, p0, Llocal/c17/groupedheader/HeaderButtons$Options;->powerY:I

    return-void
.end method
