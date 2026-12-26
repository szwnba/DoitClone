.class public Lim/doit/pro/github/ScheduledBackup;
.super Landroid/content/BroadcastReceiver;
.source "ScheduledBackup.java"


# static fields
.field static final ACTION_FIRE:Ljava/lang/String; = "im.doit.pro.github.ScheduledBackup.FIRE"

.field static final FIRST_HOUR:I = 0x9

.field private static final K_ENABLED:Ljava/lang/String; = "schedule_enabled"

.field static final LAST_HOUR:I = 0x17

.field private static final REQUEST_CODE:I = 0x1839

.field static final STEP_HOURS:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static cancel(Landroid/content/Context;)V
    .registers 2

    .line 68
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 69
    if-nez v0, :cond_b

    return-void

    .line 70
    :cond_b
    invoke-static {p0}, Lim/doit/pro/github/ScheduledBackup;->pending(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 71
    return-void
.end method

.method public static enabled(Landroid/content/Context;)Z
    .registers 3

    .line 26
    invoke-static {p0}, Lim/doit/pro/github/GitHubSync;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "schedule_enabled"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static isSlot(I)Z
    .registers 3

    .line 51
    const/16 v0, 0x9

    if-lt p0, v0, :cond_f

    const/16 v1, 0x17

    if-gt p0, v1, :cond_f

    sub-int/2addr p0, v0

    rem-int/lit8 p0, p0, 0x2

    if-nez p0, :cond_f

    const/4 p0, 0x1

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    :goto_10
    return p0
.end method

.method static nextSlot(J)J
    .registers 8

    .line 40
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 41
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 42
    const/16 v1, 0xc

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 43
    const/16 v1, 0xd

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 44
    const/16 v1, 0xe

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 45
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    const/4 v3, 0x1

    const/16 v4, 0xb

    cmp-long v5, v1, p0

    if-gtz v5, :cond_25

    invoke-virtual {v0, v4, v3}, Ljava/util/Calendar;->add(II)V

    .line 46
    :cond_25
    :goto_25
    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-static {p0}, Lim/doit/pro/github/ScheduledBackup;->isSlot(I)Z

    move-result p0

    if-nez p0, :cond_33

    invoke-virtual {v0, v4, v3}, Ljava/util/Calendar;->add(II)V

    goto :goto_25

    .line 47
    :cond_33
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    return-wide p0
.end method

.method private static pending(Landroid/content/Context;)Landroid/app/PendingIntent;
    .registers 4

    .line 74
    new-instance v0, Landroid/content/Intent;

    const-string v1, "im.doit.pro.github.ScheduledBackup.FIRE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 75
    const-class v1, Lim/doit/pro/github/ScheduledBackup;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 76
    const/16 v1, 0x1839

    const/high16 v2, 0x8000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method public static rescheduleIfNeeded(Landroid/content/Context;)V
    .registers 2

    .line 36
    invoke-static {p0}, Lim/doit/pro/github/ScheduledBackup;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {p0}, Lim/doit/pro/github/ScheduledBackup;->schedule(Landroid/content/Context;)V

    .line 37
    :cond_9
    return-void
.end method

.method static schedule(Landroid/content/Context;)V
    .registers 6

    .line 55
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 56
    if-nez v0, :cond_b

    return-void

    .line 57
    :cond_b
    invoke-static {p0}, Lim/doit/pro/github/ScheduledBackup;->pending(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object p0

    .line 58
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lim/doit/pro/github/ScheduledBackup;->nextSlot(J)J

    move-result-wide v1

    .line 60
    const/4 v3, 0x0

    :try_start_18
    invoke-virtual {v0, v3, v1, v2, p0}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_1c

    .line 64
    goto :goto_20

    .line 61
    :catchall_1c
    move-exception v4

    .line 63
    invoke-virtual {v0, v3, v1, v2, p0}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    .line 65
    :goto_20
    return-void
.end method

.method public static setEnabled(Landroid/content/Context;Z)V
    .registers 4

    .line 30
    invoke-static {p0}, Lim/doit/pro/github/GitHubSync;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "schedule_enabled"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 31
    if-eqz p1, :cond_17

    invoke-static {p0}, Lim/doit/pro/github/ScheduledBackup;->schedule(Landroid/content/Context;)V

    goto :goto_1a

    :cond_17
    invoke-static {p0}, Lim/doit/pro/github/ScheduledBackup;->cancel(Landroid/content/Context;)V

    .line 32
    :goto_1a
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 81
    if-nez p2, :cond_3

    return-void

    .line 82
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 83
    const-string v0, "im.doit.pro.github.ScheduledBackup.FIRE"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 85
    invoke-static {p1}, Lim/doit/pro/github/ScheduledBackup;->schedule(Landroid/content/Context;)V

    .line 86
    invoke-static {p1}, Lim/doit/pro/github/GitHubSync;->uploadSilent(Landroid/content/Context;)Z

    goto :goto_29

    .line 87
    :cond_16
    const-string v0, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    .line 88
    const-string v0, "android.intent.action.MY_PACKAGE_REPLACED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_29

    .line 89
    :cond_26
    invoke-static {p1}, Lim/doit/pro/github/ScheduledBackup;->rescheduleIfNeeded(Landroid/content/Context;)V

    .line 91
    :cond_29
    :goto_29
    return-void
.end method
