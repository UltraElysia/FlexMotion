package cn.ultraelysia.flexmotion;
import android.app.Activity;import android.content.*;import android.graphics.*;import android.view.View;
public final class Frost implements kotlin.jvm.functions.Function1 {
 static java.lang.ref.WeakReference<View> ref=new java.lang.ref.WeakReference<>(null);
 static Bitmap image;
 public static void bind(View v){if(ref.get()==v)return;ref=new java.lang.ref.WeakReference<>(v);image=null;
 Context c=v.getContext();while(c instanceof ContextWrapper && !(c instanceof Activity)){Context next=((ContextWrapper)c).getBaseContext();if(next==c)return;c=next;}
 if(!(c instanceof Activity))return;View root=((Activity)c).getWindow().getDecorView();if(root==v.getRootView()||root.getWidth()<1)return;
 ((Runnable)()->{if(ref.get()!=v||!v.isAttachedToWindow())return;try{Bitmap b=Bitmap.createBitmap(88,Math.max(1,88*root.getHeight()/root.getWidth()),Bitmap.Config.ARGB_8888);Canvas g=new Canvas(b);g.scale(88f/root.getWidth(),88f/root.getWidth());root.draw(g);Bitmap t=Bitmap.createScaledBitmap(b,19,Math.max(1,b.getHeight()*19/88),true);image=Bitmap.createScaledBitmap(t,18,Math.max(1,b.getHeight()*18/88),true);v.invalidate();}catch(RuntimeException ignored){}}).run();}
 public Object invoke(Object obj){MainActivityKt.paintFrost(obj);return kotlin.Unit.INSTANCE;}
 public static void paint(Canvas c,long size){View v=ref.get();if(v==null)return;float w=Float.intBitsToFloat((int)(size>>>32)),h=Float.intBitsToFloat((int)size);if(!(w>1&&h>1))return;
 boolean dark=(v.getResources().getConfiguration().uiMode&48)==32;Paint p=new Paint(3);RectF r=new RectF(0,0,w,h);Bitmap b=image;
 if(b!=null){float W=Math.max(w,v.getResources().getDisplayMetrics().widthPixels),H=W*b.getHeight()/b.getWidth();c.drawBitmap(b,null,new RectF((w-W)/2,(h-H)/2,(w+W)/2,(h+H)/2),p);}else c.drawColor(dark?0xff24242a:0xffe7e9ed);
 p.setShader(new LinearGradient(0,0,w*.25f,h,dark?0x8522242c:0x88ffffff,dark?0x78191b20:0x68f3f5f9,Shader.TileMode.CLAMP));c.drawRect(r,p);
 p.setShader(new LinearGradient(0,0,0,h,new int[]{0xcfffffff,0x19ffffff,0x00ffffff,0x28ffffff},new float[]{0,.022f,.33f,1},Shader.TileMode.CLAMP));c.drawRect(r,p);}

// Same 24 samples per quadrant as SquircleShapeKt. Blend corresponding
// vertices rather than switching path types near the button.
private static final float[] C=new float[25], S=new float[25];
static {for(int i=0;i<=24;i++){C[i]=(float)Math.sin(i*Math.PI/48);S[i]=(float)Math.sqrt(C[i]);}}
public static void mask(Path p,RectF b,float r){
 float m=Math.min(b.width(),b.height())*.5f;if(!(m>0))return;
 r=Math.max(0,Math.min(m,r));float u=Math.max(0,(r/m-.55f)/.45f);u=u*u*(3-2*u);
 float l=b.left+r,t=b.top+r,x=b.right-r,y=b.bottom-r;
 p.moveTo(l,b.top);
 for(int q=0;q<4;q++)for(int i=0;i<=24;i++){
  int j=24-i;float a=r*(S[i]+u*(C[i]-S[i])),z=r*(S[j]+u*(C[j]-S[j]));
  switch(q){case 0:p.lineTo(x+a,t-z);break;case 1:p.lineTo(x+z,y+a);break;
   case 2:p.lineTo(l-a,y+z);break;default:p.lineTo(l-z,t-a);}
 }p.close();
}
public static final class Rim extends android.graphics.drawable.GradientDrawable {
 private final Path path=new Path();private final Paint fill=new Paint(1),edge=new Paint(1);
 private final int[] colors; private float radius;
 public Rim(Orientation o,int[] colors){super(o,colors);this.colors=colors;}
 @Override public void setCornerRadius(float r){radius=r;}
 @Override public void setStroke(int w,int color){edge.setStyle(Paint.Style.STROKE);edge.setStrokeWidth(2*w);edge.setColor(color);}
 @Override protected void onBoundsChange(Rect b){super.onBoundsChange(b);path.rewind();mask(path,new RectF(b),radius);fill.setShader(new LinearGradient(0,b.top,0,b.bottom,colors, null, Shader.TileMode.CLAMP));}
 @Override public void draw(Canvas c){int n=c.save();c.clipPath(path);c.drawPaint(fill);c.drawPath(path,edge);c.restoreToCount(n);}
}
}
