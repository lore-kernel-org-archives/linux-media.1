Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067669;
	b=RlSZ0ULJjAsdAe24hyTd1A49fYGREaZWD35SD+rtjVNkui9D9PZRHoQOyyo+3d7d05x2
	 xXEZ3EzhW/fesna7HjXIBqIx3ZRKcitop+aiQIsiXdwrFKLeffnMSimg9S/H8uXuV39r0
	 /o0EWCWRu/fBOn8u6jpTyEXnp2C5nNPk8dQq9DH51HpQ/UuYAdnYqAFKKJ84HxXHRqEgJ
	 iT3X/WbjRaC+6UPgdWkM0M/iSCLzCZz4cgeRJImwhWG4HDbxrBVST9HS29/coDRyZ6CCj
	 HeVNIdQ4j3BtjEheeNtjOSDEwg2cwnColKLrMSoMW6PKq7vgkOj2UFD9rzqI/zQCpJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067669;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=8Et9NvsZCGSnjh4CCDhnUQarmUyfjhUxacP+e39yYG0=;
	b=LYsAdUPYb5XfVQ/RXzjYnvPfqXty9+wyHNcUuZqofAoi0WJl5TXCabg4R3xBUjlVKW0R
	 mN3PNo6pxmwhaCoSzxKoSyODI0oSes74CxSKYs5PweRAzDNaER2q5KYp6Jca3b9M47V+q
	 e2jN1GxzjNaRkkXa1g54b+xUj0DySMvWSYYYhNTJUgdMs3ayF1PQVgm89cQkb92BfSgQn
	 7CojsBj8mV7GHUVjFIkQahgHFjVkNBDI0A4lzdX6FcaRRFzQHFMtkzuxagC4hLRGhizxU
	 GX5KcpIkP8vNDP0qSAzIPTZAKqzGGOXopOF9R5Fcn8FwohT+lofSU6DUEczEFuTFrIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="ezT/lKO0";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EF5606A327;
	Sat, 12 Dec 2026 09:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3EF5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ezT/lKO0
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad8f0df;
	Sat, 12 Dec 2026 17:27:43 +0800 (GMT+08:00)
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
Subject: [PATCH] media: sun8i-di: manage the m2m device lifetime with devres
Date: Sat, 12 Dec 2026 17:27:42 +0800
Message-Id: <20261212092742.2752613-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2699468b203a1kunm5ed82f7e111032
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQkIZVhlNGB1OHkpIGB4aQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=ezT/lKO0kOrawu3N1tOGTx7IovAsYlHRjTgkKRShKcU9oEkqWQm8xPr11gusvy7lMPzAB6CoHqIG7N5X/emsZ8QQHEpuSUbOsLXIf0JXEcon9+tapUmoJEz4X8Pb0JgErZt7P1YCUp4yQgg0SWCxcdQ3e4bvdZ0KbeeDcVStrrE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=8Et9NvsZCGSnjh4CCDhnUQarmUyfjhUxacP+e39yYG0=;
	h=date:mime-version:subject:message-id:from;

deinterlace_remove() frees the m2m device before the interrupt handler is
unregistered:

	v4l2_m2m_release(dev->m2m_dev);
	video_unregister_device(&dev->vfd);
	v4l2_device_unregister(&dev->v4l2_dev);

v4l2_m2m_release() is a plain kfree() of struct v4l2_m2m_dev. The handler
installed by devm_request_irq() in deinterlace_probe() stays requested
until deinterlace_remove() returns and the driver core runs
devres_release_all(). An interrupt delivered in that window reaches
deinterlace_irq(), whose first statement is

	ctx = v4l2_m2m_get_curr_priv(dev->m2m_dev);

and v4l2_m2m_get_curr_priv() takes
spin_lock_irqsave(&m2m_dev->job_spinlock) on the freed object. The window
does not depend on userspace using the device: the m2m device is
dereferenced before the if (!ctx) check, so one interrupt during removal
is enough.

The KASAN report below was captured on 7.4-rc6 in QEMU, and the same
report reproduces on current mainline (07aa4b02beee). Without the patch
it reproduces in 3/3 runs on 7.4-rc6; with the patch applied the same
test produces no report in 1/1 run. The faulting address is 0x230 bytes
into the freed kmalloc-1k object, i.e. the lockdep map of job_spinlock
(job_spinlock is at m2m_dev+0x218), and the allocation and free stacks
point at v4l2_m2m_init() from deinterlace_probe() and kfree() from
deinterlace_remove().

Create the m2m device before the interrupt is requested, and release it
through devres instead of explicitly in remove(): call v4l2_m2m_init()
before devm_request_irq() and hand v4l2_m2m_release() to
devm_add_action_or_reset(). Devres actions run in reverse order of
registration, so the IRQ action installed afterwards is released first
and v4l2_m2m_release() runs only after the interrupt handler has been
removed. The explicit v4l2_m2m_release() in deinterlace_remove() is gone,
and so is the err_video rollback path that only existed for a
v4l2_m2m_init() failure: devm_add_action_or_reset() also releases the m2m
device when probe fails after it has been created. No explicit
free_irq()/devm_free_irq() is needed, so the IRQ stays owned by devres.

Fixes: a4260ea49547 ("media: sun4i: Add H3 deinterlace driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_LOCKDEP=y and CONFIG_DEBUG_SPINLOCK=y. The sun8i-di module under
test was unmodified; only the test environment was added (a stub
platform device supplying MMIO, IRQ, clock and reset resources). In the
test environment only, the removal window was widened with a kretprobe.
Without the patch the KASAN report appears in 3/3 runs on 7.4-rc6 and in
1/1 run on mainline. With this patch applied the same test still opens
the window and still injects the fake interrupt after
v4l2_m2m_release(), but no KASAN report and no warning appears and the
unbind completes normally (1/1 run on 7.4-rc6). A run without widening
also hit the same report once. A reproducer is available privately on
request.

[    9.144889] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[    9.144907] Read of size 1 at addr ffff88800bacea30 by task repro/81
[    9.144964] Call Trace:
[    9.144971]  <IRQ>
...
[    9.145157]  _raw_spin_lock_irqsave+0x3b/0x60
[    9.145234]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[    9.145296]  deinterlace_irq+0x27/0x210 [sun8i_di]
...
Allocated by task 82:
[    9.145942]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[    9.145983]  deinterlace_probe+0x41d/0x5e0 [sun8i_di]
...
Freed by task 92:
[    9.146238]  kfree+0x31f/0x500
[    9.146249]  deinterlace_remove+0x3a/0x60 [sun8i_di]
[    9.146278]  unbind_store+0xac/0xb0
...
[    9.146352] The buggy address belongs to the object at ffff88800bace800
[    9.146352]  which belongs to the cache kmalloc-1k of size 1024
[    9.146361] The buggy address is located 560 bytes inside of
[    9.146361]  freed 1024-byte region [ffff88800bace800, ffff88800bacec00)

 drivers/media/platform/sunxi/sun8i-di/sun8i-di.c |   27 ++++++++++++----------
 1 file changed, 15 insertions(+), 12 deletions(-)
diff --git a/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c b/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c
index e00be61ba..0b87176cb 100644
--- a/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c
+++ b/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c
@@ -794,6 +794,11 @@ static const struct v4l2_m2m_ops deinterlace_m2m_ops = {
 	.job_abort	= deinterlace_job_abort,
 };
 
+static void deinterlace_m2m_release_action(void *data)
+{
+	v4l2_m2m_release(data);
+}
+
 static int deinterlace_probe(struct platform_device *pdev)
 {
 	struct deinterlace_dev *dev;
@@ -811,6 +816,16 @@ static int deinterlace_probe(struct platform_device *pdev)
 	if (irq <= 0)
 		return irq;
 
+	dev->m2m_dev = v4l2_m2m_init(&deinterlace_m2m_ops);
+	if (IS_ERR(dev->m2m_dev))
+		return dev_err_probe(dev->dev, PTR_ERR(dev->m2m_dev),
+				     "Failed to initialize V4L2 M2M device\n");
+
+	ret = devm_add_action_or_reset(dev->dev, deinterlace_m2m_release_action,
+				       dev->m2m_dev);
+	if (ret)
+		return ret;
+
 	ret = devm_request_irq(dev->dev, irq, deinterlace_irq,
 			       0, dev_name(dev->dev), dev);
 	if (ret) {
@@ -878,23 +893,12 @@ static int deinterlace_probe(struct platform_device *pdev)
 	v4l2_info(&dev->v4l2_dev,
 		  "Device registered as /dev/video%d\n", vfd->num);
 
-	dev->m2m_dev = v4l2_m2m_init(&deinterlace_m2m_ops);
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
 
@@ -905,7 +909,6 @@ static void deinterlace_remove(struct platform_device *pdev)
 {
 	struct deinterlace_dev *dev = platform_get_drvdata(pdev);
 
-	v4l2_m2m_release(dev->m2m_dev);
 	video_unregister_device(&dev->vfd);
 	v4l2_device_unregister(&dev->v4l2_dev);
 

-- 
2.34.1
