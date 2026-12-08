Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752724;
	b=DKAyvBDljvrivJwcANiMk/ibL+UQ3jEp9/ZMP4Kt0zGkjc3m9S3B0+f0Q8ZAkkbpMzq6
	 BE/Hqod1vuXAHBX+sCG+3e0XmWpDLtzVaXVsVwhp9u+1L1jrR23qUxTGvq4Q0aTb/BTbV
	 g7w9/WzCtjEcuyXqg/maONf9zJ3yG5ER4KMMeGSBPjOjYE/r/+Ljln/0cX7uTy/6UDNyu
	 0AobYsVN/eNkwWdiSWvNQZFG0r8yMnZ3RUnrcH72Cwm2TsZESp99JquixEwvui0s2K4I0
	 6mF3qnF6siVfcDAZ9Y/Hw6nm5IM/rS99YhO5BGhw/Wor2y5NvqfD0HlmAUkQbYYO/YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752724;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NkOsyyzP+XpChaQaDWcfdKK3jXrKe1vJnArcR+ocLLQ=;
	b=iy1FxMEI0Cdmua5LPEAHgUEzlmSkB7uXNm7BiW5DZXdJz9M85kbVPc059EIhRz+LX+Rx
	 zWNnqbTYdl7xVujZyqkdGJmFOhY5bJYkqqWhhuEgDwCTX4748XGocuP/hVqwQ0GFwv2SS
	 XC0Erty1St3tgopN84YAXCguPGIqytXN/omh3/G1l6sofXW4bbZkBJsD9xnTGiQVVxzvm
	 9lwoLDS+i3kSnSOMF7V5kbCQwkGRzLVDXT9LxO2Io1nnZYxKhS4VMXuYS7Fvqq7m9CfJK
	 OBn/tlK9KJC2Gbnl5/pz2GP5Cn1ubebdi8N5J2STQ6NuT7BRL49mJgOpJDPSr1q200g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="CyLQMK1/";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 758E760A2600;
	Tue,  8 Dec 2026 17:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 758E760A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CyLQMK1/
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 49D371476;
	Tue,  8 Dec 2026 09:58:40 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 519473F86F;
	Tue,  8 Dec 2026 09:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752723; bh=r2oYRlHELADwAdgUd5fw0pEyYNA04nx7cxzOxr3zdB8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CyLQMK1/019WLeuuRZ4tlpDasppM3O/97AoD/rJXQr2mJBP4E5pZ9YROF7xfgtARc
	 oOWAqGzj+xkmgRtmhwEFTbEN2+nnPhgfol1Qo8FSJ3M4XAH0BHKPHYO/K/XVUOtCk4
	 c0969y3+fPmCbJmQSdhHpCjvDpWQXhrvHtfbLeVA=
From: Charvi Mehta <charvi.mehta@arm.com>
To: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Rathinavel Sankaralingam <rath.sankaralingam@arm.com>,
	Shobhit Pandey <shobhit.pandey@arm.com>
Subject: [PATCH v2 17/27] media: mali-vpu: handle firmware interrupts
Date: Tue,  8 Dec 2026 17:57:30 +0000
Message-ID: <20261208175752.2626037-18-charvi.mehta@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208175752.2626037-1-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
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

Route per-LSID firmware interrupts to the session assigned to the LSID
and process them in a worker. This allows the driver to service firmware
RPC requests and consume responses to asynchronous commands.

Keep IRQ handling available until firmware-cache cleanup returns so
outstanding loader callbacks can finish while the device can still
process firmware responses.

Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
---
 .../platform/arm/mali-vpu/mali-vpu-device.h   |  7 ++
 .../platform/arm/mali-vpu/mali-vpu-probe.c    | 84 ++++++++++++++++++-
 .../arm/mali-vpu/mali-vpu-registers.h         |  1 +
 .../arm/mali-vpu/mali-vpu-scheduler.c         | 24 ++++++
 .../arm/mali-vpu/mali-vpu-scheduler.h         |  1 +
 .../platform/arm/mali-vpu/mali-vpu-session.c  | 74 ++++++++++++++++
 .../platform/arm/mali-vpu/mali-vpu-session.h  |  9 +-
 7 files changed, 196 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-device.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-device.h
index 9be36e47d0879..cacdd86fe517e 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-device.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-device.h
@@ -7,6 +7,7 @@
 #define __MALI_VPU_DEVICE_H__
 
 #include <linux/device.h>
+#include <linux/workqueue.h>
 #include <media/v4l2-device.h>
 
 #include "mali-vpu-scheduler.h"
@@ -37,6 +38,9 @@ enum mali_vpu_session_role {
  * @rst_count: Number of reset controls in @rst_list.
  * @dma_mask: DMA mask for the device, indicating supported address width.
  * @irq: IRQ number for VPU.
+ * @irqve_mask: Bitmap of pending LSID IRQs.
+ * @irq_wq: Workqueue used to process LSID IRQs outside hard IRQ context.
+ * @irq_work: Work item for deferred LSID IRQ handling.
  * @variant: Structure describing variant-specific features and capabilities.
  * @v4l2_dev: V4L2 device structure for mali vpu.
  * @vdev_dec: Video device structure for decoder.
@@ -53,6 +57,9 @@ struct mali_vpu_dev {
 	unsigned int			rst_count;
 	u64				dma_mask;
 	int				irq;
+	unsigned long			irqve_mask;
+	struct workqueue_struct		*irq_wq;
+	struct work_struct		irq_work;
 
 	const struct mali_vpu_variant	*variant;
 	struct v4l2_device		v4l2_dev;
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
index c7ac84e403048..0f8fed6d9f8cc 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
@@ -9,6 +9,7 @@
 #include <linux/err.h>
 #include <linux/errno.h>
 #include <linux/io.h>
+#include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -108,6 +109,70 @@ static int mali_vpu_get_resources(struct mali_vpu_dev *vpu_dev)
 	return mali_vpu_get_resets(vpu_dev);
 }
 
+static irqreturn_t mali_vpu_isr_top(int irq, void *data)
+{
+	struct mali_vpu_dev *vpu_dev = data;
+	u32 nlsid, irqve, nlsid_bound;
+	int ret = IRQ_NONE;
+
+	/*
+	 * IRQVE contains one interrupt bit per LSID. Acknowledge each asserted
+	 * source in hard IRQ context and record it for deferred firmware response
+	 * and RPC handling, which may sleep.
+	 */
+	nlsid = mali_vpu_read_reg(vpu_dev, MALI_VPU_REG_NLSID);
+	irqve = mali_vpu_read_reg(vpu_dev, MALI_VPU_REG_IRQVE);
+	nlsid_bound = min_t(u32, nlsid, vpu_dev->variant->max_lsid);
+
+	while (nlsid_bound-- > 0)
+		if ((irqve >> nlsid_bound) & 0x1) {
+			u32 reg_off = MALI_VPU_LSID_BASE +
+					(MALI_VPU_LSID_STRIDE * nlsid_bound) +
+					MALI_VPU_REG_LSID_IRQVE;
+			mali_vpu_write_reg(vpu_dev, reg_off, 0);
+			set_bit(nlsid_bound, &vpu_dev->irqve_mask);
+			ret = IRQ_HANDLED;
+		}
+
+	if (ret == IRQ_HANDLED)
+		queue_work(vpu_dev->irq_wq, &vpu_dev->irq_work);
+
+	return ret;
+}
+
+static void mali_vpu_irq_bottom(struct work_struct *work)
+{
+	struct mali_vpu_dev *vpu_dev = container_of(work, struct mali_vpu_dev, irq_work);
+	u32 i;
+
+	for (i = 0; i < vpu_dev->sched.nlsid; i++) {
+		if (test_and_clear_bit(i, &vpu_dev->irqve_mask))
+			mali_vpu_sched_handle_lsid_irq(&vpu_dev->sched, i);
+	}
+}
+
+static int mali_vpu_irq_work_init(struct mali_vpu_dev *vpu_dev)
+{
+	vpu_dev->irqve_mask = 0;
+
+	vpu_dev->irq_wq = alloc_workqueue("%s-irq", WQ_UNBOUND, 1, dev_name(vpu_dev->dev));
+	if (!vpu_dev->irq_wq)
+		return -ENOMEM;
+
+	INIT_WORK(&vpu_dev->irq_work, mali_vpu_irq_bottom);
+	return 0;
+}
+
+static void mali_vpu_irq_work_cleanup(struct mali_vpu_dev *vpu_dev)
+{
+	if (!vpu_dev->irq_wq)
+		return;
+
+	cancel_work_sync(&vpu_dev->irq_work);
+	destroy_workqueue(vpu_dev->irq_wq);
+	vpu_dev->irq_wq = NULL;
+}
+
 static int mali_vpu_register_video_device(struct mali_vpu_dev *vpu_dev,
 					  enum mali_vpu_session_role role)
 {
@@ -208,10 +273,19 @@ static int mali_vpu_probe(struct platform_device *pdev)
 
 	dma_set_max_seg_size(vpu_dev->dev, SZ_2G);
 
+	ret = mali_vpu_irq_work_init(vpu_dev);
+	if (ret)
+		goto err_cleanup_sched;
+
+	ret = devm_request_irq(&pdev->dev, vpu_dev->irq, mali_vpu_isr_top, 0, pdev->name,
+			       vpu_dev);
+	if (ret)
+		goto err_cleanup_irq_work;
+
 	ret = v4l2_device_register(&pdev->dev, &vpu_dev->v4l2_dev);
 	if (ret) {
 		dev_err(vpu_dev->dev, "failed to register V4L2 device\n");
-		goto err_cleanup_sched;
+		goto err_free_irq;
 	}
 
 	vpu_dev->m2m_dev = v4l2_m2m_init(&mali_vpu_m2m_ops);
@@ -244,6 +318,10 @@ static int mali_vpu_probe(struct platform_device *pdev)
 	v4l2_m2m_release(vpu_dev->m2m_dev);
 err_unreg_v4l2:
 	v4l2_device_unregister(&vpu_dev->v4l2_dev);
+err_free_irq:
+	devm_free_irq(vpu_dev->dev, vpu_dev->irq, vpu_dev);
+err_cleanup_irq_work:
+	mali_vpu_irq_work_cleanup(vpu_dev);
 err_cleanup_sched:
 	mali_vpu_sched_cleanup(&vpu_dev->sched);
 err_rst_clk:
@@ -259,7 +337,11 @@ static void mali_vpu_remove(struct platform_device *pdev)
 	struct mali_vpu_dev *vpu_dev = platform_get_drvdata(pdev);
 
 	video_unregister_device(vpu_dev->vdev_dec);
+
 	mali_vpu_fw_cache_cleanup(vpu_dev->fw_cache);
+	devm_free_irq(vpu_dev->dev, vpu_dev->irq, vpu_dev);
+	mali_vpu_irq_work_cleanup(vpu_dev);
+
 	v4l2_m2m_release(vpu_dev->m2m_dev);
 	v4l2_device_unregister(&vpu_dev->v4l2_dev);
 
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-registers.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-registers.h
index e9781a116b83f..b6e0d1c53589a 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-registers.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-registers.h
@@ -21,6 +21,7 @@
 #define MALI_VPU_REG_NCORES   0x00008
 #define MALI_VPU_REG_NLSID    0x0000C
 #define MALI_VPU_REG_JOBQUEUE 0x00014
+#define MALI_VPU_REG_IRQVE    0x00018
 #define MALI_VPU_REG_CLKFORCE 0x00024
 #define MALI_VPU_REG_RESET    0x00050
 
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-scheduler.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-scheduler.c
index 4f6edb9977b41..67633aef48b7a 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-scheduler.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-scheduler.c
@@ -222,3 +222,27 @@ int mali_vpu_sched_session_terminate(struct mali_vpu_sched_session *sched_sess,
 
 	return ret;
 }
+
+void mali_vpu_sched_handle_lsid_irq(struct mali_vpu_sched *sched, u32 lsid)
+{
+	struct mali_vpu_session *sess = NULL;
+	struct mali_vpu_sched_session *sched_sess;
+
+	/* Only single active session policy - always mapped to lsid 0 */
+	if (lsid != 0) {
+		dev_warn(sched->vpu_dev->dev,
+			 "unexpected interrupt from LSID %u\n", lsid);
+		return;
+	}
+
+	mutex_lock(&sched->lock);
+	if (sched->nlsid) {
+		sched_sess = sched->lsid_list[lsid].sched_sess;
+		if (sched_sess)
+			sess = container_of(sched_sess, struct mali_vpu_session, sched_sess);
+	}
+	mutex_unlock(&sched->lock);
+
+	if (sess)
+		mali_vpu_session_irq(sess);
+}
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-scheduler.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-scheduler.h
index 23167aef6ff62..ffa93495e8b47 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-scheduler.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-scheduler.h
@@ -53,5 +53,6 @@ void mali_vpu_sched_flush_mmu(struct mali_vpu_sched_session *sched_sess,
 			      struct mali_vpu_sched *sched);
 int mali_vpu_sched_session_terminate(struct mali_vpu_sched_session *sched_sess,
 				     struct mali_vpu_sched *sched);
+void mali_vpu_sched_handle_lsid_irq(struct mali_vpu_sched *sched, u32 lsid);
 
 #endif /* __MALI_VPU_SCHEDULER_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
index 3608adc188e68..20da0db556624 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -72,6 +72,44 @@ mali_vpu_both_ports_unrequested(struct mali_vpu_session *sess)
 	       !sess->dst_port.stream_requested;
 }
 
+static int mali_vpu_session_handle_fw_msg(struct mali_vpu_session *sess,
+					  const struct mali_vpu_fw_msg *fw_msg)
+{
+	switch (fw_msg->code) {
+	case MALI_VPU_FW_CODE_ERROR:
+		dev_warn(sess->vpu_dev->dev, "firmware rsp: Error. code=%u, message=%s\n",
+			 fw_msg->data.error.error_code, fw_msg->data.error.message);
+		return -EIO;
+	case MALI_VPU_FW_CODE_JOB:
+		/*
+		 * The session uses an infinite job and does not implement
+		 * switch-out scheduling.
+		 */
+		return 0;
+	case MALI_VPU_FW_CODE_PONG:
+		/* Receiving the responses completes the diagnostic ping. */
+		return 0;
+	case MALI_VPU_FW_CODE_STATE_CHANGE:
+		sess->fw_state = fw_msg->data.state;
+		return 0;
+	case MALI_VPU_FW_CODE_SWITCH_IN:
+		/* Single session policy: the scheduler already tracks the active LSID mapping. */
+		return 0;
+	case MALI_VPU_FW_CODE_SWITCH_OUT:
+		dev_warn(sess->vpu_dev->dev,
+			 "Unexpected fw switch-out response for a single session policy.\n");
+		return 0;
+	case MALI_VPU_FW_CODE_IDLE:
+		dev_dbg(sess->vpu_dev->dev, "fw entered Idle/sleeping state.\n");
+		return 0;
+	case MALI_VPU_FW_CODE_UNKNOWN:
+	case MALI_VPU_FW_CODE_MAX:
+	default:
+		dev_warn(sess->vpu_dev->dev, "unknown fw msg code=%u\n", fw_msg->code);
+		return -EPROTO;
+	}
+}
+
 int mali_vpu_session_init(struct mali_vpu_session *sess)
 {
 	int ret;
@@ -122,6 +160,7 @@ int mali_vpu_session_init(struct mali_vpu_session *sess)
 	sess->src_port.stream_requested = false;
 	sess->dst_port.stream_requested = false;
 	init_completion(&sess->fw_load_done);
+	sess->fw_state = MALI_VPU_FW_STATE_STOPPED;
 
 	return 0;
 
@@ -339,3 +378,38 @@ int mali_vpu_session_request_fw_load(struct mali_vpu_session *sess)
 
 	return 0;
 }
+
+void mali_vpu_session_irq(struct mali_vpu_session *sess)
+{
+	struct mali_vpu_fw_msg msg;
+	bool flush_mmu = false;
+	int ret;
+
+	mutex_lock(&sess->lock);
+
+	ret = mali_vpu_fw_handle_rpc(&sess->fw, &flush_mmu);
+	if (ret) {
+		if (flush_mmu)
+			mali_vpu_sched_flush_mmu(&sess->sched_sess, &sess->vpu_dev->sched);
+		mali_vpu_sched_send_irq(&sess->sched_sess, &sess->vpu_dev->sched);
+
+		if (ret < 0)
+			goto unlock_mutex;
+	}
+
+	do {
+		ret = mali_vpu_fw_parse_msg(&sess->fw, &msg);
+		if (ret < 0)
+			goto unlock_mutex;
+
+		if (!ret)
+			break;
+
+		ret = mali_vpu_session_handle_fw_msg(sess, &msg);
+		if (ret)
+			goto unlock_mutex;
+	} while (ret >= 0);
+
+unlock_mutex:
+	mutex_unlock(&sess->lock);
+}
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
index c8e222d59d36c..4043c447f9e15 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
@@ -72,9 +72,9 @@ enum mali_vpu_session_fw_bin_state {
  *           V4L2 core. S_FMT and the asynchronous firmware-load callback
  *           acquire it explicitly. Acquire this mutex before @lock when
  *           both are needed.
- * @lock: Protects session state, including formats.
- *        G_FMT and TRY_FMT acquire it explicitly.
- *        The control handler shares this mutex.
+ * @lock: Protects session state, including formats, shared with firmware
+ *        IRQ work and the control handler. G_FMT and TRY_FMT acquire it
+ *        explicitly.
  * @min_buffers_required: Latest CAPTURE buffer minimum, protected by
  *                        @lock.
  * @ctrl_handler: V4L2 control handler bound to this session.
@@ -85,6 +85,7 @@ enum mali_vpu_session_fw_bin_state {
  * @fw_event: Firmware binary load event callback structure for this session.
  * @fw_bin_state: Session firmware binary status.
  * @fw_load_done: Completion used to synchronize teardown with an in-flight firmware load.
+ * @fw_state: Last state confirmed by the firmware.
  * @sched_sess: Scheduler state used to map this session to an LSID.
  * @ncores: Number of cores assigned to this session by scheduler.
  */
@@ -109,6 +110,7 @@ struct mali_vpu_session {
 	struct mali_vpu_fw_event		*fw_event;
 	enum mali_vpu_session_fw_bin_state	fw_bin_state;
 	struct completion			fw_load_done;
+	enum mali_vpu_fw_state			fw_state;
 
 	struct mali_vpu_sched_session	sched_sess;
 	u32				ncores;
@@ -117,6 +119,7 @@ struct mali_vpu_session {
 int mali_vpu_session_init(struct mali_vpu_session *sess);
 int mali_vpu_session_cleanup(struct mali_vpu_session *sess);
 int mali_vpu_session_request_fw_load(struct mali_vpu_session *sess);
+void mali_vpu_session_irq(struct mali_vpu_session *sess);
 
 static inline struct mali_vpu_session *mali_vpu_get_session(struct file *filp)
 {
-- 
2.43.0

