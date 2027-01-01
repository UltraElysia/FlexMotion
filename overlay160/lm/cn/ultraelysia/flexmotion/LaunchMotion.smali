.class public final Lcn/ultraelysia/flexmotion/LaunchMotion;
.super Ljava/lang/Object;
.source "LaunchMotion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;
    }
.end annotation


# static fields
.field static button:Landroid/graphics/Bitmap;

.field static flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

.field static glass:F

.field static final hidden:Landroidx/compose/runtime/MutableState;

.field static host:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field static last:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field static lastFade:I

.field static seq:I

.field static sx:F

.field static sy:F

.field static time:J

.field static x:F

.field static y:F


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 5
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {}, Landroidx/compose/runtime/SnapshotStateKt;->structuralEqualityPolicy()Landroidx/compose/runtime/SnapshotMutationPolicy;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->hidden:Landroidx/compose/runtime/MutableState;

    .line 6
    const/4 v0, -0x1

    sput v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->lastFade:I

    .line 8
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->host:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->last:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static enter(Landroid/view/View;)V
    .registers 4

    .line 15
    sget-object v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->host:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_2c

    sget-object v1, Lcn/ultraelysia/flexmotion/LaunchMotion;->last:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eq v1, p0, :cond_2c

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v1

    if-nez v1, :cond_19

    goto :goto_2c

    :cond_19
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcn/ultraelysia/flexmotion/LaunchMotion;->last:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    new-instance v2, Lcn/ultraelysia/flexmotion/LaunchMotion$1;

    invoke-direct {v2, p0, v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$1;-><init>(Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    :cond_2c
    :goto_2c
    return-void
.end method

.method public static fadeLog(F)V
    .registers 3

    .line 6
    sput p0, Lcn/ultraelysia/flexmotion/LaunchMotion;->glass:F

    const/high16 v0, 0x40a00000    # 5.0f

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sget v1, Lcn/ultraelysia/flexmotion/LaunchMotion;->lastFade:I

    if-eq v0, v1, :cond_27

    sput v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->lastFade:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "glass="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "FlexDialog"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    return-void
.end method

.method static synthetic lambda$source$0(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 7
    check-cast p0, Landroidx/compose/ui/layout/LayoutCoordinates;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroidx/compose/ui/layout/LayoutCoordinatesKt;->boundsInWindow(Landroidx/compose/ui/layout/LayoutCoordinates;Z)Landroidx/compose/ui/geometry/Rect;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v0

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v1

    add-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    sput v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->sx:F

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v0

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result p0

    add-float/2addr v0, p0

    mul-float/2addr v0, v1

    sput v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->sy:F

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$source$1(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 7
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lcn/ultraelysia/flexmotion/LaunchMotion;->hidden:Landroidx/compose/runtime/MutableState;

    invoke-interface {v1}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    check-cast p0, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    invoke-interface {p0}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    goto :goto_1b

    :cond_14
    const-string p0, "FlexDialog"

    const-string v0, "source skipped"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1b
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$touch$2(ILandroid/graphics/Bitmap;Landroid/view/PixelCopy$Result;)V
    .registers 8

    .line 13
    sget v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->seq:I

    if-ne p0, v0, :cond_5a

    invoke-virtual {p2}, Landroid/view/PixelCopy$Result;->getStatus()I

    move-result p0

    if-nez p0, :cond_5a

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p0, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v2, Landroid/graphics/BitmapShader;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v2, p1, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float p0, p0

    const/high16 p1, 0x3f000000    # 0.5f

    mul-float/2addr p0, p1

    const/high16 p1, 0x3f400000    # 0.75f

    sub-float p1, p0, p1

    invoke-virtual {v0, p0, p0, p1, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sput-object p2, Lcn/ultraelysia/flexmotion/LaunchMotion;->button:Landroid/graphics/Bitmap;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "button snapshot glass="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p1, Lcn/ultraelysia/flexmotion/LaunchMotion;->glass:F

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FlexDialog"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5a
    return-void
.end method

.method static synthetic lambda$wrap$3(Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;
    .registers 3

    .line 14
    sget-object v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    if-eqz v0, :cond_13

    iget-object v1, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_13

    :cond_d
    invoke-virtual {v0, p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->exit(Lkotlin/jvm/functions/Function0;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    :cond_13
    :goto_13
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static source(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;
    .registers 2

    .line 7
    new-instance v0, Lcn/ultraelysia/flexmotion/LaunchMotion$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Landroidx/compose/ui/layout/OnGloballyPositionedModifierKt;->onGloballyPositioned(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    new-instance v0, Lcn/ultraelysia/flexmotion/LaunchMotion$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p0, v0}, Landroidx/compose/ui/draw/DrawModifierKt;->drawWithContent(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    return-object p0
.end method

.method public static touch(Landroid/view/View;Landroid/view/MotionEvent;)V
    .registers 8

    .line 9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_b5

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->host:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    sput v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    sput v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    sput-wide v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->time:J

    sget v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->seq:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->seq:I

    const/4 v1, 0x0

    sput-object v1, Lcn/ultraelysia/flexmotion/LaunchMotion;->button:Landroid/graphics/Bitmap;

    .line 10
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41b00000    # 22.0f

    mul-float/2addr v1, v2

    .line 11
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sget v3, Lcn/ultraelysia/flexmotion/LaunchMotion;->sx:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3fa66666    # 1.3f

    mul-float/2addr v3, v1

    cmpg-float v2, v2, v3

    if-gez v2, :cond_b5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sget v2, Lcn/ultraelysia/flexmotion/LaunchMotion;->sy:F

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, v3

    if-gez p1, :cond_b5

    .line 12
    :try_start_57
    new-instance p1, Landroid/graphics/Rect;

    sget v2, Lcn/ultraelysia/flexmotion/LaunchMotion;->sx:F

    sub-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    sget v3, Lcn/ultraelysia/flexmotion/LaunchMotion;->sy:F

    sub-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    sget v4, Lcn/ultraelysia/flexmotion/LaunchMotion;->sx:F

    add-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    sget v5, Lcn/ultraelysia/flexmotion/LaunchMotion;->sy:F

    add-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {p1, v2, v3, v4, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 13
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x22

    if-lt v2, v3, :cond_b5

    invoke-static {p0}, Landroid/view/PixelCopy$Request$Builder;->ofWindow(Landroid/view/View;)Landroid/view/PixelCopy$Request$Builder;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/view/PixelCopy$Request$Builder;->setSourceRect(Landroid/graphics/Rect;)Landroid/view/PixelCopy$Request$Builder;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/PixelCopy$Request$Builder;->setDestinationBitmap(Landroid/graphics/Bitmap;)Landroid/view/PixelCopy$Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/PixelCopy$Request$Builder;->build()Landroid/view/PixelCopy$Request;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object p0

    new-instance v2, Lcn/ultraelysia/flexmotion/LaunchMotion$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0, v1}, Lcn/ultraelysia/flexmotion/LaunchMotion$$ExternalSyntheticLambda3;-><init>(ILandroid/graphics/Bitmap;)V

    invoke-static {p1, p0, v2}, Landroid/view/PixelCopy;->request(Landroid/view/PixelCopy$Request;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    :try_end_ac
    .catch Ljava/lang/RuntimeException; {:try_start_57 .. :try_end_ac} :catch_ad

    goto :goto_b5

    :catch_ad
    move-exception p0

    const-string p1, "FlexDialog"

    const-string v0, "button fallback"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_b5
    :goto_b5
    return-void
.end method

.method public static wrap(Lkotlin/jvm/functions/Function0;)Lkotlin/jvm/functions/Function0;
    .registers 2

    .line 14
    new-instance v0, Lcn/ultraelysia/flexmotion/LaunchMotion$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function0;)V

    return-object v0
.end method
