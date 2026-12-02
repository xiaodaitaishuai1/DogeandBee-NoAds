.class public final Lcom/flurry/sdk/ga;
.super Lcom/flurry/sdk/f;
.source "SourceFile"

# interfaces
.implements Lcom/flurry/sdk/gd;


# static fields
.field protected static a:Ljava/io/BufferedOutputStream;

.field private static d:I


# instance fields
.field private b:Lcom/flurry/sdk/gc;

.field private e:Ljava/util/concurrent/locks/ReentrantLock;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 38
    sget-object v0, Lcom/flurry/sdk/ex$a;->a:Lcom/flurry/sdk/ex$a;

    invoke-static {v0}, Lcom/flurry/sdk/ex;->a(Lcom/flurry/sdk/ex$a;)Lcom/flurry/sdk/e;

    move-result-object v0

    const-string v1, "BufferedFrameAppender"

    invoke-direct {p0, v1, v0}, Lcom/flurry/sdk/f;-><init>(Ljava/lang/String;Lcom/flurry/sdk/h;)V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lcom/flurry/sdk/ga;->b:Lcom/flurry/sdk/gc;

    .line 30
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>(Z)V

    iput-object v0, p0, Lcom/flurry/sdk/ga;->e:Ljava/util/concurrent/locks/ReentrantLock;

    .line 41
    new-instance v0, Lcom/flurry/sdk/gc;

    invoke-direct {v0}, Lcom/flurry/sdk/gc;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/ga;->b:Lcom/flurry/sdk/gc;

    return-void
.end method

.method static synthetic a(Lcom/flurry/sdk/ga;)Ljava/util/concurrent/locks/ReentrantLock;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/flurry/sdk/ga;->e:Ljava/util/concurrent/locks/ReentrantLock;

    return-object p0
.end method

.method static synthetic a(Lcom/flurry/sdk/ga;Lcom/flurry/sdk/jq;)V
    .locals 4

    .line 2084
    sget v0, Lcom/flurry/sdk/ga;->d:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lcom/flurry/sdk/ga;->d:I

    .line 2088
    iget-object p0, p0, Lcom/flurry/sdk/ga;->b:Lcom/flurry/sdk/gc;

    invoke-virtual {p0, p1}, Lcom/flurry/sdk/gc;->a(Lcom/flurry/sdk/jq;)[B

    move-result-object p0

    const-string v0, "BufferedFrameAppender"

    const/4 v2, 0x2

    if-eqz p0, :cond_0

    .line 2091
    :try_start_0
    sget-object v3, Lcom/flurry/sdk/ga;->a:Ljava/io/BufferedOutputStream;

    invoke-virtual {v3, p0}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 2092
    sget-object p0, Lcom/flurry/sdk/ga;->a:Ljava/io/BufferedOutputStream;

    invoke-virtual {p0}, Ljava/io/BufferedOutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 2095
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Error appending frame:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, v0, p0}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v1, 0x0

    .line 2099
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "Appending Frame "

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/flurry/sdk/jq;->a()Lcom/flurry/sdk/jo;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " frameSaved:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " frameCount:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p1, Lcom/flurry/sdk/ga;->d:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, v0, p0}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    const/4 v0, 0x2

    const-string v1, "BufferedFrameAppender"

    const-string v2, "Close"

    .line 104
    invoke-static {v0, v1, v2}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Lcom/flurry/sdk/ga;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v0, 0x0

    .line 109
    :try_start_0
    sput v0, Lcom/flurry/sdk/ga;->d:I

    .line 112
    sget-object v0, Lcom/flurry/sdk/ga;->a:Ljava/io/BufferedOutputStream;

    invoke-static {v0}, Lcom/flurry/sdk/dz;->a(Ljava/io/Closeable;)V

    const/4 v0, 0x0

    .line 113
    sput-object v0, Lcom/flurry/sdk/ga;->a:Ljava/io/BufferedOutputStream;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 115
    iget-object v0, p0, Lcom/flurry/sdk/ga;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/flurry/sdk/ga;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 116
    throw v0
.end method

.method public final a(Lcom/flurry/sdk/jq;)V
    .locals 3

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Appending Frame:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/flurry/sdk/jq;->a()Lcom/flurry/sdk/jo;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    const-string v2, "BufferedFrameAppender"

    invoke-static {v1, v2, v0}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    .line 69
    new-instance v0, Lcom/flurry/sdk/ga$2;

    invoke-direct {v0, p0, p1}, Lcom/flurry/sdk/ga$2;-><init>(Lcom/flurry/sdk/ga;Lcom/flurry/sdk/jq;)V

    invoke-virtual {p0, v0}, Lcom/flurry/sdk/ga;->runSync(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final a(Lcom/flurry/sdk/jq;Lcom/flurry/sdk/gd$a;)V
    .locals 3

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Appending Frame:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/flurry/sdk/jq;->a()Lcom/flurry/sdk/jo;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    const-string v2, "BufferedFrameAppender"

    invoke-static {v1, v2, v0}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    .line 49
    new-instance v0, Lcom/flurry/sdk/ga$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/flurry/sdk/ga$1;-><init>(Lcom/flurry/sdk/ga;Lcom/flurry/sdk/jq;Lcom/flurry/sdk/gd$a;)V

    invoke-virtual {p0, v0}, Lcom/flurry/sdk/ga;->runAsync(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x2

    const-string v1, "BufferedFrameAppender"

    const-string v2, "Open"

    .line 121
    invoke-static {v0, v1, v2}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    .line 125
    iget-object v0, p0, Lcom/flurry/sdk/ga;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v0, 0x1

    const/4 v2, 0x0

    .line 129
    :try_start_0
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_1

    .line 131
    invoke-static {v3}, Lcom/flurry/sdk/dy;->a(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 133
    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Frame file: Error creating directory for :"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 135
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 139
    :cond_1
    :goto_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 140
    new-instance v3, Ljava/io/BufferedOutputStream;

    invoke-direct {v3, p1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    sput-object v3, Lcom/flurry/sdk/ga;->a:Ljava/io/BufferedOutputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 142
    :try_start_1
    sput v2, Lcom/flurry/sdk/ga;->d:I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_1
    move-exception p1

    const/4 v0, 0x0

    :goto_1
    const/4 v2, 0x6

    .line 144
    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Error in opening file:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " Message:"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, v1, p1}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 147
    :goto_2
    iget-object p1, p0, Lcom/flurry/sdk/ga;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v0

    :goto_3
    iget-object p2, p0, Lcom/flurry/sdk/ga;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 148
    throw p1
.end method

.method public final b()V
    .locals 10

    .line 158
    iget-object v0, p0, Lcom/flurry/sdk/ga;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 160
    :try_start_0
    invoke-virtual {p0}, Lcom/flurry/sdk/ga;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 161
    invoke-virtual {p0}, Lcom/flurry/sdk/ga;->a()V

    .line 165
    :cond_0
    new-instance v0, Lcom/flurry/sdk/js;

    invoke-static {}, Lcom/flurry/sdk/ff;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "currentFile"

    invoke-direct {v0, v1, v2}, Lcom/flurry/sdk/js;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    new-instance v1, Ljava/io/File;

    iget-object v2, v0, Lcom/flurry/sdk/js;->a:Ljava/lang/String;

    iget-object v3, v0, Lcom/flurry/sdk/js;->b:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    invoke-static {v1}, Lcom/flurry/sdk/gb;->a(Ljava/io/File;)Lcom/flurry/sdk/be$b;

    move-result-object v2

    .line 170
    sget-object v3, Lcom/flurry/sdk/be$b;->b:Lcom/flurry/sdk/be$b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "BufferedFrameAppender"

    if-eq v2, v3, :cond_1

    .line 171
    :try_start_1
    invoke-static {}, Lcom/flurry/sdk/be;->a()Lcom/flurry/sdk/be;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/flurry/sdk/be;->a(Lcom/flurry/sdk/be$b;)V

    .line 1100
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v0

    const/4 v1, 0x5

    .line 174
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "File deleted status: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " InProgress."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v4, v0}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 176
    :cond_1
    new-instance v1, Lcom/flurry/sdk/js;

    invoke-static {}, Lcom/flurry/sdk/ff;->b()Ljava/lang/String;

    move-result-object v2

    .line 1163
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "completed-%d"

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const/4 v9, 0x0

    aput-object v8, v7, v9

    invoke-static {v3, v5, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 176
    invoke-direct {v1, v2, v3}, Lcom/flurry/sdk/js;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    aput-object v0, v3, v9

    aput-object v1, v3, v6

    .line 2031
    invoke-static {v3}, Lcom/flurry/sdk/fg;->a([Ljava/lang/Object;)Z

    move-result v3

    const/4 v5, 0x4

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    new-array v3, v5, [Ljava/lang/String;

    .line 2035
    iget-object v7, v0, Lcom/flurry/sdk/js;->a:Ljava/lang/String;

    aput-object v7, v3, v9

    iget-object v7, v0, Lcom/flurry/sdk/js;->b:Ljava/lang/String;

    aput-object v7, v3, v6

    iget-object v6, v1, Lcom/flurry/sdk/js;->a:Ljava/lang/String;

    aput-object v6, v3, v2

    const/4 v2, 0x3

    iget-object v6, v1, Lcom/flurry/sdk/js;->b:Ljava/lang/String;

    aput-object v6, v3, v2

    invoke-static {v3}, Lcom/flurry/sdk/fg;->a([Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 2041
    :cond_3
    invoke-static {v0, v1}, Lcom/flurry/sdk/jt;->a(Lcom/flurry/sdk/js;Lcom/flurry/sdk/js;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 2043
    invoke-static {v0}, Lcom/flurry/sdk/jt;->a(Lcom/flurry/sdk/js;)Z

    move-result v0

    move v9, v0

    goto :goto_0

    :cond_4
    move v9, v1

    .line 179
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File moved status: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " InProgress to Completed."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v4, v0}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 182
    :goto_1
    iget-object v0, p0, Lcom/flurry/sdk/ga;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/flurry/sdk/ga;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 183
    throw v0
.end method

.method public final c()Z
    .locals 1

    .line 197
    sget-object v0, Lcom/flurry/sdk/ga;->a:Ljava/io/BufferedOutputStream;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
