.class final Llocal/c17/groupedheader/PanelGroups;
.super Ljava/lang/Object;
.source "PanelGroups.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/c17/groupedheader/PanelGroups$Icon;,
        Llocal/c17/groupedheader/PanelGroups$Strip;,
        Llocal/c17/groupedheader/PanelGroups$Glyph;,
        Llocal/c17/groupedheader/PanelGroups$LockMark;,
        Llocal/c17/groupedheader/PanelGroups$Frame;,
        Llocal/c17/groupedheader/PanelGroups$Capture;,
        Llocal/c17/groupedheader/PanelGroups$Opacity;
    }
.end annotation


# static fields
.field private static final HEADER:Ljava/lang/String; = "com.oplus.systemui.qs.OplusQuickStatusBarHeader"

.field private static final TAG:Ljava/lang/String; = "C17HeaderPreset"

.field private static final WHITE:Landroid/graphics/PorterDuffColorFilter;

.field static volatile hostBattery:Z

.field static volatile hostBatteryActive:Z

.field static volatile groupScale:F

.field static volatile groupOffsetYDp:F

.field private static volatile insetDp:I

.field static volatile mobileOffsetDp:F

.field static volatile mobileOffsetYDp:F

.field static volatile mobileScale:F

.field static volatile layoutRevision:I

.field private static volatile slotOneCarrier:Ljava/lang/String;

.field static volatile slotOneLabel:Ljava/lang/String;

.field private static volatile slotTwoCarrier:Ljava/lang/String;

.field static volatile slotTwoLabel:Ljava/lang/String;

.field static volatile vpnOffsetDp:F

.field static volatile vpnOffsetYDp:F

.field static volatile vpnScale:F

.field static volatile wifiOffsetDp:F

.field static volatile wifiOffsetYDp:F

.field static volatile wifiScale:F


# instance fields
.field private active:Landroid/widget/LinearLayout;

.field private final battery:Llocal/c17/groupedheader/BatteryPresentation;

.field private final blocked:Ljava/lang/reflect/Method;

.field private final buttons:Llocal/c17/groupedheader/HeaderButtons;

.field private final hostBatteryTransform:Llocal/c17/groupedheader/NativeBatteryTransform;

.field private final captures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Llocal/c17/groupedheader/PanelGroups$Capture;",
            ">;"
        }
    .end annotation
.end field

.field private carrier:Ljava/lang/String;

.field private customCarrier:Ljava/lang/String;

.field private dualEnabled:Z

.field enabled:Z

.field private final listeners:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/widget/LinearLayout;",
            "Landroid/view/ViewTreeObserver$OnPreDrawListener;",
            ">;"
        }
    .end annotation
.end field

.field private final measurement:Landroid/text/TextPaint;

.field private final modes:Llocal/c17/groupedheader/HeaderModes;

.field private final opacity:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Llocal/c17/groupedheader/PanelGroups$Opacity;",
            ">;"
        }
    .end annotation
.end field

.field private final origin:[I

.field private overlay:Landroid/view/ViewGroup;

.field panelRecognized:Z

.field private final point:[I

.field private refreshCarrierAt:J

.field private final rotationState:Llocal/c17/groupedheader/RotationState;

.field private final slot:Ljava/lang/reflect/Method;

.field private strip:Llocal/c17/groupedheader/PanelGroups$Strip;

.field private final subscriptions:Llocal/c17/groupedheader/DualSubscriptions;

.field private transitionStrength:F

.field private final visible:Ljava/lang/reflect/Method;

.field private final wantedOpacity:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final wifiIndicator:Llocal/c17/groupedheader/WifiIndicator;


# direct methods
.method public static synthetic $r8$lambda$zwIwMH1zY8pDh8lGJp475sySPFU(Llocal/c17/groupedheader/PanelGroups;)V
    .registers 1

    invoke-direct {p0}, Llocal/c17/groupedheader/PanelGroups;->refreshHeader()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 42
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const/4 v1, -0x1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Llocal/c17/groupedheader/PanelGroups;->WHITE:Landroid/graphics/PorterDuffColorFilter;

    const/16 v0, 0x8

    .line 43
    sput v0, Llocal/c17/groupedheader/PanelGroups;->insetDp:I

    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Llocal/c17/groupedheader/PanelGroups;->mobileScale:F

    sput v0, Llocal/c17/groupedheader/PanelGroups;->wifiScale:F

    sput v0, Llocal/c17/groupedheader/PanelGroups;->vpnScale:F

    sput v0, Llocal/c17/groupedheader/PanelGroups;->groupScale:F

    return-void
.end method

.method constructor <init>(Ljava/lang/ClassLoader;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Llocal/c17/groupedheader/RotationState;

    new-instance v1, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda0;-><init>(Llocal/c17/groupedheader/PanelGroups;)V

    invoke-direct {v0, v1}, Llocal/c17/groupedheader/RotationState;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->rotationState:Llocal/c17/groupedheader/RotationState;

    .line 53
    new-instance v0, Llocal/c17/groupedheader/HeaderButtons;

    invoke-direct {v0}, Llocal/c17/groupedheader/HeaderButtons;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->buttons:Llocal/c17/groupedheader/HeaderButtons;

    new-instance v0, Llocal/c17/groupedheader/NativeBatteryTransform;

    invoke-direct {v0}, Llocal/c17/groupedheader/NativeBatteryTransform;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->hostBatteryTransform:Llocal/c17/groupedheader/NativeBatteryTransform;

    .line 54
    new-instance v0, Llocal/c17/groupedheader/HeaderModes;

    invoke-direct {v0}, Llocal/c17/groupedheader/HeaderModes;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    .line 55
    new-instance v0, Llocal/c17/groupedheader/WifiIndicator;

    invoke-direct {v0}, Llocal/c17/groupedheader/WifiIndicator;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->wifiIndicator:Llocal/c17/groupedheader/WifiIndicator;

    .line 56
    new-instance v0, Llocal/c17/groupedheader/BatteryPresentation;

    invoke-direct {v0}, Llocal/c17/groupedheader/BatteryPresentation;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->battery:Llocal/c17/groupedheader/BatteryPresentation;

    .line 57
    new-instance v0, Llocal/c17/groupedheader/DualSubscriptions;

    new-instance v1, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda0;-><init>(Llocal/c17/groupedheader/PanelGroups;)V

    invoke-direct {v0, v1}, Llocal/c17/groupedheader/DualSubscriptions;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->subscriptions:Llocal/c17/groupedheader/DualSubscriptions;

    .line 58
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->listeners:Ljava/util/Map;

    .line 59
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->captures:Ljava/util/Map;

    .line 60
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->opacity:Ljava/util/Map;

    .line 61
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    const/4 v0, 0x2

    .line 62
    new-array v1, v0, [I

    iput-object v1, p0, Llocal/c17/groupedheader/PanelGroups;->point:[I

    .line 63
    new-array v0, v0, [I

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->origin:[I

    .line 64
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->measurement:Landroid/text/TextPaint;

    const v0, 0x3f266666    # 0.65f

    .line 69
    iput v0, p0, Llocal/c17/groupedheader/PanelGroups;->transitionStrength:F

    .line 71
    const-string v0, ""

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->carrier:Ljava/lang/String;

    .line 77
    const-string v0, "com.android.systemui.statusbar.StatusIconDisplayable"

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 78
    const-string v0, "getSlot"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->slot:Ljava/lang/reflect/Method;

    .line 79
    const-string v0, "isIconVisible"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->visible:Ljava/lang/reflect/Method;

    .line 80
    const-string v0, "isIconBlocked"

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->blocked:Ljava/lang/reflect/Method;

    return-void
.end method

.method static synthetic access$000()Landroid/graphics/PorterDuffColorFilter;
    .registers 1

    .line 39
    sget-object v0, Llocal/c17/groupedheader/PanelGroups;->WHITE:Landroid/graphics/PorterDuffColorFilter;

    return-object v0
.end method

.method private static addFallback(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Llocal/c17/groupedheader/PanelGroups$Icon;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    if-ltz p3, :cond_2e

    .line 381
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_17

    goto :goto_2e

    .line 382
    :cond_17
    invoke-static {p3}, Llocal/c17/groupedheader/HeaderArtwork;->asset(I)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_2e

    .line 384
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p1, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 385
    new-instance p1, Llocal/c17/groupedheader/PanelGroups$Icon;

    const/4 p3, 0x0

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0, p2, p3}, Llocal/c17/groupedheader/PanelGroups$Icon;-><init>(Landroid/view/View;Llocal/c17/groupedheader/HeaderGlyph;Landroid/graphics/Bitmap;Z)V

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2e
    :goto_2e
    return-void
.end method

.method private ancestor(Landroid/widget/LinearLayout;II)Landroid/view/ViewGroup;
    .registers 8

    const/4 v0, 0x0

    move-object v1, p1

    .line 460
    :goto_2
    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->origin:[I

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    .line 461
    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->origin:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    sub-int v2, p2, v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/2addr v2, p3

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v3

    if-gt v2, v3, :cond_2a

    if-nez v0, :cond_1d

    move-object v0, v1

    .line 463
    :cond_1d
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v2

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v3

    mul-int/lit8 v3, v3, 0x3

    if-lt v2, v3, :cond_2a

    return-object v1

    .line 465
    :cond_2a
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup;

    if-nez v2, :cond_33

    return-object v0

    .line 466
    :cond_33
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    goto :goto_2
.end method

.method private capture(Landroid/view/View;I)Llocal/c17/groupedheader/HeaderGlyph;
    .registers 10

    .line 411
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 412
    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->captures:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llocal/c17/groupedheader/PanelGroups$Capture;

    if-eqz v2, :cond_3b

    .line 413
    iget v3, v2, Llocal/c17/groupedheader/PanelGroups$Capture;->spacing:I

    if-ne v3, p2, :cond_3b

    iget-wide v3, v2, Llocal/c17/groupedheader/PanelGroups$Capture;->at:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0xdc

    cmp-long v3, v3, v5

    if-gez v3, :cond_3b

    iget-object v3, v2, Llocal/c17/groupedheader/PanelGroups$Capture;->glyph:Llocal/c17/groupedheader/HeaderGlyph;

    iget-object v3, v3, Llocal/c17/groupedheader/HeaderGlyph;->image:Landroid/graphics/Bitmap;

    .line 414
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    if-ne v3, v4, :cond_3b

    iget-object v3, v2, Llocal/c17/groupedheader/PanelGroups$Capture;->glyph:Llocal/c17/groupedheader/HeaderGlyph;

    iget-object v3, v3, Llocal/c17/groupedheader/HeaderGlyph;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    if-ne v3, v4, :cond_3b

    iget-object p0, v2, Llocal/c17/groupedheader/PanelGroups$Capture;->glyph:Llocal/c17/groupedheader/HeaderGlyph;

    return-object p0

    .line 415
    :cond_3b
    invoke-static {p1, v0, v1, p2}, Llocal/c17/groupedheader/HeaderGlyph;->capture(Landroid/view/View;JI)Llocal/c17/groupedheader/HeaderGlyph;

    move-result-object v2

    if-nez v2, :cond_48

    .line 416
    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups;->captures:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x0

    return-object p0

    :cond_48
    if-nez p2, :cond_51

    .line 419
    iget-object v3, v2, Llocal/c17/groupedheader/HeaderGlyph;->image:Landroid/graphics/Bitmap;

    iget-object v4, v2, Llocal/c17/groupedheader/HeaderGlyph;->ink:Landroid/graphics/Rect;

    invoke-static {v3, v4}, Llocal/c17/groupedheader/StatusMask;->whiten(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)V

    .line 420
    :cond_51
    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups;->captures:Ljava/util/Map;

    new-instance v3, Llocal/c17/groupedheader/PanelGroups$Capture;

    invoke-direct {v3, v2, p2, v0, v1}, Llocal/c17/groupedheader/PanelGroups$Capture;-><init>(Llocal/c17/groupedheader/HeaderGlyph;IJ)V

    invoke-interface {p0, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2
.end method

.method private clear(Landroid/widget/LinearLayout;)V
    .registers 3

    .line 528
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->active:Landroid/widget/LinearLayout;

    if-eq p1, v0, :cond_5

    return-void

    .line 529
    :cond_5
    const/4 v0, 0x0

    sput-boolean v0, Llocal/c17/groupedheader/PanelGroups;->hostBatteryActive:Z

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->hostBatteryTransform:Llocal/c17/groupedheader/NativeBatteryTransform;

    invoke-virtual {v0}, Llocal/c17/groupedheader/NativeBatteryTransform;->restore()V

    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->opacity:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0}, Llocal/c17/groupedheader/PanelGroups;->restoreOpacity(Landroid/view/View;)V

    goto :goto_14

    .line 530
    :cond_24
    iget-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 531
    iget-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->buttons:Llocal/c17/groupedheader/HeaderButtons;

    invoke-virtual {p1}, Llocal/c17/groupedheader/HeaderButtons;->clear()V

    .line 532
    iget-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->overlay:Landroid/view/ViewGroup;

    if-eqz p1, :cond_44

    iget-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->strip:Llocal/c17/groupedheader/PanelGroups$Strip;

    if-eqz p1, :cond_44

    .line 533
    invoke-virtual {p1}, Llocal/c17/groupedheader/PanelGroups$Strip;->stopNetworkRefresh()V

    .line 534
    iget-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->overlay:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p1

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->strip:Llocal/c17/groupedheader/PanelGroups$Strip;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    :cond_44
    const/4 p1, 0x0

    .line 536
    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->active:Landroid/widget/LinearLayout;

    .line 537
    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->overlay:Landroid/view/ViewGroup;

    .line 538
    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->strip:Llocal/c17/groupedheader/PanelGroups$Strip;

    return-void
.end method

.method private static clipAlpha(Landroid/view/View;Landroid/view/ViewGroup;)F
    .registers 5

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_2
    if-eq p0, p1, :cond_26

    .line 473
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_24

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-nez v1, :cond_13

    goto :goto_24

    .line 474
    :cond_13
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getTransitionAlpha()F

    move-result v2

    mul-float/2addr v1, v2

    mul-float/2addr v0, v1

    .line 475
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_2

    :cond_24
    :goto_24
    const/4 p0, 0x0

    return p0

    :cond_26
    return v0
.end method

.method private hideMobileTree(Landroid/view/View;F)V
    .registers 11

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-direct {p0, p1}, Llocal/c17/groupedheader/PanelGroups;->rawSlot(Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "mobile"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_11

    goto :goto_2a

    :cond_11
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Mobile"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_2a

    :cond_22
    const-string v0, "mobile_signal"

    invoke-static {p1, v0}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_34

    :goto_2a
    move-object v0, p1

    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_34
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_39

    return-void

    :cond_39
    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_3c
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_4c

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1, p2}, Llocal/c17/groupedheader/PanelGroups;->hideMobileTree(Landroid/view/View;F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3c

    :cond_4c
    return-void
.end method

.method private hideNativeMobile(Landroid/widget/LinearLayout;F)V
    .registers 12

    const-string v0, "quick_qs_status_icons"

    invoke-static {p1, v0}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    const-string v1, "statusIcons"

    invoke-static {v0, v1}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_14

    return-void

    :cond_14
    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    :goto_17
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_27

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v2, p2}, Llocal/c17/groupedheader/PanelGroups;->hideMobileTree(Landroid/view/View;F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_27
    return-void
.end method

.method private hideNativeOverlaps(Landroid/widget/LinearLayout;)V
    .registers 8

    const/4 v0, 0x0

    sput-boolean v0, Llocal/c17/groupedheader/PanelGroups;->hostBatteryActive:Z

    const-string v1, "qs_clock_container"

    invoke-static {p1, v1}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_clock

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_clock
    const-string v1, "statusIcons"

    invoke-static {p1, v1}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_status

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_status
    const-string v1, "qs_carrier_text"

    invoke-static {p1, v1}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_carrier

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_carrier
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getRootView()Landroid/view/View;

    move-result-object v1

    const-string v2, "separateqs_fake_status_layout"

    invoke-static {v1, v2}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_fake

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_fake
    const-string v1, "separateqs_fake_status_layout"

    invoke-static {p1, v1}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_fake_sibling

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_fake_sibling
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_parent_done

    check-cast v1, Landroid/view/View;

    const-string v2, "separateqs_fake_status_layout"

    invoke-static {v1, v2}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_parent_done

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_parent_done
    sget-boolean v1, Llocal/c17/groupedheader/PanelGroups;->hostBattery:Z

    if-eqz v1, :restore_host_transform

    const-string v1, "quick_qs_status_icons"

    invoke-static {p1, v1}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :restore_host_transform

    const-string v2, "batteryRemainingIcon"

    invoke-static {v1, v2}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :restore_host_transform

    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :restore_host_transform

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :restore_host_transform

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v2

    if-lez v2, :restore_host_transform

    invoke-direct {p0, v1}, Llocal/c17/groupedheader/PanelGroups;->canShowNativeBattery(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :restore_host_transform

    invoke-direct {p0, v1}, Llocal/c17/groupedheader/PanelGroups;->preserveNativeBattery(Landroid/view/View;)V

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->hostBatteryTransform:Llocal/c17/groupedheader/NativeBatteryTransform;

    sget v3, Llocal/c17/groupedheader/PanelGroups;->groupScale:F

    sget v4, Llocal/c17/groupedheader/PanelGroups;->groupOffsetYDp:F

    invoke-virtual {v2, v1, v3, v4}, Llocal/c17/groupedheader/NativeBatteryTransform;->apply(Landroid/view/View;FF)V

    const/4 v1, 0x1

    sput-boolean v1, Llocal/c17/groupedheader/PanelGroups;->hostBatteryActive:Z

    return-void

    :restore_host_transform
    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups;->hostBatteryTransform:Llocal/c17/groupedheader/NativeBatteryTransform;

    invoke-virtual {v1}, Llocal/c17/groupedheader/NativeBatteryTransform;->restore()V

    return-void
.end method

.method private canShowNativeBattery(Landroid/view/View;)Z
    .registers 8

    move-object v0, p1

    :loop
    if-eqz v0, :visible

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :not_visible

    const/4 v5, 0x0

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v1

    cmpg-float v1, v1, v5

    if-lez v1, :not_visible

    invoke-virtual {v0}, Landroid/view/View;->getTransitionAlpha()F

    move-result v1

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->opacity:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llocal/c17/groupedheader/PanelGroups$Opacity;

    if-eqz v2, :check_alpha

    iget v3, v2, Llocal/c17/groupedheader/PanelGroups$Opacity;->applied:F

    cmpl-float v3, v1, v3

    if-nez v3, :check_alpha

    iget v1, v2, Llocal/c17/groupedheader/PanelGroups$Opacity;->stock:F

    :check_alpha
    cmpg-float v1, v1, v5

    if-lez v1, :not_visible

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :visible

    check-cast v0, Landroid/view/View;

    goto :loop

    :visible
    const/4 v0, 0x1

    return v0

    :not_visible
    const/4 v0, 0x0

    return v0
.end method

.method private hideNativeIconsExcept(Landroid/view/ViewGroup;Landroid/view/View;)V
    .registers 9

    if-eqz p1, :cond_30

    if-eqz p2, :cond_30

    const/4 v0, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    :goto_5
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_30

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eq v1, p2, :cond_2a

    invoke-direct {p0, v1, p2}, Llocal/c17/groupedheader/PanelGroups;->isAncestorOf(Landroid/view/View;Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_hide_child

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2a

    check-cast v1, Landroid/view/ViewGroup;

    invoke-direct {p0, v1, p2}, Llocal/c17/groupedheader/PanelGroups;->hideNativeIconsExcept(Landroid/view/ViewGroup;Landroid/view/View;)V

    goto :goto_2a

    :cond_hide_child
    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2a
    :goto_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_30
    return-void
.end method

.method private clearNativeBatteryTree(Landroid/view/View;)V
    .registers 6

    if-eqz p1, :done

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :done

    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :loop
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :done

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1}, Llocal/c17/groupedheader/PanelGroups;->clearNativeBatteryTree(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :loop

    :done
    return-void
.end method

.method private preserveNativeBattery(Landroid/view/View;)V
    .registers 7

    invoke-direct {p0, p1}, Llocal/c17/groupedheader/PanelGroups;->clearNativeBatteryTree(Landroid/view/View;)V

    move-object v0, p1

    :loop
    if-eqz v0, :done

    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :next_parent

    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :remove_override

    move-object v2, v0

    check-cast v2, Landroid/view/ViewGroup;

    invoke-direct {p0, v2, p1}, Llocal/c17/groupedheader/PanelGroups;->hideNativeIconsExcept(Landroid/view/ViewGroup;Landroid/view/View;)V

    :remove_override
    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :next_parent
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :done

    check-cast v0, Landroid/view/View;

    goto :loop

    :done
    return-void
.end method

.method private hideNativeRinger(Landroid/widget/LinearLayout;)V
    .registers 5

    const-string v0, "quick_qs_status_icons"

    invoke-static {p1, v0}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    const-string v1, "statusIcons"

    invoke-static {v0, v1}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_14

    return-void

    :cond_14
    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    :goto_17
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_27

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v2}, Llocal/c17/groupedheader/PanelGroups;->hideRingerTree(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_27
    return-void
.end method

.method private hideRingerTree(Landroid/view/View;)V
    .registers 9

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-direct {p0, p1}, Llocal/c17/groupedheader/PanelGroups;->rawSlot(Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Llocal/c17/groupedheader/HeaderArtwork;->isRinger(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_44

    :cond_e
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ringer"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_44

    const-string v2, "volume"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_44

    const-string v2, "mute"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_44

    const-string v2, "silent"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_44

    const-string v2, "vibrate"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4e

    :cond_44
    :goto_44
    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4e
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    if-nez v1, :cond_b6

    :try_start_54
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ringer"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8a

    const-string v2, "volume"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8a

    const-string v2, "mute"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8a

    const-string v2, "silent"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8a

    const-string v2, "vibrate"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b6

    :cond_8a
    move-object v3, p1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v5, v4, Landroid/view/ViewGroup;

    if-eqz v5, :cond_ac

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getId()I

    move-result v5

    if-nez v5, :cond_ac

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "status_icon"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_ac

    move-object v3, v4

    :cond_ac
    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b6
    .catch Ljava/lang/RuntimeException; {:try_start_54 .. :try_end_b6} :catch_b7

    :cond_b6
    goto :goto_b7

    :catch_b7
    :goto_b7
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-nez v1, :cond_bc

    return-void

    :cond_bc
    check-cast p1, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    :goto_bf
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_cf

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v2}, Llocal/c17/groupedheader/PanelGroups;->hideRingerTree(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_bf

    :cond_cf
    return-void
.end method

.method private isAncestorOf(Landroid/view/View;Landroid/view/View;)Z
    .registers 5

    if-eq p1, p2, :same

    if-eqz p1, :no_match

    if-eqz p2, :no_match

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :loop
    instance-of v1, v0, Landroid/view/View;

    if-nez v1, :parent_view

    goto :no_match

    :parent_view
    if-eq v0, p1, :same

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :loop

    :same
    const/4 v0, 0x1

    return v0

    :no_match
    const/4 v0, 0x0

    return v0
.end method

.method private iconSlot(Landroid/view/View;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 398
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3f

    invoke-virtual {p1}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-lez v0, :cond_3f

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-gtz v0, :cond_1d

    goto :goto_3f

    .line 400
    :cond_1d
    :try_start_1d
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->visible:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v2, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups;->blocked:Ljava/lang/reflect/Method;

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_3c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1d .. :try_end_3c} :catch_3f

    if-nez p0, :cond_3f

    return-object p2

    :catch_3f
    :cond_3f
    :goto_3f
    return-object v1
.end method

.method private isBlocked(Landroid/view/View;)Z
    .registers 5

    .line 405
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->slot:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return v1

    .line 406
    :cond_e
    :try_start_e
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups;->blocked:Ljava/lang/reflect/Method;

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_1c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_e .. :try_end_1c} :catch_1d

    return p0

    :catch_1d
    return v1
.end method

.method static synthetic lambda$place$1(Llocal/c17/groupedheader/PanelGroups$Icon;)D
    .registers 3

    .line 243
    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups$Icon;->view:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result p0

    float-to-double v0, p0

    return-wide v0
.end method

.method static synthetic lambda$place$2(Llocal/c17/groupedheader/PanelGroups$Icon;)D
    .registers 3

    .line 254
    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups$Icon;->view:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result p0

    float-to-double v0, p0

    return-wide v0
.end method

.method private mount(Landroid/widget/LinearLayout;Landroid/view/ViewGroup;)Llocal/c17/groupedheader/PanelGroups$Strip;
    .registers 5

    .line 481
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->active:Landroid/widget/LinearLayout;

    if-ne v0, p1, :cond_d

    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups;->overlay:Landroid/view/ViewGroup;

    if-ne v1, p2, :cond_d

    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups;->strip:Llocal/c17/groupedheader/PanelGroups$Strip;

    if-eqz v1, :cond_d

    return-object v1

    .line 482
    :cond_d
    invoke-direct {p0, v0}, Llocal/c17/groupedheader/PanelGroups;->clear(Landroid/widget/LinearLayout;)V

    .line 483
    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->active:Landroid/widget/LinearLayout;

    .line 484
    iput-object p2, p0, Llocal/c17/groupedheader/PanelGroups;->overlay:Landroid/view/ViewGroup;

    .line 485
    new-instance v0, Llocal/c17/groupedheader/PanelGroups$Strip;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Llocal/c17/groupedheader/PanelGroups$Strip;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->strip:Llocal/c17/groupedheader/PanelGroups$Strip;

    .line 486
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p1

    iget-object p2, p0, Llocal/c17/groupedheader/PanelGroups;->strip:Llocal/c17/groupedheader/PanelGroups$Strip;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V

    .line 487
    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups;->strip:Llocal/c17/groupedheader/PanelGroups$Strip;

    return-object p0
.end method

.method private place(Landroid/widget/LinearLayout;)V
    .registers 67

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    .line 127
    const-string v0, "quick_qs_status_icons"

    invoke-static {v3, v0}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_e

    const/4 v4, 0x0

    goto :goto_14

    .line 128
    :cond_e
    const-string v4, "statusIcons"

    invoke-static {v0, v4}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    :goto_14
    if-nez v0, :cond_18

    const/4 v5, 0x0

    goto :goto_1e

    .line 129
    :cond_18
    const-string v5, "batteryRemainingIcon"

    invoke-static {v0, v5}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 130
    :goto_1e
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v6

    .line 131
    instance-of v7, v4, Landroid/view/ViewGroup;

    if-eqz v7, :cond_8e6

    if-eqz v5, :cond_8e6

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v7

    if-eqz v7, :cond_8e6

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v7

    if-lez v7, :cond_8e6

    if-lez v6, :cond_8e6

    .line 132
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v7

    iget v7, v7, Landroid/content/res/Configuration;->orientation:I

    const/4 v12, 0x1

    if-eq v7, v12, :cond_45

    goto/16 :goto_8e6

    .line 136
    :cond_45
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v8, v7, Landroid/util/DisplayMetrics;->density:F

    .line 137
    iget-object v7, v1, Llocal/c17/groupedheader/PanelGroups;->point:[I

    invoke-virtual {v0, v7}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 138
    iget-object v7, v1, Llocal/c17/groupedheader/PanelGroups;->point:[I

    aget v7, v7, v12

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v9

    const/4 v10, 0x2

    div-int/2addr v9, v10

    add-int/2addr v7, v9

    .line 139
    invoke-static {}, Llocal/c17/groupedheader/WifiSpacing;->panelProgress()F

    move-result v9

    .line 140
    invoke-static {v9}, Ljava/lang/Float;->isFinite(F)Z

    move-result v11

    if-nez v11, :cond_75

    iget-object v9, v1, Llocal/c17/groupedheader/PanelGroups;->point:[I

    aget v9, v9, v12

    int-to-float v9, v9

    div-float/2addr v9, v8

    const/high16 v11, 0x42700000    # 60.0f

    sub-float/2addr v9, v11

    const/high16 v11, 0x42000000    # 32.0f

    div-float/2addr v9, v11

    .line 141
    :cond_75
    iget v11, v1, Llocal/c17/groupedheader/PanelGroups;->transitionStrength:F

    invoke-static {v9, v11}, Llocal/c17/groupedheader/HeaderLayout;->handoff(FF)F

    move-result v11

    const/4 v13, 0x0

    cmpg-float v14, v11, v13

    if-gtz v14, :cond_84

    .line 142
    invoke-direct/range {p0 .. p1}, Llocal/c17/groupedheader/PanelGroups;->clear(Landroid/widget/LinearLayout;)V

    return-void

    .line 144
    :cond_84
    iget-object v14, v1, Llocal/c17/groupedheader/PanelGroups;->battery:Llocal/c17/groupedheader/BatteryPresentation;

    invoke-virtual {v14, v5}, Llocal/c17/groupedheader/BatteryPresentation;->read(Landroid/view/View;)Llocal/c17/groupedheader/BatteryPresentation$Sample;

    move-result-object v14

    if-nez v14, :cond_sample_ready

    sget-boolean v15, Llocal/c17/groupedheader/PanelGroups;->hostBattery:Z

    if-eqz v15, :goto_8e2

    :cond_sample_ready

    .line 145
    invoke-virtual {v5}, Landroid/view/View;->isShown()Z

    move-result v15

    if-nez v15, :cond_94

    goto/16 :goto_8e2

    .line 146
    :cond_94
    iget-object v15, v1, Llocal/c17/groupedheader/PanelGroups;->subscriptions:Llocal/c17/groupedheader/DualSubscriptions;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v15, v10}, Llocal/c17/groupedheader/DualSubscriptions;->start(Landroid/content/Context;)V

    .line 147
    iget-object v10, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-virtual {v10, v15}, Llocal/c17/groupedheader/HeaderModes;->read(Landroid/content/Context;)V

    .line 148
    iget-object v10, v1, Llocal/c17/groupedheader/PanelGroups;->subscriptions:Llocal/c17/groupedheader/DualSubscriptions;

    iget-object v10, v10, Llocal/c17/groupedheader/DualSubscriptions;->pair:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    .line 149
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    move/from16 v17, v13

    .line 150
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    move/from16 v38, v12

    .line 151
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 152
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v19, v4

    .line 153
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    move/from16 v20, v7

    .line 154
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    move/from16 v39, v9

    .line 159
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v21, v10

    .line 160
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    move/from16 v22, v11

    .line 161
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v23, v5

    .line 164
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v24, v0

    .line 166
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 167
    iget-object v3, v1, Llocal/c17/groupedheader/PanelGroups;->rotationState:Llocal/c17/groupedheader/RotationState;

    move-object/from16 v25, v14

    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-virtual {v3, v14}, Llocal/c17/groupedheader/RotationState;->read(Landroid/content/Context;)I

    move-result v3

    .line 168
    const-string v14, "rotation"

    invoke-static {v14}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v26

    if-eqz v26, :cond_10c

    invoke-static {v3}, Llocal/c17/groupedheader/HeaderArtwork;->rotation(I)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_10d

    :cond_10c
    const/4 v3, 0x0

    :goto_10d
    move-object/from16 v26, v14

    .line 169
    move-object/from16 v14, v19

    check-cast v14, Landroid/view/ViewGroup;

    move-object/from16 v19, v3

    move/from16 v53, v6

    const/4 v3, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v40, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    .line 170
    :goto_126
    invoke-virtual {v14}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ge v3, v6, :cond_2a5

    .line 171
    invoke-virtual {v14, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    move/from16 v31, v3

    .line 172
    const-string v3, "wifi_signal"

    invoke-static {v6, v3}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v32, v3

    .line 173
    invoke-direct {v1, v6}, Llocal/c17/groupedheader/PanelGroups;->rawSlot(Landroid/view/View;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v33, v14

    .line 174
    invoke-direct {v1, v6, v3}, Llocal/c17/groupedheader/PanelGroups;->iconSlot(Landroid/view/View;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 175
    invoke-static {v3}, Llocal/c17/groupedheader/HeaderLayout;->isVpnSlot(Ljava/lang/String;)Z

    move-result v34

    if-eqz v34, :cond_163

    if-eqz v14, :cond_155

    .line 176
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v35, v5

    move/from16 v54, v8

    goto/16 :goto_29b

    .line 177
    :cond_155
    invoke-direct {v1, v6}, Llocal/c17/groupedheader/PanelGroups;->isBlocked(Landroid/view/View;)Z

    move-result v3

    move-object/from16 v35, v5

    move/from16 v54, v8

    if-eqz v3, :cond_29b

    move/from16 v29, v38

    goto/16 :goto_29b

    .line 181
    :cond_163
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v34

    move-object/from16 v35, v5

    invoke-virtual/range {v34 .. v34}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    move/from16 v54, v8

    if-eqz v32, :cond_174

    move/from16 v8, v38

    goto :goto_175

    :cond_174
    const/4 v8, 0x0

    .line 180
    :goto_175
    invoke-static {v3, v5, v8}, Llocal/c17/groupedheader/HeaderLayout;->isWifi(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_1b0

    if-nez v14, :cond_185

    .line 183
    invoke-direct {v1, v6}, Llocal/c17/groupedheader/PanelGroups;->isBlocked(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_185

    move/from16 v28, v38

    :cond_185
    if-nez v14, :cond_1a3

    if-eqz v32, :cond_29b

    .line 184
    invoke-virtual/range {v32 .. v32}, Landroid/view/View;->isShown()Z

    move-result v3

    if-eqz v3, :cond_29b

    invoke-virtual/range {v32 .. v32}, Landroid/view/View;->getAlpha()F

    move-result v3

    cmpl-float v3, v3, v17

    if-lez v3, :cond_29b

    iget-object v3, v1, Llocal/c17/groupedheader/PanelGroups;->slot:Ljava/lang/reflect/Method;

    .line 185
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_29b

    :cond_1a3
    invoke-virtual {v6}, Landroid/view/View;->isShown()Z

    move-result v3

    if-eqz v3, :cond_29b

    .line 187
    invoke-interface {v11, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v40, v38

    goto/16 :goto_29b

    .line 191
    :cond_1b0
    invoke-static {v3}, Llocal/c17/groupedheader/HeaderArtwork;->isFlight(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1c7

    if-eqz v14, :cond_1bd

    .line 192
    invoke-interface {v15, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_29b

    .line 193
    :cond_1bd
    invoke-direct {v1, v6}, Llocal/c17/groupedheader/PanelGroups;->isBlocked(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_29b

    move/from16 v27, v38

    goto/16 :goto_29b

    .line 196
    :cond_1c7
    const-string v5, "mobile"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1e4

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v32, v5

    const-string v5, "Mobile"

    invoke-virtual {v8, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1e2

    goto :goto_1e6

    :cond_1e2
    const/4 v5, 0x0

    goto :goto_1e8

    :cond_1e4
    move-object/from16 v32, v5

    :goto_1e6
    move/from16 v5, v38

    :goto_1e8
    if-eqz v5, :cond_1f7

    if-eqz v14, :cond_1ef

    move/from16 v45, v38

    goto :goto_1f7

    .line 199
    :cond_1ef
    invoke-direct {v1, v6}, Llocal/c17/groupedheader/PanelGroups;->isBlocked(Landroid/view/View;)Z

    move-result v8

    if-eqz v8, :cond_1f7

    move/from16 v46, v38

    :cond_1f7
    :goto_1f7
    if-nez v14, :cond_21e

    .line 202
    iget-object v5, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    iget v5, v5, Llocal/c17/groupedheader/HeaderModes;->ringer:I

    iget-object v8, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    iget-boolean v8, v8, Llocal/c17/groupedheader/HeaderModes;->dnd:Z

    invoke-static {v3, v5, v8}, Llocal/c17/groupedheader/HeaderArtwork;->statusId(Ljava/lang/String;IZ)I

    move-result v5

    if-ltz v5, :cond_29b

    .line 203
    invoke-direct {v1, v6}, Llocal/c17/groupedheader/PanelGroups;->isBlocked(Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_29b

    .line 204
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v7, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 205
    invoke-static {v3}, Llocal/c17/groupedheader/HeaderArtwork;->isRinger(Ljava/lang/String;)Z

    move-result v3

    or-int v3, v30, v3

    move/from16 v30, v3

    goto/16 :goto_29b

    .line 209
    :cond_21e
    invoke-static {v14}, Llocal/c17/groupedheader/HeaderLayout;->isRotationSlot(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_229

    .line 210
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_29b

    :cond_229
    if-nez v5, :cond_236

    .line 213
    const-string v3, "ethernet"

    invoke-virtual {v14, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_234

    goto :goto_236

    :cond_234
    const/4 v3, 0x0

    goto :goto_238

    :cond_236
    :goto_236
    move/from16 v3, v38

    :goto_238
    if-eqz v5, :cond_244

    .line 214
    invoke-static/range {v32 .. v32}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_244

    .line 215
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_29b

    :cond_244
    if-eqz v3, :cond_250

    .line 219
    new-instance v3, Llocal/c17/groupedheader/PanelGroups$Icon;

    const/4 v8, 0x0

    invoke-direct {v3, v6, v8, v8, v5}, Llocal/c17/groupedheader/PanelGroups$Icon;-><init>(Landroid/view/View;Llocal/c17/groupedheader/HeaderGlyph;Landroid/graphics/Bitmap;Z)V

    invoke-interface {v9, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_29b

    :cond_250
    const/4 v8, 0x0

    .line 222
    iget-object v3, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    iget v3, v3, Llocal/c17/groupedheader/HeaderModes;->ringer:I

    iget-object v5, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    iget-boolean v5, v5, Llocal/c17/groupedheader/HeaderModes;->dnd:Z

    invoke-static {v14, v3, v5}, Llocal/c17/groupedheader/HeaderArtwork;->statusId(Ljava/lang/String;IZ)I

    move-result v3

    .line 223
    invoke-static {v14, v3}, Llocal/c17/groupedheader/HeaderIconOptions;->key(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_26b

    .line 224
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_29b

    :cond_26b
    const/4 v5, -0x2

    if-ne v3, v5, :cond_272

    .line 228
    invoke-interface {v12, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_29b

    .line 231
    :cond_272
    invoke-static {v3}, Llocal/c17/groupedheader/HeaderArtwork;->asset(I)Landroid/graphics/Bitmap;

    move-result-object v5

    if-eqz v5, :cond_286

    .line 232
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_286

    .line 233
    invoke-interface {v13, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_29b

    :cond_286
    const/4 v3, 0x0

    if-nez v5, :cond_28e

    .line 236
    invoke-direct {v1, v6, v3}, Llocal/c17/groupedheader/PanelGroups;->capture(Landroid/view/View;I)Llocal/c17/groupedheader/HeaderGlyph;

    move-result-object v14

    goto :goto_28f

    :cond_28e
    move-object v14, v8

    :goto_28f
    if-nez v14, :cond_293

    if-eqz v5, :cond_29b

    .line 237
    :cond_293
    new-instance v8, Llocal/c17/groupedheader/PanelGroups$Icon;

    invoke-direct {v8, v6, v14, v5, v3}, Llocal/c17/groupedheader/PanelGroups$Icon;-><init>(Landroid/view/View;Llocal/c17/groupedheader/HeaderGlyph;Landroid/graphics/Bitmap;Z)V

    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_29b
    :goto_29b
    add-int/lit8 v3, v31, 0x1

    move-object/from16 v14, v33

    move-object/from16 v5, v35

    move/from16 v8, v54

    goto/16 :goto_126

    :cond_2a5
    move-object/from16 v35, v5

    move/from16 v54, v8

    .line 239
    iget-object v3, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    iget-boolean v3, v3, Llocal/c17/groupedheader/HeaderModes;->flight:Z

    if-nez v3, :cond_2b8

    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2b6

    goto :goto_2b8

    :cond_2b6
    const/4 v3, 0x0

    goto :goto_2ba

    :cond_2b8
    :goto_2b8
    move/from16 v3, v38

    .line 240
    :goto_2ba
    const-string v5, "airplane"

    if-eqz v3, :cond_2d3

    invoke-static {v5}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2d3

    if-eqz v27, :cond_2cc

    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2d3

    :cond_2cc
    const/16 v6, 0xd

    invoke-static {v6}, Llocal/c17/groupedheader/HeaderArtwork;->asset(I)Landroid/graphics/Bitmap;

    move-result-object v6

    goto :goto_2d4

    :cond_2d3
    const/4 v6, 0x0

    :goto_2d4
    if-nez v3, :cond_2dd

    if-eqz v46, :cond_2da

    if-eqz v45, :cond_2dd

    :cond_2da
    move-object/from16 v8, v21

    goto :goto_2de

    :cond_2dd
    const/4 v8, 0x0

    :goto_2de
    if-eqz v8, :cond_2eb

    .line 242
    iget-object v14, v8, Llocal/c17/groupedheader/DualSubscriptions$Pair;->second:Llocal/c17/groupedheader/DualSubscriptions$Line;

    if-eqz v14, :cond_2eb

    iget-boolean v14, v1, Llocal/c17/groupedheader/PanelGroups;->dualEnabled:Z

    if-eqz v14, :cond_2eb

    move/from16 v18, v38

    goto :goto_2ed

    :cond_2eb
    const/16 v18, 0x0

    :goto_2ed
    const/4 v14, 0x0

    .line 243
    new-instance v21, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda2;

    invoke-direct/range {v21 .. v21}, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda2;-><init>()V

    invoke-static/range {v21 .. v21}, Ljava/util/Comparator;->comparingDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/Comparator;

    move-result-object v14

    invoke-interface {v10, v14}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 244
    iget-object v14, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    iget-boolean v14, v14, Llocal/c17/groupedheader/HeaderModes;->nfc:Z

    const/16 v21, -0x1

    if-eqz v14, :cond_30d

    const-string v14, "nfc"

    invoke-static {v14}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_30d

    const/16 v14, 0xf

    goto :goto_30f

    :cond_30d
    move/from16 v14, v21

    :goto_30f
    invoke-static {v10, v4, v7, v14}, Llocal/c17/groupedheader/PanelGroups;->addFallback(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;I)V

    .line 246
    iget-object v14, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    iget-boolean v14, v14, Llocal/c17/groupedheader/HeaderModes;->dnd:Z

    if-eqz v14, :cond_31b

    sget-object v14, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    goto :goto_31c

    :cond_31b
    move-object v14, v7

    :goto_31c
    move-object/from16 v31, v0

    iget-object v0, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    iget-boolean v0, v0, Llocal/c17/groupedheader/HeaderModes;->dnd:Z

    const/16 v32, 0x9

    if-eqz v0, :cond_331

    const-string v0, "dnd"

    invoke-static {v0}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_331

    move/from16 v0, v32

    goto :goto_333

    :cond_331
    move/from16 v0, v21

    :goto_333
    invoke-static {v10, v4, v14, v0}, Llocal/c17/groupedheader/PanelGroups;->addFallback(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;I)V

    .line 247
    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    iget-object v14, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    iget-boolean v14, v14, Llocal/c17/groupedheader/HeaderModes;->notificationBlock:Z

    if-eqz v14, :cond_349

    const-string v14, "notification_block"

    invoke-static {v14}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_349

    const/16 v14, 0x16

    goto :goto_34b

    :cond_349
    move/from16 v14, v21

    :goto_34b
    invoke-static {v10, v4, v0, v14}, Llocal/c17/groupedheader/PanelGroups;->addFallback(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;I)V

    .line 248
    iget-object v0, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    iget-boolean v0, v0, Llocal/c17/groupedheader/HeaderModes;->performance:Z

    if-eqz v0, :cond_35f

    const-string v0, "performance"

    invoke-static {v0}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35f

    const/16 v0, 0xe

    goto :goto_361

    :cond_35f
    move/from16 v0, v21

    :goto_361
    invoke-static {v10, v4, v7, v0}, Llocal/c17/groupedheader/PanelGroups;->addFallback(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;I)V

    .line 249
    iget-object v0, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    iget v0, v0, Llocal/c17/groupedheader/HeaderModes;->ringer:I

    iget-object v14, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    iget-boolean v14, v14, Llocal/c17/groupedheader/HeaderModes;->dnd:Z

    invoke-static {v0, v14}, Llocal/c17/groupedheader/HeaderArtwork;->ringerArtwork(IZ)I

    move-result v0

    if-nez v30, :cond_381

    .line 250
    const-string v14, "volume"

    invoke-static {v14, v0}, Llocal/c17/groupedheader/HeaderIconOptions;->key(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_381

    invoke-static {v10, v4, v7, v0}, Llocal/c17/groupedheader/PanelGroups;->addFallback(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;I)V

    .line 251
    :cond_381
    iget-object v0, v1, Llocal/c17/groupedheader/PanelGroups;->wifiIndicator:Llocal/c17/groupedheader/WifiIndicator;

    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v14

    if-eqz v28, :cond_394

    move-object/from16 v28, v2

    move/from16 v2, v40

    if-nez v2, :cond_398

    move/from16 v30, v3

    move/from16 v3, v38

    goto :goto_39b

    :cond_394
    move-object/from16 v28, v2

    move/from16 v2, v40

    :cond_398
    move/from16 v30, v3

    const/4 v3, 0x0

    :goto_39b
    invoke-virtual {v0, v14, v2, v3}, Llocal/c17/groupedheader/WifiIndicator;->read(Landroid/content/Context;ZZ)I

    move-result v0

    .line 252
    const-string v2, "wifi"

    invoke-static {v2}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3ac

    invoke-static {v0}, Llocal/c17/groupedheader/HeaderArtwork;->wifi(I)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_3ad

    :cond_3ac
    const/4 v0, 0x0

    .line 253
    :goto_3ad
    const-string v3, "vpn"

    invoke-static {v3}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_3c8

    invoke-interface/range {v35 .. v35}, Ljava/util/List;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_3c5

    if-nez v29, :cond_3c8

    iget-object v14, v1, Llocal/c17/groupedheader/PanelGroups;->wifiIndicator:Llocal/c17/groupedheader/WifiIndicator;

    invoke-virtual {v14}, Llocal/c17/groupedheader/WifiIndicator;->vpnActive()Z

    move-result v14

    if-eqz v14, :cond_3c8

    :cond_3c5
    move/from16 v14, v38

    goto :goto_3c9

    :cond_3c8
    const/4 v14, 0x0

    .line 254
    :goto_3c9
    new-instance v29, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda3;

    invoke-direct/range {v29 .. v29}, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda3;-><init>()V

    move-object/from16 v33, v0

    invoke-static/range {v29 .. v29}, Ljava/util/Comparator;->comparingDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    move-object/from16 v0, v35

    .line 256
    invoke-static/range {v53 .. v53}, Llocal/c17/groupedheader/DualNetwork;->scale(I)F

    move-result v35

    move-object/from16 v29, v0

    .line 257
    sget v0, Llocal/c17/groupedheader/PanelGroups;->insetDp:I

    move-object/from16 v34, v2

    move-object/from16 v36, v3

    move/from16 v2, v53

    move/from16 v3, v54

    invoke-static {v0, v3, v2}, Llocal/c17/groupedheader/HeaderLayout;->insetPx(IFI)I

    move-result v0

    const/high16 v37, 0x41000000    # 8.0f

    mul-float v3, v35, v37

    move-object/from16 v37, v5

    sub-int v5, v2, v0

    int-to-float v5, v5

    const/high16 v40, 0x41b80000    # 23.0f

    move/from16 v53, v5

    mul-float v5, v35, v40

    move-object/from16 v40, v6

    .line 261
    iget-object v6, v1, Llocal/c17/groupedheader/PanelGroups;->measurement:Landroid/text/TextPaint;

    invoke-virtual {v6, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    const/high16 v6, 0x42480000    # 50.0f

    mul-float v6, v6, v35

    sub-float v6, v53, v6

    move/from16 v42, v6

    .line 262
    iget-object v6, v1, Llocal/c17/groupedheader/PanelGroups;->measurement:Landroid/text/TextPaint;

    move-object/from16 v43, v9

    move-object/from16 v9, v25

    move-object/from16 v25, v10

    if-eqz v9, :no_percent_sample

    iget-object v10, v9, Llocal/c17/groupedheader/BatteryPresentation$Sample;->percent:Ljava/lang/String;

    invoke-virtual {v6, v10}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    goto :percent_measured

    :no_percent_sample
    const/4 v6, 0x0

    :percent_measured
    move-object/from16 v55, v9

    float-to-double v9, v6

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-float v6, v9

    sub-float v6, v42, v6

    if-nez v19, :cond_428

    move/from16 v9, v17

    goto :goto_42c

    :cond_428
    const/high16 v9, 0x41b00000    # 22.0f

    mul-float v9, v9, v35

    :goto_42c
    if-eqz v18, :cond_431

    const/high16 v10, 0x42ee0000    # 119.0f

    goto :goto_433

    :cond_431
    const/high16 v10, 0x42980000    # 76.0f

    :goto_433
    move/from16 v42, v10

    if-eqz v33, :cond_43a

    move/from16 v10, v38

    goto :goto_43b

    :cond_43a
    const/4 v10, 0x0

    .line 266
    :goto_43b
    invoke-static {v10, v14}, Llocal/c17/groupedheader/HeaderLayout;->tailWidth(ZZ)F

    move-result v10

    add-float v10, v42, v10

    move-object/from16 v56, v11

    const/high16 v11, 0x43300000    # 176.0f

    invoke-static {v11, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    int-to-float v11, v0

    mul-float v10, v10, v35

    .line 267
    invoke-static {v9, v11, v6, v3, v10}, Llocal/c17/groupedheader/HeaderLayout;->fitsTop(FFFFF)Z

    move-result v10

    if-eqz v19, :cond_457

    if-nez v10, :cond_457

    move/from16 v42, v38

    goto :goto_459

    :cond_457
    const/16 v42, 0x0

    :goto_459
    if-eqz v10, :cond_464

    sub-float v44, v6, v3

    sub-float v44, v44, v9

    move/from16 v57, v0

    move/from16 v0, v44

    goto :goto_467

    :cond_464
    move/from16 v57, v0

    move v0, v6

    :goto_467
    move/from16 v44, v20

    move-object/from16 v20, v33

    sub-float v33, v0, v3

    cmpg-float v47, v33, v11

    if-gtz v47, :cond_475

    .line 271
    invoke-direct/range {p0 .. p1}, Llocal/c17/groupedheader/PanelGroups;->clear(Landroid/widget/LinearLayout;)V

    return-void

    :cond_475
    if-nez v18, :cond_483

    .line 272
    invoke-interface/range {v25 .. v25}, Ljava/util/List;->isEmpty()Z

    move-result v47

    if-eqz v47, :cond_483

    if-eqz v42, :cond_480

    goto :goto_483

    :cond_480
    const/16 v47, 0x0

    goto :goto_485

    :cond_483
    :goto_483
    move/from16 v47, v38

    :goto_485
    const/high16 v48, 0x42100000    # 36.0f

    move/from16 v49, v3

    mul-float v3, v35, v48

    move/from16 v58, v6

    float-to-double v5, v5

    .line 274
    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    const/high16 v6, 0x41e80000    # 29.0f

    mul-float v6, v6, v35

    .line 277
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    sub-int v6, v44, v6

    mul-int/lit8 v44, v5, 0x2

    move-object/from16 v48, v12

    if-eqz v47, :cond_4ac

    move-object/from16 v47, v13

    float-to-double v12, v3

    .line 278
    invoke-static {v12, v13}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v12

    double-to-int v12, v12

    goto :goto_4af

    :cond_4ac
    move-object/from16 v47, v13

    const/4 v12, 0x0

    :goto_4af
    add-int v12, v44, v12

    sub-int v13, v6, v5

    move/from16 v59, v3

    move-object/from16 v3, p1

    .line 279
    invoke-direct {v1, v3, v13, v12}, Llocal/c17/groupedheader/PanelGroups;->ancestor(Landroid/widget/LinearLayout;II)Landroid/view/ViewGroup;

    move-result-object v13

    if-nez v13, :cond_4c1

    .line 280
    invoke-direct/range {p0 .. p1}, Llocal/c17/groupedheader/PanelGroups;->clear(Landroid/widget/LinearLayout;)V

    return-void

    :cond_4c1
    move-object/from16 v64, v24

    move/from16 v24, v6

    move-object/from16 v6, v64

    .line 281
    invoke-static {v6, v13}, Llocal/c17/groupedheader/PanelGroups;->clipAlpha(Landroid/view/View;Landroid/view/ViewGroup;)F

    move-result v6

    cmpg-float v44, v6, v17

    if-gtz v44, :cond_4d3

    .line 282
    invoke-direct/range {p0 .. p1}, Llocal/c17/groupedheader/PanelGroups;->clear(Landroid/widget/LinearLayout;)V

    return-void

    :cond_4d3
    move/from16 v60, v6

    .line 283
    iget-object v6, v1, Llocal/c17/groupedheader/PanelGroups;->origin:[I

    invoke-virtual {v13, v6}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    .line 284
    iget-object v6, v1, Llocal/c17/groupedheader/PanelGroups;->origin:[I

    aget v6, v6, v38

    sub-int v6, v24, v6

    sub-int/2addr v6, v5

    move/from16 v24, v10

    const/4 v10, 0x0

    invoke-static {v10, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    move/from16 v41, v10

    .line 285
    iget-object v10, v1, Llocal/c17/groupedheader/PanelGroups;->point:[I

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    .line 286
    invoke-direct {v1, v3, v13}, Llocal/c17/groupedheader/PanelGroups;->mount(Landroid/widget/LinearLayout;Landroid/view/ViewGroup;)Llocal/c17/groupedheader/PanelGroups$Strip;

    move-result-object v10

    .line 287
    iget-object v13, v1, Llocal/c17/groupedheader/PanelGroups;->point:[I

    aget v13, v13, v41

    move/from16 v44, v13

    iget-object v13, v1, Llocal/c17/groupedheader/PanelGroups;->origin:[I

    aget v13, v13, v41

    sub-int v13, v44, v13

    invoke-static {v10, v13, v6, v2, v12}, Llocal/c17/groupedheader/PanelGroups;->position(Llocal/c17/groupedheader/PanelGroups$Strip;IIII)V

    const/high16 v12, 0x41900000    # 18.0f

    mul-float v12, v12, v35

    .line 290
    invoke-interface/range {v25 .. v25}, Ljava/util/List;->size()I

    move-result v13

    add-int v13, v13, v42

    int-to-float v13, v13

    add-float v44, v12, v49

    mul-float v13, v13, v44

    cmpl-float v44, v13, v17

    if-lez v44, :cond_517

    sub-float v13, v13, v49

    :cond_517
    if-eqz v18, :cond_51e

    add-float v44, v33, v49

    move/from16 v61, v6

    goto :goto_526

    :cond_51e
    move/from16 v61, v6

    int-to-float v6, v2

    const v44, 0x3ee66666    # 0.45f

    mul-float v44, v44, v6

    :goto_526
    move/from16 v6, v44

    .line 292
    invoke-static {v11, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    sub-float v6, v53, v6

    .line 293
    invoke-static {v13, v6}, Llocal/c17/groupedheader/HeaderLayout;->rowScale(FF)F

    move-result v6

    move/from16 v62, v2

    .line 294
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    mul-float/2addr v13, v6

    sub-float v13, v53, v13

    .line 296
    invoke-interface/range {v25 .. v25}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v44

    :goto_540
    invoke-interface/range {v44 .. v44}, Ljava/util/Iterator;->hasNext()Z

    move-result v50

    if-eqz v50, :cond_569

    invoke-interface/range {v44 .. v44}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v50

    move/from16 v51, v6

    move-object/from16 v6, v50

    check-cast v6, Llocal/c17/groupedheader/PanelGroups$Icon;

    cmpg-float v50, v51, v17

    if-gtz v50, :cond_555

    goto :goto_56b

    :cond_555
    move/from16 v63, v11

    mul-float v11, v12, v51

    .line 299
    invoke-virtual {v6, v13, v11}, Llocal/c17/groupedheader/PanelGroups$Icon;->placeInBox(FF)Llocal/c17/groupedheader/PanelGroups$Glyph;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    mul-float v6, v49, v51

    add-float/2addr v11, v6

    add-float/2addr v13, v11

    move/from16 v6, v51

    move/from16 v11, v63

    goto :goto_540

    :cond_569
    move/from16 v51, v6

    :goto_56b
    move/from16 v63, v11

    if-eqz v24, :cond_57a

    .line 304
    new-instance v6, Llocal/c17/groupedheader/PanelGroups$LockMark;

    move-object/from16 v11, v19

    const/4 v12, 0x0

    invoke-direct {v6, v11, v0, v9, v12}, Llocal/c17/groupedheader/PanelGroups$LockMark;-><init>(Landroid/graphics/Bitmap;FFZ)V

    :goto_577
    move-object/from16 v0, v36

    goto :goto_5a0

    :cond_57a
    move-object/from16 v11, v19

    if-eqz v42, :cond_59d

    cmpl-float v0, v51, v17

    if-lez v0, :cond_59d

    mul-float v12, v12, v51

    .line 307
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-static {v0, v6, v12}, Llocal/c17/groupedheader/HeaderLayout;->statusIconWidth(IIF)F

    move-result v0

    .line 308
    new-instance v6, Llocal/c17/groupedheader/PanelGroups$LockMark;

    sub-float/2addr v12, v0

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v12, v9

    add-float/2addr v13, v12

    move/from16 v9, v38

    invoke-direct {v6, v11, v13, v0, v9}, Llocal/c17/groupedheader/PanelGroups$LockMark;-><init>(Landroid/graphics/Bitmap;FFZ)V

    goto :goto_577

    :cond_59d
    move-object/from16 v0, v36

    const/4 v6, 0x0

    .line 310
    :goto_5a0
    invoke-static/range {v60 .. v60}, Llocal/c17/groupedheader/PanelGroups;->toAlpha(F)I

    move-result v36

    .line 311
    invoke-static/range {v22 .. v22}, Llocal/c17/groupedheader/HeaderLayout;->networkOpacity(F)F

    move-result v9

    mul-float v9, v9, v60

    invoke-static {v9}, Llocal/c17/groupedheader/PanelGroups;->toAlpha(F)I

    move-result v9

    const/high16 v11, 0x3f800000    # 1.0f

    .line 312
    invoke-static/range {v22 .. v22}, Llocal/c17/groupedheader/HeaderLayout;->networkOpacity(F)F

    move-result v12

    sub-float/2addr v11, v12

    .line 313
    iget-object v12, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-interface {v12}, Ljava/util/Map;->clear()V

    .line 314
    iget-object v12, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    move-object/from16 v19, v0

    move-object/from16 v0, v23

    invoke-interface {v12, v0, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    invoke-interface/range {v48 .. v48}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5cb
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5e5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    iget-object v13, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    move-object/from16 v22, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v13, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, v22

    goto :goto_5cb

    .line 316
    :cond_5e5
    invoke-interface/range {v28 .. v28}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5e9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_603

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    iget-object v13, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    move-object/from16 v22, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v13, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, v22

    goto :goto_5e9

    .line 317
    :cond_603
    invoke-static/range {v26 .. v26}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_627

    invoke-interface/range {v31 .. v31}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_60d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_627

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    iget-object v13, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    move-object/from16 v22, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v13, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, v22

    goto :goto_60d

    .line 318
    :cond_627
    invoke-static/range {v34 .. v34}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_64b

    invoke-interface/range {v56 .. v56}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_631
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_64b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    iget-object v13, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    move-object/from16 v22, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v13, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, v22

    goto :goto_631

    .line 319
    :cond_64b
    invoke-static/range {v19 .. v19}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_66f

    invoke-interface/range {v29 .. v29}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_655
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_66f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    iget-object v13, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    move-object/from16 v19, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v13, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, v19

    goto :goto_655

    .line 320
    :cond_66f
    invoke-static/range {v37 .. v37}, Llocal/c17/groupedheader/HeaderIconOptions;->show(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_693

    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_679
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_693

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    iget-object v13, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    move-object/from16 v19, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v13, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, v19

    goto :goto_679

    :cond_693
    if-eqz v6, :cond_6b3

    .line 322
    invoke-interface/range {v31 .. v31}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_699
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6b3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    iget-object v13, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    move-object/from16 v19, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v13, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, v19

    goto :goto_699

    :cond_6b3
    cmpl-float v0, v51, v17

    if-lez v0, :cond_6fc

    .line 325
    invoke-interface/range {v25 .. v25}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6bb
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6de

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Llocal/c17/groupedheader/PanelGroups$Icon;

    iget-object v13, v12, Llocal/c17/groupedheader/PanelGroups$Icon;->view:Landroid/view/View;

    if-eqz v13, :cond_6d9

    iget-object v13, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    iget-object v12, v12, Llocal/c17/groupedheader/PanelGroups$Icon;->view:Landroid/view/View;

    move-object/from16 v19, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v13, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6db

    :cond_6d9
    move-object/from16 v19, v0

    :goto_6db
    move-object/from16 v0, v19

    goto :goto_6bb

    .line 326
    :cond_6de
    invoke-interface/range {v47 .. v47}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6e2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6fc

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    iget-object v13, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    move-object/from16 v19, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v13, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, v19

    goto :goto_6e2

    :cond_6fc
    if-eqz v40, :cond_718

    .line 328
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_702
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_718

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    iget-object v13, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    invoke-interface {v13, v12, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_702

    .line 329
    :cond_718
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 330
    invoke-interface/range {v43 .. v43}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_721
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_775

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Llocal/c17/groupedheader/PanelGroups$Icon;

    .line 331
    iget-boolean v15, v13, Llocal/c17/groupedheader/PanelGroups$Icon;->radio:Z

    if-eqz v15, :cond_745

    if-nez v8, :cond_735

    if-eqz v30, :cond_745

    .line 332
    :cond_735
    iget-object v15, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    iget-object v13, v13, Llocal/c17/groupedheader/PanelGroups$Icon;->view:Landroid/view/View;

    move-object/from16 v24, v2

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v15, v13, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_742
    move-object/from16 v2, v24

    goto :goto_721

    :cond_745
    move-object/from16 v24, v2

    if-nez v8, :cond_75f

    .line 336
    iget-object v2, v13, Llocal/c17/groupedheader/PanelGroups$Icon;->view:Landroid/view/View;

    const/high16 v15, 0x40800000    # 4.0f

    mul-float v15, v15, v54

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    move-object/from16 v22, v6

    const/4 v6, 0x1

    invoke-static {v6, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    invoke-direct {v1, v2, v15}, Llocal/c17/groupedheader/PanelGroups;->capture(Landroid/view/View;I)Llocal/c17/groupedheader/HeaderGlyph;

    move-result-object v2

    goto :goto_762

    :cond_75f
    move-object/from16 v22, v6

    const/4 v2, 0x0

    :goto_762
    if-eqz v2, :cond_772

    .line 338
    iget-object v6, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    iget-object v13, v13, Llocal/c17/groupedheader/PanelGroups$Icon;->view:Landroid/view/View;

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    invoke-interface {v6, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 339
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_772
    move-object/from16 v6, v22

    goto :goto_742

    :cond_775
    move-object/from16 v24, v2

    move-object/from16 v22, v6

    .line 343
    const-string v2, "qs_carrier_text"

    invoke-static {v3, v2}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-nez v30, :cond_79c

    if-nez v8, :cond_789

    .line 344
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_79c

    .line 345
    :cond_789
    instance-of v6, v2, Landroid/widget/TextView;

    if-eqz v6, :cond_79c

    .line 346
    invoke-virtual {v2}, Landroid/view/View;->isClickable()Z

    move-result v6

    if-nez v6, :cond_79c

    invoke-virtual {v2}, Landroid/view/View;->isLongClickable()Z

    move-result v6

    if-nez v6, :cond_79c

    const/16 v47, 0x1

    goto :goto_79e

    :cond_79c
    const/16 v47, 0x0

    :goto_79e
    if-eqz v47, :cond_7a9

    .line 347
    iget-object v6, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    invoke-interface {v6, v2, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    :cond_7a9
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v42

    iget-object v6, v1, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    if-nez v8, :cond_7b4

    const/16 v44, 0x0

    goto :goto_7bd

    :cond_7b4
    iget-object v12, v8, Llocal/c17/groupedheader/DualSubscriptions$Pair;->second:Llocal/c17/groupedheader/DualSubscriptions$Line;

    if-nez v12, :cond_7bb

    const/16 v44, 0x1

    goto :goto_7bd

    :cond_7bb
    const/16 v44, 0x2

    :goto_7bd
    if-eqz v2, :cond_7c2

    const/16 v48, 0x1

    goto :goto_7c4

    :cond_7c2
    const/16 v48, 0x0

    .line 350
    :goto_7c4
    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v49

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v50

    invoke-interface/range {v25 .. v25}, Ljava/util/List;->size()I

    move-result v51

    if-eqz v20, :cond_7dd

    const/16 v52, 0x1

    goto :goto_7df

    :cond_7dd
    const/16 v52, 0x0

    :goto_7df
    move-object/from16 v43, v6

    .line 348
    invoke-static/range {v42 .. v52}, Llocal/c17/groupedheader/HeaderDiagnostics;->record(Landroid/content/Context;Llocal/c17/groupedheader/HeaderModes;IZZZZZZIZ)V

    if-eqz v20, :cond_800

    .line 351
    invoke-interface/range {v56 .. v56}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7ea
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_800

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    iget-object v6, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-interface {v6, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7ea

    :cond_800
    if-eqz v14, :cond_81c

    .line 352
    invoke-interface/range {v29 .. v29}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_806
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_81c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    iget-object v6, v1, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-interface {v6, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_806

    :cond_81c
    if-nez v30, :cond_828

    .line 353
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_826

    if-eqz v20, :cond_828

    :cond_826
    const/4 v2, 0x1

    goto :goto_829

    :cond_828
    const/4 v2, 0x0

    :goto_829
    if-nez v8, :cond_851

    if-eqz v2, :cond_851

    .line 357
    :try_start_82d
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v4

    .line 358
    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v6

    if-eqz v6, :cond_83b

    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v21

    :cond_83b
    move/from16 v4, v21

    .line 359
    sget-object v6, Llocal/c17/groupedheader/PanelGroups;->slotOneCarrier:Ljava/lang/String;

    sget-object v7, Llocal/c17/groupedheader/PanelGroups;->slotTwoCarrier:Ljava/lang/String;

    invoke-static {v4, v6, v7}, Llocal/c17/groupedheader/DualNetwork;->carrierForSlot(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_845
    .catch Ljava/lang/RuntimeException; {:try_start_82d .. :try_end_845} :catch_846

    goto :goto_847

    :catch_846
    const/4 v4, 0x0

    :goto_847
    if-nez v4, :cond_852

    .line 361
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v1, v6}, Llocal/c17/groupedheader/PanelGroups;->updateCarrier(Landroid/content/Context;)V

    goto :goto_852

    :cond_851
    const/4 v4, 0x0

    :cond_852
    :goto_852
    if-eqz v8, :cond_859

    .line 363
    sget-object v4, Llocal/c17/groupedheader/PanelGroups;->slotOneCarrier:Ljava/lang/String;

    :goto_856
    move-object/from16 v25, v4

    goto :goto_864

    :cond_859
    if-nez v2, :cond_85e

    const-string v4, ""

    goto :goto_856

    :cond_85e
    if-eqz v4, :cond_861

    goto :goto_856

    :cond_861
    iget-object v4, v1, Llocal/c17/groupedheader/PanelGroups;->carrier:Ljava/lang/String;

    goto :goto_856

    :goto_864
    if-eqz v8, :cond_86b

    .line 364
    sget-object v2, Llocal/c17/groupedheader/PanelGroups;->slotTwoCarrier:Ljava/lang/String;

    move-object/from16 v26, v2

    goto :goto_86d

    :cond_86b
    const/16 v26, 0x0

    .line 365
    :goto_86d
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v2

    const/4 v12, 0x0

    invoke-virtual {v2, v12}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v27

    .line 366
    new-instance v15, Llocal/c17/groupedheader/PanelGroups$Frame;

    int-to-float v2, v5

    move/from16 v32, v58

    move-object/from16 v23, v0

    move/from16 v28, v2

    move-object/from16 v17, v8

    move/from16 v37, v9

    move/from16 v21, v14

    move-object/from16 v19, v40

    move/from16 v30, v53

    move-object/from16 v16, v55

    move/from16 v31, v58

    move/from16 v34, v59

    move/from16 v29, v63

    invoke-direct/range {v15 .. v37}, Llocal/c17/groupedheader/PanelGroups$Frame;-><init>(Llocal/c17/groupedheader/BatteryPresentation$Sample;Llocal/c17/groupedheader/DualSubscriptions$Pair;ZLandroid/graphics/Bitmap;Landroid/graphics/Bitmap;ZLlocal/c17/groupedheader/PanelGroups$LockMark;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Locale;FFFFFFFFII)V

    invoke-virtual {v10, v15}, Llocal/c17/groupedheader/PanelGroups$Strip;->update(Llocal/c17/groupedheader/PanelGroups$Frame;)V

    invoke-virtual {v10}, Llocal/c17/groupedheader/PanelGroups$Strip;->postInvalidateOnAnimation()V

    .line 369
    invoke-virtual {v10}, Llocal/c17/groupedheader/PanelGroups$Strip;->scheduleNetworkRefresh()V

    invoke-direct {v1, v3}, Llocal/c17/groupedheader/PanelGroups;->hideNativeRinger(Landroid/widget/LinearLayout;)V

    if-eqz v8, :cond_8ac

    move-object/from16 v0, p1

    invoke-direct {v1, v0, v11}, Llocal/c17/groupedheader/PanelGroups;->hideNativeMobile(Landroid/widget/LinearLayout;F)V

    .line 370
    :cond_8ac
    invoke-direct {v1, v3}, Llocal/c17/groupedheader/PanelGroups;->hideNativeOverlaps(Landroid/widget/LinearLayout;)V

    invoke-direct {v1}, Llocal/c17/groupedheader/PanelGroups;->updateOpacity()V

    .line 372
    :try_start_8af
    iget-object v2, v1, Llocal/c17/groupedheader/PanelGroups;->buttons:Llocal/c17/groupedheader/HeaderButtons;

    iget-object v0, v1, Llocal/c17/groupedheader/PanelGroups;->point:[I

    const/16 v41, 0x0

    aget v4, v0, v41

    iget-object v0, v1, Llocal/c17/groupedheader/PanelGroups;->origin:[I

    const/16 v38, 0x1

    aget v0, v0, v38

    add-int v0, v0, v61

    add-int v6, v0, v5

    move/from16 v9, v35

    move/from16 v10, v39

    move/from16 v8, v54

    move/from16 v7, v57

    move/from16 v11, v60

    move/from16 v5, v62

    invoke-virtual/range {v2 .. v11}, Llocal/c17/groupedheader/HeaderButtons;->place(Landroid/widget/LinearLayout;IIIIFFFF)V
    :try_end_8d0
    .catch Ljava/lang/LinkageError; {:try_start_8af .. :try_end_8d0} :catch_8d1
    .catch Ljava/lang/RuntimeException; {:try_start_8af .. :try_end_8d0} :catch_8d1

    goto :goto_8de

    :catch_8d1
    move-exception v0

    .line 374
    iget-object v2, v1, Llocal/c17/groupedheader/PanelGroups;->buttons:Llocal/c17/groupedheader/HeaderButtons;

    invoke-virtual {v2}, Llocal/c17/groupedheader/HeaderButtons;->clear()V

    .line 375
    const-string v2, "C17HeaderPreset"

    const-string v3, "Could not place optional buttons"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_8de
    const/4 v6, 0x1

    .line 377
    iput-boolean v6, v1, Llocal/c17/groupedheader/PanelGroups;->panelRecognized:Z

    return-void

    .line 145
    :cond_8e2
    :goto_8e2
    invoke-direct/range {p0 .. p1}, Llocal/c17/groupedheader/PanelGroups;->clear(Landroid/widget/LinearLayout;)V

    return-void

    .line 133
    :cond_8e6
    :goto_8e6
    invoke-direct/range {p0 .. p1}, Llocal/c17/groupedheader/PanelGroups;->clear(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private static position(Llocal/c17/groupedheader/PanelGroups$Strip;IIII)V
    .registers 7

    .line 490
    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->getMeasuredWidth()I

    move-result v0

    if-ne v0, p3, :cond_c

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->getMeasuredHeight()I

    move-result v0

    if-eq v0, p4, :cond_19

    :cond_c
    const/high16 v0, 0x40000000    # 2.0f

    .line 491
    invoke-static {p3, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 492
    invoke-static {p4, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 491
    invoke-virtual {p0, v1, v0}, Llocal/c17/groupedheader/PanelGroups$Strip;->measure(II)V

    .line 494
    :cond_19
    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->getLeft()I

    move-result v0

    if-ne v0, p1, :cond_33

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->getTop()I

    move-result v0

    if-ne v0, p2, :cond_33

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->getWidth()I

    move-result v0

    if-ne v0, p3, :cond_33

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups$Strip;->getHeight()I

    move-result v0

    if-eq v0, p4, :cond_32

    goto :goto_33

    :cond_32
    return-void

    :cond_33
    :goto_33
    add-int/2addr p3, p1

    add-int/2addr p4, p2

    .line 495
    invoke-virtual {p0, p1, p2, p3, p4}, Llocal/c17/groupedheader/PanelGroups$Strip;->layout(IIII)V

    return-void
.end method

.method private rawSlot(Landroid/view/View;)Ljava/lang/String;
    .registers 3

    .line 390
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->slot:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 391
    :try_start_c
    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups;->slot:Ljava/lang/reflect/Method;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 392
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_22

    check-cast p0, Ljava/lang/String;

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0
    :try_end_21
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_c .. :try_end_21} :catch_22

    return-object p0

    .line 394
    :catch_22
    :cond_22
    const-string p0, ""

    return-object p0
.end method

.method private refreshHeader()V
    .registers 2

    .line 99
    :try_start_0
    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups;->listeners:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->invalidate()V

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->postInvalidateOnAnimation()V

    goto :goto_a

    :cond_1a
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/AssertionError; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-static {v0}, Llocal/c17/groupedheader/CrashGuard;->fault(Ljava/lang/Throwable;)V

    return-void
.end method

.method private restoreOpacity(Landroid/view/View;)V
    .registers 4

    .line 518
    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups;->opacity:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Llocal/c17/groupedheader/PanelGroups$Opacity;

    if-eqz p1, :cond_23

    if-eqz p0, :cond_23

    .line 519
    invoke-virtual {p1}, Landroid/view/View;->getTransitionAlpha()F

    move-result v0

    iget v1, p0, Llocal/c17/groupedheader/PanelGroups$Opacity;->applied:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_23

    iget v0, p0, Llocal/c17/groupedheader/PanelGroups$Opacity;->stock:F

    iget v1, p0, Llocal/c17/groupedheader/PanelGroups$Opacity;->applied:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_23

    .line 520
    iget p0, p0, Llocal/c17/groupedheader/PanelGroups$Opacity;->stock:F

    invoke-virtual {p1, p0}, Landroid/view/View;->setTransitionAlpha(F)V

    :cond_23
    return-void
.end method

.method static setHeaderButtons(ZZIIII)V
    .registers 6

    .line 85
    invoke-static/range {p0 .. p5}, Llocal/c17/groupedheader/HeaderButtons;->configure(ZZIIII)V

    return-void
.end method

.method static setBatteryHost(Z)V
    .registers 2

    sput-boolean p0, Llocal/c17/groupedheader/PanelGroups;->hostBattery:Z

    const/4 v0, 0x0

    sput-boolean v0, Llocal/c17/groupedheader/PanelGroups;->hostBatteryActive:Z

    return-void
.end method

.method static setHeaderInset(D)V
    .registers 2

    .line 83
    invoke-static {p0, p1}, Llocal/c17/groupedheader/HeaderLayout;->insetSetting(D)I

    move-result p0

    sput p0, Llocal/c17/groupedheader/PanelGroups;->insetDp:I

    return-void
.end method

.method static setGroupTransform(FF)V
    .registers 3

    sput p0, Llocal/c17/groupedheader/PanelGroups;->groupScale:F

    sput p1, Llocal/c17/groupedheader/PanelGroups;->groupOffsetYDp:F

    sget v0, Llocal/c17/groupedheader/PanelGroups;->layoutRevision:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Llocal/c17/groupedheader/PanelGroups;->layoutRevision:I

    return-void
.end method

.method static setControlLayout(FFFFFFFFF)V
    .registers 9

    sput p0, Llocal/c17/groupedheader/PanelGroups;->mobileScale:F

    sput p1, Llocal/c17/groupedheader/PanelGroups;->mobileOffsetDp:F

    sput p2, Llocal/c17/groupedheader/PanelGroups;->mobileOffsetYDp:F

    sput p3, Llocal/c17/groupedheader/PanelGroups;->wifiScale:F

    sput p4, Llocal/c17/groupedheader/PanelGroups;->wifiOffsetDp:F

    sput p5, Llocal/c17/groupedheader/PanelGroups;->wifiOffsetYDp:F

    sput p6, Llocal/c17/groupedheader/PanelGroups;->vpnScale:F

    sput p7, Llocal/c17/groupedheader/PanelGroups;->vpnOffsetDp:F

    sput p8, Llocal/c17/groupedheader/PanelGroups;->vpnOffsetYDp:F

    sget p0, Llocal/c17/groupedheader/PanelGroups;->layoutRevision:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Llocal/c17/groupedheader/PanelGroups;->layoutRevision:I

    return-void
.end method

.method static setSlotLabels(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    :cond_6
    move-object p0, v0

    :cond_7
    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    :cond_b
    move-object p1, v0

    :cond_c
    sput-object p0, Llocal/c17/groupedheader/PanelGroups;->slotOneLabel:Ljava/lang/String;

    sput-object p1, Llocal/c17/groupedheader/PanelGroups;->slotTwoLabel:Ljava/lang/String;

    sget p0, Llocal/c17/groupedheader/PanelGroups;->layoutRevision:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Llocal/c17/groupedheader/PanelGroups;->layoutRevision:I

    return-void
.end method

.method static setSlotCarriers(ZLjava/lang/String;ZLjava/lang/String;)V
    .registers 6

    .line 46
    const-string v0, ""

    const/4 v1, 0x0

    if-eqz p0, :cond_e

    if-nez p1, :cond_9

    move-object p0, v0

    goto :goto_f

    :cond_9
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_f

    :cond_e
    move-object p0, v1

    :goto_f
    sput-object p0, Llocal/c17/groupedheader/PanelGroups;->slotOneCarrier:Ljava/lang/String;

    if-eqz p2, :cond_1b

    if-nez p3, :cond_16

    goto :goto_1c

    .line 47
    :cond_16
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_1c

    :cond_1b
    move-object v0, v1

    :goto_1c
    sput-object v0, Llocal/c17/groupedheader/PanelGroups;->slotTwoCarrier:Ljava/lang/String;

    return-void
.end method

.method private static toAlpha(F)I
    .registers 2

    const/high16 v0, 0x437f0000    # 255.0f

    .line 498
    invoke-static {p0}, Llocal/c17/groupedheader/HeaderLayout;->clamp(F)F

    move-result p0

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private updateCarrier(Landroid/content/Context;)V
    .registers 7

    .line 443
    const-string v0, ""

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 444
    iget-wide v3, p0, Llocal/c17/groupedheader/PanelGroups;->refreshCarrierAt:J

    cmp-long v3, v1, v3

    if-gez v3, :cond_d

    goto :goto_3e

    :cond_d
    const-wide/16 v3, 0x3e8

    add-long/2addr v1, v3

    .line 445
    iput-wide v1, p0, Llocal/c17/groupedheader/PanelGroups;->refreshCarrierAt:J

    .line 447
    :try_start_12
    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    if-nez p1, :cond_1f

    .line 448
    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->carrier:Ljava/lang/String;

    return-void

    .line 449
    :cond_1f
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v1

    .line 450
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-virtual {p1, v1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p1

    .line 451
    :cond_2d
    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_35

    move-object p1, v0

    goto :goto_39

    .line 452
    :cond_35
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_39
    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->carrier:Ljava/lang/String;
    :try_end_3b
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_3b} :catch_3c

    return-void

    .line 453
    :catch_3c
    iput-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->carrier:Ljava/lang/String;

    :goto_3e
    return-void
.end method

.method private updateOpacity()V
    .registers 7

    .line 501
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups;->opacity:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 502
    iget-object v2, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    invoke-direct {p0, v1}, Llocal/c17/groupedheader/PanelGroups;->restoreOpacity(Landroid/view/View;)V

    goto :goto_f

    .line 504
    :cond_27
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_31
    :goto_31
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 505
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 506
    invoke-virtual {v2}, Landroid/view/View;->getTransitionAlpha()F

    move-result v3

    .line 507
    iget-object v4, p0, Llocal/c17/groupedheader/PanelGroups;->opacity:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Llocal/c17/groupedheader/PanelGroups$Opacity;

    if-eqz v4, :cond_57

    .line 508
    iget v5, v4, Llocal/c17/groupedheader/PanelGroups$Opacity;->applied:F

    cmpl-float v5, v3, v5

    if-eqz v5, :cond_61

    .line 509
    :cond_57
    new-instance v4, Llocal/c17/groupedheader/PanelGroups$Opacity;

    invoke-direct {v4, v3}, Llocal/c17/groupedheader/PanelGroups$Opacity;-><init>(F)V

    .line 510
    iget-object v5, p0, Llocal/c17/groupedheader/PanelGroups;->opacity:Ljava/util/Map;

    invoke-interface {v5, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 512
    :cond_61
    iget v5, v4, Llocal/c17/groupedheader/PanelGroups$Opacity;->stock:F

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    mul-float/2addr v5, v1

    iput v5, v4, Llocal/c17/groupedheader/PanelGroups$Opacity;->applied:F

    .line 513
    iget v1, v4, Llocal/c17/groupedheader/PanelGroups$Opacity;->applied:F

    cmpl-float v1, v3, v1

    if-eqz v1, :cond_31

    iget v1, v4, Llocal/c17/groupedheader/PanelGroups$Opacity;->applied:F

    invoke-virtual {v2, v1}, Landroid/view/View;->setTransitionAlpha(F)V

    goto :goto_31

    .line 515
    :cond_7c
    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups;->wantedOpacity:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method


# virtual methods
.method synthetic lambda$watch$0$local-c17-groupedheader-PanelGroups(Ljava/lang/ref/WeakReference;)Z
    .registers 3

    .line 111
    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1e

    .line 112
    iget-boolean v0, p0, Llocal/c17/groupedheader/PanelGroups;->enabled:Z

    if-eqz v0, :cond_1e

    .line 113
    :try_start_c
    invoke-direct {p0, p1}, Llocal/c17/groupedheader/PanelGroups;->place(Landroid/widget/LinearLayout;)V
    :try_end_f
    .catch Ljava/lang/LinkageError; {:try_start_c .. :try_end_f} :catch_10
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_f} :catch_10
    .catch Ljava/lang/AssertionError; {:try_start_c .. :try_end_f} :catch_10

    goto :goto_1e

    :catch_10
    move-exception p1

    const/4 v0, 0x0

    .line 115
    invoke-static {}, Llocal/c17/groupedheader/CrashGuard;->enabled()Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 v0, 0x0

    iput-boolean v0, p0, Llocal/c17/groupedheader/PanelGroups;->enabled:Z

    .line 116
    invoke-static {p1}, Llocal/c17/groupedheader/CrashGuard;->fault(Ljava/lang/Throwable;)V

    .line 117
    const-string p0, "C17HeaderPreset"

    const-string v0, "Could not place grouped header; restored native views"

    invoke-static {p0, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1e
    :goto_1e
    const/4 p0, 0x1

    return p0
.end method

.method release()V
    .registers 5

    const/4 v0, 0x0

    .line 551
    iput-boolean v0, p0, Llocal/c17/groupedheader/PanelGroups;->enabled:Z

    sput-boolean v0, Llocal/c17/groupedheader/PanelGroups;->hostBatteryActive:Z

    .line 552
    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups;->restore()V

    .line 553
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->listeners:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 554
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    if-nez v2, :cond_25

    goto :goto_10

    .line 556
    :cond_25
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    .line 557
    invoke-virtual {v2}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v2, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    goto :goto_10

    .line 559
    :cond_39
    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups;->listeners:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method restore()V
    .registers 2

    .line 541
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->active:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Llocal/c17/groupedheader/PanelGroups;->clear(Landroid/widget/LinearLayout;)V

    .line 542
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->subscriptions:Llocal/c17/groupedheader/DualSubscriptions;

    invoke-virtual {v0}, Llocal/c17/groupedheader/DualSubscriptions;->stop()V

    .line 543
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->captures:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 544
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->battery:Llocal/c17/groupedheader/BatteryPresentation;

    invoke-virtual {v0}, Llocal/c17/groupedheader/BatteryPresentation;->reset()V

    .line 545
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->rotationState:Llocal/c17/groupedheader/RotationState;

    invoke-virtual {v0}, Llocal/c17/groupedheader/RotationState;->stop()V

    .line 546
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->wifiIndicator:Llocal/c17/groupedheader/WifiIndicator;

    invoke-virtual {v0}, Llocal/c17/groupedheader/WifiIndicator;->reset()V

    .line 547
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->modes:Llocal/c17/groupedheader/HeaderModes;

    invoke-virtual {v0}, Llocal/c17/groupedheader/HeaderModes;->reset()V

    const/4 v0, 0x0

    .line 548
    iput-boolean v0, p0, Llocal/c17/groupedheader/PanelGroups;->panelRecognized:Z

    return-void
.end method

.method setCarrier(ZLjava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_c

    if-nez p2, :cond_7

    .line 88
    const-string p1, ""

    goto :goto_d

    :cond_7
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->customCarrier:Ljava/lang/String;

    .line 89
    invoke-direct {p0}, Llocal/c17/groupedheader/PanelGroups;->refreshHeader()V

    return-void
.end method

.method setDual(Z)V
    .registers 4

    .line 93
    iput-boolean p1, p0, Llocal/c17/groupedheader/PanelGroups;->dualEnabled:Z

    .line 94
    iget-boolean p1, p0, Llocal/c17/groupedheader/PanelGroups;->enabled:Z

    if-nez p1, :cond_c

    iget-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->subscriptions:Llocal/c17/groupedheader/DualSubscriptions;

    invoke-virtual {p1}, Llocal/c17/groupedheader/DualSubscriptions;->stop()V

    goto :goto_2c

    .line 95
    :cond_c
    iget-object p1, p0, Llocal/c17/groupedheader/PanelGroups;->listeners:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_16
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups;->subscriptions:Llocal/c17/groupedheader/DualSubscriptions;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v1, v0}, Llocal/c17/groupedheader/DualSubscriptions;->start(Landroid/content/Context;)V

    goto :goto_16

    .line 96
    :cond_2c
    :goto_2c
    invoke-direct {p0}, Llocal/c17/groupedheader/PanelGroups;->refreshHeader()V

    return-void
.end method

.method setTransitionStrength(F)V
    .registers 2

    .line 91
    iput p1, p0, Llocal/c17/groupedheader/PanelGroups;->transitionStrength:F

    invoke-direct {p0}, Llocal/c17/groupedheader/PanelGroups;->refreshHeader()V

    return-void
.end method

.method watch(Landroid/view/View;)V
    .registers 5

    .line 103
    iget-boolean v0, p0, Llocal/c17/groupedheader/PanelGroups;->enabled:Z

    if-eqz v0, :cond_52

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/LinearLayout;

    if-nez v0, :cond_d

    goto :goto_52

    .line 104
    :cond_d
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 105
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.oplus.systemui.qs.OplusQuickStatusBarHeader"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups;->listeners:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    goto :goto_52

    .line 106
    :cond_2c
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 107
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-nez v1, :cond_37

    goto :goto_52

    .line 108
    :cond_37
    iget-object v1, p0, Llocal/c17/groupedheader/PanelGroups;->subscriptions:Llocal/c17/groupedheader/DualSubscriptions;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Llocal/c17/groupedheader/DualSubscriptions;->start(Landroid/content/Context;)V

    .line 109
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 110
    new-instance v2, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v1}, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda1;-><init>(Llocal/c17/groupedheader/PanelGroups;Ljava/lang/ref/WeakReference;)V

    .line 122
    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups;->listeners:Ljava/util/Map;

    invoke-interface {p0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->invalidate()V

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->postInvalidateOnAnimation()V

    :cond_52
    :goto_52
    return-void
.end method
