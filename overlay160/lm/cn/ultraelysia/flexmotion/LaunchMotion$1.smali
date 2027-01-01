.class Lcn/ultraelysia/flexmotion/LaunchMotion$1;
.super Ljava/lang/Object;
.source "LaunchMotion.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/ultraelysia/flexmotion/LaunchMotion;->enter(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$h:Landroid/view/View;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 15
    iput-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$1;->val$v:Landroid/view/View;

    iput-object p2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$1;->val$h:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .registers 6

    .line 15
    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$1;->val$v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$1;->val$v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$1;->val$h:Landroid/view/View;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_5e

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-eqz v1, :cond_5e

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$1;->val$h:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_23

    goto :goto_5e

    :cond_23
    const/4 v1, 0x0

    :try_start_24
    new-instance v3, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v4, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$1;->val$h:Landroid/view/View;

    invoke-direct {v3, v4, v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;-><init>(Landroid/view/View;Landroid/view/View;)V

    sput-object v3, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    invoke-virtual {v0, v3}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    invoke-virtual {v3}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->setup()V

    invoke-virtual {v3, v1}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->play(Z)V
    :try_end_36
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_36} :catch_37

    goto :goto_5e

    :catch_37
    move-exception v3

    sget-object v4, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    if-eqz v4, :cond_46

    sget-object v4, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    invoke-virtual {v4}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->clear()V

    sget-object v4, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    invoke-virtual {v4}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->unshade()V

    :cond_46
    sget-object v4, Lcn/ultraelysia/flexmotion/LaunchMotion;->hidden:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v4, v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    const/4 v1, 0x0

    sput-object v1, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    const-string v0, "FlexDialog"

    const-string v1, "fallback"

    invoke-static {v0, v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_5e
    :goto_5e
    return v2
.end method
