Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067600;
	b=2LBfPRmc9clD+Xk+uNeBT9zTf0/BNkcXQNaKKYTgzQbw7mUutHZRWo2kY+G40slXC2uZ
	 stvnzWnXBW9B3fdhbdGzQsYEeqN4pc/lTsegzYCXMSrvEYisK7zhEAOQ6L6A5u2oMZpnT
	 +m9J7ysLFd9rCd1+G3BeZz2uP68HdGggAA1D4EqV3SMwRr4P6FO+wDzqccMNb+i/ANiUL
	 hFaoqIkDwj+1uKU+v32tg734ukFk/fUQC525RLIf5kwEB1ZW7WRum19BtVLjuD3ZRWa+4
	 br4gybDUWVMz9P7xQkghCywmVZ4438OQGCXG8f0IJXRWNrowM/FptcREOZ8xJ1LUh6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067600;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=OYHeiqlIgjHd/Uht3wHX5NppmgI3yWMb7jAafFFy5XA=;
	b=A48wLY4xdLI0Hbv3gLzqNE+jYEVlIxln3bUc4wSBZe57rQsBU+KdJMBnyn3GDbumlgmC
	 avVH7LjNJsYxpLVvh3nmK4uWi8sFWE2SrRuMQJbkjANx5mXYdyBwSvReaS02pJAQl6r3I
	 u+YNhWjT4hAv8RL2XvQa+/P4hhIYrYx3FkeSnqF2grD/Qcp/sRWruU3LNB81Mn/odbc8x
	 OFlSabDRx1Gbji/eGtEyqgGQ9z9fMxN4xKe0HrGogg2b7eAOFuN/b0N71FgFwH2WJJeVY
	 mYz5WIUCMIpfkIVpoYTqsAFaWz0WpJTfPhXSovocvutWIbWMAjt2SSYjXWJhBuFgEDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KCwNIBUO;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93948606A329;
	Sat, 12 Dec 2026 09:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93948606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KCwNIBUO
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad8bda1;
	Sat, 12 Dec 2026 17:26:36 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: =?UTF-8?q?=C5=81ukasz=20Stelmach?= <l.stelmach@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: s5p-g2d: unregister video device before releasing m2m_dev
Date: Sat, 12 Dec 2026 17:26:35 +0800
Message-Id: <20261212092635.2752070-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2699360c603a1kunmb74a9576110f2d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGUhNVkNKHRhJTUxCSRkfTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=KCwNIBUOHcP2ijbyyCdkcDBR6umKeq/QuBj2jHyHV0LB05J0h4DIemHXxJh/BlosBGwmeQWNQ3JVJA3L0g9HPjU31sbRGH+0qON/rEPWLJTK4ArnfwqofVUEcCYyK7t8UCniPQq6JmQgA+rfy5MK9YR/un1bRQwSnlvvW0Pm49w=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=OYHeiqlIgjHd/Uht3wHX5NppmgI3yWMb7jAafFFy5XA=;
	h=date:mime-version:subject:message-id:from;

g2d_remove() releases the memory-to-memory device while the video device
is still registered.  v4l2_m2m_release(dev->m2m_dev) just kfree()s the
struct v4l2_m2m_dev, so the window before video_unregister_device() is
the bug: /dev/videoN stays openable because V4L2_FL_REGISTERED is
cleared only by video_unregister_device().  A g2d_open() in that window
stores the freed m2m_dev pointer in a new m2m context, and
g2d_release() later dereferences it through v4l2_m2m_ctx_release() ->
v4l2_m2m_cancel_job() -> spin_lock_irqsave(&m2m_dev->job_spinlock).

The same window also leaves the interrupt handler installed: probe()
uses devm_request_irq() and remove() never calls free_irq(), so the
handler is released only by devres_release_all() after remove()
returns.  An interrupt delivered in the window enters g2d_isr(), which
passes the freed m2m_dev to v4l2_m2m_job_finish().  A KASAN report from
Linux 7.4-rc6 is included below; the same report reproduces on current
mainline (07aa4b02beee) with the unmodified s5p_g2d module.

Fix this by tying the m2m device lifetime to the device lifetime instead
of releasing it by hand in the middle of teardown.  Create the m2m device
before requesting the interrupt and register v4l2_m2m_release() as a
devres action with devm_add_action_or_reset().  Devres actions are
released in reverse order of registration, so the interrupt is freed
before the m2m device, while video_unregister_device() in g2d_remove()
runs even earlier and removes the video node before either is released;
v4l2_open() therefore rejects new opens with -ENODEV and no context can
reference the freed m2m_dev.  Delete the manual v4l2_m2m_release() from
g2d_remove() and from the probe error paths.  An interrupt delivered
while the video device is being unregistered still sees a valid m2m_dev,
so no new race window is introduced.

Fixes: 918847341af0 ("[media] v4l: add G2D driver for s5p device family")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and
CONFIG_PROVE_LOCKING=y, using a stub platform device that supplies MMIO,
IRQ, OF and clock resources; only the test environment was modified and
the s5p_g2d module under test was unmodified.  In the test environment
only, the removal window was widened with a kretprobe.  Without the
patch the KASAN report reproduces in 4/4 runs on 7.4-rc6 and in 1/1 run
on mainline.  With this patch applied the same unbind still reaches the
widened window, but the racing open() is rejected because the video
device is already unregistered and no KASAN report appears (1/1).  The
unpatched module was re-run with the same harness to confirm the trigger
reproduces.  A reproducer is available privately on request.

[   12.505346] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   12.505356] Read of size 1 at addr ffff88800c1ed230 by task sh/73
[   12.505368] CPU: 1 UID: 0 PID: 73 Comm: sh Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   12.505384] Call Trace:
[   12.505488]  _raw_spin_lock_irqsave+0x3b/0x60
[   12.505517]  v4l2_m2m_cancel_job+0x97/0x320 [v4l2_mem2mem]
[   12.505591]  v4l2_m2m_ctx_release+0xd/0x30 [v4l2_mem2mem]
[   12.505612]  g2d_release+0x60/0xb0 [s5p_g2d]
[   12.505623]  v4l2_release+0x12b/0x1a0
[   12.505661]  __x64_sys_close+0x50/0x90
[   12.505727] Allocated by task 83:
[   12.505752]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   12.505771]  g2d_probe+0x381/0x610 [s5p_g2d]
[   12.505864] Freed by task 91:
[   12.505888]  kfree+0x31f/0x500
[   12.505893]  g2d_remove+0x4b/0xd0 [s5p_g2d]
[   12.505942]  which belongs to the cache kmalloc-1k of size 1024
[   12.505946]  freed 1024-byte region [ffff88800c1ed000, ffff88800c1ed400)

 drivers/media/platform/samsung/s5p-g2d/g2d.c | 30 ++++++++++++++++++----------
 1 file changed, 19 insertions(+), 11 deletions(-)
diff --git a/drivers/media/platform/samsung/s5p-g2d/g2d.c b/drivers/media/platform/samsung/s5p-g2d/g2d.c
index 6f8e26110..703d598d1 100644
--- a/drivers/media/platform/samsung/s5p-g2d/g2d.c
+++ b/drivers/media/platform/samsung/s5p-g2d/g2d.c
@@ -615,6 +615,11 @@ static const struct v4l2_m2m_ops g2d_m2m_ops = {
 
 static const struct of_device_id exynos_g2d_match[];
 
+static void g2d_m2m_release_action(void *data)
+{
+	v4l2_m2m_release(data);
+}
+
 static int g2d_probe(struct platform_device *pdev)
 {
 	struct g2d_dev *dev;
@@ -665,6 +670,18 @@ static int g2d_probe(struct platform_device *pdev)
 
 	dev->irq = ret;
 
+	dev->m2m_dev = v4l2_m2m_init(&g2d_m2m_ops);
+	if (IS_ERR(dev->m2m_dev)) {
+		ret = PTR_ERR(dev->m2m_dev);
+		dev_err_probe(&pdev->dev, ret, "Failed to init mem2mem device\n");
+		goto unprep_clk_gate;
+	}
+
+	ret = devm_add_action_or_reset(&pdev->dev, g2d_m2m_release_action,
+				       dev->m2m_dev);
+	if (ret)
+		goto unprep_clk_gate;
+
 	ret = devm_request_irq(&pdev->dev, dev->irq, g2d_isr,
 						0, pdev->name, dev);
 	if (ret) {
@@ -690,26 +707,20 @@ static int g2d_probe(struct platform_device *pdev)
 	vfd->device_caps = V4L2_CAP_VIDEO_M2M | V4L2_CAP_STREAMING;
 
 	platform_set_drvdata(pdev, dev);
-	dev->m2m_dev = v4l2_m2m_init(&g2d_m2m_ops);
-	if (IS_ERR(dev->m2m_dev)) {
-		v4l2_err(&dev->v4l2_dev, "Failed to init mem2mem device\n");
-		ret = PTR_ERR(dev->m2m_dev);
-		goto rel_vdev;
-	}
 
 	def_frame.stride = (def_frame.width * def_frame.fmt->depth) >> 3;
 
 	of_id = of_match_node(exynos_g2d_match, pdev->dev.of_node);
 	if (!of_id) {
 		ret = -ENODEV;
-		goto free_m2m;
+		goto rel_vdev;
 	}
 	dev->variant = (struct g2d_variant *)of_id->data;
 
 	ret = video_register_device(vfd, VFL_TYPE_VIDEO, 0);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
-		goto free_m2m;
+		goto rel_vdev;
 	}
 	video_set_drvdata(vfd, dev);
 	dev->vfd = vfd;
@@ -718,8 +729,6 @@ static int g2d_probe(struct platform_device *pdev)
 
 	return 0;
 
-free_m2m:
-	v4l2_m2m_release(dev->m2m_dev);
 rel_vdev:
 	video_device_release(vfd);
 unreg_v4l2_dev:
@@ -741,7 +750,6 @@ static void g2d_remove(struct platform_device *pdev)
 	struct g2d_dev *dev = platform_get_drvdata(pdev);
 
 	v4l2_info(&dev->v4l2_dev, "Removing " G2D_NAME);
-	v4l2_m2m_release(dev->m2m_dev);
 	video_unregister_device(dev->vfd);
 	v4l2_device_unregister(&dev->v4l2_dev);
 	vb2_dma_contig_clear_max_seg_size(&pdev->dev);
-- 
2.43.0
