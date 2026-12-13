.class final Llocal/c17/groupedheader/BatteryPresentation;
.super Ljava/lang/Object;
.source "BatteryPresentation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/c17/groupedheader/BatteryPresentation$Sample;
    }
.end annotation


# instance fields
.field private charging:Z

.field private format:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private getLevel:Ljava/lang/reflect/Method;

.field private locale:Ljava/util/Locale;

.field private refreshAt:J

.field private sample:Llocal/c17/groupedheader/BatteryPresentation$Sample;

.field private systemLevel:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 17
    iput v0, p0, Llocal/c17/groupedheader/BatteryPresentation;->systemLevel:I

    return-void
.end method

.method private static valid(I)Z
    .registers 2

    if-ltz p0, :cond_8

    const/16 v0, 0x64

    if-gt p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method read(Landroid/view/View;)Llocal/c17/groupedheader/BatteryPresentation$Sample;
    .registers 11

    .line 23
    const-string v0, "battery_icon_view"

    invoke-static {p1, v0}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 24
    instance-of v1, v0, Landroid/widget/ImageView;

    const/4 v2, 0x0

    if-eqz v1, :cond_12

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_13

    :cond_12
    move-object v0, v2

    :goto_13
    if-nez v0, :cond_20

    .line 25
    instance-of v1, p1, Landroid/widget/ImageView;

    if-eqz v1, :cond_20

    .line 26
    move-object v0, p1

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 28
    :cond_20
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 29
    iget-wide v5, p0, Llocal/c17/groupedheader/BatteryPresentation;->refreshAt:J

    cmp-long v1, v3, v5

    const/4 v5, -0x1

    const/4 v6, 0x0

    if-ltz v1, :cond_50

    const-wide/16 v7, 0x3e8

    add-long/2addr v3, v7

    .line 30
    iput-wide v3, p0, Llocal/c17/groupedheader/BatteryPresentation;->refreshAt:J

    .line 31
    iput v5, p0, Llocal/c17/groupedheader/BatteryPresentation;->systemLevel:I

    .line 32
    iput-boolean v6, p0, Llocal/c17/groupedheader/BatteryPresentation;->charging:Z

    .line 34
    :try_start_35
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v3, Landroid/os/BatteryManager;

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/BatteryManager;

    if-eqz v1, :cond_50

    const/4 v3, 0x4

    .line 36
    invoke-virtual {v1, v3}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result v3

    iput v3, p0, Llocal/c17/groupedheader/BatteryPresentation;->systemLevel:I

    .line 37
    invoke-virtual {v1}, Landroid/os/BatteryManager;->isCharging()Z

    move-result v1

    iput-boolean v1, p0, Llocal/c17/groupedheader/BatteryPresentation;->charging:Z
    :try_end_50
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_50} :catch_50

    :catch_50
    :cond_50
    if-eqz v0, :cond_81

    .line 43
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    iget-object v3, p0, Llocal/c17/groupedheader/BatteryPresentation;->format:Ljava/lang/Class;

    if-eq v1, v3, :cond_6c

    .line 44
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    iput-object v1, p0, Llocal/c17/groupedheader/BatteryPresentation;->format:Ljava/lang/Class;

    .line 45
    iput-object v2, p0, Llocal/c17/groupedheader/BatteryPresentation;->getLevel:Ljava/lang/reflect/Method;

    .line 46
    :try_start_62
    const-string v3, "getBatteryLevel"

    new-array v4, v6, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Llocal/c17/groupedheader/BatteryPresentation;->getLevel:Ljava/lang/reflect/Method;
    :try_end_6c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_62 .. :try_end_6c} :catch_6c
    .catch Ljava/lang/RuntimeException; {:try_start_62 .. :try_end_6c} :catch_6c

    .line 49
    :catch_6c
    :cond_6c
    iget-object v1, p0, Llocal/c17/groupedheader/BatteryPresentation;->getLevel:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_81

    .line 51
    :try_start_70
    new-array v3, v6, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 52
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_81

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_80
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_70 .. :try_end_80} :catch_81
    .catch Ljava/lang/RuntimeException; {:try_start_70 .. :try_end_80} :catch_81

    move v5, v0

    .line 56
    :catch_81
    :cond_81
    invoke-static {v5}, Llocal/c17/groupedheader/BatteryPresentation;->valid(I)Z

    move-result v0

    if-nez v0, :cond_89

    iget v5, p0, Llocal/c17/groupedheader/BatteryPresentation;->systemLevel:I

    .line 57
    :cond_89
    invoke-static {v5}, Llocal/c17/groupedheader/BatteryPresentation;->valid(I)Z

    move-result v0

    if-nez v0, :cond_90

    return-object v2

    .line 58
    :cond_90
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p1

    .line 59
    iget-object v0, p0, Llocal/c17/groupedheader/BatteryPresentation;->sample:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    if-eqz v0, :cond_b8

    iget v0, v0, Llocal/c17/groupedheader/BatteryPresentation$Sample;->level:I

    if-ne v0, v5, :cond_b8

    iget-object v0, p0, Llocal/c17/groupedheader/BatteryPresentation;->sample:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    iget-boolean v0, v0, Llocal/c17/groupedheader/BatteryPresentation$Sample;->charging:Z

    iget-boolean v1, p0, Llocal/c17/groupedheader/BatteryPresentation;->charging:Z

    if-ne v0, v1, :cond_b8

    iget-object v0, p0, Llocal/c17/groupedheader/BatteryPresentation;->locale:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d1

    .line 60
    :cond_b8
    iput-object p1, p0, Llocal/c17/groupedheader/BatteryPresentation;->locale:Ljava/util/Locale;

    .line 61
    new-instance p1, Llocal/c17/groupedheader/BatteryPresentation$Sample;

    iget-boolean v0, p0, Llocal/c17/groupedheader/BatteryPresentation;->charging:Z

    iget-object v1, p0, Llocal/c17/groupedheader/BatteryPresentation;->locale:Ljava/util/Locale;

    invoke-static {v1}, Ljava/text/NumberFormat;->getPercentInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v1

    int-to-double v2, v5

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v6

    invoke-virtual {v1, v2, v3}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v5, v0, v1}, Llocal/c17/groupedheader/BatteryPresentation$Sample;-><init>(IZLjava/lang/String;)V

    iput-object p1, p0, Llocal/c17/groupedheader/BatteryPresentation;->sample:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    .line 63
    :cond_d1
    iget-object p0, p0, Llocal/c17/groupedheader/BatteryPresentation;->sample:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    return-object p0
.end method

.method reset()V
    .registers 3

    const-wide/16 v0, 0x0

    .line 69
    iput-wide v0, p0, Llocal/c17/groupedheader/BatteryPresentation;->refreshAt:J

    const/4 v0, 0x0

    .line 70
    iput-object v0, p0, Llocal/c17/groupedheader/BatteryPresentation;->sample:Llocal/c17/groupedheader/BatteryPresentation$Sample;

    return-void
.end method
