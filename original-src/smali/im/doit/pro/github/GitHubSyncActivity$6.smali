.class Lim/doit/pro/github/GitHubSyncActivity$6;
.super Ljava/lang/Object;
.source "GitHubSyncActivity.java"

# interfaces
.implements Lim/doit/pro/ui/component/LabelSwitchButton$OnSwitchCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lim/doit/pro/github/GitHubSyncActivity;->wireSchedule()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lim/doit/pro/github/GitHubSyncActivity;

.field final synthetic val$sw:Lim/doit/pro/ui/component/LabelSwitchButton;


# direct methods
.method constructor <init>(Lim/doit/pro/github/GitHubSyncActivity;Lim/doit/pro/ui/component/LabelSwitchButton;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lim/doit/pro/github/GitHubSyncActivity$6;->this$0:Lim/doit/pro/github/GitHubSyncActivity;

    iput-object p2, p0, Lim/doit/pro/github/GitHubSyncActivity$6;->val$sw:Lim/doit/pro/ui/component/LabelSwitchButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChange(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 82
    if-eqz p2, :cond_1c

    iget-object p1, p0, Lim/doit/pro/github/GitHubSyncActivity$6;->this$0:Lim/doit/pro/github/GitHubSyncActivity;

    invoke-static {p1}, Lim/doit/pro/github/GitHubSync;->token(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_1c

    .line 83
    iget-object p1, p0, Lim/doit/pro/github/GitHubSyncActivity$6;->this$0:Lim/doit/pro/github/GitHubSyncActivity;

    const-string p2, "\u8bf7\u5148\u914d\u7f6e GitHub Token"

    invoke-static {p1, p2}, Lim/doit/pro/github/GitHubSync;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 84
    iget-object p1, p0, Lim/doit/pro/github/GitHubSyncActivity$6;->val$sw:Lim/doit/pro/ui/component/LabelSwitchButton;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lim/doit/pro/ui/component/LabelSwitchButton;->setChecked(Z)V

    .line 85
    return-void

    .line 87
    :cond_1c
    iget-object p1, p0, Lim/doit/pro/github/GitHubSyncActivity$6;->this$0:Lim/doit/pro/github/GitHubSyncActivity;

    invoke-static {p1, p2}, Lim/doit/pro/github/ScheduledBackup;->setEnabled(Landroid/content/Context;Z)V

    .line 88
    iget-object p1, p0, Lim/doit/pro/github/GitHubSyncActivity$6;->this$0:Lim/doit/pro/github/GitHubSyncActivity;

    if-eqz p2, :cond_28

    .line 89
    const-string p2, "\u5df2\u5f00\u542f\uff1a\u6bcf\u5929 9\u201323 \u70b9\uff0c\u6bcf 2 \u5c0f\u65f6\u81ea\u52a8\u5907\u4efd"

    goto :goto_2a

    .line 90
    :cond_28
    const-string p2, "\u5df2\u5173\u95ed\u5b9a\u65f6\u5907\u4efd"

    .line 88
    :goto_2a
    invoke-static {p1, p2}, Lim/doit/pro/github/GitHubSync;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 91
    return-void
.end method
