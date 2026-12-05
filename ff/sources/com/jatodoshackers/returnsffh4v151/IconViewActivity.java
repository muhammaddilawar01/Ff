package com.jatodoshackers.returnsffh4v151;

import android.app.ActivityOptions;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.util.SparseBooleanArray;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.view.accessibility.AccessibilityEventCompat;
import androidx.exifinterface.media.ExifInterface;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import com.bumptech.glide.Glide;
import com.github.chrisbanes.photoview.PhotoView;
import com.github.chrisbanes.photoview.PhotoViewAttacher;
import com.google.firebase.FirebaseApp;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Random;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes88.dex */
public class IconViewActivity extends AppCompatActivity {
    private TimerTask t;
    private TextView textview1;
    private ViewPager viewpager1;
    private Timer _timer = new Timer();
    private String icon_url = "";
    private double current_page = 0.0d;
    private ArrayList<HashMap<String, Object>> map_imagens = new ArrayList<>();
    private Intent intent = new Intent();

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.icon_view);
        initialize(bundle);
        FirebaseApp.initializeApp(this);
        initializeLogic();
    }

    private void initialize(Bundle bundle) {
        this.viewpager1 = (ViewPager) findViewById(R.id.viewpager1);
        this.textview1 = (TextView) findViewById(R.id.textview1);
    }

    private void initializeLogic() {
        if (Build.VERSION.SDK_INT > 19) {
            Window window = getWindow();
            window.clearFlags(AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL);
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(-14079944);
        }
        getWindow().getDecorView().setBackgroundColor(-14079944);
        HashMap<String, Object> map = new HashMap<>();
        map.put("imagem", getIntent().getStringExtra("icon"));
        this.map_imagens.add(map);
        HashMap<String, Object> map2 = new HashMap<>();
        map2.put("imagem", getIntent().getStringExtra("icon2"));
        this.map_imagens.add(map2);
        HashMap<String, Object> map3 = new HashMap<>();
        map3.put("imagem", getIntent().getStringExtra("icon3"));
        this.map_imagens.add(map3);
        this.viewpager1.setAdapter(new Viewpager1Adapter(this.map_imagens));
        this.viewpager1.getAdapter().notifyDataSetChanged();
        if (getIntent().getStringExtra("tela").equals("0")) {
            this.viewpager1.setCurrentItem(0);
        }
        if (getIntent().getStringExtra("tela").equals("1")) {
            this.viewpager1.setCurrentItem(1);
        }
        if (getIntent().getStringExtra("tela").equals(ExifInterface.GPS_MEASUREMENT_2D)) {
            this.viewpager1.setCurrentItem(2);
        }
    }

    public void _GetTransition(View view, String str) {
        view.setTransitionName(str);
    }

    public void _StartTransitionActivity(Intent intent, View view, String str) {
        view.setTransitionName(str);
        startActivity(intent, ActivityOptions.makeSceneTransitionAnimation(this, view, str).toBundle());
    }

    public class Viewpager1Adapter extends PagerAdapter {
        Context _context;
        ArrayList<HashMap<String, Object>> _data;

        public Viewpager1Adapter(Context context, ArrayList<HashMap<String, Object>> arrayList) {
            this._context = context;
            this._data = arrayList;
        }

        public Viewpager1Adapter(ArrayList<HashMap<String, Object>> arrayList) {
            this._context = IconViewActivity.this.getApplicationContext();
            this._data = arrayList;
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public int getCount() {
            return this._data.size();
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public boolean isViewFromObject(View view, Object obj) {
            return view == obj;
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public void destroyItem(ViewGroup viewGroup, int i, Object obj) {
            viewGroup.removeView((View) obj);
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public int getItemPosition(Object obj) {
            return super.getItemPosition(obj);
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public CharSequence getPageTitle(int i) {
            return "page " + String.valueOf(i);
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public Object instantiateItem(ViewGroup viewGroup, int i) {
            View viewInflate = LayoutInflater.from(this._context).inflate(R.layout.empty, viewGroup, false);
            final PhotoView photoView = (PhotoView) viewInflate.findViewById(R.id.icon);
            Glide.with(IconViewActivity.this.getApplicationContext()).load(Uri.parse(this._data.get(i).get("imagem").toString())).into(photoView);
            IconViewActivity.this.t = new TimerTask() { // from class: com.jatodoshackers.returnsffh4v151.IconViewActivity.Viewpager1Adapter.1
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    IconViewActivity iconViewActivity = IconViewActivity.this;
                    final PhotoView photoView2 = photoView;
                    iconViewActivity.runOnUiThread(new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.IconViewActivity.Viewpager1Adapter.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            new PhotoViewAttacher(photoView2).update();
                        }
                    });
                }
            };
            IconViewActivity.this._timer.schedule(IconViewActivity.this.t, 500L);
            viewGroup.addView(viewInflate);
            return viewInflate;
        }
    }

    @Deprecated
    public void showMessage(String str) {
        Toast.makeText(getApplicationContext(), str, 0).show();
    }

    @Deprecated
    public int getLocationX(View view) {
        int[] iArr = new int[2];
        view.getLocationInWindow(iArr);
        return iArr[0];
    }

    @Deprecated
    public int getLocationY(View view) {
        int[] iArr = new int[2];
        view.getLocationInWindow(iArr);
        return iArr[1];
    }

    @Deprecated
    public int getRandom(int i, int i2) {
        return new Random().nextInt((i2 - i) + 1) + i;
    }

    @Deprecated
    public ArrayList<Double> getCheckedItemPositionsToArray(ListView listView) {
        ArrayList<Double> arrayList = new ArrayList<>();
        SparseBooleanArray checkedItemPositions = listView.getCheckedItemPositions();
        for (int i = 0; i < checkedItemPositions.size(); i++) {
            if (checkedItemPositions.valueAt(i)) {
                arrayList.add(Double.valueOf(checkedItemPositions.keyAt(i)));
            }
        }
        return arrayList;
    }

    @Deprecated
    public float getDip(int i) {
        return TypedValue.applyDimension(1, i, getResources().getDisplayMetrics());
    }

    @Deprecated
    public int getDisplayWidthPixels() {
        return getResources().getDisplayMetrics().widthPixels;
    }

    @Deprecated
    public int getDisplayHeightPixels() {
        return getResources().getDisplayMetrics().heightPixels;
    }
}
