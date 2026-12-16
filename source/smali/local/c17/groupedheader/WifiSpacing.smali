.class public final Llocal/c17/groupedheader/WifiSpacing;
.super Ljava/lang/Object;
.source "WifiSpacing.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/c17/groupedheader/WifiSpacing$Host;,
        Llocal/c17/groupedheader/WifiSpacing$Placement;,
        Llocal/c17/groupedheader/WifiSpacing$Padding;,
        Llocal/c17/groupedheader/WifiSpacing$Offset;
    }
.end annotation


# static fields
.field private static final CALLBACK:Ljava/lang/reflect/InvocationHandler;

.field private static final ICON_CONTAINER:Ljava/lang/String; = "com.android.systemui.statusbar.phone.StatusIconContainer"

.field private static final MAIN:Landroid/os/Handler;

.field private static final PANEL_STATUS_ROW:Ljava/lang/String; = "quick_qs_status_icons"

.field private static final PANEL_TRANSITION:Ljava/lang/String; = "com.oplus.systemui.plugins.qs.seamless.SeparateQSFakeStatusController"

.field private static final SYSTEM_UI:Ljava/lang/String; = "com.android.systemui"

.field private static final WIFI_VIEW:Ljava/lang/String; = "com.oplus.systemui.statusbar.phone.signal.widget.OplusModernStatusBarWifiView"

.field private static alignPanel:Z

.field private static final applied:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Llocal/c17/groupedheader/WifiSpacing$Padding;",
            ">;"
        }
    .end annotation
.end field

.field private static carrierText:Ljava/lang/String;

.field private static dualSim:Z

.field private static enabled:Z

.field private static groupedHeader:Z

.field private static volatile headerHooked:Z

.field private static final headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Landroid/view/View$OnAttachStateChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile hooked:Z

.field private static leftDp:F

.field private static volatile matched:I

.field private static final offsets:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Llocal/c17/groupedheader/WifiSpacing$Offset;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile original:Ljava/lang/reflect/Method;

.field private static panelGroups:Llocal/c17/groupedheader/PanelGroups;

.field private static volatile panelMatched:Z

.field private static panelOffsetDp:F

.field private static panelProgress:F

.field private static panelProgressHooked:Z

.field private static released:Z

.field private static rightDp:F

.field private static final tracked:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Landroid/view/View$OnAttachStateChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile transitionHooked:Z

.field private static transitionStrength:F

.field private static final transitions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/ViewGroup;",
            "Landroid/view/ViewTreeObserver$OnPreDrawListener;",
            ">;"
        }
    .end annotation
.end field

.field private static useCarrierName:Z


# direct methods
.method public static synthetic $r8$lambda$4YW3gqdOt9AgB7654hzEHCTg9xc(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    invoke-static {p0, p1, p2}, Llocal/c17/groupedheader/WifiSpacing;->onHook(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 33
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Llocal/c17/groupedheader/WifiSpacing;->MAIN:Landroid/os/Handler;

    .line 34
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Llocal/c17/groupedheader/WifiSpacing;->applied:Ljava/util/Map;

    .line 35
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Llocal/c17/groupedheader/WifiSpacing;->tracked:Ljava/util/Map;

    .line 36
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Llocal/c17/groupedheader/WifiSpacing;->headers:Ljava/util/Map;

    .line 37
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Llocal/c17/groupedheader/WifiSpacing;->offsets:Ljava/util/Map;

    .line 38
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Llocal/c17/groupedheader/WifiSpacing;->transitions:Ljava/util/Map;

    .line 40
    new-instance v0, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda4;-><init>()V

    sput-object v0, Llocal/c17/groupedheader/WifiSpacing;->CALLBACK:Ljava/lang/reflect/InvocationHandler;

    .line 58
    const/high16 v0, 0x7fc00000    # Float.NaN

    sput v0, Llocal/c17/groupedheader/WifiSpacing;->panelProgress:F

    .line 59
    const v0, 0x3f266666    # 0.65f

    sput v0, Llocal/c17/groupedheader/WifiSpacing;->transitionStrength:F

    .line 61
    const-string v0, ""

    sput-object v0, Llocal/c17/groupedheader/WifiSpacing;->carrierText:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;)V
    .registers 1

    .line 20
    invoke-static {p0}, Llocal/c17/groupedheader/WifiSpacing;->apply(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$100(Landroid/view/View;)Landroid/view/View;
    .registers 1

    .line 20
    invoke-static {p0}, Llocal/c17/groupedheader/WifiSpacing;->groupOf(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Landroid/view/View;)V
    .registers 1

    .line 20
    invoke-static {p0}, Llocal/c17/groupedheader/WifiSpacing;->restore(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$300(Landroid/view/View;Landroid/view/View;Z)V
    .registers 3

    .line 20
    invoke-static {p0, p1, p2}, Llocal/c17/groupedheader/WifiSpacing;->adjustHeader(Landroid/view/View;Landroid/view/View;Z)V

    return-void
.end method

.method private static adjustHeader(Landroid/view/View;Landroid/view/View;Z)V
    .registers 8

    .line 393
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 395
    const/4 v1, 0x0

    if-eqz p2, :cond_12

    invoke-static {p0}, Llocal/c17/groupedheader/WifiSpacing;->panelOffsetPx(Landroid/view/View;)I

    move-result v2

    goto :goto_13

    :cond_12
    move v2, v1

    .line 396
    :goto_13
    const-string v3, "batteryRemainingIcon"

    invoke-static {p0, v3}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 397
    if-nez v3, :cond_1d

    move v4, v2

    goto :goto_1e

    :cond_1d
    move v4, v1

    :goto_1e
    invoke-static {p0, v4}, Llocal/c17/groupedheader/WifiSpacing;->shift(Landroid/view/View;I)V

    .line 398
    if-eqz v3, :cond_26

    invoke-static {v3, v2}, Llocal/c17/groupedheader/WifiSpacing;->shift(Landroid/view/View;I)V

    .line 400
    :cond_26
    if-eqz p1, :cond_3c

    .line 401
    if-eqz p2, :cond_33

    const p0, 0x3f8ccccd    # 1.1f

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    goto :goto_34

    :cond_33
    move p0, v1

    .line 402
    :goto_34
    if-nez v3, :cond_37

    goto :goto_38

    :cond_37
    move v1, v2

    :goto_38
    add-int/2addr p0, v1

    invoke-static {p1, p0}, Llocal/c17/groupedheader/WifiSpacing;->shift(Landroid/view/View;I)V

    .line 404
    :cond_3c
    if-eqz p2, :cond_41

    const/4 p0, 0x1

    sput-boolean p0, Llocal/c17/groupedheader/WifiSpacing;->panelMatched:Z

    .line 405
    :cond_41
    return-void
.end method

.method private static apply(Landroid/view/View;)V
    .registers 6

    .line 339
    invoke-static {p0}, Llocal/c17/groupedheader/WifiSpacing;->groupOf(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 340
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_9

    return-void

    .line 341
    :cond_9
    invoke-static {p0}, Llocal/c17/groupedheader/WifiSpacing;->panelRowOf(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 342
    if-eqz v1, :cond_18

    .line 343
    const-string v2, "statusIcons"

    invoke-static {v1, v2}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-static {v1, v2}, Llocal/c17/groupedheader/WifiSpacing;->trackHeader(Landroid/view/View;Landroid/view/View;)V

    .line 345
    :cond_18
    invoke-static {p0, v1}, Llocal/c17/groupedheader/WifiSpacing;->placement(Landroid/view/View;Landroid/view/View;)Llocal/c17/groupedheader/WifiSpacing$Placement;

    move-result-object v1

    .line 346
    sget-boolean v2, Llocal/c17/groupedheader/WifiSpacing;->released:Z

    if-nez v2, :cond_96

    sget-boolean v2, Llocal/c17/groupedheader/WifiSpacing;->enabled:Z

    if-eqz v2, :cond_96

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_96

    sget-object p0, Llocal/c17/groupedheader/WifiSpacing$Placement;->OTHER:Llocal/c17/groupedheader/WifiSpacing$Placement;

    if-eq v1, p0, :cond_96

    sget-object p0, Llocal/c17/groupedheader/WifiSpacing$Placement;->CONTROL_CENTER:Llocal/c17/groupedheader/WifiSpacing$Placement;

    if-ne v1, p0, :cond_37

    sget-boolean p0, Llocal/c17/groupedheader/WifiSpacing;->alignPanel:Z

    if-nez p0, :cond_37

    goto :goto_96

    .line 351
    :cond_37
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 352
    sget v2, Llocal/c17/groupedheader/WifiSpacing;->leftDp:F

    mul-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 353
    sget v3, Llocal/c17/groupedheader/WifiSpacing;->rightDp:F

    mul-float/2addr v3, p0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 354
    sget-object v4, Llocal/c17/groupedheader/WifiSpacing$Placement;->CONTROL_CENTER:Llocal/c17/groupedheader/WifiSpacing$Placement;

    if-ne v1, v4, :cond_5c

    .line 355
    const v1, 0x3f8ccccd    # 1.1f

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-int/2addr v3, p0

    .line 357
    :cond_5c
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->applied:Ljava/util/Map;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Llocal/c17/groupedheader/WifiSpacing$Padding;

    .line 358
    if-eqz p0, :cond_78

    .line 359
    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/WifiSpacing$Padding;->matches(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_75

    iget v1, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->addLeft:I

    if-ne v1, v2, :cond_75

    iget v1, p0, Llocal/c17/groupedheader/WifiSpacing$Padding;->addRight:I

    if-ne v1, v3, :cond_75

    return-void

    .line 360
    :cond_75
    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/WifiSpacing$Padding;->restore(Landroid/view/View;)V

    .line 362
    :cond_78
    if-nez v2, :cond_82

    if-nez v3, :cond_82

    .line 363
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->applied:Ljava/util/Map;

    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    return-void

    .line 366
    :cond_82
    new-instance p0, Llocal/c17/groupedheader/WifiSpacing$Padding;

    invoke-direct {p0, v0, v2, v3}, Llocal/c17/groupedheader/WifiSpacing$Padding;-><init>(Landroid/view/View;II)V

    .line 367
    sget-object v1, Llocal/c17/groupedheader/WifiSpacing;->applied:Ljava/util/Map;

    invoke-interface {v1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/WifiSpacing$Padding;->apply(Landroid/view/View;)V

    .line 369
    sget p0, Llocal/c17/groupedheader/WifiSpacing;->matched:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Llocal/c17/groupedheader/WifiSpacing;->matched:I

    .line 370
    return-void

    .line 348
    :cond_96
    :goto_96
    invoke-static {v0}, Llocal/c17/groupedheader/WifiSpacing;->restore(Landroid/view/View;)V

    .line 349
    return-void
.end method

.method public static declared-synchronized bind(Ljava/lang/ClassLoader;Llocal/c17/groupedheader/WifiSpacing$Host;)Z
    .registers 11

    const-class v0, Llocal/c17/groupedheader/WifiSpacing;

    monitor-enter v0

    .line 66
    :try_start_3
    sget-boolean v1, Llocal/c17/groupedheader/WifiSpacing;->released:Z

    if-nez v1, :cond_9f

    if-nez p0, :cond_b

    goto/16 :goto_9f

    .line 67
    :cond_b
    invoke-static {p1}, Llocal/c17/groupedheader/BridgeVerifier;->verify(Llocal/c17/groupedheader/WifiSpacing$Host;)Z

    move-result v1

    if-nez v1, :cond_1e

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "C17 callback bridge verification failed"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Llocal/c17/groupedheader/CrashGuard;->fault(Ljava/lang/Throwable;)V

    const/4 v1, 0x0

    monitor-exit v0

    return v1

    :cond_1e
    sget-boolean v1, Llocal/c17/groupedheader/WifiSpacing;->hooked:Z
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_a3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_58

    .line 68
    nop

    .line 70
    const/4 v1, 0x0

    :try_start_26
    const-string v4, "com.oplus.systemui.statusbar.phone.signal.widget.OplusModernStatusBarWifiView"

    invoke-static {v4, v3, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    .line 71
    const-string v5, "setVisibleState"

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 72
    const-class v6, Landroid/content/Context;

    const-class v7, Landroid/util/AttributeSet;

    filled-new-array {v6, v7}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    .line 74
    sget-object v6, Llocal/c17/groupedheader/WifiSpacing;->CALLBACK:Ljava/lang/reflect/InvocationHandler;

    invoke-interface {p1, v5, v6}, Llocal/c17/groupedheader/WifiSpacing$Host;->hook(Ljava/lang/reflect/Executable;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Runnable;

    move-result-object v1

    .line 75
    sget-object v5, Llocal/c17/groupedheader/WifiSpacing;->CALLBACK:Ljava/lang/reflect/InvocationHandler;

    invoke-interface {p1, v4, v5}, Llocal/c17/groupedheader/WifiSpacing$Host;->hook(Ljava/lang/reflect/Executable;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Runnable;

    .line 76
    sput-boolean v2, Llocal/c17/groupedheader/WifiSpacing;->hooked:Z
    :try_end_51
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_26 .. :try_end_51} :catch_52
    .catch Ljava/lang/LinkageError; {:try_start_26 .. :try_end_51} :catch_52
    .catch Ljava/lang/RuntimeException; {:try_start_26 .. :try_end_51} :catch_52
    .catchall {:try_start_26 .. :try_end_51} :catchall_a3

    .line 79
    goto :goto_58

    .line 77
    :catch_52
    move-exception v4

    .line 78
    if-eqz v1, :cond_58

    :try_start_55
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 81
    :cond_58
    :goto_58
    sget-boolean v1, Llocal/c17/groupedheader/WifiSpacing;->headerHooked:Z
    :try_end_5a
    .catchall {:try_start_55 .. :try_end_5a} :catchall_a3

    if-nez v1, :cond_86

    .line 83
    :try_start_5c
    const-string v1, "com.android.systemui.statusbar.phone.StatusIconContainer"

    invoke-static {v1, v3, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 84
    const-string v3, "onLayout"

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5, v6, v7, v8}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sget-object v3, Llocal/c17/groupedheader/WifiSpacing;->CALLBACK:Ljava/lang/reflect/InvocationHandler;

    invoke-interface {p1, v1, v3}, Llocal/c17/groupedheader/WifiSpacing$Host;->hook(Ljava/lang/reflect/Executable;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Runnable;

    .line 86
    sput-boolean v2, Llocal/c17/groupedheader/WifiSpacing;->headerHooked:Z
    :try_end_7d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_5c .. :try_end_7d} :catch_7e
    .catch Ljava/lang/LinkageError; {:try_start_5c .. :try_end_7d} :catch_7e
    .catch Ljava/lang/RuntimeException; {:try_start_5c .. :try_end_7d} :catch_7e
    .catchall {:try_start_5c .. :try_end_7d} :catchall_a3

    .line 89
    goto :goto_86

    .line 87
    :catch_7e
    move-exception v1

    .line 88
    :try_start_7f
    const-string v1, "C17WifiSpacing"

    const-string v2, "Control center header not available"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    :cond_86
    :goto_86
    sget-boolean v1, Llocal/c17/groupedheader/WifiSpacing;->transitionHooked:Z

    if-nez v1, :cond_8d

    invoke-static {p0, p1}, Llocal/c17/groupedheader/WifiSpacing;->bindPanelTransition(Ljava/lang/ClassLoader;Llocal/c17/groupedheader/WifiSpacing$Host;)V

    .line 92
    :cond_8d
    sget-boolean v1, Llocal/c17/groupedheader/WifiSpacing;->panelProgressHooked:Z

    if-nez v1, :cond_94

    invoke-static {p0, p1}, Llocal/c17/groupedheader/WifiSpacing;->bindPanelProgress(Ljava/lang/ClassLoader;Llocal/c17/groupedheader/WifiSpacing$Host;)V

    .line 93
    :cond_94
    sget-object v1, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    if-nez v1, :cond_9b

    invoke-static {p0}, Llocal/c17/groupedheader/WifiSpacing;->bindGroupedHeader(Ljava/lang/ClassLoader;)V

    .line 94
    :cond_9b
    sget-boolean p0, Llocal/c17/groupedheader/WifiSpacing;->hooked:Z
    :try_end_9d
    .catchall {:try_start_7f .. :try_end_9d} :catchall_a3

    monitor-exit v0

    return p0

    .line 66
    :cond_9f
    :goto_9f
    :try_start_9f
    sget-boolean p0, Llocal/c17/groupedheader/WifiSpacing;->hooked:Z
    :try_end_a1
    .catchall {:try_start_9f .. :try_end_a1} :catchall_a3

    monitor-exit v0

    return p0

    .line 65
    :catchall_a3
    move-exception p0

    :try_start_a4
    monitor-exit v0
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_a3

    throw p0
.end method

.method private static bindGroupedHeader(Ljava/lang/ClassLoader;)V
    .registers 3

    .line 172
    :try_start_0
    new-instance v0, Llocal/c17/groupedheader/PanelGroups;

    invoke-direct {v0, p0}, Llocal/c17/groupedheader/PanelGroups;-><init>(Ljava/lang/ClassLoader;)V

    sput-object v0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    .line 173
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->groupedHeader:Z

    iput-boolean v0, p0, Llocal/c17/groupedheader/PanelGroups;->enabled:Z

    .line 174
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    sget v0, Llocal/c17/groupedheader/WifiSpacing;->transitionStrength:F

    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/PanelGroups;->setTransitionStrength(F)V

    .line 175
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->useCarrierName:Z

    sget-object v1, Llocal/c17/groupedheader/WifiSpacing;->carrierText:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Llocal/c17/groupedheader/PanelGroups;->setCarrier(ZLjava/lang/String;)V

    .line 176
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->dualSim:Z

    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/PanelGroups;->setDual(Z)V
    :try_end_24
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_24} :catch_25
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_24} :catch_25
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_24} :catch_25

    .line 179
    goto :goto_2d

    .line 177
    :catch_25
    move-exception p0

    .line 178
    const-string v0, "C17WifiSpacing"

    const-string v1, "Grouped header not available"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 180
    :goto_2d
    return-void
.end method

.method private static bindPanelProgress(Ljava/lang/ClassLoader;Llocal/c17/groupedheader/WifiSpacing$Host;)V
    .registers 4

    .line 208
    :try_start_0
    const-string v0, "com.oplus.systemui.plugins.qs.seamless.SeparateQSFakeStatusController"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 209
    const-string v0, "updateRightArea"

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 210
    new-instance v0, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda8;-><init>()V

    invoke-interface {p1, p0, v0}, Llocal/c17/groupedheader/WifiSpacing$Host;->hook(Ljava/lang/reflect/Executable;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Runnable;

    .line 216
    const/4 p0, 0x1

    sput-boolean p0, Llocal/c17/groupedheader/WifiSpacing;->panelProgressHooked:Z
    :try_end_1e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_1e} :catch_1f
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_1e} :catch_1f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1e} :catch_1f

    .line 219
    goto :goto_20

    .line 217
    :catch_1f
    move-exception p0

    .line 220
    :goto_20
    return-void
.end method

.method private static bindPanelTransition(Ljava/lang/ClassLoader;Llocal/c17/groupedheader/WifiSpacing$Host;)V
    .registers 6

    .line 184
    :try_start_0
    const-string v0, "com.oplus.systemui.plugins.qs.seamless.SeparateQSFakeStatusController"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 185
    const-string v0, "fakeStatusIconContainer"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 186
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 187
    const-string v3, "onViewAttached"

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {p0, v3, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 188
    new-instance v1, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda0;-><init>(Ljava/lang/reflect/Field;)V

    invoke-interface {p1, p0, v1}, Llocal/c17/groupedheader/WifiSpacing$Host;->hook(Ljava/lang/reflect/Executable;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Runnable;

    .line 200
    sput-boolean v2, Llocal/c17/groupedheader/WifiSpacing;->transitionHooked:Z
    :try_end_23
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_23} :catch_24
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_23} :catch_24
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_23} :catch_24

    .line 203
    goto :goto_2c

    .line 201
    :catch_24
    move-exception p0

    .line 202
    const-string p0, "C17WifiSpacing"

    const-string p1, "Control center transition not available"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    :goto_2c
    return-void
.end method

.method private static bounded(DF)F
    .registers 5

    .line 461
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_13

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    double-to-float p2, p0

    :cond_13
    return p2
.end method

.method public static configureHeaderButtons(ZZIIII)V
    .registers 6

    invoke-static/range {p0 .. p5}, Llocal/c17/groupedheader/PanelGroups;->setHeaderButtons(ZZIIII)V

    return-void
.end method

.method public static diagnostics()Ljava/lang/String;
    .registers 1

    invoke-static {}, Llocal/c17/groupedheader/HeaderDiagnostics;->status()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 307
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    const-string v2, "com.android.systemui"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 308
    if-eqz p1, :cond_13

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    goto :goto_14

    :cond_13
    const/4 p0, 0x0

    :goto_14
    return-object p0
.end method

.method private static groupOf(Landroid/view/View;)Landroid/view/View;
    .registers 2

    .line 303
    const-string v0, "wifi_group"

    invoke-static {p0, v0}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static guardFault()Z
    .registers 1

    invoke-static {}, Llocal/c17/groupedheader/CrashGuard;->failed()Z

    move-result v0

    return v0
.end method

.method private static guardedOriginal$lambda$update$6(ZZZZZLjava/lang/String;ZDDDD)V
    .registers 16

    .line 426
    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->released:Z

    if-eqz v0, :cond_5

    return-void

    .line 427
    :cond_5
    sput-boolean p0, Llocal/c17/groupedheader/WifiSpacing;->enabled:Z

    .line 428
    sput-boolean p1, Llocal/c17/groupedheader/WifiSpacing;->alignPanel:Z

    .line 429
    sget-boolean p0, Llocal/c17/groupedheader/WifiSpacing;->groupedHeader:Z

    if-eq p0, p2, :cond_11

    const/high16 p0, 0x7fc00000    # Float.NaN

    sput p0, Llocal/c17/groupedheader/WifiSpacing;->panelProgress:F

    .line 430
    :cond_11
    sput-boolean p2, Llocal/c17/groupedheader/WifiSpacing;->groupedHeader:Z

    .line 431
    sput-boolean p3, Llocal/c17/groupedheader/WifiSpacing;->dualSim:Z

    .line 432
    sput-boolean p4, Llocal/c17/groupedheader/WifiSpacing;->useCarrierName:Z

    .line 433
    sput-object p5, Llocal/c17/groupedheader/WifiSpacing;->carrierText:Ljava/lang/String;

    .line 434
    if-eqz p6, :cond_36

    .line 435
    invoke-static {p7, p8}, Ljava/lang/Double;->isFinite(D)Z

    move-result p0

    if-eqz p0, :cond_32

    const-wide/high16 p0, 0x4059000000000000L    # 100.0

    invoke-static {p0, p1, p7, p8}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    const-wide/16 p6, 0x0

    invoke-static {p6, p7, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    double-to-float p0, p0

    const/high16 p1, 0x42c80000    # 100.0f

    div-float/2addr p0, p1

    goto :goto_37

    .line 436
    :cond_32
    const p0, 0x3f266666    # 0.65f

    goto :goto_37

    .line 437
    :cond_36
    const/4 p0, 0x0

    :goto_37
    sput p0, Llocal/c17/groupedheader/WifiSpacing;->transitionStrength:F

    .line 438
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    if-eqz p0, :cond_5b

    .line 439
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    iput-boolean p2, p0, Llocal/c17/groupedheader/PanelGroups;->enabled:Z

    .line 440
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    invoke-virtual {p0, p4, p5}, Llocal/c17/groupedheader/PanelGroups;->setCarrier(ZLjava/lang/String;)V

    .line 441
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    sget p1, Llocal/c17/groupedheader/WifiSpacing;->transitionStrength:F

    invoke-virtual {p0, p1}, Llocal/c17/groupedheader/PanelGroups;->setTransitionStrength(F)V

    .line 442
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    sget-boolean p1, Llocal/c17/groupedheader/WifiSpacing;->dualSim:Z

    invoke-virtual {p0, p1}, Llocal/c17/groupedheader/PanelGroups;->setDual(Z)V

    .line 443
    if-nez p2, :cond_5b

    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    invoke-virtual {p0}, Llocal/c17/groupedheader/PanelGroups;->restore()V

    .line 445
    :cond_5b
    const p0, 0x40266666    # 2.6f

    invoke-static {p9, p10, p0}, Llocal/c17/groupedheader/WifiSpacing;->bounded(DF)F

    move-result p0

    sput p0, Llocal/c17/groupedheader/WifiSpacing;->leftDp:F

    .line 446
    const p0, 0x3f666666    # 0.9f

    invoke-static {p11, p12, p0}, Llocal/c17/groupedheader/WifiSpacing;->bounded(DF)F

    move-result p0

    sput p0, Llocal/c17/groupedheader/WifiSpacing;->rightDp:F

    .line 447
    const/high16 p0, 0x40000000    # 2.0f

    invoke-static {p13, p14, p0}, Llocal/c17/groupedheader/WifiSpacing;->bounded(DF)F

    move-result p0

    sput p0, Llocal/c17/groupedheader/WifiSpacing;->panelOffsetDp:F

    .line 448
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->tracked:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    const/4 p1, 0x0

    new-array p2, p1, [Landroid/view/View;

    invoke-interface {p0, p2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/view/View;

    array-length p2, p0

    move p3, p1

    :goto_86
    if-ge p3, p2, :cond_92

    aget-object p4, p0, p3

    .line 449
    if-eqz p4, :cond_8f

    invoke-static {p4}, Llocal/c17/groupedheader/WifiSpacing;->apply(Landroid/view/View;)V

    .line 448
    :cond_8f
    add-int/lit8 p3, p3, 0x1

    goto :goto_86

    .line 451
    :cond_92
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing;->headers:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    new-array p2, p1, [Landroid/view/View;

    invoke-interface {p0, p2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/view/View;

    array-length p2, p0

    :goto_a1
    if-ge p1, p2, :cond_ca

    aget-object p3, p0, p1

    .line 452
    if-eqz p3, :cond_c7

    invoke-virtual {p3}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p4

    if-eqz p4, :cond_c7

    .line 453
    sget-object p4, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    if-eqz p4, :cond_bc

    sget-object p4, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    iget-boolean p4, p4, Llocal/c17/groupedheader/PanelGroups;->enabled:Z

    if-eqz p4, :cond_bc

    sget-object p4, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    invoke-virtual {p4, p3}, Llocal/c17/groupedheader/PanelGroups;->watch(Landroid/view/View;)V

    .line 454
    :cond_bc
    const-string p4, "statusIcons"

    invoke-static {p3, p4}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p4

    sget-boolean p5, Llocal/c17/groupedheader/WifiSpacing;->alignPanel:Z

    invoke-static {p3, p4, p5}, Llocal/c17/groupedheader/WifiSpacing;->adjustHeader(Landroid/view/View;Landroid/view/View;Z)V

    .line 451
    :cond_c7
    add-int/lit8 p1, p1, 0x1

    goto :goto_a1

    .line 457
    :cond_ca
    return-void
.end method

.method private static guardedOriginal$lambda$watchTransition$5(Ljava/lang/ref/WeakReference;[I)Z
    .registers 6

    .line 233
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    .line 234
    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->released:Z

    const/4 v1, 0x1

    if-nez v0, :cond_58

    if-eqz p0, :cond_58

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-eq v0, v1, :cond_14

    goto :goto_58

    .line 235
    :cond_14
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 236
    sget-boolean v3, Llocal/c17/groupedheader/WifiSpacing;->alignPanel:Z

    if-eqz v3, :cond_54

    invoke-virtual {p0}, Landroid/view/ViewGroup;->isShown()Z

    move-result v3

    if-nez v3, :cond_24

    goto :goto_54

    .line 243
    :cond_24
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    .line 244
    aget p1, p1, v1

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr p1, p0

    .line 245
    const/high16 p0, 0x41900000    # 18.0f

    sub-float/2addr p1, p0

    const/high16 p0, 0x42900000    # 72.0f

    div-float/2addr p1, p0

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 246
    invoke-static {v2}, Llocal/c17/groupedheader/WifiSpacing;->panelOffsetPx(Landroid/view/View;)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v2, p0}, Llocal/c17/groupedheader/WifiSpacing;->shift(Landroid/view/View;I)V

    .line 247
    return v1

    .line 237
    :cond_54
    :goto_54
    invoke-static {v2, v0}, Llocal/c17/groupedheader/WifiSpacing;->shift(Landroid/view/View;I)V

    .line 238
    return v1

    .line 234
    :cond_58
    :goto_58
    return v1
.end method

.method static synthetic lambda$bindPanelProgress$4(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 211
    :try_start_0
    sget-boolean p0, Llocal/c17/groupedheader/WifiSpacing;->groupedHeader:Z

    if-eqz p0, :cond_1d

    sget-boolean p0, Llocal/c17/groupedheader/WifiSpacing;->released:Z

    if-nez p0, :cond_1d

    .line 212
    const/4 p0, 0x1

    aget-object p0, p2, p0

    check-cast p0, [Ljava/lang/Object;

    const/4 p1, 0x0

    aget-object p0, p0, p1

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    sput p0, Llocal/c17/groupedheader/WifiSpacing;->panelProgress:F
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_18} :catch_19
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_18} :catch_19
    .catch Ljava/lang/AssertionError; {:try_start_0 .. :try_end_18} :catch_19

    .line 214
    goto :goto_1d

    :catch_19
    move-exception p0

    invoke-static {p0}, Llocal/c17/groupedheader/CrashGuard;->fault(Ljava/lang/Throwable;)V

    :cond_1d
    :goto_1d
    invoke-static {p2}, Llocal/c17/groupedheader/WifiSpacing;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$bindPanelTransition$3(Ljava/lang/reflect/Field;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 189
    invoke-static {p3}, Llocal/c17/groupedheader/WifiSpacing;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 190
    sget-boolean p2, Llocal/c17/groupedheader/WifiSpacing;->released:Z

    if-nez p2, :cond_2b

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-ne p2, v0, :cond_2b

    .line 192
    const/4 p2, 0x0

    :try_start_13
    aget-object p2, p3, p2

    invoke-virtual {p0, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 193
    instance-of p2, p0, Landroid/view/ViewGroup;

    if-eqz p2, :cond_22

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Llocal/c17/groupedheader/WifiSpacing;->watchTransition(Landroid/view/ViewGroup;)V
    :try_end_22
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_13 .. :try_end_22} :catch_23
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_22} :catch_23
    .catch Ljava/lang/LinkageError; {:try_start_13 .. :try_end_22} :catch_23
    .catch Ljava/lang/AssertionError; {:try_start_13 .. :try_end_22} :catch_23

    .line 196
    :cond_22
    goto :goto_2b

    .line 194
    :catch_23
    move-exception p0

    .line 195
    const-string p2, "C17WifiSpacing"

    const-string p3, "Could not watch open transition"

    invoke-static {p2, p3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 198
    :cond_2b
    :goto_2b
    return-object p1
.end method

.method static synthetic lambda$release$7()V
    .registers 4

    .line 482
    const/4 v0, 0x1

    sput-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->released:Z

    .line 483
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    if-eqz v0, :cond_c

    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    invoke-virtual {v0}, Llocal/c17/groupedheader/PanelGroups;->release()V

    .line 484
    :cond_c
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->tracked:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 485
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_37

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v2, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 486
    :cond_37
    goto :goto_16

    .line 487
    :cond_38
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->tracked:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 488
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->applied:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Landroid/view/View;

    invoke-interface {v0, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/view/View;

    array-length v2, v0

    :goto_4d
    if-ge v1, v2, :cond_57

    aget-object v3, v0, v1

    invoke-static {v3}, Llocal/c17/groupedheader/WifiSpacing;->restore(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4d

    .line 489
    :cond_57
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->headers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_61
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_83

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 490
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_82

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v2, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 491
    :cond_82
    goto :goto_61

    .line 492
    :cond_83
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->headers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 494
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->transitions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_92
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_bf

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 495
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_a5

    goto :goto_92

    .line 496
    :cond_a5
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    .line 497
    invoke-virtual {v2}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v3

    if-eqz v3, :cond_be

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v2, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 498
    :cond_be
    goto :goto_92

    .line 499
    :cond_bf
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->transitions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 500
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->offsets:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_ce
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 501
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_ef

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llocal/c17/groupedheader/WifiSpacing$Offset;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v2, v1}, Llocal/c17/groupedheader/WifiSpacing$Offset;->restore(Landroid/view/View;)V

    .line 502
    :cond_ef
    goto :goto_ce

    .line 503
    :cond_f0
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->offsets:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 504
    return-void
.end method

.method static synthetic lambda$update$6(ZZZZZLjava/lang/String;ZDDDD)V
    .registers 16

    :try_start_0
    invoke-static/range {p0 .. p14}, Llocal/c17/groupedheader/WifiSpacing;->guardedOriginal$lambda$update$6(ZZZZZLjava/lang/String;ZDDDD)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_3} :catch_4
    .catch Ljava/lang/AssertionError; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    invoke-static {v0}, Llocal/c17/groupedheader/CrashGuard;->fault(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$watchTransition$5(Ljava/lang/ref/WeakReference;[I)Z
    .registers 3

    :try_start_0
    invoke-static {p0, p1}, Llocal/c17/groupedheader/WifiSpacing;->guardedOriginal$lambda$watchTransition$5(Ljava/lang/ref/WeakReference;[I)Z
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_5
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_3} :catch_5
    .catch Ljava/lang/AssertionError; {:try_start_0 .. :try_end_3} :catch_5

    move-result v0

    return v0

    :catch_5
    move-exception v0

    invoke-static {v0}, Llocal/c17/groupedheader/CrashGuard;->fault(Ljava/lang/Throwable;)V

    const/4 v0, 0x1

    return v0
.end method

.method private static onHook(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 270
    const/4 p1, 0x0

    aget-object v0, p2, p1

    if-eqz v0, :cond_7

    aget-object p0, p2, p1

    .line 271
    :cond_7
    const/4 v0, 0x1

    aget-object v1, p2, v0

    check-cast v1, [Ljava/lang/Object;

    array-length v1, v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_11

    move p1, v0

    .line 272
    :cond_11
    invoke-static {p2}, Llocal/c17/groupedheader/WifiSpacing;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 273
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_40

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_40

    .line 275
    :try_start_23
    check-cast p0, Landroid/view/View;

    .line 276
    if-eqz p1, :cond_31

    .line 277
    invoke-static {p0}, Llocal/c17/groupedheader/WifiSpacing;->panelRowOf(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    .line 278
    if-eqz p1, :cond_30

    invoke-static {p1, p0}, Llocal/c17/groupedheader/WifiSpacing;->trackHeader(Landroid/view/View;Landroid/view/View;)V

    .line 279
    :cond_30
    goto :goto_34

    .line 280
    :cond_31
    invoke-static {p0}, Llocal/c17/groupedheader/WifiSpacing;->track(Landroid/view/View;)V
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_34} :catch_35
    .catch Ljava/lang/LinkageError; {:try_start_23 .. :try_end_34} :catch_35
    .catch Ljava/lang/AssertionError; {:try_start_23 .. :try_end_34} :catch_35

    .line 284
    :goto_34
    goto :goto_40

    .line 282
    :catch_35
    move-exception p0

    invoke-static {p0}, Llocal/c17/groupedheader/CrashGuard;->fault(Ljava/lang/Throwable;)V

    .line 283
    const-string p1, "C17WifiSpacing"

    const-string v0, "Could not adjust this view"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 286
    :cond_40
    :goto_40
    return-object p2
.end method

.method private static panelOffsetPx(Landroid/view/View;)I
    .registers 2

    .line 408
    sget v0, Llocal/c17/groupedheader/WifiSpacing;->panelOffsetDp:F

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static panelProgress()F
    .registers 1

    .line 223
    sget v0, Llocal/c17/groupedheader/WifiSpacing;->panelProgress:F

    return v0
.end method

.method private static panelRowOf(Landroid/view/View;)Landroid/view/View;
    .registers 5

    .line 314
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    const-string v2, "com.android.systemui"

    const-string v3, "quick_qs_status_icons"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 315
    const/4 v1, 0x0

    if-nez v0, :cond_12

    return-object v1

    .line 316
    :cond_12
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_27

    .line 317
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 318
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v2

    if-ne v2, v0, :cond_12

    return-object p0

    .line 320
    :cond_27
    return-object v1
.end method

.method private static placement(Landroid/view/View;Landroid/view/View;)Llocal/c17/groupedheader/WifiSpacing$Placement;
    .registers 6

    .line 324
    if-eqz p1, :cond_5

    sget-object p0, Llocal/c17/groupedheader/WifiSpacing$Placement;->CONTROL_CENTER:Llocal/c17/groupedheader/WifiSpacing$Placement;

    return-object p0

    .line 325
    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 326
    const-string v0, "status_bar_contents"

    const-string v1, "id"

    const-string v2, "com.android.systemui"

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 327
    const-string v3, "status_bar_content_container"

    invoke-virtual {p1, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 328
    :goto_19
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_37

    .line 329
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 330
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    .line 331
    if-eqz v0, :cond_2f

    if-eq v1, v0, :cond_33

    :cond_2f
    if-eqz p1, :cond_36

    if-ne v1, p1, :cond_36

    .line 332
    :cond_33
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing$Placement;->STATUS_BAR:Llocal/c17/groupedheader/WifiSpacing$Placement;

    return-object p0

    .line 334
    :cond_36
    goto :goto_19

    .line 335
    :cond_37
    sget-object p0, Llocal/c17/groupedheader/WifiSpacing$Placement;->OTHER:Llocal/c17/groupedheader/WifiSpacing$Placement;

    return-object p0
.end method

.method private static proceed([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    invoke-static {p0}, Llocal/c17/groupedheader/CompatBridge;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static release()V
    .registers 2

    .line 481
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->MAIN:Landroid/os/Handler;

    new-instance v1, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 505
    return-void
.end method

.method private static restore(Landroid/view/View;)V
    .registers 2

    .line 465
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->applied:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llocal/c17/groupedheader/WifiSpacing$Padding;

    .line 466
    if-eqz v0, :cond_d

    invoke-virtual {v0, p0}, Llocal/c17/groupedheader/WifiSpacing$Padding;->restore(Landroid/view/View;)V

    .line 467
    :cond_d
    return-void
.end method

.method public static setHeaderInset(D)V
    .registers 2

    invoke-static {p0, p1}, Llocal/c17/groupedheader/PanelGroups;->setHeaderInset(D)V

    return-void
.end method

.method public static setControlLayout(FFFFFFFFF)V
    .registers 9

    invoke-static/range {p0 .. p8}, Llocal/c17/groupedheader/PanelGroups;->setControlLayout(FFFFFFFFF)V

    return-void
.end method

.method public static setGroupTransform(FF)V
    .registers 2

    invoke-static {p0, p1}, Llocal/c17/groupedheader/PanelGroups;->setGroupTransform(FF)V

    return-void
.end method

.method public static setSlotLabels(Ljava/lang/String;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Llocal/c17/groupedheader/PanelGroups;->setSlotLabels(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setBatteryHost(Z)V
    .registers 1

    invoke-static {p0}, Llocal/c17/groupedheader/PanelGroups;->setBatteryHost(Z)V

    return-void
.end method

.method public static setIconOptions(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Llocal/c17/groupedheader/HeaderIconOptions;->setHidden(Ljava/lang/String;)V

    return-void
.end method

.method public static setCrashGuard(Z)V
    .registers 1

    invoke-static {p0}, Llocal/c17/groupedheader/CrashGuard;->setEnabled(Z)V

    return-void
.end method

.method public static setRightAction(Z)V
    .registers 1

    invoke-static {p0}, Llocal/c17/groupedheader/HeaderButtons;->setSettingsAction(Z)V

    return-void
.end method

.method public static setSlotCarriers(ZLjava/lang/String;ZLjava/lang/String;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Llocal/c17/groupedheader/PanelGroups;->setSlotCarriers(ZLjava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method private static shift(Landroid/view/View;I)V
    .registers 4

    .line 412
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->offsets:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llocal/c17/groupedheader/WifiSpacing$Offset;

    .line 413
    if-eqz v0, :cond_15

    iget v1, v0, Llocal/c17/groupedheader/WifiSpacing$Offset;->delta:I

    if-ne v1, p1, :cond_15

    invoke-virtual {v0, p0}, Llocal/c17/groupedheader/WifiSpacing$Offset;->matches(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_15

    return-void

    .line 414
    :cond_15
    sget-object v1, Llocal/c17/groupedheader/WifiSpacing;->offsets:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    if-eqz v0, :cond_1f

    invoke-virtual {v0, p0}, Llocal/c17/groupedheader/WifiSpacing$Offset;->restore(Landroid/view/View;)V

    .line 416
    :cond_1f
    if-nez p1, :cond_22

    return-void

    .line 417
    :cond_22
    new-instance v0, Llocal/c17/groupedheader/WifiSpacing$Offset;

    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result v1

    invoke-direct {v0, v1, p1}, Llocal/c17/groupedheader/WifiSpacing$Offset;-><init>(FI)V

    .line 418
    sget-object p1, Llocal/c17/groupedheader/WifiSpacing;->offsets:Ljava/util/Map;

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 419
    iget p1, v0, Llocal/c17/groupedheader/WifiSpacing$Offset;->base:F

    iget v0, v0, Llocal/c17/groupedheader/WifiSpacing$Offset;->delta:I

    int-to-float v0, v0

    add-float/2addr p1, v0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationX(F)V

    .line 420
    return-void
.end method

.method public static status()Ljava/lang/String;
    .registers 1

    .line 470
    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->hooked:Z

    if-nez v0, :cond_7

    const-string v0, "\u5f53\u524d\u7248\u672c\u7684 Wi-Fi \u89c6\u56fe\u672a\u8bc6\u522b"

    return-object v0

    .line 471
    :cond_7
    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->groupedHeader:Z

    if-eqz v0, :cond_18

    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    if-eqz v0, :cond_18

    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    iget-boolean v0, v0, Llocal/c17/groupedheader/PanelGroups;->panelRecognized:Z

    if-eqz v0, :cond_18

    .line 472
    const-string v0, "\u9876\u90e8\u53cc\u7ec4\u5e03\u5c40\u5df2\u7ed8\u5236"

    return-object v0

    .line 474
    :cond_18
    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->panelMatched:Z

    if-eqz v0, :cond_23

    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->transitionHooked:Z

    if-eqz v0, :cond_23

    const-string v0, "\u5df2\u8bc6\u522b\u72b6\u6001\u680f\u3001\u63a7\u5236\u4e2d\u5fc3\u4e0e\u5c55\u5f00\u52a8\u753b"

    return-object v0

    .line 475
    :cond_23
    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->panelMatched:Z

    if-eqz v0, :cond_2a

    const-string v0, "\u5df2\u8bc6\u522b\u72b6\u6001\u680f\u548c\u63a7\u5236\u4e2d\u5fc3"

    return-object v0

    .line 476
    :cond_2a
    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->headerHooked:Z

    if-nez v0, :cond_31

    const-string v0, "\u5f53\u524d\u7248\u672c\u7684\u63a7\u5236\u4e2d\u5fc3\u89c6\u56fe\u672a\u8bc6\u522b"

    return-object v0

    .line 477
    :cond_31
    sget v0, Llocal/c17/groupedheader/WifiSpacing;->matched:I

    if-lez v0, :cond_38

    const-string v0, "\u5df2\u8bc6\u522b\u72b6\u6001\u680f\uff0c\u7b49\u5f85\u63a7\u5236\u4e2d\u5fc3"

    goto :goto_3a

    :cond_38
    const-string v0, "\u7b49\u5f85\u72b6\u6001\u680f\u548c\u63a7\u5236\u4e2d\u5fc3\u89c6\u56fe"

    :goto_3a
    return-object v0
.end method

.method public static stopForGuard()Z
    .registers 1

    invoke-static {}, Llocal/c17/groupedheader/CrashGuard;->stop()Z

    move-result v0

    return v0
.end method

.method private static track(Landroid/view/View;)V
    .registers 3

    .line 290
    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->released:Z

    if-eqz v0, :cond_5

    return-void

    .line 291
    :cond_5
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->tracked:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 292
    new-instance v0, Llocal/c17/groupedheader/WifiSpacing$1;

    invoke-direct {v0}, Llocal/c17/groupedheader/WifiSpacing$1;-><init>()V

    .line 296
    sget-object v1, Llocal/c17/groupedheader/WifiSpacing;->tracked:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    invoke-virtual {p0, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 299
    :cond_1a
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-static {p0}, Llocal/c17/groupedheader/WifiSpacing;->apply(Landroid/view/View;)V

    .line 300
    :cond_23
    return-void
.end method

.method private static trackHeader(Landroid/view/View;Landroid/view/View;)V
    .registers 4

    .line 373
    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->released:Z

    if-nez v0, :cond_48

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_48

    .line 374
    :cond_b
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->headers:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    .line 375
    new-instance v0, Llocal/c17/groupedheader/WifiSpacing$2;

    invoke-direct {v0}, Llocal/c17/groupedheader/WifiSpacing$2;-><init>()V

    .line 381
    sget-object v1, Llocal/c17/groupedheader/WifiSpacing;->headers:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    invoke-virtual {p0, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 384
    :cond_20
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    const-string v1, "qs_fake_statusicon_container"

    invoke-static {v0, v1}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 385
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_39

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_39

    .line 386
    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0}, Llocal/c17/groupedheader/WifiSpacing;->watchTransition(Landroid/view/ViewGroup;)V

    .line 388
    :cond_39
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    if-eqz v0, :cond_42

    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->panelGroups:Llocal/c17/groupedheader/PanelGroups;

    invoke-virtual {v0, p0}, Llocal/c17/groupedheader/PanelGroups;->watch(Landroid/view/View;)V

    .line 389
    :cond_42
    sget-boolean v0, Llocal/c17/groupedheader/WifiSpacing;->alignPanel:Z

    invoke-static {p0, p1, v0}, Llocal/c17/groupedheader/WifiSpacing;->adjustHeader(Landroid/view/View;Landroid/view/View;Z)V

    .line 390
    return-void

    .line 373
    :cond_48
    :goto_48
    return-void
.end method

.method public static update(ZDDZDZZLjava/lang/String;ZDZ)V
    .registers 32

    .line 425
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->MAIN:Landroid/os/Handler;

    new-instance v1, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda5;

    move/from16 v2, p0

    move-wide/from16 v11, p1

    move-wide/from16 v13, p3

    move/from16 v3, p5

    move-wide/from16 v15, p6

    move/from16 v4, p8

    move/from16 v6, p9

    move-object/from16 v7, p10

    move/from16 v8, p11

    move-wide/from16 v9, p12

    move/from16 v5, p14

    invoke-direct/range {v1 .. v16}, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda5;-><init>(ZZZZZLjava/lang/String;ZDDDD)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 458
    return-void
.end method

.method private static watchTransition(Landroid/view/ViewGroup;)V
    .registers 5

    .line 227
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->transitions:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 228
    :cond_9
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 229
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-nez v1, :cond_14

    return-void

    .line 230
    :cond_14
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 231
    const/4 v2, 0x2

    new-array v2, v2, [I

    .line 232
    new-instance v3, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1, v2}, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda2;-><init>(Ljava/lang/ref/WeakReference;[I)V

    .line 249
    invoke-virtual {v0, v3}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 250
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing;->transitions:Ljava/util/Map;

    invoke-interface {v0, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    return-void
.end method
