.class final Llocal/c17/groupedheader/HeaderButtons;
.super Ljava/lang/Object;
.source "HeaderButtons.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/c17/groupedheader/HeaderButtons$Options;,
        Llocal/c17/groupedheader/HeaderButtons$Circle;
    }
.end annotation


# static fields
.field private static final POWER_PERMISSION:Ljava/lang/String; = "android.permission.INTERNAL_SYSTEM_WINDOW"

.field private static final TAG:Ljava/lang/String; = "C17HeaderButtons"

.field private static volatile options:Llocal/c17/groupedheader/HeaderButtons$Options;

.field private static volatile settingsAction:Z


# instance fields
.field private activeHeader:Landroid/view/View;

.field private final attachment:Landroid/view/View$OnAttachStateChangeListener;

.field private body:Landroid/widget/FrameLayout;

.field private checkedPower:Z

.field private edit:Llocal/c17/groupedheader/HeaderButtons$Circle;

.field private editTarget:Landroid/view/View;

.field private final hidden:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final matrix:Landroid/graphics/Matrix;

.field private power:Llocal/c17/groupedheader/HeaderButtons$Circle;

.field private powerFailed:Z

.field private settingsTarget:Landroid/view/View;

.field private showMenu:Ljava/lang/reflect/Method;

.field private final vectors:[F

.field private window:Ljava/lang/Object;

.field private final xy:[I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 26
    new-instance v0, Llocal/c17/groupedheader/HeaderButtons$Options;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Llocal/c17/groupedheader/HeaderButtons$Options;-><init>(ZZIIII)V

    sput-object v0, Llocal/c17/groupedheader/HeaderButtons;->options:Llocal/c17/groupedheader/HeaderButtons$Options;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/HeaderButtons;->hidden:Ljava/util/Map;

    const/4 v0, 0x2

    .line 28
    new-array v0, v0, [I

    iput-object v0, p0, Llocal/c17/groupedheader/HeaderButtons;->xy:[I

    .line 29
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Llocal/c17/groupedheader/HeaderButtons;->matrix:Landroid/graphics/Matrix;

    const/4 v0, 0x4

    .line 30
    new-array v0, v0, [F

    iput-object v0, p0, Llocal/c17/groupedheader/HeaderButtons;->vectors:[F

    .line 32
    new-instance v0, Llocal/c17/groupedheader/HeaderButtons$1;

    invoke-direct {v0, p0}, Llocal/c17/groupedheader/HeaderButtons$1;-><init>(Llocal/c17/groupedheader/HeaderButtons;)V

    iput-object v0, p0, Llocal/c17/groupedheader/HeaderButtons;->attachment:Landroid/view/View$OnAttachStateChangeListener;

    return-void
.end method

.method private static add(Landroid/view/View;Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_8

    .line 131
    :cond_4
    invoke-static {p0, p1}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    :goto_8
    if-eqz p0, :cond_d

    .line 132
    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_d
    return-void
.end method

.method private canOpenPower(Landroid/content/Context;)Z
    .registers 6

    .line 214
    iget-boolean v0, p0, Llocal/c17/groupedheader/HeaderButtons;->checkedPower:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_14

    iget-boolean p1, p0, Llocal/c17/groupedheader/HeaderButtons;->powerFailed:Z

    if-nez p1, :cond_13

    iget-object p1, p0, Llocal/c17/groupedheader/HeaderButtons;->showMenu:Ljava/lang/reflect/Method;

    if-eqz p1, :cond_13

    iget-object p0, p0, Llocal/c17/groupedheader/HeaderButtons;->window:Ljava/lang/Object;

    if-eqz p0, :cond_13

    return v1

    :cond_13
    return v2

    .line 215
    :cond_14
    iput-boolean v1, p0, Llocal/c17/groupedheader/HeaderButtons;->checkedPower:Z

    .line 217
    :try_start_16
    const-string v0, "android.permission.INTERNAL_SYSTEM_WINDOW"

    invoke-virtual {p1, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_1f

    return v2

    .line 218
    :cond_1f
    const-string p1, "android.view.WindowManagerGlobal"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 219
    const-string v0, "getWindowManagerService"

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Llocal/c17/groupedheader/HeaderButtons;->window:Ljava/lang/Object;

    .line 220
    const-string p1, "android.view.IWindowManager"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v0, "showGlobalActions"

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Llocal/c17/groupedheader/HeaderButtons;->showMenu:Ljava/lang/reflect/Method;
    :try_end_46
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_16 .. :try_end_46} :catch_47
    .catch Ljava/lang/LinkageError; {:try_start_16 .. :try_end_46} :catch_47
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_46} :catch_47

    goto :goto_4f

    :catch_47
    move-exception p1

    .line 222
    const-string v0, "C17HeaderButtons"

    const-string v3, "No supported system power-menu action"

    invoke-static {v0, v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 224
    :goto_4f
    iget-object p1, p0, Llocal/c17/groupedheader/HeaderButtons;->window:Ljava/lang/Object;

    if-eqz p1, :cond_58

    iget-object p0, p0, Llocal/c17/groupedheader/HeaderButtons;->showMenu:Ljava/lang/reflect/Method;

    if-eqz p0, :cond_58

    goto :goto_59

    :cond_58
    move v1, v2

    :goto_59
    return v1
.end method

.method private static canOpenSettings(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x0

    .line 210
    :try_start_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p0
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_10} :catch_14

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :catch_14
    :cond_14
    return v0
.end method

.method static configure(ZZIIII)V
    .registers 13

    .line 48
    new-instance v0, Llocal/c17/groupedheader/HeaderButtons$Options;

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Llocal/c17/groupedheader/HeaderButtons$Options;-><init>(ZZIIII)V

    sput-object v0, Llocal/c17/groupedheader/HeaderButtons;->options:Llocal/c17/groupedheader/HeaderButtons$Options;

    return-void
.end method

.method private findHost(Landroid/view/View;IIIIIII)Landroid/widget/FrameLayout;
    .registers 16

    const/4 v0, 0x0

    move-object v1, v0

    :goto_2
    if-eqz p1, :cond_5a

    .line 139
    instance-of v2, p1, Landroid/widget/FrameLayout;

    if-eqz v2, :cond_49

    instance-of v2, p1, Landroid/widget/ScrollView;

    if-nez v2, :cond_49

    .line 140
    iget-object v2, p0, Llocal/c17/groupedheader/HeaderButtons;->xy:[I

    invoke-virtual {p1, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 141
    iget-object v2, p0, Llocal/c17/groupedheader/HeaderButtons;->xy:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v2, v4

    .line 142
    iget-object v4, p0, Llocal/c17/groupedheader/HeaderButtons;->xy:[I

    aget v5, v4, v3

    if-gt v5, p2, :cond_49

    add-int v5, p2, p3

    if-gt v5, v2, :cond_49

    const/4 v5, 0x1

    aget v4, v4, v5

    add-int v6, v4, p8

    if-lt p7, v6, :cond_49

    .line 143
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v6

    add-int/2addr v4, v6

    if-gt p7, v4, :cond_49

    invoke-direct {p0, p1}, Llocal/c17/groupedheader/HeaderButtons;->hasUnitScale(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_49

    .line 144
    move-object v1, p1

    check-cast v1, Landroid/widget/FrameLayout;

    .line 145
    iget-object v4, p0, Llocal/c17/groupedheader/HeaderButtons;->xy:[I

    aget v3, v4, v3

    if-gt v3, p4, :cond_49

    if-gt p6, v2, :cond_49

    aget v2, v4, v5

    if-gt v2, p5, :cond_49

    return-object v1

    .line 148
    :cond_49
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_58

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    goto :goto_2

    :cond_58
    move-object p1, v0

    goto :goto_2

    :cond_5a
    return-object v1
.end method

.method private hasUnitScale(Landroid/view/View;)Z
    .registers 8

    .line 153
    iget-object v0, p0, Llocal/c17/groupedheader/HeaderButtons;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 154
    iget-object v0, p0, Llocal/c17/groupedheader/HeaderButtons;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0}, Landroid/view/View;->transformMatrixToGlobal(Landroid/graphics/Matrix;)V

    .line 155
    iget-object p1, p0, Llocal/c17/groupedheader/HeaderButtons;->vectors:[F

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, p1, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    aput v3, p1, v2

    const/4 v4, 0x2

    aput v3, p1, v4

    const/4 v3, 0x3

    aput v1, p1, v3

    .line 156
    iget-object v5, p0, Llocal/c17/groupedheader/HeaderButtons;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, p1}, Landroid/graphics/Matrix;->mapVectors([F)V

    .line 157
    iget-object p1, p0, Llocal/c17/groupedheader/HeaderButtons;->vectors:[F

    aget p1, p1, v0

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v5, 0x3c75c28f    # 0.015f

    cmpg-float p1, p1, v5

    if-gez p1, :cond_56

    iget-object p1, p0, Llocal/c17/groupedheader/HeaderButtons;->vectors:[F

    aget p1, p1, v3

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, v5

    if-gez p1, :cond_56

    iget-object p1, p0, Llocal/c17/groupedheader/HeaderButtons;->vectors:[F

    aget p1, p1, v2

    .line 158
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, v5

    if-gez p1, :cond_56

    iget-object p0, p0, Llocal/c17/groupedheader/HeaderButtons;->vectors:[F

    aget p0, p0, v4

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, v5

    if-gez p0, :cond_56

    return v2

    :cond_56
    return v0
.end method

.method private mount(Landroid/widget/FrameLayout;)V
    .registers 8

    .line 161
    iget-object v0, p0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, p1, :cond_b

    return-void

    .line 162
    :cond_b
    invoke-virtual {p0}, Llocal/c17/groupedheader/HeaderButtons;->clear()V

    .line 163
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 164
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    .line 165
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 166
    iget-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 168
    iget-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setImportantForAccessibility(I)V

    .line 169
    new-instance v1, Llocal/c17/groupedheader/HeaderButtons$Circle;

    invoke-direct {v1, v0, v2}, Llocal/c17/groupedheader/HeaderButtons$Circle;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->edit:Llocal/c17/groupedheader/HeaderButtons$Circle;

    .line 170
    new-instance v1, Llocal/c17/groupedheader/HeaderButtons$Circle;

    const/4 v3, 0x1

    invoke-direct {v1, v0, v3}, Llocal/c17/groupedheader/HeaderButtons$Circle;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->power:Llocal/c17/groupedheader/HeaderButtons$Circle;

    .line 171
    iget-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->edit:Llocal/c17/groupedheader/HeaderButtons$Circle;

    new-instance v3, Llocal/c17/groupedheader/HeaderButtons$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Llocal/c17/groupedheader/HeaderButtons$$ExternalSyntheticLambda0;-><init>(Llocal/c17/groupedheader/HeaderButtons;)V

    invoke-virtual {v1, v3}, Llocal/c17/groupedheader/HeaderButtons$Circle;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 175
    iget-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->power:Llocal/c17/groupedheader/HeaderButtons$Circle;

    new-instance v3, Llocal/c17/groupedheader/HeaderButtons$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Llocal/c17/groupedheader/HeaderButtons$$ExternalSyntheticLambda1;-><init>(Llocal/c17/groupedheader/HeaderButtons;)V

    invoke-virtual {v1, v3}, Llocal/c17/groupedheader/HeaderButtons$Circle;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    iget-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    iget-object v3, p0, Llocal/c17/groupedheader/HeaderButtons;->edit:Llocal/c17/groupedheader/HeaderButtons$Circle;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x33

    invoke-direct {v4, v2, v2, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    iget-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    iget-object v3, p0, Llocal/c17/groupedheader/HeaderButtons;->power:Llocal/c17/groupedheader/HeaderButtons$Circle;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v2, v2, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    iget-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    iget-object p0, p0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41800000    # 16.0f

    mul-float/2addr p1, v0

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setElevation(F)V

    return-void
.end method

.method private static place(Llocal/c17/groupedheader/HeaderButtons$Circle;ZIIIF)V
    .registers 8

    if-eqz p1, :cond_4

    const/4 v0, 0x0

    goto :goto_6

    :cond_4
    const/16 v0, 0x8

    .line 198
    :goto_6
    invoke-virtual {p0}, Llocal/c17/groupedheader/HeaderButtons$Circle;->getVisibility()I

    move-result v1

    if-eq v1, v0, :cond_f

    invoke-virtual {p0, v0}, Llocal/c17/groupedheader/HeaderButtons$Circle;->setVisibility(I)V

    :cond_f
    if-nez p1, :cond_12

    goto :goto_40

    .line 200
    :cond_12
    invoke-virtual {p0, p5}, Llocal/c17/groupedheader/HeaderButtons$Circle;->setFaceRadius(F)V

    .line 201
    invoke-virtual {p0}, Llocal/c17/groupedheader/HeaderButtons$Circle;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 202
    iget p5, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne p5, p4, :cond_21

    iget p5, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq p5, p4, :cond_28

    .line 203
    :cond_21
    iput p4, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput p4, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 204
    invoke-virtual {p0, p1}, Llocal/c17/groupedheader/HeaderButtons$Circle;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    :cond_28
    invoke-virtual {p0}, Llocal/c17/groupedheader/HeaderButtons$Circle;->getTranslationX()F

    move-result p1

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-eqz p1, :cond_34

    invoke-virtual {p0, p2}, Llocal/c17/groupedheader/HeaderButtons$Circle;->setTranslationX(F)V

    .line 207
    :cond_34
    invoke-virtual {p0}, Llocal/c17/groupedheader/HeaderButtons$Circle;->getTranslationY()F

    move-result p1

    int-to-float p2, p3

    cmpl-float p1, p1, p2

    if-eqz p1, :cond_40

    invoke-virtual {p0, p2}, Llocal/c17/groupedheader/HeaderButtons$Circle;->setTranslationY(F)V

    :cond_40
    :goto_40
    return-void
.end method

.method private restore(Landroid/view/View;)V
    .registers 4

    .line 227
    iget-object p0, p0, Llocal/c17/groupedheader/HeaderButtons;->hidden:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p1, :cond_1a

    if-eqz p0, :cond_1a

    .line 228
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1a

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_1a
    return-void
.end method

.method static setSettingsAction(Z)V
    .registers 1

    .line 41
    sput-boolean p0, Llocal/c17/groupedheader/HeaderButtons;->settingsAction:Z

    return-void
.end method


# virtual methods
.method clear()V
    .registers 4

    .line 231
    iget-object v0, p0, Llocal/c17/groupedheader/HeaderButtons;->activeHeader:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 232
    iget-object v2, p0, Llocal/c17/groupedheader/HeaderButtons;->attachment:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, v2}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 233
    iput-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->activeHeader:Landroid/view/View;

    .line 235
    :cond_c
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Llocal/c17/groupedheader/HeaderButtons;->hidden:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-direct {p0, v2}, Llocal/c17/groupedheader/HeaderButtons;->restore(Landroid/view/View;)V

    goto :goto_1b

    .line 236
    :cond_2b
    iget-object v0, p0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_44

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_44

    iget-object v0, p0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 237
    :cond_44
    iput-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    iput-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->edit:Llocal/c17/groupedheader/HeaderButtons$Circle;

    iput-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->power:Llocal/c17/groupedheader/HeaderButtons$Circle;

    iput-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->editTarget:Landroid/view/View;

    iput-object v1, p0, Llocal/c17/groupedheader/HeaderButtons;->settingsTarget:Landroid/view/View;

    return-void
.end method

.method synthetic lambda$mount$0$local-c17-groupedheader-HeaderButtons(Landroid/view/View;)V
    .registers 2

    .line 172
    iget-object p0, p0, Llocal/c17/groupedheader/HeaderButtons;->editTarget:Landroid/view/View;

    if-eqz p0, :cond_13

    .line 173
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_13

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_13

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    :cond_13
    return-void
.end method

.method synthetic lambda$mount$1$local-c17-groupedheader-HeaderButtons(Landroid/view/View;)V
    .registers 7

    .line 176
    sget-boolean v0, Llocal/c17/groupedheader/HeaderButtons;->settingsAction:Z

    const-string v1, "C17HeaderButtons"

    const/4 v2, 0x0

    if-eqz v0, :cond_47

    .line 177
    iget-object p0, p0, Llocal/c17/groupedheader/HeaderButtons;->settingsTarget:Landroid/view/View;

    if-eqz p0, :cond_1e

    .line 178
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    move-result p0

    if-eqz p0, :cond_1e

    goto :goto_6a

    .line 179
    :cond_1e
    :try_start_1e
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.settings.SETTINGS"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v3, 0x10000000

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_32
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 180
    const-string v0, "Settings unavailable"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u7cfb\u7edf\u8bbe\u7f6e"

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_6a

    .line 183
    :cond_47
    :try_start_47
    iget-object v0, p0, Llocal/c17/groupedheader/HeaderButtons;->showMenu:Ljava/lang/reflect/Method;

    iget-object v3, p0, Llocal/c17/groupedheader/HeaderButtons;->window:Ljava/lang/Object;

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_50
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_47 .. :try_end_50} :catch_51
    .catch Ljava/lang/RuntimeException; {:try_start_47 .. :try_end_50} :catch_51

    return-void

    :catch_51
    move-exception v0

    const/4 v3, 0x1

    .line 185
    iput-boolean v3, p0, Llocal/c17/groupedheader/HeaderButtons;->powerFailed:Z

    .line 186
    const-string v3, "Power menu unavailable"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 187
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "\u6b64\u7cfb\u7edf\u65e0\u6cd5\u4ece\u63a7\u5236\u4e2d\u5fc3\u6253\u5f00\u7535\u6e90\u83dc\u5355"

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 188
    invoke-virtual {p0}, Llocal/c17/groupedheader/HeaderButtons;->clear()V

    :goto_6a
    return-void
.end method

.method place(Landroid/widget/LinearLayout;IIIIFFFF)V
    .registers 32

    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p7

    .line 62
    sget-object v3, Llocal/c17/groupedheader/HeaderButtons;->options:Llocal/c17/groupedheader/HeaderButtons$Options;

    .line 63
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v4

    if-eqz v4, :cond_276

    const v4, 0x3f70a3d7    # 0.94f

    cmpg-float v4, p8, v4

    if-ltz v4, :cond_276

    const v4, 0x3f666666    # 0.9f

    cmpg-float v4, p9, v4

    if-ltz v4, :cond_276

    iget-boolean v4, v3, Llocal/c17/groupedheader/HeaderButtons$Options;->edit:Z

    if-nez v4, :cond_26

    iget-boolean v4, v3, Llocal/c17/groupedheader/HeaderButtons$Options;->power:Z

    if-nez v4, :cond_26

    goto/16 :goto_276

    .line 64
    :cond_26
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getRootView()Landroid/view/View;

    move-result-object v4

    const-string v5, "qs_quick_entrance_container"

    invoke-static {v4, v5}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    const/4 v4, 0x0

    if-nez v9, :cond_35

    move-object v10, v4

    goto :goto_3c

    .line 65
    :cond_35
    const-string v5, "qs_edit_button"

    invoke-static {v9, v5}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    move-object v10, v5

    .line 66
    :goto_3c
    iget-boolean v5, v3, Llocal/c17/groupedheader/HeaderButtons$Options;->edit:Z

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-eqz v5, :cond_58

    if-eqz v10, :cond_58

    invoke-virtual {v10}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v5

    if-eqz v5, :cond_58

    .line 67
    invoke-virtual {v10}, Landroid/view/View;->isEnabled()Z

    move-result v5

    if-eqz v5, :cond_58

    invoke-virtual {v10}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v5

    if-eqz v5, :cond_58

    move v13, v11

    goto :goto_59

    :cond_58
    move v13, v12

    .line 68
    :goto_59
    const-string v14, "quicksettings_settings_button"

    if-nez v9, :cond_5e

    goto :goto_62

    :cond_5e
    invoke-static {v9, v14}, Llocal/c17/groupedheader/WifiSpacing;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    :goto_62
    move-object v15, v4

    if-eqz v15, :cond_79

    .line 69
    invoke-virtual {v15}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v4

    if-eqz v4, :cond_79

    .line 70
    invoke-virtual {v15}, Landroid/view/View;->isEnabled()Z

    move-result v4

    if-eqz v4, :cond_79

    invoke-virtual {v15}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v4

    if-eqz v4, :cond_79

    move v4, v11

    goto :goto_7a

    :cond_79
    move v4, v12

    .line 71
    :goto_7a
    iget-boolean v5, v3, Llocal/c17/groupedheader/HeaderButtons$Options;->power:Z

    if-eqz v5, :cond_9c

    sget-boolean v5, Llocal/c17/groupedheader/HeaderButtons;->settingsAction:Z

    if-eqz v5, :cond_8f

    if-nez v4, :cond_99

    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Llocal/c17/groupedheader/HeaderButtons;->canOpenSettings(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_9c

    goto :goto_99

    :cond_8f
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v0, v4}, Llocal/c17/groupedheader/HeaderButtons;->canOpenPower(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_9c

    :cond_99
    :goto_99
    move/from16 v16, v11

    goto :goto_9e

    :cond_9c
    move/from16 v16, v12

    :goto_9e
    if-nez v13, :cond_a6

    if-nez v16, :cond_a6

    .line 72
    invoke-virtual {v0}, Llocal/c17/groupedheader/HeaderButtons;->clear()V

    return-void

    :cond_a6
    const/high16 v4, 0x419c0000    # 19.5f

    mul-float v17, v2, v4

    const/high16 v4, 0x42400000    # 48.0f

    mul-float v4, v4, p6

    .line 76
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v5, v5, v17

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v8

    add-int v4, p2, p5

    .line 77
    invoke-static {v4, v2, v12}, Llocal/c17/groupedheader/HeaderLayout;->buttonCenter(IFZ)I

    move-result v4

    div-int/lit8 v5, v8, 0x2

    sub-int/2addr v4, v5

    iget v6, v3, Llocal/c17/groupedheader/HeaderButtons$Options;->editX:I

    int-to-float v6, v6

    mul-float v6, v6, p6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    add-int/2addr v4, v6

    add-int v6, p2, p3

    sub-int v6, v6, p5

    .line 78
    invoke-static {v6, v2, v11}, Llocal/c17/groupedheader/HeaderLayout;->buttonCenter(IFZ)I

    move-result v6

    sub-int/2addr v6, v5

    iget v5, v3, Llocal/c17/groupedheader/HeaderButtons$Options;->powerX:I

    int-to-float v5, v5

    mul-float v5, v5, p6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v5, v6

    .line 79
    iget v6, v3, Llocal/c17/groupedheader/HeaderButtons$Options;->editY:I

    int-to-float v6, v6

    mul-float v6, v6, p6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v1, v2, v8, v6}, Llocal/c17/groupedheader/HeaderLayout;->buttonTop(IFII)I

    move-result v6

    .line 80
    iget v3, v3, Llocal/c17/groupedheader/HeaderButtons$Options;->powerY:I

    int-to-float v3, v3

    mul-float v3, v3, p6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v1, v2, v8, v3}, Llocal/c17/groupedheader/HeaderLayout;->buttonTop(IFII)I

    move-result v3

    if-eqz v13, :cond_109

    if-eqz v16, :cond_109

    .line 81
    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v7

    goto :goto_10e

    :cond_109
    if-eqz v13, :cond_10d

    move v7, v4

    goto :goto_10e

    :cond_10d
    move v7, v5

    :goto_10e
    if-eqz v13, :cond_117

    if-eqz v16, :cond_117

    .line 82
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v18

    goto :goto_11e

    :cond_117
    if-eqz v13, :cond_11c

    move/from16 v18, v4

    goto :goto_11e

    :cond_11c
    move/from16 v18, v5

    :goto_11e
    add-int v18, v18, v8

    if-eqz v13, :cond_129

    if-eqz v16, :cond_129

    .line 83
    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v19

    goto :goto_130

    :cond_129
    if-eqz v13, :cond_12e

    move/from16 v19, v6

    goto :goto_130

    :cond_12e
    move/from16 v19, v3

    :goto_130
    const/high16 v20, 0x41400000    # 12.0f

    mul-float v2, v2, v20

    .line 84
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    sub-int/2addr v1, v2

    move/from16 v2, v19

    move/from16 v19, v5

    move v5, v2

    move/from16 v2, p2

    move/from16 v21, v3

    move/from16 v20, v6

    move/from16 v6, v18

    move/from16 v3, p3

    move/from16 v18, v4

    move v4, v7

    move v7, v1

    move-object/from16 v1, p1

    .line 85
    invoke-direct/range {v0 .. v8}, Llocal/c17/groupedheader/HeaderButtons;->findHost(Landroid/view/View;IIIIIII)Landroid/widget/FrameLayout;

    move-result-object v2

    if-nez v2, :cond_158

    .line 86
    invoke-virtual {v0}, Llocal/c17/groupedheader/HeaderButtons;->clear()V

    return-void

    .line 87
    :cond_158
    iget-object v3, v0, Llocal/c17/groupedheader/HeaderButtons;->xy:[I

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V

    .line 88
    iget-object v3, v0, Llocal/c17/groupedheader/HeaderButtons;->xy:[I

    aget v4, v3, v12

    aget v3, v3, v11

    sub-int v5, v18, v4

    .line 89
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v6

    invoke-static {v5, v6, v8}, Llocal/c17/groupedheader/HeaderLayout;->buttonLeft(III)I

    move-result v5

    sub-int v4, v19, v4

    .line 90
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v6

    invoke-static {v4, v6, v8}, Llocal/c17/groupedheader/HeaderLayout;->buttonLeft(III)I

    move-result v4

    if-eqz v13, :cond_183

    if-eqz v16, :cond_183

    add-int v6, v5, v8

    if-le v6, v4, :cond_183

    .line 91
    invoke-virtual {v0}, Llocal/c17/groupedheader/HeaderButtons;->clear()V

    return-void

    :cond_183
    sub-int v6, v20, v3

    .line 92
    invoke-static {v12, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    sub-int v3, v21, v3

    .line 93
    invoke-static {v12, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 94
    invoke-direct {v0, v2}, Llocal/c17/groupedheader/HeaderButtons;->mount(Landroid/widget/FrameLayout;)V

    .line 95
    iget-object v7, v0, Llocal/c17/groupedheader/HeaderButtons;->activeHeader:Landroid/view/View;

    if-eq v7, v1, :cond_1a4

    if-eqz v7, :cond_19d

    .line 96
    iget-object v11, v0, Llocal/c17/groupedheader/HeaderButtons;->attachment:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v7, v11}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 97
    :cond_19d
    iput-object v1, v0, Llocal/c17/groupedheader/HeaderButtons;->activeHeader:Landroid/view/View;

    .line 98
    iget-object v7, v0, Llocal/c17/groupedheader/HeaderButtons;->attachment:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 100
    :cond_1a4
    iput-object v10, v0, Llocal/c17/groupedheader/HeaderButtons;->editTarget:Landroid/view/View;

    .line 101
    iput-object v15, v0, Llocal/c17/groupedheader/HeaderButtons;->settingsTarget:Landroid/view/View;

    .line 102
    iget-object v1, v0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->isLaidOut()Z

    move-result v1

    if-eqz v1, :cond_1b7

    iget-object v1, v0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLeft()I

    move-result v1

    goto :goto_1bb

    :cond_1b7
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v1

    .line 103
    :goto_1bb
    iget-object v7, v0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    invoke-virtual {v7}, Landroid/widget/FrameLayout;->isLaidOut()Z

    move-result v7

    if-eqz v7, :cond_1ca

    iget-object v2, v0, Llocal/c17/groupedheader/HeaderButtons;->body:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getTop()I

    move-result v2

    goto :goto_1ce

    :cond_1ca
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getPaddingTop()I

    move-result v2

    .line 104
    :goto_1ce
    iget-object v7, v0, Llocal/c17/groupedheader/HeaderButtons;->edit:Llocal/c17/groupedheader/HeaderButtons$Circle;

    sub-int/2addr v5, v1

    sub-int/2addr v6, v2

    move/from16 p3, v5

    move/from16 p4, v6

    move-object/from16 p1, v7

    move/from16 p5, v8

    move/from16 p2, v13

    move/from16 p6, v17

    invoke-static/range {p1 .. p6}, Llocal/c17/groupedheader/HeaderButtons;->place(Llocal/c17/groupedheader/HeaderButtons$Circle;ZIIIF)V

    move/from16 v11, p2

    move/from16 v5, p6

    .line 105
    iget-object v6, v0, Llocal/c17/groupedheader/HeaderButtons;->power:Llocal/c17/groupedheader/HeaderButtons$Circle;

    sub-int/2addr v4, v1

    sub-int/2addr v3, v2

    move/from16 p4, v3

    move/from16 p3, v4

    move-object/from16 p1, v6

    move/from16 p2, v16

    invoke-static/range {p1 .. p6}, Llocal/c17/groupedheader/HeaderButtons;->place(Llocal/c17/groupedheader/HeaderButtons$Circle;ZIIIF)V

    move/from16 v12, p2

    .line 106
    iget-object v1, v0, Llocal/c17/groupedheader/HeaderButtons;->power:Llocal/c17/groupedheader/HeaderButtons$Circle;

    sget-boolean v2, Llocal/c17/groupedheader/HeaderButtons;->settingsAction:Z

    if-eqz v2, :cond_1ff

    const-string v2, "\u6253\u5f00\u7cfb\u7edf\u8bbe\u7f6e"

    goto :goto_201

    :cond_1ff
    const-string v2, "\u6253\u5f00\u7cfb\u7edf\u7535\u6e90\u83dc\u5355"

    :goto_201
    invoke-virtual {v1, v2}, Llocal/c17/groupedheader/HeaderButtons$Circle;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 108
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz v11, :cond_213

    .line 110
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    const-string v2, "edit_button_little_red_dot"

    invoke-static {v9, v2, v1}, Llocal/c17/groupedheader/HeaderButtons;->add(Landroid/view/View;Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_213
    if-eqz v12, :cond_224

    if-eqz v9, :cond_224

    .line 114
    invoke-static {v9, v14, v1}, Llocal/c17/groupedheader/HeaderButtons;->add(Landroid/view/View;Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 115
    const-string v2, "quicksettings_settings_button_remote"

    invoke-static {v9, v2, v1}, Llocal/c17/groupedheader/HeaderButtons;->add(Landroid/view/View;Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 116
    const-string v2, "quicksettings_settings_button_icon"

    invoke-static {v9, v2, v1}, Llocal/c17/groupedheader/HeaderButtons;->add(Landroid/view/View;Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 118
    :cond_224
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, v0, Llocal/c17/groupedheader/HeaderButtons;->hidden:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_233
    :goto_233
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_249

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_233

    invoke-direct {v0, v3}, Llocal/c17/groupedheader/HeaderButtons;->restore(Landroid/view/View;)V

    goto :goto_233

    .line 119
    :cond_249
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_24d
    :goto_24d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_275

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 120
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/4 v4, 0x4

    if-nez v3, :cond_26d

    .line 122
    iget-object v5, v0, Llocal/c17/groupedheader/HeaderButtons;->hidden:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v5, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_24d

    :cond_26d
    if-eq v3, v4, :cond_24d

    .line 125
    iget-object v3, v0, Llocal/c17/groupedheader/HeaderButtons;->hidden:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_24d

    :cond_275
    return-void

    .line 63
    :cond_276
    :goto_276
    invoke-virtual {v0}, Llocal/c17/groupedheader/HeaderButtons;->clear()V

    return-void
.end method
