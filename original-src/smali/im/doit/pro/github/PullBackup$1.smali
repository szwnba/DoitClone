.class Lim/doit/pro/github/PullBackup$1;
.super Ljava/lang/Object;
.source "PullBackup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lim/doit/pro/github/PullBackup;->backup(Landroid/app/Activity;Lim/doit/pro/ui/component/pullrefresh/PullToRefreshLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$pull:Lim/doit/pro/ui/component/pullrefresh/PullToRefreshLayout;


# direct methods
.method constructor <init>(Lim/doit/pro/ui/component/pullrefresh/PullToRefreshLayout;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 14
    iput-object p1, p0, Lim/doit/pro/github/PullBackup$1;->val$pull:Lim/doit/pro/ui/component/pullrefresh/PullToRefreshLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 16
    const/4 v0, 0x0

    invoke-static {v0}, Lim/doit/pro/github/PullBackup;->access$002(Z)Z

    .line 17
    iget-object v0, p0, Lim/doit/pro/github/PullBackup$1;->val$pull:Lim/doit/pro/ui/component/pullrefresh/PullToRefreshLayout;

    if-eqz v0, :cond_f

    :try_start_8
    iget-object v0, p0, Lim/doit/pro/github/PullBackup$1;->val$pull:Lim/doit/pro/ui/component/pullrefresh/PullToRefreshLayout;

    invoke-virtual {v0}, Lim/doit/pro/ui/component/pullrefresh/PullToRefreshLayout;->setRefreshComplete()V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_e

    goto :goto_f

    :catchall_e
    move-exception v0

    .line 18
    :cond_f
    :goto_f
    return-void
.end method
