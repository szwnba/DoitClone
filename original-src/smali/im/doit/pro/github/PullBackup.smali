.class public Lim/doit/pro/github/PullBackup;
.super Ljava/lang/Object;
.source "PullBackup.java"


# static fields
.field private static volatile busy:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 11
    const/4 v0, 0x0

    sput-boolean v0, Lim/doit/pro/github/PullBackup;->busy:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .registers 1

    .line 10
    sput-boolean p0, Lim/doit/pro/github/PullBackup;->busy:Z

    return p0
.end method

.method public static backup(Landroid/app/Activity;Lim/doit/pro/ui/component/pullrefresh/PullToRefreshLayout;)V
    .registers 4

    .line 14
    new-instance v0, Lim/doit/pro/github/PullBackup$1;

    invoke-direct {v0, p1}, Lim/doit/pro/github/PullBackup$1;-><init>(Lim/doit/pro/ui/component/pullrefresh/PullToRefreshLayout;)V

    .line 20
    sget-boolean p1, Lim/doit/pro/github/PullBackup;->busy:Z

    if-eqz p1, :cond_12

    const-string p1, "\u6b63\u5728\u5907\u4efd\uff0c\u7a0d\u5019\u2026"

    invoke-static {p0, p1}, Lim/doit/pro/github/GitHubSync;->toast(Landroid/content/Context;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 21
    :cond_12
    if-eqz p0, :cond_30

    invoke-static {p0}, Lim/doit/pro/github/GitHubSync;->token(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_1f

    goto :goto_30

    .line 25
    :cond_1f
    const/4 p1, 0x1

    sput-boolean p1, Lim/doit/pro/github/PullBackup;->busy:Z

    .line 26
    new-instance p1, Lim/doit/pro/github/PullBackup$2;

    invoke-direct {p1, p0, v0}, Lim/doit/pro/github/PullBackup$2;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    new-instance v1, Lim/doit/pro/github/PullBackup$3;

    invoke-direct {v1, v0}, Lim/doit/pro/github/PullBackup$3;-><init>(Ljava/lang/Runnable;)V

    invoke-static {p0, p1, v1}, Lim/doit/pro/github/GitHubSync;->doUpload(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 34
    return-void

    .line 22
    :cond_30
    :goto_30
    const-string p1, "\u672a\u914d\u7f6e GitHub \u540c\u6b65\uff1a\u8bbe\u7f6e \u2192 GitHub \u540c\u6b65"

    invoke-static {p0, p1}, Lim/doit/pro/github/GitHubSync;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 23
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
