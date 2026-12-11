Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980084;
	b=nH8PFuKHPQlQhPMjqSFYZsPaPsVsXltoDksatVfIbOXVQhglgsshEKHq631hZpOOT4Q7
	 aKKZfM3pRdVrVprtrTKzCA5LzdKp5m058Fnn1Fy02V3TW4p6X6pGFjUvgMm8k2VEGCh2V
	 5//y3MGyzTmh1carO0t9npKL9T72kswd9FFSOoQgAxK63CAD+MTz628sUbzrIOQHkuayO
	 vIvevAZv1HR01FTCAdKAGFdAaWq6e1E6s2+Tb5HG8hjA1e5q2MnnVh5Lz9wwaq5g+Bm69
	 Jtd25h1QKMh8BiQzfl/3Dr8tDU5Z6/EvA4/6TRPfdZHZhqQ0m5idJc+H5xg3GpXh5Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980084;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=yA8rHODLQzjYA07q08g8Ag9SX+fOUwX2i7D0g5lpE9A=;
	b=0dh+2NbtRUxS4vg9Fr7e9EX5BkoiqYv9bFCSZmUwUahcdWQvAukU9w5+j8CmIbWXBKwm
	 yFs2IyH31QUveReK6/W41Ta8/BOv6Yuq+17fxnSrtBjoPEfZzUQO4n0UTAfoQrWtP5HF4
	 uAYXx9PXkcmpbwuM56ci7aBTaMuiv158A6Tq1QI1XkUDRwmzqC9qG3+9YHdf1/R726C4N
	 vzjCUZya26UyJ43x6e5Iopo011Kf+R3FQwtlxPjV/EjiVA5ouSUncBMqK74Y7sKmg9n5i
	 YNC8YIAp9QWEF7OALGjTXB1xGxhTaljwUUYeIoCWWaW3sRxIoQt94FoJVbZaQpuRJxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eDk+ENCo;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E2F606A329;
	Fri, 11 Dec 2026 09:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E2F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eDk+ENCo
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7095cf577;
	Fri, 11 Dec 2026 17:07:58 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Mirela Rabulea <mirela.rabulea@nxp.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	imx@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: imx-jpeg: free the IRQ before releasing m2m_dev
Date: Fri, 11 Dec 2026 17:07:53 +0800
Message-Id: <20261211090753.2073660-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2645bf90303a1kunm645da05bced79
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT04aVk9CS0wfSB1PS0lPTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=eDk+ENCo6tNHQUh20aDiZerlyNbIYnT1hrs4t3RYNP9MsiB+YqM7/VXSNH9XObUtyU4XzYuekwzBxY0mOF/BHpTh5h91vMiwUP/w9MeJ5JXjnQ9IBDdmG+2T9ENxQBC8JdDRcg6fNLrFC/5De02M9fNYL/kuP49jcf3ZcFiLPeg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=yA8rHODLQzjYA07q08g8Ag9SX+fOUwX2i7D0g5lpE9A=;
	h=date:mime-version:subject:message-id:from;

mxc_jpeg_remove() frees jpeg->m2m_dev with v4l2_m2m_release() while the
interrupt handler registered by mxc_jpeg_probe() is still installed.
Probe requests the IRQ with devm_request_irq(), so the action is only
removed by devres_release_all() after mxc_jpeg_remove() returns; the
remove path never calls devm_free_irq().  An interrupt delivered in that
window enters mxc_jpeg_dec_irq(), which calls v4l2_m2m_get_curr_priv() and
takes job_spinlock in the m2m_dev that v4l2_m2m_release() has already
freed.  The window is short in normal operation, which is why it has not
been seen without widening it in the test environment.

On 7.4-rc6 (292ac9b693fa) and on current mainline (07aa4b02beee) with the
unmodified mxc-jpeg module, unbinding the driver while an interrupt is
pending gives the KASAN report below: slab-use-after-free in
_raw_spin_lock_irqsave(), reading job_spinlock of the m2m_dev that
v4l2_m2m_init() allocated in mxc_jpeg_probe() and v4l2_m2m_release() freed
in mxc_jpeg_remove().  An excerpt is included below the --- line.

Free the interrupt before the object it uses: call devm_free_irq() after
video_unregister_device(), before v4l2_m2m_release().  devm_free_irq()
matches the same device, irq and dev_id that devm_request_irq() installed,
and free_irq() waits for a running handler to finish, so mxc_jpeg_dec_irq()
cannot run or be delivered after it returns.  It also drops the devres
entry, so the later devres_release_all() does not free the IRQ a second
time.  The change is one call in the remove path and takes no lock that
the driver holds at this point.

Fixes: 2db16c6ed72c ("media: imx-jpeg: Add V4L2 driver for i.MX8 JPEG Encoder/Decoder")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y) with the
unmodified mxc-jpeg module and a stub platform device that supplies MMIO, a
fake virq and a fake OF node; only the test environment was modified.  The
remove() window was widened with a kretprobe in the test environment only;
the driver source and the module under test were not changed.  Unbinding the
driver produces the report below in 3 of 3 boots without this patch.  With
the patch applied the same unbind gives no KASAN report and no warning in
1 of 1 boot, while the window was still widened and 4 interrupts were still
injected.  A reproducer is available privately on request.

[   11.191454] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   11.191474] Read of size 1 at addr ffff88800bd7f230 by task mxc_poc_kick/83
[   11.191497] CPU: 1 UID: 0 PID: 83 Comm: mxc_poc_kick Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   11.191530] Call Trace:
[   11.191536]  <IRQ>
[   11.191713]  _raw_spin_lock_irqsave+0x3b/0x60
[   11.191770]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   11.191815]  mxc_jpeg_dec_irq+0x6e/0x5f0 [mxc_jpeg_encdec]
[   11.192024]  </IRQ>
[   11.192444] Allocated by task 82:
[   11.192498]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   11.192540]  mxc_jpeg_probe+0x57c/0xb40 [mxc_jpeg_encdec]
[   11.192801] Freed by task 95:
[   11.192852]  kfree+0x31f/0x500
[   11.192863]  mxc_jpeg_remove+0x53/0x70 [mxc_jpeg_encdec]
[   11.192975]  which belongs to the cache kmalloc-1k of size 1024
[   11.192985]  freed 1024-byte region [ffff88800bd7f000, ffff88800bd7f400)

 drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c b/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
--- a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
+++ b/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
@@ -3145,6 +3145,7 @@
 	mxc_jpeg_free_slot_data(jpeg);
 
 	video_unregister_device(jpeg->dec_vdev);
+	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), jpeg);
 	v4l2_m2m_release(jpeg->m2m_dev);
 	v4l2_device_unregister(&jpeg->v4l2_dev);
 	mxc_jpeg_detach_pm_domains(jpeg);
-- 
2.34.1
