.class Lim/doit/pro/github/GitHubSync$4;
.super Ljava/lang/Object;
.source "GitHubSync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lim/doit/pro/github/GitHubSync;->uploadSilent(Landroid/content/Context;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 156
    iput-object p1, p0, Lim/doit/pro/github/GitHubSync$4;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 160
    :try_start_0
    iget-object v0, p0, Lim/doit/pro/github/GitHubSync$4;->val$c:Landroid/content/Context;

    const-string v1, "\u5b9a\u65f6\u4e0a\u4f20"

    invoke-static {v0, v1}, Lim/doit/pro/github/GitHubSync;->access$100(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_f

    .line 164
    :goto_7
    invoke-static {}, Lim/doit/pro/github/GitHubSync;->access$000()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 165
    goto :goto_18

    .line 161
    :catchall_f
    move-exception v0

    .line 162
    :try_start_10
    const-string v1, "DoitBackup"

    const-string v2, "scheduled backup failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_17
    .catchall {:try_start_10 .. :try_end_17} :catchall_19

    goto :goto_7

    .line 166
    :goto_18
    return-void

    .line 164
    :catchall_19
    move-exception v0

    invoke-static {}, Lim/doit/pro/github/GitHubSync;->access$000()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 165
    goto :goto_23

    :goto_22
    throw v0

    :goto_23
    goto :goto_22
.end method
