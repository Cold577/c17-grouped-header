.class public final synthetic Llocal/c17/groupedheader/BridgeVerifier$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field public final synthetic f$0:Llocal/c17/groupedheader/BridgeVerifier$Probe;

.field public final synthetic f$1:Ljava/lang/reflect/Method;

.field public final synthetic f$2:Ljava/lang/Object;

.field public final synthetic f$3:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Llocal/c17/groupedheader/BridgeVerifier$Probe;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/c17/groupedheader/BridgeVerifier$$ExternalSyntheticLambda0;->f$0:Llocal/c17/groupedheader/BridgeVerifier$Probe;

    iput-object p2, p0, Llocal/c17/groupedheader/BridgeVerifier$$ExternalSyntheticLambda0;->f$1:Ljava/lang/reflect/Method;

    iput-object p3, p0, Llocal/c17/groupedheader/BridgeVerifier$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    iput-object p4, p0, Llocal/c17/groupedheader/BridgeVerifier$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 0
    iget-object v0, p0, Llocal/c17/groupedheader/BridgeVerifier$$ExternalSyntheticLambda0;->f$0:Llocal/c17/groupedheader/BridgeVerifier$Probe;

    iget-object v1, p0, Llocal/c17/groupedheader/BridgeVerifier$$ExternalSyntheticLambda0;->f$1:Ljava/lang/reflect/Method;

    iget-object v2, p0, Llocal/c17/groupedheader/BridgeVerifier$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    iget-object v3, p0, Llocal/c17/groupedheader/BridgeVerifier$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-static/range {v0 .. v6}, Llocal/c17/groupedheader/BridgeVerifier;->lambda$verify$0(Llocal/c17/groupedheader/BridgeVerifier$Probe;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
