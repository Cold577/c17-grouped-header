.class final enum Llocal/c17/groupedheader/WifiSpacing$Placement;
.super Ljava/lang/Enum;
.source "WifiSpacing.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/WifiSpacing;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Placement"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Llocal/c17/groupedheader/WifiSpacing$Placement;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Llocal/c17/groupedheader/WifiSpacing$Placement;

.field public static final enum CONTROL_CENTER:Llocal/c17/groupedheader/WifiSpacing$Placement;

.field public static final enum OTHER:Llocal/c17/groupedheader/WifiSpacing$Placement;

.field public static final enum STATUS_BAR:Llocal/c17/groupedheader/WifiSpacing$Placement;


# direct methods
.method private static synthetic $values()[Llocal/c17/groupedheader/WifiSpacing$Placement;
    .registers 3

    .line 311
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing$Placement;->STATUS_BAR:Llocal/c17/groupedheader/WifiSpacing$Placement;

    sget-object v1, Llocal/c17/groupedheader/WifiSpacing$Placement;->CONTROL_CENTER:Llocal/c17/groupedheader/WifiSpacing$Placement;

    sget-object v2, Llocal/c17/groupedheader/WifiSpacing$Placement;->OTHER:Llocal/c17/groupedheader/WifiSpacing$Placement;

    filled-new-array {v0, v1, v2}, [Llocal/c17/groupedheader/WifiSpacing$Placement;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 311
    new-instance v0, Llocal/c17/groupedheader/WifiSpacing$Placement;

    const-string v1, "STATUS_BAR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Llocal/c17/groupedheader/WifiSpacing$Placement;-><init>(Ljava/lang/String;I)V

    sput-object v0, Llocal/c17/groupedheader/WifiSpacing$Placement;->STATUS_BAR:Llocal/c17/groupedheader/WifiSpacing$Placement;

    new-instance v0, Llocal/c17/groupedheader/WifiSpacing$Placement;

    const-string v1, "CONTROL_CENTER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Llocal/c17/groupedheader/WifiSpacing$Placement;-><init>(Ljava/lang/String;I)V

    sput-object v0, Llocal/c17/groupedheader/WifiSpacing$Placement;->CONTROL_CENTER:Llocal/c17/groupedheader/WifiSpacing$Placement;

    new-instance v0, Llocal/c17/groupedheader/WifiSpacing$Placement;

    const-string v1, "OTHER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Llocal/c17/groupedheader/WifiSpacing$Placement;-><init>(Ljava/lang/String;I)V

    sput-object v0, Llocal/c17/groupedheader/WifiSpacing$Placement;->OTHER:Llocal/c17/groupedheader/WifiSpacing$Placement;

    invoke-static {}, Llocal/c17/groupedheader/WifiSpacing$Placement;->$values()[Llocal/c17/groupedheader/WifiSpacing$Placement;

    move-result-object v0

    sput-object v0, Llocal/c17/groupedheader/WifiSpacing$Placement;->$VALUES:[Llocal/c17/groupedheader/WifiSpacing$Placement;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 311
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Llocal/c17/groupedheader/WifiSpacing$Placement;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 311
    const-class v0, Llocal/c17/groupedheader/WifiSpacing$Placement;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Llocal/c17/groupedheader/WifiSpacing$Placement;

    return-object p0
.end method

.method public static values()[Llocal/c17/groupedheader/WifiSpacing$Placement;
    .registers 1

    .line 311
    sget-object v0, Llocal/c17/groupedheader/WifiSpacing$Placement;->$VALUES:[Llocal/c17/groupedheader/WifiSpacing$Placement;

    invoke-virtual {v0}, [Llocal/c17/groupedheader/WifiSpacing$Placement;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Llocal/c17/groupedheader/WifiSpacing$Placement;

    return-object v0
.end method
