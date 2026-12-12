Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067533;
	b=TLDXkqDPjXOUD6SkF7vMAgGNzqPpuh51LYqcqeN9ddDcFiZYsQQYXpJR0M5WAQOVT5nP
	 lCI1hqtXOQ34+GtGueMy2sNvWniFqfcDX+v/ON9ILlaVoEJQecm8hUXROeMUK1in+0ajm
	 S1YSJUzA20T7dy/QCBxgElzlVDgQqeS1cyk9LD0De8He5//UAJEXxrsNfHLF9XRqlpGAS
	 0ATULdJdDU/9lVPfkuOEYWFJYKIVXykxw+jn4+5pbYtSvM8npUJJ3tt1VCAW2kOYK08UI
	 mLvPQ5DxbSYrPJRHihIe464QJbtPqfDtjb2JlGLb2/6EcBy285hceVLdY71jFKDowcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067533;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=/v1ciEdX1cri/Et31E4Vkhu3ls5HeDp4DnhbfeC/xUI=;
	b=GxtWd9wfLT/Cv+Mk1LBbulPNQeTWUDoR876UNjcfjs4xthCb2NJOJu8zIOvhs8iXPmt6
	 nB3yTNkm1iR5lykgs9d14r9QzyXM/R0AtBU2BoPXmw/qwD4S8Xd7z5WCpDoP+rks8ayvf
	 DnPtdb2OFzXb1wj5AlLq1Ikr8cDJpSvThr7drgdr2iLpptInYlqRBkZnRPR7UJN/3FZNs
	 EiWBnwXTaZli4Uf3bHR5tLRqxs/jnRl+UvfkOagSUiqSqWVjEwtvRirtEGZlsRnp5pfsX
	 MT2JGY8G3M3818ZEwJQCx9zcOqDSvRJIo1IK1XauGSNBdIpaotRzs08AYNFNhKWRBEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eGTcNXvU;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494EA606A327;
	Sat, 12 Dec 2026 09:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 494EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eGTcNXvU
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad85973;
	Sat, 12 Dec 2026 17:25:26 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rzv2h-ivc: free the IRQ in remove()
Date: Sat, 12 Dec 2026 17:25:23 +0800
Message-Id: <20261212092523.2751465-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26992512d03a1kunm4e0c96bd110e4b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGRlDVhpJGk8ZH04ZHh5ISVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=eGTcNXvUCLMF1Cr377df7feB1JhJR8ttLnpRb5CxbilqbiV/ToxHusWjUMmOpeuG+x/o5V6QiyxKKsrVfNaYgUZPDD1YvX9v1Q0P8Qz/QVnkbUttEKzU0CR0IihTJRJwV+vgPc2uB7e50+51g/roxdX5G8RkE32o9q+m6iJIktc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=/v1ciEdX1cri/Et31E4Vkhu3ls5HeDp4DnhbfeC/xUI=;
	h=date:mime-version:subject:message-id:from;

rzv2h_ivc_remove() tears the device down without freeing the interrupt
requested by rzv2h_ivc_runtime_resume().  The handler is normally
released by rzv2h_ivc_runtime_suspend(), which runs from an autosuspend
or from the runtime PM cleanup registered with devm_pm_runtime_enable().
That cleanup is pm_runtime_disable_action(): it first calls
pm_runtime_dont_use_autosuspend(), which goes through update_autosuspend()
-> rpm_idle() -> rpm_suspend() and can therefore power the device down
synchronously, and only then calls pm_runtime_disable().  Since
pm_runtime_autosuspend_expiration() returns 0 once use_autosuspend has
been cleared, that path enters rzv2h_ivc_runtime_suspend() and releases
the IRQ after remove() has returned.  It does so only while the device
has no runtime PM usage references left, however.

When the device is still in use at unbind time, for example while a V4L2
streaming call holds a pm_runtime_resume_and_get() reference, the usage
counter is non-zero and the devres rpm_idle() does not suspend.  remove()
then returns with the handler still registered, and the devres cleanup
that follows unmaps the MMIO region, frees the rzv2h_ivc structure and
clears the device drvdata, leaving the IRQ action pointing at a detached
device.

An interrupt delivered in that window enters rzv2h_ivc_isr() with the
device pointer as context.  dev_get_drvdata() then returns NULL and the
first statement of the handler, guard(spinlock)(&ivc->spinlock),
dereferences a NULL-plus-offset address.

The fault below was reproduced on Linux 7.4-rc6 (292ac9b693fa) and on
current mainline (07aa4b02beee) with the unmodified rzv2h-ivc module.

Release the IRQ in rzv2h_ivc_remove() before the video device and the
subdevice are destroyed, exactly once, and serialize the release
against the runtime PM callbacks: they can run concurrently with
remove() and both paths call free_irq().

Track with ivc->irq_requested whether the handler is currently
registered, and protect that state with a dedicated mutex.  It is set
after request_irq() succeeds in rzv2h_ivc_runtime_resume() and cleared
after every free_irq().  remove() and rzv2h_ivc_runtime_suspend()
release the handler through the same helper under that mutex, so
whichever path runs first frees it and the other one leaves it alone.
remove() sets ivc->removing under the mutex before it drops the
handler, and rzv2h_ivc_runtime_resume() returns early instead of
requesting the IRQ again once removing is set.  The runtime PM cleanup
can still power the device down afterwards, and free_irq() also waits
for a running handler.

Fixes: f0b3984d821b ("media: platform: Add Renesas Input Video Control block driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
CONFIG_DEBUG_SHIRQ=y and CONFIG_PROVE_LOCKING=y.  Without the patch the
fault reproduces in 3/3 runs.  With the patch it does not appear in 2/2
runs of the original unbind-while-in-use reproduction, in 2/2 runs of a
variant that runtime-suspends the device before unbinding, in 1/1 run of
a variant that pins the device suspended with runtime PM disabled, nor
in 10/10 cycles of a bind/unbind stress test that races a concurrent
runtime_suspend() against remove().  No attempt to release the IRQ twice
is logged, and the driver's line is gone from /proc/interrupts after
unbind.  The change applies unchanged to current mainline
(07aa4b02beee), where the driver is identical.  A reproducer is
available privately on request.

[   10.964660] Oops: general protection fault, probably for non-canonical address 0xdffffc00000001ac: 0000 [#1] SMP KASAN NOPTI
[   10.969754] KASAN: null-ptr-deref in range [0x0000000000000d60-0x0000000000000d67]
[   10.988864] Call Trace:
[   10.989536]  __kasan_check_byte+0x14/0x50
[   10.990129]  lock_acquire+0x106/0x2f0
[   10.990622]  _raw_spin_lock+0x2c/0x40
[   10.991513]  rzv2h_ivc_isr+0x26/0x70 [rzv2h_ivc]
[   10.992548]  __handle_irq_event_percpu+0x110/0x430
[   10.993521]  handle_irq_event+0x54/0xc0
[   10.993915]  handle_simple_irq+0xda/0x100
[   10.994711]  generic_handle_irq_safe+0x47/0x60

 drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc-dev.c | 38 ++++++++++++++++++++++--
 drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc.h     |  3 ++
 2 files changed, 39 insertions(+), 2 deletions(-)
diff --git a/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc-dev.c b/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc-dev.c
index e2a14ebeb..80c3edf18 100644
--- a/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc-dev.c
+++ b/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc-dev.c
@@ -124,15 +124,31 @@ static irqreturn_t rzv2h_ivc_isr(int irq, void *context)
 	return IRQ_HANDLED;
 }
 
+static void rzv2h_ivc_free_irq(struct rzv2h_ivc *ivc)
+{
+	if (!ivc->irq_requested)
+		return;
+
+	free_irq(ivc->irqnum, ivc->dev);
+	ivc->irq_requested = false;
+}
+
 static int rzv2h_ivc_runtime_resume(struct device *dev)
 {
 	struct rzv2h_ivc *ivc = dev_get_drvdata(dev);
 	int ret;
 
+	mutex_lock(&ivc->irq_lock);
+
+	if (ivc->removing) {
+		mutex_unlock(&ivc->irq_lock);
+		return -ENODEV;
+	}
+
 	ret = clk_bulk_prepare_enable(ARRAY_SIZE(ivc->clks), ivc->clks);
 	if (ret) {
 		dev_err(ivc->dev, "failed to enable clocks\n");
-		return ret;
+		goto err_unlock;
 	}
 
 	ret = reset_control_bulk_deassert(ARRAY_SIZE(ivc->resets), ivc->resets);
@@ -150,12 +166,17 @@ static int rzv2h_ivc_runtime_resume(struct device *dev)
 		goto err_assert_resets;
 	}
 
+	ivc->irq_requested = true;
+	mutex_unlock(&ivc->irq_lock);
+
 	return 0;
 
 err_assert_resets:
 	reset_control_bulk_assert(ARRAY_SIZE(ivc->resets), ivc->resets);
 err_disable_clks:
 	clk_bulk_disable_unprepare(ARRAY_SIZE(ivc->clks), ivc->clks);
+err_unlock:
+	mutex_unlock(&ivc->irq_lock);
 
 	return ret;
 }
@@ -164,9 +185,13 @@ static int rzv2h_ivc_runtime_suspend(struct device *dev)
 {
 	struct rzv2h_ivc *ivc = dev_get_drvdata(dev);
 
+	mutex_lock(&ivc->irq_lock);
+
 	reset_control_bulk_assert(ARRAY_SIZE(ivc->resets), ivc->resets);
 	clk_bulk_disable_unprepare(ARRAY_SIZE(ivc->clks), ivc->clks);
-	free_irq(ivc->irqnum, dev);
+	rzv2h_ivc_free_irq(ivc);
+
+	mutex_unlock(&ivc->irq_lock);
 
 	return 0;
 }
@@ -194,6 +219,10 @@ static int rzv2h_ivc_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = devm_mutex_init(dev, &ivc->irq_lock);
+	if (ret)
+		return ret;
+
 	spin_lock_init(&ivc->spinlock);
 
 	ret = rzv2h_ivc_get_hardware_resources(ivc, pdev);
@@ -221,6 +250,11 @@ static void rzv2h_ivc_remove(struct platform_device *pdev)
 {
 	struct rzv2h_ivc *ivc = platform_get_drvdata(pdev);
 
+	mutex_lock(&ivc->irq_lock);
+	ivc->removing = true;
+	rzv2h_ivc_free_irq(ivc);
+	mutex_unlock(&ivc->irq_lock);
+
 	rzv2h_deinit_video_dev_and_queue(ivc);
 	rzv2h_ivc_deinit_subdevice(ivc);
 }
diff --git a/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc.h b/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc.h
index 6f644ba79..2a9338ce2 100644
--- a/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc.h
+++ b/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc.h
@@ -88,6 +88,8 @@ struct rzv2h_ivc {
 	struct clk_bulk_data clks[RZV2H_IVC_NUM_HW_RESOURCES];
 	struct reset_control_bulk_data resets[RZV2H_IVC_NUM_HW_RESOURCES];
 	int irqnum;
+	bool irq_requested;
+	bool removing;
 	u8 vvalid_ifp;
 
 	struct {
@@ -116,6 +118,7 @@ struct rzv2h_ivc {
 
 	/* Mutex to provide to vb2 */
 	struct mutex lock;
+	struct mutex irq_lock;
 	/* Lock to protect the interrupt counter */
 	spinlock_t spinlock;
 };
-- 
2.43.0
