Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067606;
	b=AayIp+BeO5jT6l1o/RnsA+n+xkSb8WtUEnHzhgRAq7HicmWYYXh4ZMwr71XmSet8Vswy
	 Kd1IaoaMN22FgWlRjzO28gCg61B68q1nTCLp1RhIE3g39WK7mhmvRRFsx2z8nS5v04JAG
	 OVTqt/R0oq36H8WYSutAghp3eQ+3aXtPFCRQg6sFg5U1ilz1Gb31PysZM5Gy6td9qzq2S
	 Tol/lIk7NuyhGuWmwP7HANZoVgnjG9eQ+hmzQHo80ikJvtWJfukUE2WYwHcuquTO/xOFE
	 quOCJfJFXkyoy7lZT/6yEyMqRNhSAHjB8nX93ZDp9KlFfrQtzt91pWUbFl6Ne1KMbpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067606;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=lUnf5KpVkok/vFJpPwYByS1FeuaYssIG1UT6l72DK00=;
	b=Hz0ud5s5P97FJtYhXwGqk7Ho5VFjAGRg+okFmokRnBl/X09cUSYdCtHAA/X3epaOeYAl
	 KLfGB1RkXk7dU8NMK5NOFDfe07xmKWVsEYSwX5ANoRYoJg3sCAx+dRhNFM7xovdGiUsUH
	 jz+7FHuwnY1YxWKuUtJq4lTdmcIOQrqDjiBj8BmZywpOjoyKHiyit1R7cqlMSaeuSl0lQ
	 brEjwuaLwYPxmxYfktbGSDD7+p+GbgEODeOzTMhExM16gLNrevzhc04qczDQyo+S4U8Sh
	 VSJSpxbz0r47Uqef2b04QlJ8Vw39jj78NgaU0tvYmTCneVOM8+ie94E2d624ksRZNoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="Fhg9gi/C";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A230606A327;
	Sat, 12 Dec 2026 09:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A230606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Fhg9gi/C
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad8c278;
	Sat, 12 Dec 2026 17:26:41 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: s5p-jpeg: manage the m2m device lifetime with devres
Date: Sat, 12 Dec 2026 17:26:40 +0800
Message-Id: <20261212092640.2752140-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26993769c03a1kunm18db3eb4110f43
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTElKVh8fTh0dHR9ITkhOS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Fhg9gi/CefyfDEA3fhfvVtqxlHU+qJ2oVntKv/bre9WM7XMBCufEZxjmHukcKcsiBUJIqnd4ohz5oNVDcsbpYERoBrMTG22QVLGlq+m/1Rd/vfIxnuZ2pT/qhnZOxa/8OjYClaMCJMzNRbn8siw6byc9p2IXWChj6Qma6SiQ8R4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=lUnf5KpVkok/vFJpPwYByS1FeuaYssIG1UT6l72DK00=;
	h=date:mime-version:subject:message-id:from;

s5p_jpeg_remove() releases the mem2mem device with v4l2_m2m_release()
while the interrupt handler registered by devm_request_irq() in
s5p_jpeg_probe() is still installed.  The devres action that removes the
handler runs only after ->remove() returns, so an interrupt delivered
between the kfree() in v4l2_m2m_release() and the end of
s5p_jpeg_remove() executes exynos3250_jpeg_irq() ->
v4l2_m2m_get_curr_priv() -> spin_lock_irqsave(&m2m_dev->job_spinlock)
on freed memory.  The window is only a few microseconds wide, which is
why the race is not observed in normal operation.

The handler stays registered for the whole of ->remove(), so any
interrupt that is taken on the device during that time will run it.  A
KASAN report obtained on Linux 7.4-rc6 is included below.

Fix this by putting the mem2mem device lifetime under devres: initialise it
with v4l2_m2m_init() before devm_request_irq() and register
v4l2_m2m_release() with devm_add_action_or_reset().  Devres actions are run
in reverse order of registration, so the interrupt handler installed
afterwards is removed first and v4l2_m2m_release() runs only after it.  The
manual v4l2_m2m_release() calls in s5p_jpeg_remove() and in the probe error
paths are dropped, and the m2m_init_rollback label is no longer needed;
devm_add_action_or_reset() also releases the mem2mem device if probe fails
after it has been created.

Fixes: c781e4a565a6 ("[media] media/platform: convert drivers to use the new vb2_queue dev field")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (x86-64, CONFIG_KASAN=y,
CONFIG_DEBUG_SHIRQ=y, CONFIG_PROVE_LOCKING=y) with this patch applied to
the unmodified s5p-jpeg driver; only the test environment was modified.  The
removal window is held open by a kretprobe in the test environment only, so
that the race is deterministic.  Without the patch the KASAN report below
appears in 4/4 runs; with this patch the window is still widened after
v4l2_m2m_release() and 9 fake interrupts are still injected inside it, but
no KASAN report and no warning appears.  Probe and unbind complete normally.
A reproducer is available privately on request.

[    9.186351] ==================================================================
[    9.186358] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[    9.186377] Read of size 1 at addr ffff88800c08da30 by task s5p_jpeg_env_ki/79
[    9.186433] Call Trace:
[    9.186439]  <IRQ>
[    9.186565]  __kasan_check_byte+0x3a/0x50
[    9.186580]  lock_acquire+0x106/0x2f0
[    9.186617]  _raw_spin_lock_irqsave+0x3b/0x60
[    9.186675]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[    9.186720]  exynos3250_jpeg_irq+0xe3/0x390 [s5p_jpeg]
[    9.186833]  handle_simple_irq+0xda/0x100
[    9.186861]  irq_work_single+0x94/0x110
[    9.186920]  sysvec_irq_work+0x6b/0x80
[    9.186933]  </IRQ>
...
[    9.187361] Allocated by task 80:
[    9.187415]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[    9.187457]  s5p_jpeg_probe+0x206/0x8b0 [s5p_jpeg]
...
[    9.187669] Freed by task 90:
[    9.187720]  kfree+0x31f/0x500
[    9.187731]  s5p_jpeg_remove+0x83/0x120 [s5p_jpeg]
[    9.187778]  unbind_store+0xac/0xb0
...
[    9.187851] The buggy address belongs to the object at ffff88800c08d800
[    9.187851]  which belongs to the cache kmalloc-1k of size 1024
[    9.187861] The buggy address is located 560 bytes inside of
[    9.187861]  freed 1024-byte region [ffff88800c08d800, ffff88800c08dc00)

 drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c | 32 ++++++++++++++++++--------------
 1 file changed, 18 insertions(+), 14 deletions(-)
diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
index 7670cc705..9b14c6a94 100644
--- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
+++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
@@ -2840,6 +2840,11 @@ static void *jpeg_get_drv_data(struct device *dev);
  * ============================================================================
  */
 
+static void s5p_jpeg_m2m_release_action(void *data)
+{
+	v4l2_m2m_release(data);
+}
+
 static int s5p_jpeg_probe(struct platform_device *pdev)
 {
 	struct s5p_jpeg *jpeg;
@@ -2863,6 +2868,17 @@ static int s5p_jpeg_probe(struct platform_device *pdev)
 	if (IS_ERR(jpeg->regs))
 		return PTR_ERR(jpeg->regs);
 
+	/* mem2mem device */
+	jpeg->m2m_dev = v4l2_m2m_init(jpeg->variant->m2m_ops);
+	if (IS_ERR(jpeg->m2m_dev))
+		return dev_err_probe(&pdev->dev, PTR_ERR(jpeg->m2m_dev),
+				     "Failed to init mem2mem device\n");
+
+	ret = devm_add_action_or_reset(&pdev->dev, s5p_jpeg_m2m_release_action,
+				       jpeg->m2m_dev);
+	if (ret)
+		return ret;
+
 	/* interrupt service routine registration */
 	jpeg->irq = ret = platform_get_irq(pdev, 0);
 	if (ret < 0)
@@ -2893,14 +2909,6 @@ static int s5p_jpeg_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	/* mem2mem device */
-	jpeg->m2m_dev = v4l2_m2m_init(jpeg->variant->m2m_ops);
-	if (IS_ERR(jpeg->m2m_dev)) {
-		v4l2_err(&jpeg->v4l2_dev, "Failed to init mem2mem device\n");
-		ret = PTR_ERR(jpeg->m2m_dev);
-		goto device_register_rollback;
-	}
-
 	vb2_dma_contig_set_max_seg_size(&pdev->dev, DMA_BIT_MASK(32));
 
 	/* JPEG encoder /dev/videoX node */
@@ -2908,7 +2916,7 @@ static int s5p_jpeg_probe(struct platform_device *pdev)
 	if (!jpeg->vfd_encoder) {
 		v4l2_err(&jpeg->v4l2_dev, "Failed to allocate video device\n");
 		ret = -ENOMEM;
-		goto m2m_init_rollback;
+		goto device_register_rollback;
 	}
 	snprintf(jpeg->vfd_encoder->name, sizeof(jpeg->vfd_encoder->name),
 				"%s-enc", S5P_JPEG_M2M_NAME);
@@ -2925,7 +2933,7 @@ static int s5p_jpeg_probe(struct platform_device *pdev)
 	if (ret) {
 		v4l2_err(&jpeg->v4l2_dev, "Failed to register video device\n");
 		video_device_release(jpeg->vfd_encoder);
-		goto m2m_init_rollback;
+		goto device_register_rollback;
 	}
 
 	video_set_drvdata(jpeg->vfd_encoder, jpeg);
@@ -2975,9 +2983,6 @@ static int s5p_jpeg_probe(struct platform_device *pdev)
 enc_vdev_register_rollback:
 	video_unregister_device(jpeg->vfd_encoder);
 
-m2m_init_rollback:
-	v4l2_m2m_release(jpeg->m2m_dev);
-
 device_register_rollback:
 	v4l2_device_unregister(&jpeg->v4l2_dev);
 
@@ -2994,7 +2999,6 @@ static void s5p_jpeg_remove(struct platform_device *pdev)
 	video_unregister_device(jpeg->vfd_decoder);
 	video_unregister_device(jpeg->vfd_encoder);
 	vb2_dma_contig_clear_max_seg_size(&pdev->dev);
-	v4l2_m2m_release(jpeg->m2m_dev);
 	v4l2_device_unregister(&jpeg->v4l2_dev);
 
 	if (!pm_runtime_status_suspended(&pdev->dev)) {
-- 
2.34.1
