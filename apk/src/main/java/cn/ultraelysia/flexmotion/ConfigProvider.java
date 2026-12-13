package cn.ultraelysia.flexmotion;

import android.content.*;
import android.database.*;
import android.net.Uri;

public final class ConfigProvider extends ContentProvider {
    static final Uri URI = Uri.parse("content://cn.ultraelysia.flexmotion.config/current");
    static SharedPreferences prefs(Context c) {
        return c.createDeviceProtectedStorageContext().getSharedPreferences("motion", Context.MODE_PRIVATE);
    }
    static int[] read(Context c) {
        var values = prefs(c).getAll();
        int[] out=new int[8];
        for(int i=0;i<7;i++)out[i]=value(values.get("pct115_"+i),100,0,200);
        out[7]=value(values.get("pct115_7"),1,0,1);
        return out;
    }
    private static int value(Object n, int def, int low, int high) {
        return n instanceof Integer ? Math.max(low, Math.min(high,(Integer)n)) : def;
    }
    public boolean onCreate() { return true; }
    public Cursor query(Uri uri,String[] projection,String selection,String[] args,String sort) {
        if (!URI.equals(uri)) throw new IllegalArgumentException();
        int[] v = read(getContext());
        MatrixCursor cursor = new MatrixCursor(new String[]{"angle","depth","flex","duration","pivot","roll","returnTime","iconRot"},1);
        cursor.addRow(new Object[]{v[0],v[1],v[2],v[3],v[4],v[5],v[6],v[7]});
        return cursor;
    }
    public String getType(Uri uri) { return URI.equals(uri) ? "vnd.android.cursor.item/vnd.cn.ultraelysia.flexmotion.config" : null; }
    public Uri insert(Uri uri,ContentValues v) { throw new UnsupportedOperationException(); }
    public int delete(Uri uri,String where,String[] args) { throw new UnsupportedOperationException(); }
    public int update(Uri uri,ContentValues v,String where,String[] args) { throw new UnsupportedOperationException(); }
}
