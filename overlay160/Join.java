package cn.ultraelysia.flexmotion;
import androidx.compose.runtime.MutableState;
import java.io.*;
public final class Join implements kotlin.jvm.functions.Function1 {
 static final String KEY="debug.flexmotion.join",OFF="42,98,0,0,0,100,100",ON="30,100,100,100,100,100,100";
 final MutableState state;static volatile boolean value=true;
 static {workerInit();} private static void workerInit(){new Thread(Join::read).start();} public static boolean preview(){return value;}
 public Join(MutableState s){state=s;}
 public static Boolean read(){try(BufferedReader r=new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec(new String[]{"getprop",KEY}).getInputStream()))){value=!OFF.equals(r.readLine());}catch(Exception ignored){}return value;}
 static final java.util.concurrent.Executor worker=java.util.concurrent.Executors.newSingleThreadExecutor();
 public Object invoke(Object arg){boolean on=(Boolean)arg; state.setValue(arg);worker.execute(()->{boolean ok=false;try{String val=on?ON:OFF;Process p=Runtime.getRuntime().exec(new String[]{"su","-c","setprop "+KEY+" && getprop "+KEY});try(BufferedReader r=new BufferedReader(new InputStreamReader(p.getInputStream()))){ok=val.equals(r.readLine())&&p.waitFor()==0;}}catch(Exception ignored){}if(ok)value=on;else new android.os.Handler(android.os.Looper.getMainLooper()).post(()->state.setValue(value));});return kotlin.Unit.INSTANCE;}
}