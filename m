Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067613;
	b=peNDTFy4E4a+KTudcBGRIdc0Y3zSRzk/w+cXmugGji1YhwcOJB5x6yUYzHlyVs8Wi32s
	 7zzqrVLKeHrMQxLA8QN0YNsKroEaN4D6Xzp/yQBE4iHIObX7+PD5amQpJtxR7Idrn0tVu
	 JL58rp0XYnhXiOlwxYw1xlCasvmx6SPyEfSCnf7bfLd0QyOOpniV4lsoAeo6z+mx5+cA+
	 HK45MrRpV4UeAh5+kaI2BADJCPDu/++Ti2nBOvHo56tuZ8VGfZ+6ybqn47G4H/KnlKqfq
	 ijytxLA8SYWQyrWFOWxYPwVOiCsAuawzN9I1XAbexSJWxefrYOdxrN+qn1sZm9CR64g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067613;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=y2cInVadgME5WE8rjyTfxCsm3bZ8BVtUjed3nRoo3U4=;
	b=g5Tj2tQrPrOk8oyNf0E5L91BsiSGk++dBKe2CnH6/9yXRIUYmaHi8ScVgGrMwG116vT7
	 wKGkanRg6qD4PvtOgkt/lRrJROzjFvaOvXhGJOaHVvZy37ELWYCyQWbiYylf1rJwAlZbR
	 bFGyl66Y3Z0D3+rw74j+38zcSpjd+qpfJj+PD4NWNiW6e+lO8FtynHq+i3UZ75Z7HJkKB
	 w2heN34C3X8X3Zqn2rZstWDoTkzHq5HGkq8upR5cTtjaMsKxVVSFjnTAmUUPp8vB6sdb6
	 HtmZoDay+vBaq+OoGLBEmB0eIJm++uE86RuefXfxD9T9Yv9u7lQsNXSQOHPyNdBFMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=WMoHFYp2;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4622606A32F;
	Sat, 12 Dec 2026 09:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4622606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=WMoHFYp2
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad8ccf0;
	Sat, 12 Dec 2026 17:26:49 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: bdisp: disable IRQ and cancel timeout work
Date: Sat, 12 Dec 2026 17:26:48 +0800
Message-Id: <20261212092648.2752158-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26993962b03a1kunm29033c31110f59
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGE4eVh4aSB0fS0kaSBhPSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=WMoHFYp2o0I4XLqR+FDGXVNdhBHDjxHyVMKxhPZIdvVYnWTEzCtJszgu2vO3kFjy8lWtn8MESC4JGwOAsDR9Y5G0inIcWkk5oPeKPOWz4yNelSWxkU9kpyIMdyrJIDK0AAg0tagdcOZwzl+wJV5UJbIod6GKM5ZV9jAwlwLcZHU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=y2cInVadgME5WE8rjyTfxCsm3bZ8BVtUjed3nRoo3U4=;
	h=date:mime-version:subject:message-id:from;

bdisp_remove() calls bdisp_unregister_device(), which frees the struct
v4l2_m2m_dev that bdisp_probe() allocated through v4l2_m2m_release().
The threaded IRQ that bdisp_probe() requested with
devm_request_threaded_irq() is released only by devres_release_all()
after bdisp_remove() returns, so the threaded handler stays installed
during the removal window.  bdisp_irq_thread() calls
v4l2_m2m_get_curr_priv() and takes m2m_dev->job_spinlock on the object
that v4l2_m2m_release() has just freed.  The same window has a second
consumer: bdisp_device_run() arms the 100 ms delayed work timeout_work,
and only bdisp_irq_thread() cancels it.  When the handler does not run
in the window, because the IRQ is torn down first or no interrupt is
delivered, timeout_work expires after the free and bdisp_irq_timeout()
takes the same freed m2m_dev->job_spinlock from a kworker.

The report was reproduced on a QEMU guest running 7.4.0-rc6 built with
CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y; the bdisp module under test was
unmodified.  Unbinding the device while a memory-to-memory job was
queued triggers the KASAN report below from bdisp_irq_thread().  With an
earlier variant that only tore down the IRQ, the same object and the
same free site are reported from bdisp_irq_timeout() on a kworker.  The
report also reproduces on current mainline (07aa4b02beee).

Stop both consumers in bdisp_remove() before bdisp_unregister_device(),
so that both are gone before v4l2_m2m_release() frees struct v4l2_m2m_dev:
disable the IRQ, then synchronously cancel timeout_work.  The driver keeps
using devm_request_threaded_irq(), so the action is still released by
devres_release_all() after bdisp_remove() returns.  disable_irq() keeps
bdisp_irq_thread() from being invoked in the meantime and, when it actually
disables the line, waits for a hardirq and threaded handler that are already
running (it calls synchronize_irq() internally), so no separate
synchronize_irq() call is needed.  cancel_delayed_work_sync() likewise waits
for a work item that is already running.  bdisp->work_queue is destroyed
later in bdisp_remove(), so both calls happen while the workqueue is still
alive, and no explicit free_irq() is needed.

Fixes: 28ffeebbb7bd ("[media] bdisp: 2D blitter driver using v4l2 mem2mem framework")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and
CONFIG_PROVE_LOCKING=y.  The bdisp module under test was unmodified;
only the test environment was added (a stub platform device supplying
MMIO, IRQ and clock resources).  In the test environment only, the
removal window was widened with a kretprobe.  Without the patch the
KASAN report appears in 3/3 runs on 7.4-rc6 and in 2/2 runs on mainline;
with this version applied it does not appear in 1/1 run, although the same
unbind still reaches the widened window and a fake interrupt is still
injected into it; the IRQ is disabled, so the handler does not run.  A
reproducer is available privately on request.

[    9.002159] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[    9.002175] Read of size 1 at addr ffff88800bfdf230 by task irq/26-bdisp/84
[    9.002240]  <TASK>
[    9.002414]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[    9.002465]  bdisp_irq_thread+0xa5/0x1e0 [bdisp]
[    9.002503]  irq_thread_fn+0x40/0xb0
[    9.002523]  irq_thread+0x28a/0x4b0
[    9.002584]  kthread+0x1d7/0x220
[    9.002615]  ret_from_fork+0x3c5/0x530
[    9.002696] Allocated by task 82:
[    9.002735]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[    9.002764]  bdisp_probe+0x48f/0x750 [bdisp]
[    9.002956] Freed by task 92:
[    9.002993]  kfree+0x31f/0x500
[    9.003001]  bdisp_remove+0x3e/0xd0 [bdisp]
[    9.003080]  which belongs to the cache kmalloc-1k of size 1024
[    9.003087] The buggy address is located 560 bytes inside of
[    9.003087]  freed 1024-byte region [ffff88800bfdf000, ffff88800bfdf400)

 drivers/media/platform/st/sti/bdisp/bdisp-v4l2.c |    6 ++++++
 1 file changed, 6 insertions(+)
diff --git a/drivers/media/platform/st/sti/bdisp/bdisp-v4l2.c b/drivers/media/platform/st/sti/bdisp/bdisp-v4l2.c
index f8dfa3299..40de6faae 100644
--- a/drivers/media/platform/st/sti/bdisp/bdisp-v4l2.c
+++ b/drivers/media/platform/st/sti/bdisp/bdisp-v4l2.c
@@ -1260,7 +1260,13 @@ static const struct dev_pm_ops bdisp_pm_ops = {
 static void bdisp_remove(struct platform_device *pdev)
 {
 	struct bdisp_dev *bdisp = platform_get_drvdata(pdev);
+	int irq;
 
+	irq = platform_get_irq(pdev, 0);
+	if (irq > 0)
+		disable_irq(irq);
+
+	cancel_delayed_work_sync(&bdisp->timeout_work);
 	bdisp_unregister_device(bdisp);
 
 	bdisp_hw_free_filters(bdisp->dev);
-- 
2.34.1
