Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980865;
	b=W8Zz9qufPhFog7ZIbehTffx4dISY5DywJpnyCTVuz7kyktYVOmGbth4fQmgKO5Q0+cVI
	 +uz+xrHXwbSQGHkl3w9bmlkXft1xbdW5wgz6Y6lk4IL9VuF9c6RPoPgjSGsCSL06y30Aw
	 9fleq5lBVDJwhlaqauUTjWGckbvUIWXZwnnI1S1IHfP1u5c7SbXRIFtVxvZCnKBBJYnhD
	 zlZnLx4gbMmDWqms5d+zSk9eX3dVTOkVVDub3GitdhpZjfaTPBdfgAO+f/gtEMKIAMG8H
	 Px9j700xPJJtZgUwkltTm5GVx0t16Bwzy1ii7HkcEte8KRPGOzwxq573b2Pbm+KjjxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980865;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=KSmL4E/KMM6UhZAbHEvkL1b7L+1gkdtetRm04UqZMAs=;
	b=hBRWNllj6yu+2iHe3HUHaRMLBft0CvhLt60UcBbG9Ek8a5f0hDSiuRn88xt/SGqoZfcb
	 s9RMufdr9Q/2nczme7zVhGIIKv+yuipbDyqFdnw8Ad9S9U2qJN7sGvsBeDSLa3kIJiQpJ
	 jaSUGDJQZqJStGmAeaI+u9CTNgbwv3jRJ5OXMEiImqMFs2bU0kPVuZJFAgGWOMtNNmnQU
	 N8v4J5AUFdlUsk9sMFchWi52FVLH0BND0Ev4fYJJHLI3QDFeqsPzbjJCvzwt8kXySAw9P
	 xV9feA2GOaGImD2ZOfNuF6q7b7CPzspG67Or5EHIgHy9xhKaoiUheo59z2VEzxMNMWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=RZntvh1u;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B6E606A335;
	Fri, 11 Dec 2026 09:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B6E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=RZntvh1u
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709665bea;
	Fri, 11 Dec 2026 17:21:00 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rcar-fdp1: free the IRQ before releasing m2m_dev
Date: Fri, 11 Dec 2026 17:20:58 +0800
Message-Id: <20261211092058.2082558-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26467e5d103a1kunmf795e809cfa42
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTE9CVkNKSU1DSRpMTh9DQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=RZntvh1utHmm8Q41pnNCuPlxmSYglP1RsxuhTMVQS9fKs/CQ3lKV7nSecjOJpXJByp6UlJ8XQObiOtWLsqs3saNNtiZkz3rStrFpY1G3DOpbzT08bzJfjVhNVZzugweMt+4LuGXQOj8URjoZTN+nd035xAb2/ZNg6EgWo9oNUm0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=KSmL4E/KMM6UhZAbHEvkL1b7L+1gkdtetRm04UqZMAs=;
	h=date:mime-version:subject:message-id:from;

fdp1_remove() releases the mem2mem device while the interrupt handler
is still registered.  fdp1_probe() requests fdp1_irq_handler() with
devm_request_irq(), so the handler is only released by
devres_release_all() after fdp1_remove() returns, while the first
statement of fdp1_remove() is v4l2_m2m_release(fdp1->m2m_dev), which
frees the v4l2_m2m_dev.  The interrupt is not disabled in between and
the remove path takes no lock shared with the hardirq handler.

A frame-end interrupt delivered in that window runs
fdp1_irq_handler() -> device_frame_end() -> v4l2_m2m_get_curr_priv(),
which locks m2m_dev->job_spinlock and reads m2m_dev->curr_ctx.  Both
accesses hit the freed allocation; the handler then either returns
after reading a NULL cur_ctx or faults again on the stale job pointer.

The report below was reproduced on Linux 7.4-rc6 (292ac9b693fa) and on
current mainline (07aa4b02beee) with the unmodified rcar_fdp1 module.

Fix this by unregistering the video device and freeing the IRQ before
v4l2_m2m_release().  devm_free_irq() removes the action registered by
probe() and waits for any in-flight handler, so once it returns the
handler can no longer reach m2m_dev.  It also drops the devres entry,
so devres_release_all() will not free the IRQ a second time.  The
devm_free_irq() arguments mirror probe() (&pdev->dev, fdp1->irq,
fdp1), and a successful probe guarantees that the IRQ was requested,
so no guard is needed.  video_unregister_device() is moved up as well
so no new user can open the device while its m2m_dev is about to be
freed; its order relative to v4l2_device_unregister() is unchanged.

Fixes: 4710b752e029 ("[media] v4l: Add Renesas R-Car FDP1 Driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and
CONFIG_PROVE_LOCKING=y.  Without the patch the report reproduces in
3/3 runs; with the patch applied it does not appear in 2/2 runs,
although the same frame-end interrupt is delivered inside the same
removal window in every run.
A reproducer is available privately on request.

[    8.966263] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[    8.966284] Read of size 1 at addr ffff88800bd7da30 by task repro/79
[    8.966341] Call Trace:
[    8.966347]  <IRQ>
[    8.966427]  kasan_report+0xca/0x100
[    8.966534]  _raw_spin_lock_irqsave+0x3b/0x60
[    8.966547]  ? v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[    8.966591]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[    8.966636]  device_frame_end+0x51/0x3b0 [rcar_fdp1]
[    8.966666]  fdp1_irq_handler+0x315/0x330 [rcar_fdp1]
[    8.966726]  __handle_irq_event_percpu+0x110/0x430
[    8.966747]  handle_irq_event+0x54/0xc0
[    8.966761]  handle_simple_irq+0xda/0x100
...
[    8.967250] Allocated by task 80:
[    8.967303]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[    8.967344]  fdp1_probe+0x34f/0x890 [rcar_fdp1]
...
[    8.967550] Freed by task 90:
[    8.967601]  kfree+0x31f/0x500
[    8.967613]  fdp1_remove+0x3a/0x60 [rcar_fdp1]

 drivers/media/platform/renesas/rcar_fdp1.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/renesas/rcar_fdp1.c b/drivers/media/platform/renesas/rcar_fdp1.c
--- a/drivers/media/platform/renesas/rcar_fdp1.c
+++ b/drivers/media/platform/renesas/rcar_fdp1.c
@@ -2397,8 +2397,9 @@
 {
 	struct fdp1_dev *fdp1 = platform_get_drvdata(pdev);
 
+	video_unregister_device(&fdp1->vfd);
+	devm_free_irq(&pdev->dev, fdp1->irq, fdp1);
 	v4l2_m2m_release(fdp1->m2m_dev);
-	video_unregister_device(&fdp1->vfd);
 	v4l2_device_unregister(&fdp1->v4l2_dev);
 	pm_runtime_disable(&pdev->dev);
 	rcar_fcp_put(fdp1->fcp);
-- 
2.43.0
