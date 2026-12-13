.class final Llocal/c17/groupedheader/BatteryPresentation$Sample;
.super Ljava/lang/Object;
.source "BatteryPresentation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/BatteryPresentation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sample"
.end annotation


# instance fields
.field final charging:Z

.field final level:I

.field final percent:Ljava/lang/String;


# direct methods
.method constructor <init>(IZLjava/lang/String;)V
    .registers 4

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput p1, p0, Llocal/c17/groupedheader/BatteryPresentation$Sample;->level:I

    .line 79
    iput-boolean p2, p0, Llocal/c17/groupedheader/BatteryPresentation$Sample;->charging:Z

    .line 80
    iput-object p3, p0, Llocal/c17/groupedheader/BatteryPresentation$Sample;->percent:Ljava/lang/String;

    return-void
.end method
