Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980483;
	b=Ogv5EcwQjUPV6Af9dck5lf9ih7OhKXLL01k/sH4rtmKaLIH51SGZq/akIteQbIoZErKM
	 lY4s8aX68EQuyw6VZsgPt5TE9aN69J28VWzl8dyRpCZ2jnukjQIfYSolSjC2eB9CMscFp
	 cX7Y9rWzUT2HOWxPZZxnc9MN1KpqwzEAK/XSJ0AabG+B/uonigQOZvcCaNoKMIhlMdEHn
	 tcl4A65sD7eCS6s/LX4An8Xew2epApItMaIn7GtY7ga9QHMufsztGrbckrGEIyi5SLCc3
	 7g4adViLi2TfJbnN1Bd6aPp68Qmsr7XvONc/aqf51AiYU6XdYP1OWmguURV1PBPZSbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980483;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=hc6zu/WjSlJP1tjpSxE5d4s2eZlTwRuEIphTZuCMRnE=;
	b=5HHTQMarick7nPLKDlETdwFoH8+sbkBCJ0aCnZkxL3biq1bAFrfq5KqIDPeuKLpimPj4
	 qoQ4wEuuviZ4Ml2jxBxTRMv+bSTFFCELf38gQSkxXrNfxgSfx3OiX2bkPwg1xnxY0oaTV
	 FqKM0sMtC0es3+wlz2ghaDZHLjyNXhPFwQ6FvH5XkzEaSyeZa2LLaQgdoClc4SBF5S1YG
	 iAOh171b0oqfdrg0fnUE8yE5ni27vJi35G4CIpoFguOqUEb4VLUWCEn+tkbyUbw5BYpMz
	 mnTf+5atD4eNiy4wAs1lL2tXjd+UMLL7uMcKPQ0Xd+YKqz0dZwoARn5+op30b2vpRMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VX+wTKvk;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375B5606A31A;
	Fri, 11 Dec 2026 09:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 375B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VX+wTKvk
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70961a2fb;
	Fri, 11 Dec 2026 17:14:36 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: pisp-be: free the IRQ only after the queue is torn down
Date: Fri, 11 Dec 2026 17:14:34 +0800
Message-Id: <20261211091434.2078348-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26462091a03a1kunm6ae9767acf463
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaS09NVk1JGExNS05ITUMYSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=VX+wTKvkOHLqKPrDCLuC5K+8upA9kzgshh0ONXTVnSl5+r/v0gVMOBGm7JkQ5usA9vmKiju8DGOFK+mfMPzRwJyTrZVjN1QoE1dJ+H70aOXKZKQFCJCmObN5DrfUaz9uz7gTny5UfVA/CweaHQJpYif/r+rqoGpz67cnIjB49hg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=hc6zu/WjSlJP1tjpSxE5d4s2eZlTwRuEIphTZuCMRnE=;
	h=date:mime-version:subject:message-id:from;

pispbe_remove() calls pispbe_destroy_devices(), which frees pispbe->config
with dma_free_coherent() as its first action.  The interrupt handler
installed by pispbe_probe() with devm_request_irq(..., pispbe_isr, ...) is
still registered at that point: it is only removed by devres_release_all(),
which runs after pispbe_remove() returns.  An interrupt delivered in that
window enters pispbe_isr(), which calls pispbe_schedule(); that takes the
next job from the job queue, and pispbe_queue_job() reads job->config,
memory that dma_free_coherent() has already returned to the page allocator.
The window is short in normal operation, which is why it has not been seen
without widening it in the test environment.

On 7.4-rc6 (292ac9b693fa) and on current mainline (07aa4b02beee) with the
unmodified pisp-be module, unbinding the driver while a queued job and an
in-flight job exist gives the KASAN use-after-free below; an excerpt is
included after the --- line.

The interrupt handler cannot be removed before the teardown instead: while
the video nodes are being destroyed, pispbe_node_stop_streaming() calls
vb2_wait_for_all_buffers(), and the buffers still in flight are only
completed by pispbe_isr().  Unregistering the IRQ first would leave that
wait with nobody to complete the buffers, and remove() would never return.
So keep the handler registered while the video nodes are torn down, and
unregister it right before the config buffers are freed: the node loop in
pispbe_destroy_devices() runs first, then devm_free_irq(), then
dma_free_coherent().  free_irq() waits for a running handler to finish, so
pispbe_isr() can neither run nor be delivered after devm_free_irq() returns;
it also releases the devres entry, so the later devres_release_all() does
not free the IRQ a second time.  Both callers of pispbe_destroy_devices(),
pispbe_remove() and the probe error path, are covered by the same call, and
no lock order or data structure is changed.

Fixes: 12187bd5d4f8 ("media: raspberrypi: Add support for PiSP BE")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y) with the
unmodified pisp-be module and a stub platform device that supplies MMIO, a
fake virq and a fake clock; only the test environment was modified.  The
remove() window was widened with a kretprobe in the test environment only;
the driver source and the module under test were not changed.  Unbinding
the driver produces the report below in 3 of 3 boots without this patch.
With the patch applied the same unbind produces no KASAN report and
remove() completes in 2 of 2 boots, while the window was still widened and
the fake interrupt was still injected.  A reproducer is available privately
on request.

[    9.014927] BUG: KASAN: use-after-free in pispbe_schedule+0x249/0x390 [pisp_be]
[    9.014951] Read of size 4 at addr ffff88800c5041c8 by task pispbe_env_kick/79
[    9.015153]  pispbe_schedule+0x249/0x390 [pisp_be]
[    9.015177]  pispbe_isr+0x1bf/0x2b0 [pisp_be]

 .../media/platform/raspberrypi/pisp_be/pisp_be.c   | 24 ++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
index 8fb723029..fbb8bbae7 100644
--- a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
+++ b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
@@ -1590,14 +1590,6 @@ static int pispbe_init_devices(struct pispbe_dev *pispbe)
 
 static void pispbe_destroy_devices(struct pispbe_dev *pispbe)
 {
-	if (pispbe->config) {
-		dma_free_coherent(pispbe->dev,
-				  sizeof(struct pisp_be_tiles_config) *
-					PISP_BE_NUM_CONFIG_BUFFERS,
-				  pispbe->config,
-				  pispbe->config_dma_addr);
-	}
-
 	dev_dbg(pispbe->dev, "Unregister from media controller\n");
 
 	v4l2_device_unregister_subdev(&pispbe->sd);
@@ -1611,6 +1603,16 @@ static void pispbe_destroy_devices(struct pispbe_dev *pispbe)
 		mutex_destroy(&pispbe->node[i].queue_lock);
 	}
 
+	devm_free_irq(pispbe->dev, pispbe->irq, pispbe);
+
+	if (pispbe->config) {
+		dma_free_coherent(pispbe->dev,
+				  sizeof(struct pisp_be_tiles_config) *
+					PISP_BE_NUM_CONFIG_BUFFERS,
+				  pispbe->config,
+				  pispbe->config_dma_addr);
+	}
+
 	media_device_cleanup(&pispbe->mdev);
 	v4l2_device_unregister(&pispbe->v4l2_dev);
 }
-- 
2.34.1
