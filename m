Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067659;
	b=HHttyzlmCcDE56KFkrzG0M6BYq+R6JSw7cqGyZ1VpM4qXzRVaYXcTZScV6tg75Lw0fsE
	 edxnBSdQhWhefxiSyPRAjMuNUkE1X/m+7pjgQl9rrgIUJqp62RVlF3NQzyYd90hM66t8R
	 fAN6ZXr2kwlbbbYClbtuahB5wOfM0v48m34e6h+ixXqjTUfhBVk0fRIg1uODmK3nENF7V
	 gxpjQbm5B6Jb2yPKjpIAct5xpkLHTnpzChS8Tj0hq842TZfosFOsY97D9KoOSFyz2146Y
	 w51Pfx+r2KRYC6e+n+a3XShWZVpl76VJKcEObafoj7EvkhD8UGYvDqPlaHqeSEheN1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067659;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Bh2OuKT5SPamAvwbk5MUdCyNuLuLwrWPh49vbyFyfL8=;
	b=s/RiD++Cy8RQIOuhYSRYvzTYvtKyoZx6zsNuOdSLSx7+5Kg5NKDh1DSvFZtAHg7ei7d3
	 BxY8XKX70J/fbOkx2Db/6PWPHEEpw8FvrJw8MnIRYdM8qNJrkvw9A/z1qCI/HXASsDSgt
	 RHKTag0lGzo0nFqyAKcW5xcK/Bu4jONAQJ2SPu9UYhFQhlG0gmnga5WhOrKS7mr6gsJLd
	 wfPpg7cVzuEn79nkC58SpP1K6EbbgLPb4Svg+YLzfEcpgZuwzV1Z5Q2C2dDj9/s2m35W0
	 7304s7oRLsuJqVIfgFJuYqYjKvKCrYkRV1tmXKmMglfiXlXl84M84NlhmW///HCi2xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Dyv3GPUI;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45107606A31D;
	Sat, 12 Dec 2026 09:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45107606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Dyv3GPUI
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad8f033;
	Sat, 12 Dec 2026 17:27:34 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: stm32-dma2d: manage the m2m device lifetime with devres
Date: Sat, 12 Dec 2026 17:27:33 +0800
Message-Id: <20261212092733.2752538-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26994463f03a1kunm6a232673111018
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSEpCVklCTx9NGU5OT08fHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Dyv3GPUI0pDvdyVR50Eh5d721BSaqU+m67JNZ573LqClW7RGIq4KqhX9WDTLAR6oXVGIIuH9RygeZX4LxYHAC81iRdZIOhtfJcXOPO2gbfrLtiLRk104hxWLQXNhcNzly4yP5AWGdrSc2u6Um7OCZIwNiBxH5LW1NzMMSl8Eze8=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Bh2OuKT5SPamAvwbk5MUdCyNuLuLwrWPh49vbyFyfL8=;
	h=date:mime-version:subject:message-id:from;

dma2d_remove() releases the mem2mem device before the video device is
unregistered and before the interrupt is freed. v4l2_m2m_release() frees
struct v4l2_m2m_dev, but /dev/videoN remains registered until the
following video_unregister_device() call, and the IRQ stays requested
until devres_release_all() runs after remove() returns.

A userspace open() that races with the removal still succeeds, and
dma2d_open() stores the freed m2m_dev pointer in the new context; the
matching close() then calls v4l2_m2m_cancel_job(), which takes
spin_lock_irqsave(&m2m_dev->job_spinlock) on freed memory. An interrupt
arriving in the same window makes dma2d_isr() call v4l2_m2m_job_finish()
on the freed m2m_dev as well.

Fix this by tying the m2m device lifetime to the device lifetime instead
of releasing it by hand in the middle of teardown.  Create the m2m device
before requesting the interrupt and register v4l2_m2m_release() as a
devres action with devm_add_action_or_reset().  Devres actions are
released in reverse order of registration, so the interrupt is freed
before the m2m device, while video_unregister_device() in dma2d_remove()
runs even earlier and removes the video node before either is released;
v4l2_open() therefore rejects new opens with -ENODEV and no context can
reference the freed m2m_dev.  Delete the manual v4l2_m2m_release() from
dma2d_remove() and from the probe error paths.  An interrupt delivered
while the video device is being unregistered still sees a valid m2m_dev,
so no new race window is introduced.

Fixes: 002e8f0d5927 ("media: stm32-dma2d: STM32 DMA2D driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
CONFIG_DEBUG_SHIRQ=y and CONFIG_DEBUG_OBJECTS=y: without the patch the
KASAN report below appears on 3/3 runs; with this patch applied to the
same kernel and the same workload the same unbind still reaches the
widened removal window, the racing open() is rejected because the video
device is already unregistered, and no report appears (1/1).  The
unpatched module was re-run with the same harness to confirm the trigger
still reproduces.  The driver and its v4l2-mem2mem dependency were built
from that tree.
A reproducer is available privately on request.

[   11.947734] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   11.947750] Read of size 1 at addr ffff88800c5f4a30 by task sh/73
[   11.947768] CPU: 1 UID: 0 PID: 73 Comm: sh Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   11.947785] Call Trace:
[   11.947796]  <TASK>
[   11.947976]  v4l2_m2m_cancel_job+0x97/0x320 [v4l2_mem2mem]
[   11.948080]  v4l2_m2m_ctx_release+0xd/0x30 [v4l2_mem2mem]
[   11.948119]  dma2d_release+0x5f/0xa0 [stm32_dma2d]
[   11.948133]  v4l2_release+0x12b/0x1a0
[   11.948147]  __fput+0x1f1/0x4b0
[   11.948190]  __x64_sys_close+0x50/0x90
[   11.948288] Allocated by task 83:
[   11.948327]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   11.948355]  dma2d_probe+0x349/0x4a0 [stm32_dma2d]
[   11.948491] Freed by task 91:
[   11.948526]  kfree+0x31f/0x500
[   11.948534]  dma2d_remove+0x4b/0xa0 [stm32_dma2d]
[   11.948609] The buggy address is located 560 bytes inside of
[   11.948609]  freed 1024-byte region [ffff88800c5f4800, ffff88800c5f4c00)

 drivers/media/platform/st/stm32/dma2d/dma2d.c | 28 +++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)
diff --git a/drivers/media/platform/st/stm32/dma2d/dma2d.c b/drivers/media/platform/st/stm32/dma2d/dma2d.c
index 84913a393..f3f597ac3 100644
--- a/drivers/media/platform/st/stm32/dma2d/dma2d.c
+++ b/drivers/media/platform/st/stm32/dma2d/dma2d.c
@@ -595,6 +595,11 @@ static const struct v4l2_m2m_ops dma2d_m2m_ops = {
 
 static const struct of_device_id stm32_dma2d_match[];
 
+static void dma2d_m2m_release_action(void *data)
+{
+	v4l2_m2m_release(data);
+}
+
 static int dma2d_probe(struct platform_device *pdev)
 {
 	struct dma2d_dev *dev;
@@ -632,6 +637,18 @@ static int dma2d_probe(struct platform_device *pdev)
 
 	dev->irq = ret;
 
+	dev->m2m_dev = v4l2_m2m_init(&dma2d_m2m_ops);
+	if (IS_ERR(dev->m2m_dev)) {
+		ret = PTR_ERR(dev->m2m_dev);
+		dev_err_probe(&pdev->dev, ret, "Failed to init mem2mem device\n");
+		goto unprep_clk_gate;
+	}
+
+	ret = devm_add_action_or_reset(&pdev->dev, dma2d_m2m_release_action,
+				       dev->m2m_dev);
+	if (ret)
+		goto unprep_clk_gate;
+
 	ret = devm_request_irq(&pdev->dev, dev->irq, dma2d_isr,
 			       0, pdev->name, dev);
 	if (ret) {
@@ -656,17 +673,11 @@ static int dma2d_probe(struct platform_device *pdev)
 	vfd->device_caps = V4L2_CAP_VIDEO_M2M | V4L2_CAP_STREAMING;
 
 	platform_set_drvdata(pdev, dev);
-	dev->m2m_dev = v4l2_m2m_init(&dma2d_m2m_ops);
-	if (IS_ERR(dev->m2m_dev)) {
-		v4l2_err(&dev->v4l2_dev, "Failed to init mem2mem device\n");
-		ret = PTR_ERR(dev->m2m_dev);
-		goto rel_vdev;
-	}
 
 	ret = video_register_device(vfd, VFL_TYPE_VIDEO, 0);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
-		goto free_m2m;
+		goto rel_vdev;
 	}
 
 	video_set_drvdata(vfd, dev);
@@ -675,8 +686,6 @@ static int dma2d_probe(struct platform_device *pdev)
 		  vfd->num);
 	return 0;
 
-free_m2m:
-	v4l2_m2m_release(dev->m2m_dev);
 rel_vdev:
 	video_device_release(vfd);
 unreg_v4l2_dev:
@@ -694,7 +703,6 @@ static void dma2d_remove(struct platform_device *pdev)
 	struct dma2d_dev *dev = platform_get_drvdata(pdev);
 
 	v4l2_info(&dev->v4l2_dev, "Removing " DMA2D_NAME);
-	v4l2_m2m_release(dev->m2m_dev);
 	video_unregister_device(dev->vfd);
 	v4l2_device_unregister(&dev->v4l2_dev);
 	vb2_dma_contig_clear_max_seg_size(&pdev->dev);
-- 
2.34.1
