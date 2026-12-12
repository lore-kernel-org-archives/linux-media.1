Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067857;
	b=fMpC+cZBHWWQNF3wOxvLjV9K++s3/7BHCdRdKtEojc89V0KQqJRjOQ2ryM+6ENrsHuXs
	 cS4aipEIuPWyiYunuN8Rh+wMbsY88L/v56kleaZoWMcGKyH7zBOr35YAw9B8g8QNzwEOb
	 M57ktjxdOV2bAgiVbOgvzwufkL98SxRsYP0iSNmzLr+3qpbqYJbZsD8rzD+rifuiaXStX
	 FcA+R4R6Ot4ypBQ50S8U084zLRm6+W9LAP+q6qTcBZT1cY1SmDeDK1TodUnEuprM9R3QC
	 jsqdv69xS/1iJ2cuql+iDX1MpJ88lYlusKfo/TYN9LP+fEAAWlrLHcuoNF6Obot+toQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067857;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=bfCbtPcobxRQ//vVvoBbtvzQOHyjQWnbtBi2ssKGhFQ=;
	b=tr/Do44a7Tr2ELCqcfxrjrol9tolmBzNj+GcAentjvCZsMKV+oKsZ7A6qoOIQWpiI5te
	 80b9MtfVp32NskNy8RzsoCBBTQRhorLY23jV3QWKtKSuOIOgp3tmmmjZYHThgAlZrPmX0
	 oZ3HVVV66/OYLKM3haCEw9go0Y9zKx9uClLCgXiTaL/oA28kHJvNCg9dCnzHpUWUyPi+H
	 /fuRGC+Gb5ruABzIRLiijGjtNhVQN2NcjENtB65WzFSAzbY1HwswAnuUAEwkPGIyowJFp
	 5nQLlbiSqiYkUrLdw2cDZo5Oy2MMdEcKZMQzfd+uFiMrRg67BMbu0yqSFTrDIH4NB4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=cqBzwson;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789C0606A31A;
	Sat, 12 Dec 2026 09:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 789C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=cqBzwson
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad984c9;
	Sat, 12 Dec 2026 17:30:52 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	"Sapre, Sarang" <sarang.sapre@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>,
	Manik Bajpai <manik.bajpai@intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: intel/ipu6: stop the ISR before freeing fw msg buffers
Date: Sat, 12 Dec 2026 17:30:52 +0800
Message-Id: <20261212093052.2754261-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa269974c6503a1kunm75193cd01112d7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGh5IVk5LTh1LHUlMQxkdS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=cqBzwsonNfyVwGZOWNNPdgGWv+tj3YOkJN3GlJ4hlHZlnU09ZpWgj84xXsLYV334fayp3XHexbDXa9HU3NZUxJrxFep5FzioOZBs+nocMIVJ6ISQQPoA2oupK1Gb26NqWE2dRqUpqKvKkU+loxfBWWGyIrBQMG/vMUET65Iql7w=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=bfCbtPcobxRQ//vVvoBbtvzQOHyjQWnbtBi2ssKGhFQ=;
	h=date:mime-version:subject:message-id:from;

isys_remove() frees the firmware message buffers with free_fw_msg_bufs()
while the parent's interrupt can still dispatch to the input system ISR.
The interrupt is requested by the ipu6 PCI driver with
devm_request_threaded_irq() and is only released in ipu6_pci_remove(), so
unbinding the auxiliary device runs isys_remove() while
ipu6_buttress_isr() still calls adev->auxdrv_data->isr for that device.
If a firmware response is pending at that moment, ipu6_isys_isr_one()
takes the PIN_DATA_READY path and ipu6_put_fw_msg_buf() list_move()s
&msg->head of a buffer that free_fw_msg_bufs() already released through
ipu6_dma_free() -> vunmap().  Because the buffer is a vmap()ped object,
KASAN reports the access at msg + 0x180 (&msg->head.prev) as
vmalloc-out-of-bounds, and the list operation then faults on the unmapped
page in __list_del_entry_valid_or_report().

The report below was captured on Linux 7.4-rc6 (292ac9b693fa) and on
current mainline (07aa4b02beee) with the unmodified intel_ipu6_isys
module.  The window is short, so it needs an interrupt delivered after
the buffers were freed but before the auxiliary device is gone.

Fix this by telling the ISR that the device is going away and by draining
handlers that are already running before the buffers are freed.
isys_remove() sets isys->removing before free_fw_msg_bufs() and, when the
parent PCI device has an IRQ, waits with synchronize_irq(); both
ipu6_isys_isr() and ipu7_isys_isr() return IRQ_NONE when the driver data
is gone or when removing is set.  The buffers are released after
isys_unregister_devices() and isys_notifier_cleanup(), so those teardown
paths can no longer run against buffers that have just been released.
The new bool is added at the end of struct ipu6_isys, so no existing
field moves, and the flag is read once in the interrupt path.  The !isys
test also covers the window after the driver core has cleared the
drvdata, where the previous code dereferenced a NULL isys in
isys->pdata->base.

Fixes: f50c4ca0a820 ("media: intel/ipu6: add the main input system driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and a stub
auxiliary device that delivers a pending firmware response and enters the
driver's ISR in the teardown window.  Without the patch the report
reproduces in 3 of 3 runs on 7.4-rc6 and in 3 of 3 runs on mainline; with
the patch applied the same ISR injection enters ipu6_isys_isr() and
returns IRQ_NONE without touching the freed buffers in 3 of 3 runs, and
the unbind completes without a report.  The emulated PCI device has no
usable IRQ line, so synchronize_irq() is a no-op there; the removing flag
check is the part that was exercised dynamically.  A reproducer is
available privately on request.

[    7.989238] ==================================================================
[    7.989243] BUG: KASAN: vmalloc-out-of-bounds in __list_del_entry_valid_or_report+0x15/0x140
[    7.989265] Read of size 8 at addr ffffc900000b5180 by task reproducer/81
[    7.989284] CPU: 1 UID: 0 PID: 81 Comm: reproducer Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[    7.989316] Call Trace:
[    7.989446]  __list_del_entry_valid_or_report+0x15/0x140
[    7.989466]  ipu6_put_fw_msg_buf+0x4b/0x120 [intel_ipu6_isys]
[    7.989516]  ipu6_isys_isr_one+0x1ea/0x3c0 [intel_ipu6_isys]
[    7.989568]  ipu6_isys_isr+0x12c/0x3b0 [intel_ipu6_isys]
[    7.989914] The buggy address belongs to a vmalloc virtual mapping
[    7.989991] BUG: unable to handle page fault for address: ffffc900000b5180
[    7.990037] Oops: Oops: 0000 [#1] SMP KASAN NOPTI

 drivers/media/pci/intel/ipu6/ipu6-fw-isys.c |    7 ++++++-
 drivers/media/pci/intel/ipu6/ipu6-isys.c    |    9 +++++++--
 drivers/media/pci/intel/ipu6/ipu6-isys.h    |    2 ++
 drivers/media/pci/intel/ipu6/ipu7-fw-isys.c |    7 ++++++-
 4 files changed, 21 insertions(+), 4 deletions(-)
diff --git a/drivers/media/pci/intel/ipu6/ipu6-fw-isys.c b/drivers/media/pci/intel/ipu6/ipu6-fw-isys.c
index 56bb67869..f7ee794ac 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-fw-isys.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-fw-isys.c
@@ -703,11 +703,16 @@ static void ipu6_isys_csi2_isr(struct ipu6_isys_csi2 *csi2)
 irqreturn_t ipu6_isys_isr(struct ipu6_bus_device *adev)
 {
 	struct ipu6_isys *isys = ipu6_bus_get_drvdata(adev);
-	void __iomem *base = isys->pdata->base;
+	void __iomem *base;
 	u32 status_sw, status_csi;
 	u32 ctrl0_status, ctrl0_clear;
 	int pm_status;
 
+	if (!isys || READ_ONCE(isys->removing))
+		return IRQ_NONE;
+
+	base = isys->pdata->base;
+
 	pm_status = pm_runtime_get_if_active(&adev->auxdev.dev);
 	if (!pm_status)
 		return 0;
diff --git a/drivers/media/pci/intel/ipu6/ipu6-isys.c b/drivers/media/pci/intel/ipu6/ipu6-isys.c
index b6c0b223d..37912e410 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-isys.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-isys.c
@@ -13,6 +13,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/firmware.h>
+#include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/irqreturn.h>
 #include <linux/list.h>
@@ -1068,11 +1069,15 @@ static void isys_remove(struct auxiliary_device *auxdev)
 
 	ida_destroy(&isys->streams);
 
-	free_fw_msg_bufs(isys);
-
 	isys_unregister_devices(isys);
 	isys_notifier_cleanup(isys);
 
+	WRITE_ONCE(isys->removing, true);
+	if (isys->adev->isp->pdev->irq)
+		synchronize_irq(isys->adev->isp->pdev->irq);
+
+	free_fw_msg_bufs(isys);
+
 	cpu_latency_qos_remove_request(&isys->pm_qos);
 
 	mutex_destroy(&isys->stream_mutex);
diff --git a/drivers/media/pci/intel/ipu6/ipu6-isys.h b/drivers/media/pci/intel/ipu6/ipu6-isys.h
index f4d00f763..f6755524b 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-isys.h
+++ b/drivers/media/pci/intel/ipu6/ipu6-isys.h
@@ -143,6 +143,8 @@ struct ipu6_isys {
 	struct list_head framebuflist_fw;
 	struct v4l2_async_notifier notifier;
 	struct ida streams;
+
+	bool removing;
 };
 
 struct isys_fw_msgs {
diff --git a/drivers/media/pci/intel/ipu6/ipu7-fw-isys.c b/drivers/media/pci/intel/ipu6/ipu7-fw-isys.c
index b1211e245..7bcd36454 100644
--- a/drivers/media/pci/intel/ipu6/ipu7-fw-isys.c
+++ b/drivers/media/pci/intel/ipu6/ipu7-fw-isys.c
@@ -825,11 +825,16 @@ static void ipu7_dispatch_csi2_isr(struct ipu6_isys *isys, u32 status)
 irqreturn_t ipu7_isys_isr(struct ipu6_bus_device *adev)
 {
 	struct ipu6_isys *isys = ipu6_bus_get_drvdata(adev);
-	void __iomem *base = isys->pdata->base;
+	void __iomem *base;
 	u32 status_sw, status_csi;
 	u32 csi_offset, sw_offset;
 	int pm_status;
 
+	if (!isys || READ_ONCE(isys->removing))
+		return IRQ_NONE;
+
+	base = isys->pdata->base;
+
 	pm_status = pm_runtime_get_if_active(&adev->auxdev.dev);
 	if (!pm_status)
 		return 0;
-- 
2.34.1
