package cn.ultraelysia.flexmotion;

import android.app.Application;
import android.app.AndroidAppHelper;
import android.content.*;
import android.database.*;
import android.os.*;
import android.util.Log;
import de.robv.android.xposed.*;
import de.robv.android.xposed.callbacks.XC_LoadPackage.LoadPackageParam;

public final class Entry implements IXposedHookLoadPackage {
    public static native void setConfig(int angle, int depth, int flex, int duration,int pivot,int roll,int returnTime,int iconRot);
    private static final String TAG = "FlexMotion";
    private static Handler worker;
    public void handleLoadPackage(LoadPackageParam p) {
        if (!"com.miui.home".equals(p.packageName)) return;
        try {
            System.loadLibrary("flex");
            Application app = AndroidAppHelper.currentApplication();
            if (app != null && "com.miui.home".equals(app.getPackageName())) start(app);
            else XposedHelpers.findAndHookMethod(Application.class,"attach",Context.class,new XC_MethodHook(){
                protected void afterHookedMethod(MethodHookParam param) {
                    start((Application)param.thisObject);
                }
            });
        } catch (Throwable t) { Log.e(TAG,"init",t); }
        new Handler(Looper.getMainLooper()).postDelayed(()->{try{Application a=AndroidAppHelper.currentApplication();if(a!=null)start(a);}catch(Throwable ignored){}},1800);
    }
    private static synchronized void start(Application app) {
        if (worker != null || !"com.miui.home".equals(app.getPackageName())) return;
        HandlerThread thread = new HandlerThread("FlexMotion-config");
        thread.start();
        worker = new Handler(thread.getLooper());
        worker.post(() -> {
            ContentResolver r = app.getContentResolver();
            Runnable reload = new Runnable() {
                int retries;
                public void run() {
                    try (Cursor c = r.query(android.net.Uri.parse("content://cn.ultraelysia.flexmotion.config/current"),null,null,null,null)) {
                        if (c == null || !c.moveToFirst()) throw new IllegalStateException("no config");
                        setConfig(c.getInt(0),c.getInt(1),c.getInt(2),c.getInt(3),c.getColumnCount()>4?c.getInt(4):90,c.getColumnCount()>5?c.getInt(5):Math.round(c.getInt(0)*.31f),c.getColumnCount()>6?c.getInt(6):150,c.getColumnCount()>7?c.getInt(7):0);
                        retries = 0;
                    } catch (UnsatisfiedLinkError e) { Log.w(TAG,"setConfig unavailable",e); }
                    catch (RuntimeException e) {
                        Log.w(TAG,"read config",e);
                        if (++retries <= 3) worker.postDelayed(this,2000);
                    }
                }
            };
            try {
                r.registerContentObserver(android.net.Uri.parse("content://cn.ultraelysia.flexmotion.config/current"),false,new ContentObserver(worker){
                    public void onChange(boolean self) {
                        worker.removeCallbacks(reload);
                        worker.postDelayed(reload,60);
                    }
                });
            } catch (RuntimeException e) { Log.w(TAG,"observer",e); }
            reload.run();
        });
    }
}
