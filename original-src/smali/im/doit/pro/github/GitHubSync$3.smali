.class Lim/doit/pro/github/GitHubSync$3;
.super Ljava/lang/Object;
.source "GitHubSync.java"

# interfaces
.implements Lim/doit/pro/github/GitHubSync$Worker;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lim/doit/pro/github/GitHubSync;->doUpload(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 142
    invoke-static {}, Lim/doit/pro/github/GitHubSync;->access$000()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 144
    :try_start_a
    const-string v0, "\u4e0a\u4f20"

    invoke-static {p1, v0}, Lim/doit/pro/github/GitHubSync;->access$100(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_18

    .line 146
    invoke-static {}, Lim/doit/pro/github/GitHubSync;->access$000()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 147
    nop

    .line 148
    return-void

    .line 146
    :catchall_18
    move-exception p1

    invoke-static {}, Lim/doit/pro/github/GitHubSync;->access$000()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 147
    throw p1

    .line 142
    :cond_21
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u53e6\u4e00\u4e2a\u5907\u4efd\u6b63\u5728\u8fdb\u884c\uff0c\u8bf7\u7a0d\u5019\u518d\u8bd5"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
