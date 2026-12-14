package cn.ultraelysia.flexmotion
import android.graphics.Paint
import android.graphics.Typeface
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.layout.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.nativeCanvas
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.semantics.*
import androidx.compose.ui.platform.LocalContext
import kotlin.math.cos
import kotlin.math.sin
@Composable internal fun LetterTitle(f:Float,values:List<Int>){
 val ctx=LocalContext.current
 val pref=ConfigProvider.prefs(ctx)
 val icon=remember(ctx){ctx.packageManager.getApplicationIcon(ctx.packageName).mutate()}
 val texture=remember(icon){android.graphics.Bitmap.createBitmap(192,192,android.graphics.Bitmap.Config.ARGB_8888).also{icon.setBounds(0,0,192,192);icon.draw(android.graphics.Canvas(it))}}
 val mesh=remember{FloatArray(17*17*2)}
 val ink=textColor().toArgb()
 val paint=remember{Paint(3).apply{typeface=Typeface.create("sans-serif-medium",0)}}
 val cam=remember{android.graphics.Camera()};val result=remember{FloatArray(3)}
  val k=f.coerceIn(0f,1f);val eased=k+.12f*k*(1f-k)
 val cfg=remember(values){(values+listOf(0,0,0,pref.getInt("springZ0",8000),pref.getInt("springR0",4000),8000,4000)).toIntArray()}
 Canvas(Modifier.fillMaxSize().semantics{contentDescription="FlexMotion"}){
  val d=density;val c=drawContext.canvas.nativeCanvas;val t=eased*.75f
  Demo.sample(t,true,.98f,cfg,result)
  val p=eased;val side=44*d
  val u=eased
  paint.color=ink;paint.textSize=(28-18*u)*d
  val x=28*d*(1-u)+(34*d-paint.measureText("FlexMotion")/2)*u
  val baseline=(40+54*u)*d
  val safe=baseline+paint.ascent()-5*d
  if(t>0f){
   val wave=4*p*(1-p);val v=maxOf(result[1]*(1-p),wave*.95f*minOf(1f,cfg[3]*.01f))
   val tilt=cfg[0]*.15f*v;val depth=cfg[1]*.01f*(1+cfg[2]*.00143f*v*cos(result[2]*3.49f))
   val z=.65f+.35f*p+.12f*wave
   cam.save();cam.setLocation(0f,0f,-maxOf(.7f,side/72f/maxOf(.01f,depth)));cam.rotateX(tilt*.89f);cam.rotateY(-tilt*.455f)
   val matrix=android.graphics.Matrix();cam.getMatrix(matrix);cam.restore();matrix.postRotate(-cfg[5]*.085f*v);matrix.postScale(z,z)
   var j=0;val bend=wave*(.08f+.0006f*cfg[2])
   for(row in 0..16)for(col in 0..16){val a=col/8f-1;val b=row/8f-1
    mesh[j++]=side*.5f*(a+bend*(1-b*b)*(1+.25f*a))
    mesh[j++]=side*.5f*(b+bend*(1-a*a)-bend*.6f*b)
   }
   matrix.mapPoints(mesh);var bottom=0f;var right=0f
   for(i in 0 until 289){bottom=maxOf(bottom,mesh[2*i+1]);right=maxOf(right,mesh[2*i])}
   c.save();c.translate(minOf((34-69*(1-p))*d,64*d-right),minOf((49-135*(1-p))*d,safe-bottom))
   paint.alpha=(255*p).toInt();c.drawBitmapMesh(texture,16,16,mesh,0,null,0,paint);c.restore();paint.alpha=255
  }
  c.drawText("FlexMotion",x,baseline,paint)
 }
}
