.class final Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;
.super Landroid/graphics/drawable/Drawable;
.source "LaunchMotion.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/ultraelysia/flexmotion/LaunchMotion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Flight"
.end annotation


# static fields
.field static final high39:[F

.field static final time39:[F

.field static final wide39:[F


# instance fields
.field anim:Landroid/animation/ValueAnimator;

.field final ax:F

.field final ay:F

.field behind:Landroid/view/View;

.field final bg:I

.field blur:I

.field bx:F

.field by:F

.field final card:Landroid/graphics/RenderNode;

.field final cfg:[I

.field closing:Z

.field final d:Landroid/view/View;

.field dim:I

.field done:Lkotlin/jvm/functions/Function0;

.field final dp:F

.field draws44:I

.field final frame:Landroid/graphics/RectF;

.field final frost:F

.field gain:F

.field generation:I

.field final h:Landroid/view/View;

.field final ht:F

.field final ic:Landroid/graphics/drawable/Drawable;

.field ink44:Landroid/graphics/Paint;

.field final mask39:Landroid/graphics/Path;

.field ms39:F

.field p:F

.field final paint:Landroid/graphics/Paint;

.field peak:F

.field ph:F

.field pos:F

.field final pose:[F

.field py:F

.field req44:I

.field shade:Landroid/graphics/drawable/ColorDrawable;

.field shown:Z

.field snap44:Landroid/graphics/Bitmap;

.field final token:I

.field final w:F

.field waiting44:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 64
    const/16 v0, 0xc

    new-array v1, v0, [F

    fill-array-data v1, :array_18

    sput-object v1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->time39:[F

    new-array v1, v0, [F

    fill-array-data v1, :array_34

    sput-object v1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->wide39:[F

    new-array v0, v0, [F

    fill-array-data v0, :array_50

    sput-object v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->high39:[F

    return-void

    :array_18
    .array-data 4
        0x0
        0x41a00000    # 20.0f
        0x42200000    # 40.0f
        0x42700000    # 60.0f
        0x42a00000    # 80.0f
        0x42c80000    # 100.0f
        0x42f00000    # 120.0f
        0x43200000    # 160.0f
        0x43480000    # 200.0f
        0x43700000    # 240.0f
        0x43960000    # 300.0f
        0x43e60000    # 460.0f
    .end array-data

    :array_34
    .array-data 4
        0x0
        0x3db851ec    # 0.09f
        0x3e6147ae    # 0.22f
        0x3eb851ec    # 0.36f
        0x3ef5c28f    # 0.48f
        0x3f2147ae    # 0.63f
        0x3f3d70a4    # 0.74f
        0x3f570a3d    # 0.84f
        0x3f666666    # 0.9f
        0x3f733333    # 0.95f
        0x3f7ae148    # 0.98f
        0x3f800000    # 1.0f
    .end array-data

    :array_50
    .array-data 4
        0x0
        0x3d75c28f    # 0.06f
        0x3e0f5c29    # 0.14f
        0x3e75c28f    # 0.24f
        0x3eb33333    # 0.35f
        0x3f000000    # 0.5f
        0x3f1eb852    # 0.62f
        0x3f3d70a4    # 0.74f
        0x3f59999a    # 0.85f
        0x3f6b851f    # 0.92f
        0x3f7851ec    # 0.97f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method constructor <init>(Landroid/view/View;Landroid/view/View;)V
    .registers 14

    .line 27
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 17
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "restart"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->card:Landroid/graphics/RenderNode;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->paint:Landroid/graphics/Paint;

    .line 26
    new-array v0, v1, [F

    iput-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->pose:[F

    .line 39
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ink44:Landroid/graphics/Paint;

    .line 63
    sget v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->glass:F

    iput v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->frost:F

    sget v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->seq:I

    iput v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->token:I

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->frame:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->mask39:Landroid/graphics/Path;

    .line 28
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcn/ultraelysia/flexmotion/ConfigProvider;->read(Landroid/content/Context;)[I

    move-result-object v0

    const/16 v1, 0xf

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->cfg:[I

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcn/ultraelysia/flexmotion/ConfigProvider;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_4f
    const/4 v3, 0x2

    if-ge v2, v3, :cond_95

    iget-object v3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->cfg:[I

    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v5, v4, 0xb

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "springZ"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x1f40

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    aput v6, v3, v5

    iget-object v3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->cfg:[I

    add-int/lit8 v4, v4, 0xc

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "springR"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0xfa0

    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    aput v5, v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_4f

    :cond_95
    iput-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    iput-object p2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    .line 29
    new-array v0, v3, [I

    new-array v2, v3, [I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {p2, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 30
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    iput v4, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    iput v4, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    aget v4, v2, v1

    aget v5, v0, v1

    sub-int/2addr v4, v5

    int-to-float v4, v4

    iget v5, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    iput v4, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->bx:F

    const/4 v4, 0x1

    aget v2, v2, v4

    aget v0, v0, v4

    sub-int/2addr v2, v0

    int-to-float v0, v2

    iget v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    div-float/2addr v2, v6

    add-float/2addr v0, v2

    iput v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->by:F

    .line 31
    sget v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->sx:F

    iput v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ax:F

    sget v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->sy:F

    iput v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ay:F

    iget v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ax:F

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-lez v0, :cond_232

    iget v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ay:F

    cmpg-float v0, v0, v2

    if-lez v0, :cond_232

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "anchor "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ax:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ay:F

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " target "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "FlexDialog"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v5, 0x20

    if-ne v0, v5, :cond_13b

    move v0, v4

    goto :goto_13c

    :cond_13b
    move v0, v1

    :goto_13c
    const/4 v5, -0x1

    if-eqz v0, :cond_143

    const v6, -0xe3e3e2

    goto :goto_144

    :cond_143
    move v6, v5

    :goto_144
    iput v6, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->bg:I

    .line 33
    const/4 v6, 0x0

    :try_start_147
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const-string v8, "ic_restart"

    const-string v9, "drawable"

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v8, v9, v10}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-eqz v7, :cond_176

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    if-eqz v6, :cond_176

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    if-eqz v0, :cond_16e

    goto :goto_171

    :cond_16e
    const v5, -0xe4dfd8

    :goto_171
    invoke-virtual {v6, v5}, Landroid/graphics/drawable/Drawable;->setTint(I)V
    :try_end_174
    .catchall {:try_start_147 .. :try_end_174} :catchall_175

    goto :goto_176

    :catchall_175
    move-exception v5

    :cond_176
    :goto_176
    iput-object v6, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ic:Landroid/graphics/drawable/Drawable;

    iget-object v5, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ic:Landroid/graphics/drawable/Drawable;

    if-eqz v5, :cond_22a

    .line 34
    new-instance v5, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$1;

    invoke-direct {v5, p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$1;-><init>(Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;)V

    invoke-virtual {p2, v5}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-virtual {p2, v4}, Landroid/view/View;->setClipToOutline(Z)V

    .line 35
    new-instance v5, Lcn/ultraelysia/flexmotion/Frost$Rim;

    sget-object v6, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    new-array v3, v3, [I

    if-eqz v0, :cond_19a

    const v7, 0xbfff6ff

    aput v7, v3, v1

    const v7, 0x8fffffe

    aput v7, v3, v4

    goto :goto_1a3

    :cond_19a
    const v7, 0x5ffffff

    aput v7, v3, v1

    const/high16 v7, 0x6000000

    aput v7, v3, v4

    :goto_1a3
    invoke-direct {v5, v6, v3}, Lcn/ultraelysia/flexmotion/Frost$Rim;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    iget v3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    const/high16 v6, 0x42300000    # 44.0f

    mul-float/2addr v3, v6

    invoke-virtual {v5, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v3, 0x3f0ccccd    # 0.55f

    iget v7, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    mul-float/2addr v7, v3

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    if-eqz v0, :cond_1c2

    const v0, 0x15ffffff

    goto :goto_1c4

    :cond_1c2
    const/high16 v0, 0x12000000

    :goto_1c4
    invoke-virtual {v5, v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    float-to-int v0, v0

    iget v3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    float-to-int v3, v3

    invoke-virtual {v5, v1, v1, v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    invoke-virtual {p2}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "frost41 clip="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/View;->getClipToOutline()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " r="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    mul-float/2addr v3, v6

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->card:Landroid/graphics/RenderNode;

    iget v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    float-to-int v2, v2

    iget v3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    float-to-int v3, v3

    invoke-virtual {v0, v1, v1, v2, v3}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->card:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    :try_start_20f
    invoke-virtual {p2, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_212
    .catchall {:try_start_20f .. :try_end_212} :catchall_223

    iget-object p2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->card:Landroid/graphics/RenderNode;

    invoke-virtual {p2}, Landroid/graphics/RenderNode;->endRecording()V

    .line 38
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-virtual {p0, v1, v1, p2, p1}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->setBounds(IIII)V

    return-void

    .line 37
    :catchall_223
    move-exception p1

    iget-object p2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->card:Landroid/graphics/RenderNode;

    invoke-virtual {p2}, Landroid/graphics/RenderNode;->endRecording()V

    throw p1

    .line 33
    :cond_22a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "no drawable"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 31
    :cond_232
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "no anchor"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method capture44()V
    .registers 8

    .line 40
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_6b

    sget-object v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    if-ne v0, p0, :cond_6b

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_6b

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1f

    goto :goto_6b

    .line 41
    :cond_1f
    iget v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->req44:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->req44:I

    :try_start_25
    iget v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    float-to-int v1, v1

    iget v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    float-to-int v2, v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 42
    iget-object v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-static {v2}, Landroid/view/PixelCopy$Request$Builder;->ofWindow(Landroid/view/View;)Landroid/view/PixelCopy$Request$Builder;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    iget v4, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    float-to-int v4, v4

    iget v5, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    float-to-int v5, v5

    const/4 v6, 0x0

    invoke-direct {v3, v6, v6, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v2, v3}, Landroid/view/PixelCopy$Request$Builder;->setSourceRect(Landroid/graphics/Rect;)Landroid/view/PixelCopy$Request$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/PixelCopy$Request$Builder;->setDestinationBitmap(Landroid/graphics/Bitmap;)Landroid/view/PixelCopy$Request$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/PixelCopy$Request$Builder;->build()Landroid/view/PixelCopy$Request;

    move-result-object v2

    iget-object v3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    new-instance v4, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0, v0, v1}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$$ExternalSyntheticLambda4;-><init>(Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;ILandroid/graphics/Bitmap;)V

    invoke-static {v2, v3, v4}, Landroid/view/PixelCopy;->request(Landroid/view/PixelCopy$Request;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    :try_end_61
    .catch Ljava/lang/RuntimeException; {:try_start_25 .. :try_end_61} :catch_62

    .line 46
    goto :goto_6a

    :catch_62
    move-exception v0

    const-string v1, "FlexDialog"

    const-string v2, "copy44"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_6a
    return-void

    .line 40
    :cond_6b
    :goto_6b
    return-void
.end method

.method clear()V
    .registers 2

    .line 62
    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    :cond_11
    iget-boolean v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shown:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewOverlay;->remove(Landroid/graphics/drawable/Drawable;)V

    :cond_1e
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shown:Z

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 22

    .line 71
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    # Suppress duplicate translucent layer on the live dialog reveal frame.
    iget-boolean v2, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->closing:Z
    if-nez v2, :draw59
    iget-object v2, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;
    invoke-virtual {v2}, Landroid/view/View;->getAlpha()F
    move-result v2
    const/high16 v3, 0x3f800000
    cmpl-float v2, v2, v3
    if-ltz v2, :draw59
    return-void
    :draw59
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v2

    if-nez v2, :cond_b

    return-void

    :cond_b
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    iget v3, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->pos:F

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/4 v5, 0x0

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    float-to-double v6, v3

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    iget v3, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    const/high16 v6, 0x42300000    # 44.0f

    mul-float/2addr v3, v6

    iget v7, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    iget v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    mul-float/2addr v8, v6

    sub-float/2addr v7, v8

    iget v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->p:F

    mul-float/2addr v7, v8

    add-float/2addr v3, v7

    iget v7, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    mul-float/2addr v7, v6

    iget v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    iget v9, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    mul-float/2addr v9, v6

    sub-float/2addr v8, v9

    iget v9, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ph:F

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    iget v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ax:F

    iget v9, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->bx:F

    iget v10, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ax:F

    sub-float/2addr v9, v10

    iget v10, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->pos:F

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    iget v9, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ay:F

    iget v10, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->by:F

    iget v11, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ay:F

    sub-float/2addr v10, v11

    iget v11, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->py:F

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    const v10, 0x3d23d70a    # 0.04f

    const v11, 0x3e99999a    # 0.3f

    invoke-virtual {v0, v10, v11}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ease(FF)F

    iget-boolean v10, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->closing:Z

    if-eqz v10, :cond_70

    const v10, 0x3da3d70a    # 0.08f

    const v11, 0x3f0f5c29    # 0.56f

    invoke-virtual {v0, v10, v11}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ease(FF)F

    move-result v10

    goto :goto_7c

    :cond_70
    iget v10, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ms39:F

    const/high16 v11, 0x41a00000    # 20.0f

    sub-float/2addr v10, v11

    const/high16 v11, 0x42700000    # 60.0f

    div-float/2addr v10, v11

    invoke-virtual {v0, v10}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->rise39(F)F

    move-result v10

    :goto_7c
    iget-boolean v11, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->closing:Z

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v11, :cond_8f

    const v11, 0x3ccccccd    # 0.025f

    const v14, 0x3eb33333    # 0.35f

    invoke-virtual {v0, v11, v14}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ease(FF)F

    move-result v11

    sub-float v11, v4, v11

    goto :goto_97

    :cond_8f
    cmpl-float v11, v10, v4

    if-ltz v11, :cond_95

    move v11, v12

    goto :goto_96

    :cond_95
    move v11, v13

    :goto_96
    int-to-float v11, v11

    :goto_97
    invoke-virtual {v1, v8, v9}, Landroid/graphics/Canvas;->translate(FF)V

    iget v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->bx:F

    iget v9, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ax:F

    sub-float/2addr v8, v9

    float-to-double v8, v8

    iget v14, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->by:F

    iget v15, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ay:F

    sub-float/2addr v14, v15

    float-to-double v14, v14

    invoke-static {v8, v9, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    double-to-float v8, v8

    invoke-static {v4, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iget v9, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->bx:F

    iget v14, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ax:F

    sub-float/2addr v9, v14

    div-float/2addr v9, v8

    iget v14, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->by:F

    iget v15, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ay:F

    sub-float/2addr v14, v15

    div-float/2addr v14, v8

    iget-object v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->cfg:[I

    aget v8, v8, v12

    int-to-float v8, v8

    const v12, 0x3e666666    # 0.225f

    mul-float/2addr v8, v12

    iget v12, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->gain:F

    mul-float/2addr v8, v12

    const/high16 v12, 0x41d00000    # 26.0f

    invoke-static {v12, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const/high16 v12, -0x3e300000    # -26.0f

    invoke-static {v12, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iget v12, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    iget v15, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    invoke-static {v12, v15}, Ljava/lang/Math;->max(FF)F

    move-result v12

    mul-float/2addr v12, v4

    const/high16 v15, 0x42c80000    # 100.0f

    mul-float/2addr v12, v15

    iget-object v15, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->cfg:[I

    aget v15, v15, v13

    int-to-float v15, v15

    const v16, 0x3fb33333    # 1.4f

    mul-float v15, v15, v16

    const v13, 0x3c23d70a    # 0.01f

    invoke-static {v13, v15}, Ljava/lang/Math;->max(FF)F

    move-result v13

    div-float/2addr v12, v13

    iget-object v13, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->cfg:[I

    const/4 v15, 0x2

    aget v13, v13, v15

    int-to-float v13, v13

    const v17, 0x3abb6ed6    # 0.00143f

    mul-float v13, v13, v17

    iget v6, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->gain:F

    mul-float/2addr v13, v6

    iget-object v6, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->pose:[F

    aget v6, v6, v15

    const v15, 0x405f5c29    # 3.49f

    mul-float/2addr v6, v15

    float-to-double v5, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v13, v5

    sub-float v5, v4, v13

    mul-float/2addr v12, v5

    iget v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    iget v6, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    invoke-static {v5, v12}, Ljava/lang/Math;->max(FF)F

    move-result v5

    new-instance v12, Landroid/graphics/Camera;

    invoke-direct {v12}, Landroid/graphics/Camera;-><init>()V

    const/high16 v13, 0x42900000    # 72.0f

    div-float/2addr v5, v13

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    neg-float v5, v5

    const/4 v13, 0x0

    invoke-virtual {v12, v13, v13, v5}, Landroid/graphics/Camera;->setLocation(FFF)V

    neg-float v5, v14

    mul-float/2addr v5, v8

    invoke-virtual {v12, v5}, Landroid/graphics/Camera;->rotateX(F)V

    mul-float/2addr v8, v9

    invoke-virtual {v12, v8}, Landroid/graphics/Camera;->rotateY(F)V

    invoke-virtual {v12, v1}, Landroid/graphics/Camera;->applyToCanvas(Landroid/graphics/Canvas;)V

    iget-boolean v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->closing:Z

    const/4 v8, 0x5

    if-nez v5, :cond_16b

    iget-object v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->cfg:[I

    aget v5, v5, v8

    int-to-float v5, v5

    const v9, 0x3cd4fdf4    # 0.026f

    mul-float/2addr v5, v9

    const v9, 0x40266666    # 2.6f

    invoke-static {v9, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iget v9, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->p:F

    const v12, 0x3eb851ec    # 0.36f

    div-float/2addr v9, v12

    invoke-virtual {v0, v9}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->rise39(F)F

    move-result v9

    mul-float/2addr v5, v9

    iget v9, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->p:F

    sub-float v9, v4, v9

    const v12, 0x3f23d70a    # 0.64f

    div-float/2addr v9, v12

    invoke-virtual {v0, v9}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->rise39(F)F

    move-result v9

    mul-float/2addr v5, v9

    goto :goto_184

    :cond_16b
    iget-object v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->cfg:[I

    aget v5, v5, v8

    int-to-float v5, v5

    const v12, 0x3cf5c28f    # 0.03f

    mul-float/2addr v5, v12

    iget v12, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->gain:F

    mul-float/2addr v5, v12

    mul-float/2addr v5, v9

    const v12, 0x3ea3d70a    # 0.32f

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    invoke-static {v12, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    div-float/2addr v5, v9

    :goto_184
    invoke-virtual {v1, v5}, Landroid/graphics/Canvas;->rotate(F)V

    invoke-static {v3, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iget v9, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    const/high16 v12, 0x42300000    # 44.0f

    mul-float/2addr v9, v12

    sub-float v9, v5, v9

    iget v13, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    iget v14, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v13

    iget v14, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    mul-float/2addr v14, v12

    sub-float/2addr v13, v14

    invoke-static {v4, v13}, Ljava/lang/Math;->max(FF)F

    move-result v12

    div-float/2addr v9, v12

    invoke-virtual {v0, v9}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->rise39(F)F

    move-result v9

    .line 72
    mul-float/2addr v6, v5

    const/high16 v12, 0x41e80000    # 29.0f

    iget v13, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    mul-float/2addr v13, v12

    invoke-static {v6, v13}, Ljava/lang/Math;->min(FF)F

    move-result v12

    sub-float v13, v4, v9

    mul-float/2addr v12, v13

    const/high16 v13, 0x42300000    # 44.0f

    iget v14, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    mul-float/2addr v14, v13

    mul-float/2addr v14, v9

    add-float/2addr v12, v14

    invoke-static {v6, v12}, Ljava/lang/Math;->min(FF)F

    move-result v9

    iget-boolean v12, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->closing:Z

    const v13, 0x3c75c28f    # 0.015f

    if-eqz v12, :cond_1da

    const v12, 0x3ec7ae14    # 0.39f

    invoke-virtual {v0, v13, v12}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ease(FF)F

    move-result v12

    sub-float v12, v4, v12

    sub-float v14, v5, v3

    mul-float/2addr v14, v12

    add-float/2addr v3, v14

    sub-float v14, v5, v7

    mul-float/2addr v14, v12

    add-float/2addr v7, v14

    sub-float/2addr v6, v9

    mul-float/2addr v6, v12

    add-float/2addr v9, v6

    :cond_1da
    iget-object v6, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->frame:Landroid/graphics/RectF;

    neg-float v12, v3

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v12, v14

    neg-float v15, v7

    div-float/2addr v15, v14

    div-float v8, v3, v14

    div-float v13, v7, v14

    invoke-virtual {v6, v12, v15, v8, v13}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v6, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->mask39:Landroid/graphics/Path;

    invoke-virtual {v6}, Landroid/graphics/Path;->rewind()V

    iget-object v6, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->mask39:Landroid/graphics/Path;

    iget-object v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->frame:Landroid/graphics/RectF;

    sget-object v12, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-static {v6,v8,v9}, Lcn/ultraelysia/flexmotion/Frost;->mask(Landroid/graphics/Path;Landroid/graphics/RectF;F)V

    iget-object v6, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->mask39:Landroid/graphics/Path;

    invoke-virtual {v1, v6}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 73
    iget v6, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->token:I

    sget v8, Lcn/ultraelysia/flexmotion/LaunchMotion;->seq:I

    if-ne v6, v8, :cond_205

    sget-object v6, Lcn/ultraelysia/flexmotion/LaunchMotion;->button:Landroid/graphics/Bitmap;

    goto :goto_206

    :cond_205
    const/4 v6, 0x0

    :goto_206
    iget v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->p:F

    const v13, 0x3eae147b    # 0.34f

    div-float/2addr v8, v13

    invoke-virtual {v0, v8}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->rise39(F)F

    move-result v8

    const v13, 0x3f47ae14    # 0.78f

    sub-float v13, v10, v13

    const v15, 0x3e6147ae    # 0.22f

    div-float/2addr v13, v15

    invoke-virtual {v0, v13}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->rise39(F)F

    move-result v13

    sub-float v13, v4, v13

    .line 74
    iget-boolean v15, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->closing:Z

    if-eqz v15, :cond_230

    if-eqz v6, :cond_230

    const v15, 0x3e428f5c    # 0.19f

    const v12, 0x3c75c28f    # 0.015f

    invoke-virtual {v0, v12, v15}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ease(FF)F

    move-result v12

    mul-float/2addr v13, v12

    :cond_230
    const/4 v12, 0x0

    cmpl-float v18, v13, v12

    const/high16 v12, 0x437f0000    # 255.0f

    if-lez v18, :cond_257

    iget-object v15, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->paint:Landroid/graphics/Paint;

    iget v14, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->bg:I

    invoke-virtual {v15, v14}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v14, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->paint:Landroid/graphics/Paint;

    mul-float/2addr v13, v12

    iget v15, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->frost:F

    sub-float v19, v4, v8

    mul-float v15, v15, v19

    add-float/2addr v8, v15

    mul-float/2addr v13, v8

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v14, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->frame:Landroid/graphics/RectF;

    iget-object v13, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->paint:Landroid/graphics/Paint;

    iget-object v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->mask39:Landroid/graphics/Path;
    invoke-virtual {v1, v8, v13}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 75
    :cond_257
    if-eqz v6, :cond_2a5

    const/4 v8, 0x0

    cmpl-float v9, v11, v8

    if-lez v9, :cond_2a5

    iget-object v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    sub-float v8, v5, v3

    mul-float/2addr v8, v4

    add-float/2addr v8, v3

    sub-float/2addr v5, v7

    mul-float/2addr v5, v4

    add-float/2addr v5, v7

    iget-object v4, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->frame:Landroid/graphics/RectF;

    neg-float v9, v8

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v9, v13

    neg-float v14, v5

    div-float/2addr v14, v13

    div-float/2addr v8, v13

    div-float/2addr v5, v13

    invoke-virtual {v4, v9, v14, v8, v5}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v4, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->paint:Landroid/graphics/Paint;

    mul-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    iget-object v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->mask39:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->rewind()V

    iget-object v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->mask39:Landroid/graphics/Path;

    iget-object v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->frame:Landroid/graphics/RectF;

    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v5, v8, v9}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    iget-object v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->mask39:Landroid/graphics/Path;

    invoke-virtual {v1, v5}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->frame:Landroid/graphics/RectF;

    iget-object v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v1, v6, v9, v5, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_2d6

    .line 76
    :cond_2a5
    iget-object v4, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ic:Landroid/graphics/drawable/Drawable;

    if-eqz v4, :cond_2d6

    const/4 v4, 0x0

    cmpl-float v5, v11, v4

    if-lez v5, :cond_2d6

    const/high16 v4, 0x41c00000    # 24.0f

    iget v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    mul-float/2addr v5, v4

    invoke-static {v3, v7}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iget v6, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    const/high16 v8, 0x42300000    # 44.0f

    mul-float/2addr v6, v8

    div-float/2addr v4, v6

    mul-float/2addr v5, v4

    iget-object v4, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ic:Landroid/graphics/drawable/Drawable;

    neg-float v6, v5

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v6, v8

    float-to-int v6, v6

    div-float/2addr v5, v8

    float-to-int v5, v5

    invoke-virtual {v4, v6, v6, v5, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v4, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ic:Landroid/graphics/drawable/Drawable;

    mul-float/2addr v11, v12

    float-to-int v5, v11

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    iget-object v4, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ic:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_2d6
    :goto_2d6
    const/4 v4, 0x0

    cmpl-float v5, v10, v4

    if-lez v5, :cond_363

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    iget v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    div-float v5, v3, v5

    iget v6, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    div-float/2addr v7, v6

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v1, v5, v5}, Landroid/graphics/Canvas;->scale(FF)V

    iget v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    neg-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    iget v7, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    neg-float v7, v7

    div-float/2addr v7, v6

    invoke-virtual {v1, v5, v7}, Landroid/graphics/Canvas;->translate(FF)V

    iget-boolean v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->closing:Z

    if-eqz v5, :cond_356

    iget-object v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->snap44:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_356

    iget-object v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ink44:Landroid/graphics/Paint;

    mul-float/2addr v12, v10

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->snap44:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    iget v7, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    iget v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    const/4 v9, 0x0

    invoke-direct {v6, v9, v9, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v7, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ink44:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v1, v5, v8, v6, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->draws44:I

    const/4 v6, 0x1

    add-int/2addr v5, v6

    iput v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->draws44:I

    const/4 v6, 0x5

    if-gt v5, v6, :cond_360

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "draw44 #"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v0, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->draws44:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " mix="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " width="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "FlexDialog"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_360

    :cond_356
    iget-object v3, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->card:Landroid/graphics/RenderNode;

    invoke-virtual {v3, v10}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    iget-object v0, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->card:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    :cond_360
    :goto_360
    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_363
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method ease(FF)F
    .registers 4

    .line 70
    iget v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->p:F

    sub-float/2addr v0, p1

    sub-float/2addr p2, p1

    div-float/2addr v0, p2

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    mul-float p2, p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p1, v0

    const/high16 v0, 0x40400000    # 3.0f

    sub-float/2addr v0, p1

    mul-float/2addr p2, v0

    return p2
.end method

.method exit(Lkotlin/jvm/functions/Function0;)V
    .registers 5

    .line 47
    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->done:Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iput-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->done:Lkotlin/jvm/functions/Function0;

    .line 48
    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p1

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    const/4 v0, 0x1

    if-nez p1, :cond_1b

    iget-boolean p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shown:Z

    if-eqz p1, :cond_1b

    invoke-virtual {p0, v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->play(Z)V

    return-void

    .line 49
    :cond_1b
    iput-boolean v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->waiting44:Z

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->snap44:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_25

    invoke-virtual {p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->start44()V

    return-void

    :cond_25
    invoke-virtual {p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->capture44()V

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    new-instance v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$$ExternalSyntheticLambda2;-><init>(Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;)V

    const-wide/16 v1, 0x60

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method frost41(I)V
    .registers 4

    .line 23
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_3a

    iget v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->blur:I

    if-ne p1, v0, :cond_b

    goto :goto_3a

    :cond_b
    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->behind:Landroid/view/View;

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->behind:Landroid/view/View;

    :cond_1a
    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->behind:Landroid/view/View;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->behind:Landroid/view/View;

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    if-ne v0, v1, :cond_25

    goto :goto_3a

    :cond_25
    iput p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->blur:I

    int-to-float v0, p1

    iget v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F

    mul-float/2addr v0, v1

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->behind:Landroid/view/View;

    if-nez p1, :cond_31

    const/4 p1, 0x0

    goto :goto_37

    :cond_31
    sget-object p1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v0, v0, p1}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object p1

    :goto_37
    invoke-virtual {v1, p1}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V

    :cond_3a
    :goto_3a
    return-void
.end method

.method public getOpacity()I
    .registers 2

    .line 77
    const/4 v0, -0x3

    return v0
.end method

.method synthetic lambda$capture44$0$cn-ultraelysia-flexmotion-LaunchMotion$Flight(ILandroid/graphics/Bitmap;Landroid/view/PixelCopy$Result;)V
    .registers 11

    .line 43
    iget v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->req44:I

    if-ne p1, v0, :cond_93

    sget-object p1, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    if-ne p1, p0, :cond_93

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_93

    invoke-virtual {p3}, Landroid/view/PixelCopy$Result;->getStatus()I

    move-result p1

    if-eqz p1, :cond_18

    goto/16 :goto_93

    .line 44
    :cond_18
    const/4 p1, 0x2

    const/4 p3, 0x0

    const/16 v0, 0xff

    move v2, p1

    move v1, v0

    move v0, p3

    :goto_1f
    int-to-float v3, v2

    iget v4, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    cmpg-float v3, v3, v4

    if-gez v3, :cond_52

    move v3, p1

    :goto_27
    int-to-float v4, v3

    iget v5, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    cmpg-float v4, v4, v5

    if-gez v4, :cond_4f

    invoke-virtual {p2, v3, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v4

    invoke-static {v4}, Landroid/graphics/Color;->alpha(I)I

    move-result v5

    const/16 v6, 0x80

    if-le v5, v6, :cond_4c

    add-int/lit8 p3, p3, 0x1

    invoke-static {v4}, Landroid/graphics/Color;->green(I)I

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v4}, Landroid/graphics/Color;->green(I)I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_4c
    add-int/lit8 v3, v3, 0xa

    goto :goto_27

    :cond_4f
    add-int/lit8 v2, v2, 0xa

    goto :goto_1f

    .line 45
    :cond_52
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "capture44 opaque="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " range="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "FlexDialog"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    # Translucent card: count foreground samples, not window area.
    const/16 p1, 0x20
    if-lt p3, p1, :cond_92

    const/16 p1, 0x14

    if-le v0, p1, :cond_92

    iput-object p2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->snap44:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->prepareToDraw()V

    iget-boolean p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->waiting44:Z

    if-eqz p1, :cond_92

    invoke-virtual {p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->start44()V

    :cond_92
    return-void

    .line 43
    :cond_93
    :goto_93
    return-void
.end method

.method synthetic lambda$play$3$cn-ultraelysia-flexmotion-LaunchMotion$Flight(ZFFFFFLandroid/animation/ValueAnimator;)V
    .registers 23

    .line 68
    move-object v0, p0

    move/from16 v1, p1

    invoke-virtual/range {p7 .. p7}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v1, :cond_45

    const v7, 0x3ee66666    # 0.45f

    cmpg-float v7, v2, v7

    if-gez v7, :cond_45

    new-array v7, v4, [I

    new-array v8, v4, [I

    iget-object v9, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    invoke-virtual {v9, v7}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object v9, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v9, v8}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v9, v8, v5

    aget v10, v7, v5

    sub-int/2addr v9, v10

    int-to-float v9, v9

    iget-object v10, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getWidth()I

    move-result v10

    int-to-float v10, v10

    div-float/2addr v10, v3

    add-float/2addr v9, v10

    iput v9, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->bx:F

    aget v8, v8, v6

    aget v7, v7, v6

    sub-int/2addr v8, v7

    int-to-float v7, v8

    iget-object v8, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v8, v3

    add-float/2addr v7, v8

    iput v7, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->by:F

    :cond_45
    const/high16 v7, 0x3f800000    # 1.0f

    if-nez v1, :cond_63

    const/high16 v4, 0x43e60000    # 460.0f

    mul-float/2addr v2, v4

    iput v2, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ms39:F

    sget-object v2, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->wide39:[F

    invoke-virtual {p0, v2}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->sample39([F)F

    move-result v2

    iput v2, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->p:F

    iput v2, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->py:F

    iput v2, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->pos:F

    sget-object v2, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->high39:[F

    invoke-virtual {p0, v2}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->sample39([F)F

    move-result v2

    :goto_60
    iput v2, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ph:F

    goto :goto_97

    :cond_63
    invoke-static {v1, v5, v2}, Lcn/ultraelysia/flexmotion/DesktopCurve;->sample(ZIF)F

    move-result v5

    if-eqz v1, :cond_6c

    move/from16 v8, p2

    goto :goto_6d

    :cond_6c
    move v8, v7

    :goto_6d
    mul-float/2addr v5, v8

    iput v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->pos:F

    invoke-static {v1, v6, v2}, Lcn/ultraelysia/flexmotion/DesktopCurve;->sample(ZIF)F

    move-result v5

    if-eqz v1, :cond_79

    move/from16 v8, p3

    goto :goto_7a

    :cond_79
    move v8, v7

    :goto_7a
    mul-float/2addr v5, v8

    iput v5, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->py:F

    invoke-static {v1, v4, v2}, Lcn/ultraelysia/flexmotion/DesktopCurve;->sample(ZIF)F

    move-result v4

    if-eqz v1, :cond_86

    move/from16 v5, p4

    goto :goto_87

    :cond_86
    move v5, v7

    :goto_87
    mul-float/2addr v4, v5

    iput v4, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->p:F

    const/4 v4, 0x3

    invoke-static {v1, v4, v2}, Lcn/ultraelysia/flexmotion/DesktopCurve;->sample(ZIF)F

    move-result v2

    if-eqz v1, :cond_94

    move/from16 v4, p5

    goto :goto_95

    :cond_94
    move v4, v7

    :goto_95
    mul-float/2addr v2, v4

    goto :goto_60

    :goto_97
    iget v2, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->pos:F

    iget v4, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->py:F

    add-float/2addr v2, v4

    iget v4, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->p:F

    add-float/2addr v2, v4

    iget v4, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ph:F

    add-float/2addr v2, v4

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v2, v4

    invoke-static {v7, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v5, 0x0

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    if-eqz v1, :cond_b3

    sub-float v8, v7, v2

    goto :goto_b4

    :cond_b3
    move v8, v2

    :goto_b4
    sget-object v9, Lcn/ultraelysia/flexmotion/Demo;->INSTANCE:Lcn/ultraelysia/flexmotion/Demo;

    const v10, 0x3f07ae14    # 0.53f

    mul-float/2addr v10, v8

    xor-int/lit8 v11, v1, 0x1

    iget-object v13, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->cfg:[I

    iget-object v14, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->pose:[F

    const v12, 0x3f6b851f    # 0.92f

    invoke-virtual/range {v9 .. v14}, Lcn/ultraelysia/flexmotion/Demo;->sample(FZF[I[F)V

    const/high16 v9, 0x40a00000    # 5.0f

    if-eqz v1, :cond_dd

    add-float v1, p2, p3

    add-float v1, v1, p4

    add-float v1, v1, p5

    mul-float/2addr v1, v4

    const v4, 0x38d1b717    # 1.0E-4f

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v2, v1

    sub-float v1, v7, v2

    mul-float/2addr v1, v9

    goto :goto_df

    :cond_dd
    mul-float v1, v2, v9

    :goto_df
    invoke-static {v7, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float v2, v7, v8

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v2, v4

    invoke-static {v7, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float/2addr v7, v1

    mul-float v4, p6, v7

    iget-object v7, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->pose:[F

    aget v6, v7, v6

    mul-float/2addr v6, v1

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    mul-float/2addr v6, v1

    add-float/2addr v4, v6

    iput v4, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->gain:F

    iget v1, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->peak:F

    iget v2, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->gain:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->peak:F

    const v1, 0x3f5eb852    # 0.87f

    invoke-virtual {p0, v5, v1}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ease(FF)F

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {p0, v1}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->frost41(I)V

    iget-object v1, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shade:Landroid/graphics/drawable/ColorDrawable;

    if-eqz v1, :cond_139

    iget-object v1, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shade:Landroid/graphics/drawable/ColorDrawable;

    iget v2, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dim:I

    int-to-float v2, v2

    const v3, 0x3f4ccccd    # 0.8f

    invoke-virtual {p0, v5, v3}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ease(FF)F

    move-result v3

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/ColorDrawable;->setAlpha(I)V

    :cond_139
    invoke-virtual {p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->invalidateSelf()V

    return-void
.end method

.method synthetic lambda$start44$1$cn-ultraelysia-flexmotion-LaunchMotion$Flight(I)V
    .registers 3

    .line 56
    const-string v0, "commit"

    invoke-virtual {p0, p1, v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->resume43(ILjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$start44$2$cn-ultraelysia-flexmotion-LaunchMotion$Flight(I)V
    .registers 3

    .line 58
    const-string v0, "timeout"

    invoke-virtual {p0, p1, v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->resume43(ILjava/lang/String;)V

    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 69
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 3

    .line 69
    iget-boolean p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->closing:Z

    if-eqz p1, :cond_8

    sget-object p1, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    goto :cond_8

    :cond_8
    invoke-virtual {p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->clear()V

    :cond_b
    invoke-virtual {p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->unshade()V

    sget-object p1, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    if-ne p1, p0, :cond_1f

    sget-object p1, Lcn/ultraelysia/flexmotion/LaunchMotion;->hidden:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    const/4 p1, 0x0

    sput-object p1, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    :cond_1f
    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method play(Z)V
    .registers 13

    .line 68
    iget v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->generation:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->generation:I

    iget-object v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_14

    iget-object v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    iget-object v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_14
    iget-boolean v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shown:Z

    if-nez v2, :cond_23

    iget-object v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    iput-boolean v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shown:Z

    :cond_23
    sget-object v2, Lcn/ultraelysia/flexmotion/LaunchMotion;->hidden:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v2, v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    iput-boolean p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->closing:Z

    iput v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->peak:F

    iget v10, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->gain:F

    iget v8, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->p:F

    iget v6, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->pos:F

    iget v7, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->py:F

    iget v9, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ph:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_8a

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_61

    const/high16 v2, 0x43f00000    # 480.0f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v8}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v3, v2

    float-to-long v2, v3

    const-wide/16 v4, 0x96

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    goto :goto_63

    :cond_61
    const-wide/16 v2, 0x1cc

    :goto_63
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    new-instance v2, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$$ExternalSyntheticLambda3;

    move-object v3, v2

    move-object v4, p0

    move v5, p1

    invoke-direct/range {v3 .. v10}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$$ExternalSyntheticLambda3;-><init>(Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;ZFFFFF)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    new-instance v2, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;

    invoke-direct {v2, p0, p1, v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;-><init>(Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;ZI)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_8a
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method resume43(ILjava/lang/String;)V
    .registers 4

    .line 60
    iget v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->generation:I

    if-ne p1, v0, :cond_43

    sget-object p1, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    if-ne p1, p0, :cond_43

    iget-boolean p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shown:Z

    if-eqz p1, :cond_43

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-nez p1, :cond_15

    goto :goto_43

    .line 61
    :cond_15
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "return43 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " disk="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object p2, Lcn/ultraelysia/flexmotion/LaunchMotion;->button:Landroid/graphics/Bitmap;

    const/4 v0, 0x1

    if-eqz p2, :cond_31

    move p2, v0

    goto :goto_32

    :cond_31
    const/4 p2, 0x0

    :goto_32
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "FlexDialog"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->play(Z)V

    return-void

    .line 60
    :cond_43
    :goto_43
    return-void
.end method

.method rise39(F)F
    .registers 4

    .line 67
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    mul-float v0, p1, p1

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p1, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p1

    mul-float/2addr v0, v1

    return v0
.end method

.method sample39([F)F
    .registers 11

    .line 66
    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_13

    sget-object v1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->time39:[F

    add-int/lit8 v2, v0, 0x1

    aget v1, v1, v2

    iget v3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ms39:F

    cmpg-float v1, v1, v3

    if-gez v1, :cond_13

    move v0, v2

    goto :goto_1

    :cond_13
    sget-object v1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->time39:[F

    add-int/lit8 v2, v0, 0x1

    aget v1, v1, v2

    sget-object v3, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->time39:[F

    aget v3, v3, v0

    sub-float/2addr v1, v3

    iget v3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ms39:F

    sget-object v4, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->time39:[F

    aget v4, v4, v0

    sub-float/2addr v3, v4

    div-float/2addr v3, v1

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v4, v3

    aget v5, p1, v0

    aget v6, p1, v2

    aget v7, p1, v0

    sub-float/2addr v6, v7

    mul-float/2addr v6, v3

    mul-float/2addr v6, v3

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v7, v3

    const/high16 v8, 0x40400000    # 3.0f

    sub-float/2addr v8, v7

    mul-float/2addr v6, v8

    add-float/2addr v5, v6

    mul-float/2addr v1, v3

    mul-float/2addr v1, v4

    invoke-virtual {p0, p1, v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->slope39([FI)F

    move-result v0

    mul-float/2addr v4, v0

    invoke-virtual {p0, p1, v2}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->slope39([FI)F

    move-result p1

    mul-float/2addr v3, p1

    sub-float/2addr v4, v3

    mul-float/2addr v1, v4

    add-float/2addr v5, v1

    return v5
.end method

.method public setAlpha(I)V
    .registers 2

    .line 77
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .line 77
    return-void
.end method

.method setup()V
    .registers 5

    .line 18
    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 19
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, 0x2

    const/4 v2, 0x0

    if-eqz v1, :cond_5e

    const/high16 v1, 0x437f0000    # 255.0f

    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dim:I

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/high16 v3, -0x1000000

    invoke-direct {v1, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shade:Landroid/graphics/drawable/ColorDrawable;

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shade:Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/ColorDrawable;->setBounds(Landroid/graphics/Rect;)V

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shade:Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/ColorDrawable;->setAlpha(I)V

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v1

    iget-object v3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shade:Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v1, v3}, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 20
    :try_start_42
    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v3, Landroid/view/WindowManager;

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iget-object v3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-interface {v1, v3, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_55
    .catch Ljava/lang/RuntimeException; {:try_start_42 .. :try_end_55} :catch_56

    goto :goto_5e

    :catch_56
    move-exception v1

    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v2, v2, 0x2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    throw v1

    .line 21
    :cond_5e
    :goto_5e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "desktop dim="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dim:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " system="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_7c

    const/4 v2, 0x1

    :cond_7c
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FlexDialog"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method slope39([FI)F
    .registers 6

    .line 65
    const/16 v0, 0xb

    if-ne p2, v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    add-int/lit8 v0, p2, 0x1

    aget v1, p1, v0

    aget v2, p1, p2

    sub-float/2addr v1, v2

    sget-object v2, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->time39:[F

    aget v0, v2, v0

    sget-object v2, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->time39:[F

    aget v2, v2, p2

    sub-float/2addr v0, v2

    div-float/2addr v1, v0

    if-nez p2, :cond_1a

    return v1

    :cond_1a
    aget v0, p1, p2

    add-int/lit8 v2, p2, -0x1

    aget p1, p1, v2

    sub-float/2addr v0, p1

    sget-object p1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->time39:[F

    aget p1, p1, p2

    sget-object p2, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->time39:[F

    aget p2, p2, v2

    sub-float/2addr p1, p2

    div-float/2addr v0, p1

    const/high16 p1, 0x40000000    # 2.0f

    mul-float/2addr p1, v1

    mul-float/2addr p1, v0

    add-float/2addr v1, v0

    div-float/2addr p1, v1

    return p1
.end method

.method start44()V
    .registers 6

    .line 50
    iget-boolean v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->waiting44:Z

    if-eqz v0, :cond_a1

    sget-object v0, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    if-ne v0, p0, :cond_a1

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_a1

    :cond_12
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->waiting44:Z

    iget v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->req44:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->req44:I

    .line 51
    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->snap44:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    if-nez v1, :cond_43

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->card:Landroid/graphics/RenderNode;
    invoke-virtual {v1}, Landroid/graphics/RenderNode;->hasDisplayList()Z
    move-result v1
    if-eqz v1, :no_card59
    const-string v1, "FlexDialog"
    const-string v4, "return59 RenderNode"
    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    goto :cond_43
    :no_card59
    const-string v1, "FlexDialog"

    const-string v4, "direct44"

    invoke-static {v1, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->generation:I

    add-int/2addr v1, v2

    iput v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->generation:I

    invoke-virtual {p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->clear()V

    invoke-virtual {p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->unshade()V

    sget-object v1, Lcn/ultraelysia/flexmotion/LaunchMotion;->hidden:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v1, v0}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    sput-object v3, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->done:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void

    .line 52
    :cond_43
    iget v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->generation:I

    add-int/2addr v0, v2

    iput v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->generation:I

    .line 53
    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_58

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    iput-object v3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->anim:Landroid/animation/ValueAnimator;

    .line 54
    :cond_58
    iget-boolean v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shown:Z

    if-nez v1, :cond_67

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    iput-boolean v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shown:Z

    .line 55
    :cond_67
    iput-boolean v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->closing:Z

    const/4 v1, 0x0

    iput v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->gain:F

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ph:F

    iput v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->p:F

    iput v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->py:F

    iput v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->pos:F

    .line 56
    new-instance v1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$$ExternalSyntheticLambda0;-><init>(Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;I)V

    .line 57
    iget-object v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isHardwareAccelerated()Z

    move-result v2

    if-eqz v2, :cond_8c

    iget-object v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/ViewTreeObserver;->registerFrameCommitCallback(Ljava/lang/Runnable;)V

    .line 58
    :cond_8c
    invoke-virtual {p0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->invalidateSelf()V

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    new-instance v2, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$$ExternalSyntheticLambda1;-><init>(Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;I)V

    const-wide/16 v3, 0x64

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 59
    return-void

    .line 50
    :cond_a1
    :goto_a1
    return-void
.end method

.method unshade()V
    .registers 3

    .line 24
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->frost41(I)V

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shade:Landroid/graphics/drawable/ColorDrawable;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v0

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shade:Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v0, v1}, Landroid/view/ViewOverlay;->remove(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shade:Landroid/graphics/drawable/ColorDrawable;

    :cond_16
    return-void
.end method
