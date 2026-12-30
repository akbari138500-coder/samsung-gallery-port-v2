# Generated stub: Samsung framework class absent on AOSP.
# Exact signatures from Gallery call sites; safe defaults.
.class public final enum Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;
.super Ljava/lang/Enum;
.annotation system Ldalvik/annotation/Signature;
    value = { "Ljava/lang/Enum<", "Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;", ">;" }
.end annotation

.field public static final enum BOOLEAN:Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;
.field private static final synthetic $VALUES:[Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;

.method static constructor <clinit>()V
    .locals 3
    new-instance v0, Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;
    const-string v1, "BOOLEAN"
    const/4 v2, 0x0
    invoke-direct {v0, v1, v2}, Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;->BOOLEAN:Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;
    const/4 v0, 0x1
    new-array v0, v0, [Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;
    sget-object v1, Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;->BOOLEAN:Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;
    const/4 v2, 0x0
    aput-object v1, v0, v2
    sput-object v0, Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;->$VALUES:[Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;
    .locals 2
    const-class v0, Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;
    return-object v0
.end method

.method public static values()[Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;
    .locals 1
    sget-object v0, Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;->$VALUES:[Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;
    invoke-virtual {v0}, [Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/samsung/android/sdk/routines/v3/annotation/RoutineParameterType;
    return-object v0
.end method

