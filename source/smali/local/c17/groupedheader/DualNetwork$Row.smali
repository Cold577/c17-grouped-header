.class final Llocal/c17/groupedheader/DualNetwork$Row;
.super Ljava/lang/Object;
.source "DualNetwork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/DualNetwork;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Row"
.end annotation


# instance fields
.field label:Ljava/lang/String;

.field name:Ljava/lang/String;

.field technology:Ljava/lang/String;

.field technologyInkLeft:I

.field technologyLeft:F

.field technologyTop:I

.field textLeft:I

.field textTop:I

.field textWidth:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const-string v0, ""

    iput-object v0, p0, Llocal/c17/groupedheader/DualNetwork$Row;->technology:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Llocal/c17/groupedheader/DualNetwork$1;)V
    .registers 2

    .line 43
    invoke-direct {p0}, Llocal/c17/groupedheader/DualNetwork$Row;-><init>()V

    return-void
.end method
