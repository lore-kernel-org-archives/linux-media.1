Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889387;
	b=gu+dbL0vYJyCul8md0qVP1XYlp85iSEIg/Kyl82GHhTm1UpIflUf7fazdzJsfgDxdBx0
	 gAxtu/Dis6qmfW6YqJTWDgYnCAYWlNYIFIJbrDUfR06J2TPUKshilMUDquef3FDbG0ntd
	 EjlmVqi8N62JLH41h5K8imbs5as4bG96fN3AM/H71rxwzCsJHHwVoTn0jKXlYbFT+LitQ
	 iYbobWlMNv3zAMitqvgzs6A3JVmd7UHTN+vkPNojOz3qk513fBnGbGzIun2QhRNQ23sO1
	 /3zalHfrY65uI3QZhd2joGnh3P31wANu6KHqoRm6h+nlFQU7UMjs9irCJLbaZTmzaOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889387;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=wgZD7lu+S8GcSuPp2nWimhEUWE+sLlr9fTYTP7XEJ2o=;
	b=D/59L6IA9lrznfh5pY6Vz59EhR7R66QRYBbcqA54Ri4YxwSiJbmgVZArZDqaqkMyEIMw
	 YI+wSDz5bUE00koeCOkxZn35eyhkp0QNPcRALpnmuRn+s57DmyBQaiTDTU7FQraeetKvE
	 IxOkRX6zLT+nHFYHZ9Mmd85aGIDcuoOvS3kGEpflcjpE+L8vOTlm/lkPQkxiVZGVABmtG
	 ucU+lAbF4ijZoiS2dyRIe0MGHzIiSyGWbirI4E7Pj+yRtlnSWs5qo6wh4WtjFBDz5tTnb
	 myCW7ZAfCXFijRycxy4DFCePKIVu49xdwEx2Kg8o/rmC50PLGmIX8TqtS8vS2ujdZ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=cBWTTzud;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53548606A31A;
	Thu, 10 Dec 2026 07:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53548606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=cBWTTzud
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706cf7936;
	Thu, 10 Dec 2026 15:56:22 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jai Luthra <jai.luthra@linux.dev>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Rishikesh Donadkar <r-donadkar@ti.com>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Pratyush Yadav <pratyush@kernel.org>
Subject: [PATCH] media: ti: j721e-csi2rx: Unregister PM notifier first in remove()
Date: Thu, 10 Dec 2026 15:56:19 +0800
Message-ID: <20261210075621.4178250-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa25ef40f5903a1kunmad8989878263a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHx9NVkkZTExNT0lDTENLH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=cBWTTzud+cRNHbmrZRoauxmmn2I7EefOGZRXE4dq+jxaRG2HdyE2ZDZchD94iq4mwO3pavIMYwpnJY2j34Qa5bdqagK5CbjEeYDVMSiAWo7A/imSDXCxr0+goX3PS0gOhOXzFSLLgsvACXX8TZOiQdIVHBZW32gfpZ8UKTIrgaM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=wgZD7lu+S8GcSuPp2nWimhEUWE+sLlr9fTYTP7XEJ2o=;
	h=date:mime-version:subject:message-id:from;

ti_csi2rx_remove() tears down each context with ti_csi2rx_cleanup_ctx(),
which releases the DMA channel (dma_release_channel(ctx->dma.chan),
taken only when the device is not runtime-suspended) and then calls
vb2_queue_release() and video_unregister_device(), while
unregister_pm_notifier() only runs after the context loop.  Until then,
every PM_SUSPEND_PREPARE broadcast still reaches
ti_csi2rx_pm_notifier(), which calls ti_csi2rx_suspend() (a no-op when
the device is runtime-suspended) and then ti_csi2rx_drain_dma(); the
latter passes the released ctx->dma.chan to
dmaengine_prep_slave_single().  dma_release_channel() frees the
channel's private resources while ctx->dma.chan keeps pointing at the
channel, and the notifier path and remove() take no lock that
serializes them against each other.

Unbinding the driver from a runtime-active device, e.g. while a stream
is running, at the same time as a system suspend therefore uses the
channel's freed resources and reports use-after-free on a KASAN
kernel.  The ordering was pointed out in public review of the series
that introduced the notifier, but no fix followed.

Unregister the PM notifier before the contexts are torn down, so no
suspend callback can run concurrently with cleanup.  Inside
ti_csi2rx_cleanup_ctx(), unregister the video device and release the
vb2 queue before dma_release_channel(), so that stop_streaming, called
from vb2_queue_release(), does not operate on an already released
channel.  pm_runtime_set_suspended() moves to the end of
ti_csi2rx_remove(); it only takes effect when runtime PM is disabled,
otherwise it returns -EAGAIN without changing the runtime status.
No other behavior changes.

Fixes: ec8d4573c3d5 ("media: ti: j721e-csi2rx: Support system suspend using pm_notifier")
Link: https://lore.kernel.org/r/20260520131456.DD9FE1F00893@smtp.kernel.org/
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.4-rc6 (292ac9b693fa) with a KASAN-enabled kernel,
under QEMU.  The test kernel has no k3-udma, so the DMA channel is
provided by a minimal out-of-tree OF DMA provider stub that hands out
one real channel and frees its page-allocated private block in
free_chan_resources(), so that memory reuse does not mask the KASAN
report.  The device itself is provided by an out-of-tree device-tree
module and has no source subdevice, so no video node is registered;
the reordered video_unregister_device() and vb2_queue_release() calls
only ran in that unregistered, empty-queue state.  The j721e-csi2rx
driver itself is compiled unmodified (out-of-tree build of
j721e-csi2rx.c, cdns-csi2rx.c and phy-core-mipi-dphy.c taken from the
tree).  The device is kept runtime-active by writing "on" to
power/control before probe, because the suspend path returns early on
a runtime-suspended device.  pm_test is set to freezer, so each
suspend attempt runs the suspend notifier and then aborts instead of
suspending.  The window between dma_release_channel() and
unregister_pm_notifier() is widened by a kprobe module that delays the
return of dma_release_channel() by 3000 ms.  With this, the same
reproducer reports KASAN use-after-free in 3 of 3 runs on the
unpatched driver (one report excerpted below); with only
j721e-csi2rx.ko rebuilt with this patch and everything else identical,
the same reproducer produces no KASAN report or other warning in one
run.  scripts/checkpatch.pl --strict reports no errors or warnings.

A reproducer is available privately on request.

[   15.532752] lc,stub-dma 10000800.dma-controller: stub: priv free ffff88800b6cc000
[   15.532882] kprobe_widen: [1] widening window after dma_release_channel() by 3000 ms on CPU 0
	...
[   15.768015] BUG: KASAN: use-after-free in stub_prep_slave_sg+0x2e/0x60 [stub_dma]
[   15.768028] Read of size 4 at addr ffff88800b6cc000 by task sh/91
	...
[   15.768063] Call Trace:
	...
[   15.768159]  stub_prep_slave_sg+0x2e/0x60 [stub_dma]
[   15.768166]  ti_csi2rx_drain_dma+0x121/0x210 [j721e_csi2rx]
	...
[   15.768194]  ti_csi2rx_pm_notifier+0x1ba/0x440 [j721e_csi2rx]
[   15.768205]  notifier_call_chain+0x5d/0x1e0
	...
[   15.768220]  blocking_notifier_call_chain_robust+0xb7/0x120
	...
[   15.768237]  pm_notifier_call_chain_robust+0x1d/0x40
[   15.768243]  pm_suspend+0x167/0x3c0
[   15.768248]  state_store+0x86/0xf0
---
 .../media/platform/ti/j721e-csi2rx/j721e-csi2rx.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c b/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c
index ba7abb723da6..ac9f89912a80 100644
--- a/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c
+++ b/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c
@@ -1290,12 +1290,11 @@ static void ti_csi2rx_cleanup_notifier(struct ti_csi2rx_dev *csi)
 
 static void ti_csi2rx_cleanup_ctx(struct ti_csi2rx_ctx *ctx)
 {
-	if (!pm_runtime_status_suspended(ctx->csi->dev))
-		dma_release_channel(ctx->dma.chan);
-
+	video_unregister_device(&ctx->vdev);
 	vb2_queue_release(&ctx->vidq);
 
-	video_unregister_device(&ctx->vdev);
+	if (!pm_runtime_status_suspended(ctx->csi->dev))
+		dma_release_channel(ctx->dma.chan);
 
 	mutex_destroy(&ctx->mutex);
 }
@@ -1792,14 +1791,14 @@ static void ti_csi2rx_remove(struct platform_device *pdev)
 {
 	struct ti_csi2rx_dev *csi = platform_get_drvdata(pdev);
 
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		pm_runtime_set_suspended(&pdev->dev);
+	unregister_pm_notifier(&csi->pm_notifier);
+	ti_csi2rx_cleanup_notifier(csi);
 
 	for (unsigned int i = 0; i < csi->num_ctx; i++)
 		ti_csi2rx_cleanup_ctx(&csi->ctx[i]);
 
-	ti_csi2rx_cleanup_notifier(csi);
-	unregister_pm_notifier(&csi->pm_notifier);
+	if (!pm_runtime_status_suspended(&pdev->dev))
+		pm_runtime_set_suspended(&pdev->dev);
 
 	ti_csi2rx_cleanup_v4l2(csi);
 	dma_free_coherent(csi->dev, csi->drain.len, csi->drain.vaddr,
-- 
2.43.0

