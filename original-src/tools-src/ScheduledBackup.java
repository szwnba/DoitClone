package im.doit.pro.github;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

import java.util.Calendar;

/**
 * r62: 定时备份。每天 9:00–23:00 每隔 2 小时静默上传一次（9/11/…/23 点，共 8 次）。
 * 用"单次精确闹钟 + 每次触发后重排下一个"：重复闹钟在 Doze 下会被系统推迟。
 * 开机完成 / 应用升级完成后由系统广播拉起重排，不依赖 BootReceiver（其方法体被登录条件包住）。
 */
public class ScheduledBackup extends BroadcastReceiver {

    static final String ACTION_FIRE = "im.doit.pro.github.ScheduledBackup.FIRE";
    static final int FIRST_HOUR = 9;
    static final int LAST_HOUR = 23;
    static final int STEP_HOURS = 2;
    private static final String K_ENABLED = "schedule_enabled";
    private static final int REQUEST_CODE = 6201;

    public static boolean enabled(Context c) {
        return GitHubSync.prefs(c).getBoolean(K_ENABLED, false);
    }

    public static void setEnabled(Context c, boolean on) {
        GitHubSync.prefs(c).edit().putBoolean(K_ENABLED, on).commit();
        if (on) schedule(c); else cancel(c);
    }

    /** 开机 / 升级后调用：开关是开着的就补排闹钟 */
    public static void rescheduleIfNeeded(Context c) {
        if (enabled(c)) schedule(c);
    }

    static long nextSlot(long now) {
        Calendar cal = Calendar.getInstance();
        cal.setTimeInMillis(now);
        cal.set(Calendar.MINUTE, 0);
        cal.set(Calendar.SECOND, 0);
        cal.set(Calendar.MILLISECOND, 0);
        if (cal.getTimeInMillis() <= now) cal.add(Calendar.HOUR_OF_DAY, 1);
        while (!isSlot(cal.get(Calendar.HOUR_OF_DAY))) cal.add(Calendar.HOUR_OF_DAY, 1);
        return cal.getTimeInMillis();
    }

    private static boolean isSlot(int hour) {
        return hour >= FIRST_HOUR && hour <= LAST_HOUR && (hour - FIRST_HOUR) % STEP_HOURS == 0;
    }

    static void schedule(Context c) {
        AlarmManager am = (AlarmManager) c.getSystemService(Context.ALARM_SERVICE);
        if (am == null) return;
        PendingIntent pi = pending(c);
        long at = nextSlot(System.currentTimeMillis());
        try {
            am.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi);
        } catch (Throwable t) {
            // 系统收回精确闹钟权限时退回非精确闹钟（可能延迟，但不会漏掉整段）
            am.set(AlarmManager.RTC_WAKEUP, at, pi);
        }
    }

    static void cancel(Context c) {
        AlarmManager am = (AlarmManager) c.getSystemService(Context.ALARM_SERVICE);
        if (am == null) return;
        am.cancel(pending(c));
    }

    private static PendingIntent pending(Context c) {
        Intent i = new Intent(ACTION_FIRE);
        i.setClass(c, ScheduledBackup.class);
        return PendingIntent.getBroadcast(c, REQUEST_CODE, i, PendingIntent.FLAG_UPDATE_CURRENT);
    }

    @Override
    public void onReceive(Context context, Intent intent) {
        if (intent == null) return;
        String action = intent.getAction();
        if (ACTION_FIRE.equals(action)) {
            // 先重排下一个时间点，再上传——无论上传成败，后续排程都不丢
            schedule(context);
            GitHubSync.uploadSilent(context);
        } else if (Intent.ACTION_BOOT_COMPLETED.equals(action)
                || Intent.ACTION_MY_PACKAGE_REPLACED.equals(action)) {
            rescheduleIfNeeded(context);
        }
    }
}
