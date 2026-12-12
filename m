Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067676;
	b=JoAa+ZbeTF4RQnwD3DNouHtmBgtXbf30z4Leg13aGJovSbaeKHN8ubHvr6B5DesWrF1V
	 37oNB2QoGDlVW8glPg4qRemNbr6RXZFUyrF0xxKfEd9jqiV9bfMO9KqVuEW4nOIKs05VM
	 JY+Ir67WPCSz7owG7toY+SYCDyNMDmEau6Iwzby0X/b5x2hCseeN2XjFKUnBpKnaWngZc
	 GHkc1ouwFbLU2DvRvS/U/BEAaaOALuR2qXU7KggEmy6B8z8FODiSyja90VRTxUyPTsXXK
	 k22QK7aKFqiaaJdhJQG7WacaJUxUeRdYEfQ9eMQXRhujuStSUOaubCeWc6vDqdgUbQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067676;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=wbVddz2LwbkNBjxQo8PW+ihs1fKsY+aQrk8JNFnsyds=;
	b=k7Uo/Dh9Tu8/piC5s/nkCLg/NWWmcKkFMhRk+Y/u6vQa7XAkuNl8DHfthnj8Nu80BE7y
	 ArqYEUao0RR8i7IFKQsrrqP898u+BkA6sTQK+0BOqUBhLFgZGYw9i7ze7qoBVKycNXslF
	 fURdbFL5TdoxP++gD/khqwCPIafx1rCQfTcO64LGGBbHkG444DADxNC0Hky6gvlTyKnzr
	 Vd8NhOqUWCnlxTUPp3dvFeNAJ9scIRTOLaHm86kR5WDv3Kdksl7M+mSFYYo09HRD+HUap
	 wEN4WdiuqPXLVMRTVffm9vTTlZeo3a/tdWFoPtLmFK5CTtRwEuZyNFVpF3/Z9IADNrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Ki9wsDFv;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911B5606A335;
	Sat, 12 Dec 2026 09:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 911B5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Ki9wsDFv
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad8f1ab;
	Sat, 12 Dec 2026 17:27:52 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Jernej Skrabec <jernej.skrabec@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: sun8i-rotate: manage the m2m device lifetime with devres
Date: Sat, 12 Dec 2026 17:27:49 +0800
Message-Id: <20261212092749.2752630-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26994898103a1kunm2a83090f11104a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTUkaVhhOThlMSkMYT0hPQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Ki9wsDFveMl3ccCCb8TwZT3t+hZOa78bNDssmC8QS/WZ0W8FWttEtZ6ZGOqxB23BUnX9SU1zI3KYNT4X8K6gs0zbbXG+8+r12vyh1/25hWaNpINFqBd9aJtCDKKPzdEHoEdKFG4hFY+SNQKSY9DGAJMhoFGy9jCtaBYDyL5W8As=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=wbVddz2LwbkNBjxQo8PW+ihs1fKsY+aQrk8JNFnsyds=;
	h=date:mime-version:subject:message-id:from;

rotate_remove() frees dev->m2m_dev with v4l2_m2m_release() while the
interrupt handler is still installed.  v4l2_m2m_release() is only a
kfree() of the struct v4l2_m2m_dev, but the rotate_irq handler registered
by devm_request_irq() in rotate_probe() stays in the genirq action chain
until devres_release_all() runs after rotate_remove() returns.  If an
interrupt arrives in that window, rotate_irq() calls
v4l2_m2m_get_curr_priv(dev->m2m_dev) and takes m2m_dev->job_spinlock, so
it reads the freed m2m device structure.  The video device is
unregistered after the same free as well.

KASAN reports a slab-use-after-free in rotate_irq() when the driver is
unbound; an excerpt is included below the --- line.  It was reproduced on
7.4-rc6 with CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y, using a stub
platform device that supplies the clocks, reset controller, MMIO page and
interrupt, and raises one interrupt during the teardown window.  The
unbind produces the report 3 of 3 times without this patch; with the
patch applied the same interrupt does not reach rotate_irq() and no
report appears (1 of 1 boot).

Create the m2m device before the interrupt is requested, and release it
through devres instead of explicitly in remove(): call v4l2_m2m_init()
before devm_request_irq() and hand v4l2_m2m_release() to
devm_add_action_or_reset().  Devres actions run in reverse order of
registration, so the IRQ action installed afterwards is released first
and v4l2_m2m_release() runs only after the interrupt handler has been
removed.  The explicit v4l2_m2m_release() in rotate_remove() is gone, and
so is the err_video rollback path that only existed for a
v4l2_m2m_init() failure: devm_add_action_or_reset() also releases the m2m
device when probe fails after it has been created.  No explicit
free_irq()/devm_free_irq() is needed, so the IRQ stays owned by devres.

Fixes: d77182ada3d4 ("media: sun8i: Add Allwinner A83T Rotate driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_DEBUG_LOCK_ALLOC=y, CONFIG_LOCKDEP=y) with sun8i-rotate built
from the 7.4-rc6 source and a stub platform device that provides the
OF node, clocks, reset controller, MMIO page and interrupt.  Unbinding
the driver gives the report below 3 of 3 times without this patch.
With this patch applied the same test still reaches the injection point
after v4l2_m2m_release() and still injects the fake interrupt, but the
handler never runs and no report appears in 1 of 1 boot.

A reproducer is available privately on request.

[   10.813951] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   10.813961] Read of size 1 at addr ffff88800c07d230 by task swapper/1/0
[   10.813970] CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   10.813982] Call Trace:
[   10.813984]  <IRQ>
[   10.814066]  _raw_spin_lock_irqsave+0x3b/0x60
[   10.814070]  ? v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   10.814092]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   10.814112]  rotate_irq+0x25/0x140 [sun8i_rotate]
[   10.814289] Allocated by task 80:
[   10.814306]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   10.814320]  rotate_probe+0x3d8/0x570 [sun8i_rotate]
[   10.814411] Freed by task 89:
[   10.814428]  kfree+0x31f/0x500
[   10.814432]  rotate_remove+0x3a/0x60 [sun8i_rotate]
[   10.814442]  unbind_store+0xac/0xb0
[   10.814535] sun8i-rotate sun8i-rotate: Instance released before the end of transaction

 .../platform/sunxi/sun8i-rotate/sun8i_rotate.c     |   27 +++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)
diff --git a/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c b/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
index b603f70dc..f6b2934bb 100644
--- a/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
+++ b/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
@@ -728,6 +728,11 @@ static const struct v4l2_m2m_ops rotate_m2m_ops = {
 	.device_run	= rotate_device_run,
 };
 
+static void rotate_m2m_release_action(void *data)
+{
+	v4l2_m2m_release(data);
+}
+
 static int rotate_probe(struct platform_device *pdev)
 {
 	struct rotate_dev *dev;
@@ -745,6 +750,16 @@ static int rotate_probe(struct platform_device *pdev)
 	if (irq <= 0)
 		return irq;
 
+	dev->m2m_dev = v4l2_m2m_init(&rotate_m2m_ops);
+	if (IS_ERR(dev->m2m_dev))
+		return dev_err_probe(dev->dev, PTR_ERR(dev->m2m_dev),
+				     "Failed to initialize V4L2 M2M device\n");
+
+	ret = devm_add_action_or_reset(dev->dev, rotate_m2m_release_action,
+				       dev->m2m_dev);
+	if (ret)
+		return ret;
+
 	ret = devm_request_irq(dev->dev, irq, rotate_irq,
 			       0, dev_name(dev->dev), dev);
 	if (ret) {
@@ -805,23 +820,12 @@ static int rotate_probe(struct platform_device *pdev)
 	v4l2_info(&dev->v4l2_dev,
 		  "Device registered as /dev/video%d\n", vfd->num);
 
-	dev->m2m_dev = v4l2_m2m_init(&rotate_m2m_ops);
-	if (IS_ERR(dev->m2m_dev)) {
-		v4l2_err(&dev->v4l2_dev,
-			 "Failed to initialize V4L2 M2M device\n");
-		ret = PTR_ERR(dev->m2m_dev);
-
-		goto err_video;
-	}
-
 	platform_set_drvdata(pdev, dev);
 
 	pm_runtime_enable(dev->dev);
 
 	return 0;
 
-err_video:
-	video_unregister_device(&dev->vfd);
 err_v4l2:
 	v4l2_device_unregister(&dev->v4l2_dev);
 
@@ -832,7 +836,6 @@ static void rotate_remove(struct platform_device *pdev)
 {
 	struct rotate_dev *dev = platform_get_drvdata(pdev);
 
-	v4l2_m2m_release(dev->m2m_dev);
 	video_unregister_device(&dev->vfd);
 	v4l2_device_unregister(&dev->v4l2_dev);
 

-- 
2.34.1
