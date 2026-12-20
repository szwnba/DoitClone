package im.doit.pro.github;

import im.doit.pro.ui.component.pullrefresh.PullToRefreshLayout;

/**
 * r61: 任务清单下拉刷新劫持。
 * 原版 onRefreshStarted 发同步广播给已被中和的 DoitService（下拉无效果），
 * 现改为直接上传 GitHub 备份（复用 GitHubSync 管线，设置页入口不受影响）。
 */
public class PullBackup {
    private static volatile boolean busy = false;

    public static void backup(final android.app.Activity a, final PullToRefreshLayout pull) {
        final Runnable done = new Runnable() {
            @Override public void run() {
                busy = false;
                if (pull != null) { try { pull.setRefreshComplete(); } catch (Throwable t) {} }
            }
        };
        if (busy) { GitHubSync.toast(a, "正在备份，稍候…"); done.run(); return; }
        if (a == null || GitHubSync.token(a).length() == 0) {
            GitHubSync.toast(a, "未配置 GitHub 同步：设置 → GitHub 同步");
            done.run(); return;
        }
        busy = true;
        GitHubSync.doUpload(a, new Runnable() {
            @Override public void run() {
                GitHubSync.toast(a, "✓ 备份已上传到 GitHub");
                done.run();
            }
        }, new Runnable() {
            @Override public void run() { done.run(); }
        });
    }
}
