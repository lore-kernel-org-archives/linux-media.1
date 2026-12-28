Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421183;
	b=bhL2joJAYQJBL/YOxFTkYrabmDiz7lCTT//g8LPbWwViHFYQlEMkAemJK/Dd/Z+M81Yw
	 suKRgxKac6VZ0z+idJGZUyUCa8soOvrQjtRNYhgFTpkkI97OdqyVYIWcQcN1BK7yGxl9z
	 hvFaf0V2h+WIjfEuIutRUJuHRK8NdAVtOZllMJgMmRCxvaDbeoroF3zC2NzI4htTFkWK6
	 CjL9Vum8MDLP5Lj/cI91jQzwmprX3MIRjvqO3YPhKFuWEsvhUB2Tv090xoxq0sMrYlg0F
	 H2QAW8R+BIpxxz/nikQ7avTCu8zCOF2XiH7f+0La35slGju/PX0KUJ4gDfgtm0cwX2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421183;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=jGdAvF9AOgetfNDmzsuNx/Ru946XRGicePodVmHlTaI=;
	b=UTLolRQZpu+0qIne06ZU+lRHwThzQrgjG16tZLYh3tHHqZUkbc/CfhZNOXAS/QW4DTAP
	 BXP1qhr+vmYUv2VHMOkBviBHQ+yI9Os4TE7MI44C5tYcDqhSdOh083jK0+6Hjsfkr+W5m
	 UTwXJNO/M5IL0TtQQ5fMYtW0G5cCXyeR4uKM0Ji9IWOJ4KsRAAObMmpRRt4yhuM/c/P0H
	 VLHjoRpk2ZAbz5PFFmL/CdRsBvBSfblKyBv9S7BPio53QABArohu5PXFhqTcQvNgbkBr3
	 zp1xkiOw5Y29l96LCq5dkHuPt0Z3BRuVm0dtumRAQUp1of15oioc/nCeL9QC0219yzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ZX9vH1W4;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4461E606A682;
	Mon, 28 Dec 2026 01:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4461E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ZX9vH1W4
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jyJZf0809zKnPv;
	Mon, 28 Dec 2026 02:26:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798421178;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jGdAvF9AOgetfNDmzsuNx/Ru946XRGicePodVmHlTaI=;
	b=ZX9vH1W4e94KsFHi98lTwgoyoZDWUbOYTEEWAH4SFiTfqxysM1+DLgTpYwhHJzwFIW/RID
	Km8K6SoRsGr529KAloqMjZn+KRc7OsbvOrREH8xJ0j6DBJaILHk5KSD4IHubm5TfEdHvAx
	bK0a4iqMXz5cU0zQDdxxiGLG0ovFVanktnglbbAmDgL3Wnx9nfhoErQ9WwojKy3hkqzjmV
	g6erB3StmQ5y7vX+N3Sz2EaLMuHpqYF5rmpDZ2XvJYB9q8JNsm4sM6iu8g0VcJ48rRk8fv
	CAqJiQys83j8YiZXQszt/0py5z8zWlNlNAviJACLOqc98pZYd3nmp69xrPdbvg==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Mon, 28 Dec 2026 09:25:00 +0800
Subject: [PATCH 5/7] media: sophgo: Add SG2000 ISP RAW capture driver
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-sg2000-camera-v1-5-f5e7c5b5377e@mailbox.org>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
In-Reply-To: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798421138; l=50024;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=f2sTBo/UPFtr4sYhk8IfkQnj5Pm/R+OuzaXHFRJpo/o=;
 b=jyWHgxrZp4P7SfII2pK0T95I0bdXwEfxM41rFJ7XL2ajPhT/RDMhL7Y4ltz6qORzRs7MR6V4J
 FLFsJ/WW8aHCDjQvdjpUFbypogzliZLmfNDjtmgtToWYHqBXsj4kfUF
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-META: dtp6ihosa5eryoeqb1sjbrmwafurkzc3
X-MBO-RS-ID: 8e88a845be3a5bd00f1

Add a V4L2 and Media Controller driver for the RAW capture front ends
of the Sophgo SG2000 ISP. It exposes two video capture nodes for FE0
and FE1 and captures linear Bayer RAW10 input to memory as packed
RAW12P.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 drivers/media/platform/sophgo/sg2000/Kconfig       |   1 +
 drivers/media/platform/sophgo/sg2000/Makefile      |   1 +
 drivers/media/platform/sophgo/sg2000/isp/Kconfig   |  19 +
 drivers/media/platform/sophgo/sg2000/isp/Makefile  |   4 +
 .../sophgo/sg2000/isp/sg2000-isp-capture.c         | 637 +++++++++++++++++++++
 .../platform/sophgo/sg2000/isp/sg2000-isp-common.h | 130 +++++
 .../platform/sophgo/sg2000/isp/sg2000-isp-dev.c    | 472 +++++++++++++++
 .../platform/sophgo/sg2000/isp/sg2000-isp-fe.c     | 174 ++++++
 .../platform/sophgo/sg2000/isp/sg2000-isp-regs.h   | 143 +++++
 9 files changed, 1581 insertions(+)

diff --git a/drivers/media/platform/sophgo/sg2000/Kconfig b/drivers/media/platform/sophgo/sg2000/Kconfig
index e455ab782ea5..c09f1a858267 100644
--- a/drivers/media/platform/sophgo/sg2000/Kconfig
+++ b/drivers/media/platform/sophgo/sg2000/Kconfig
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
 source "drivers/media/platform/sophgo/sg2000/csi2/Kconfig"
+source "drivers/media/platform/sophgo/sg2000/isp/Kconfig"
diff --git a/drivers/media/platform/sophgo/sg2000/Makefile b/drivers/media/platform/sophgo/sg2000/Makefile
index 4fa53896ab8c..56051e65d43b 100644
--- a/drivers/media/platform/sophgo/sg2000/Makefile
+++ b/drivers/media/platform/sophgo/sg2000/Makefile
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
 obj-y += csi2/
+obj-y += isp/
diff --git a/drivers/media/platform/sophgo/sg2000/isp/Kconfig b/drivers/media/platform/sophgo/sg2000/isp/Kconfig
new file mode 100644
index 000000000000..a77afb0dbd81
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/isp/Kconfig
@@ -0,0 +1,19 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config VIDEO_SG2000_ISP
+	tristate "Sophgo SG2000 ISP RAW capture"
+	depends on V4L_PLATFORM_DRIVERS && VIDEO_DEV && OF
+	depends on ARCH_SOPHGO || COMPILE_TEST
+	depends on HAS_DMA && PM && COMMON_CLK && RESET_CONTROLLER
+	select MEDIA_CONTROLLER
+	select VIDEO_V4L2_SUBDEV_API
+	select VIDEOBUF2_DMA_CONTIG
+	select VIDEOBUF2_V4L2
+	select V4L2_FWNODE
+	help
+	  Support the Sophgo SG2000 ISP RAW capture front-end path.
+	  This driver owns the media device, video capture nodes and
+	  DMA buffers.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called sophgo-sg2000-isp.
diff --git a/drivers/media/platform/sophgo/sg2000/isp/Makefile b/drivers/media/platform/sophgo/sg2000/isp/Makefile
new file mode 100644
index 000000000000..26a7328337a6
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/isp/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+sophgo-sg2000-isp-y := sg2000-isp-dev.o sg2000-isp-fe.o sg2000-isp-capture.o
+obj-$(CONFIG_VIDEO_SG2000_ISP) += sophgo-sg2000-isp.o
diff --git a/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-capture.c b/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-capture.c
new file mode 100644
index 000000000000..259780b682c5
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-capture.c
@@ -0,0 +1,637 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Sophgo SG2000 ISP RAW capture
+ *
+ * Copyright (C) 2026 Shuwei Wu <shuwei.wu@mailbox.org>
+ */
+
+#include <linux/array_size.h>
+#include <linux/cleanup.h>
+#include <linux/container_of.h>
+#include <linux/dma-mapping.h>
+#include <linux/interrupt.h>
+#include <linux/jiffies.h>
+#include <linux/ktime.h>
+#include <linux/pm_runtime.h>
+
+#include <media/v4l2-ioctl.h>
+#include <media/v4l2-mc.h>
+#include <media/videobuf2-dma-contig.h>
+
+#include "sg2000-isp-common.h"
+
+/*
+ *   sg2000-csi2-0 ---> sg2000-capture-0 ---> /dev/video0
+ *   sg2000-csi2-1 ---> sg2000-capture-1 ---> /dev/video1
+ */
+
+#define SG2000_EOF_MS			500
+#define SG2000_RAW12P_PAIR_PIXELS	2
+#define SG2000_DMA_STRIDE_ALIGN		16
+
+struct sg2000_capture_format {
+	u32 pixelformat;
+	u32 mbus_code;
+};
+
+struct sg2000_capture_buffer {
+	struct vb2_v4l2_buffer vb;
+	struct list_head queue;
+	dma_addr_t dma_addr;
+};
+
+/* CSIBDG packs each pair of RAW10 samples into three RAW12P bytes. */
+static const struct sg2000_capture_format sg2000_capture_formats[] = {
+	{
+		.pixelformat = V4L2_PIX_FMT_SBGGR12P,
+		.mbus_code = MEDIA_BUS_FMT_SBGGR10_1X10,
+	},
+	{
+		.pixelformat = V4L2_PIX_FMT_SGBRG12P,
+		.mbus_code = MEDIA_BUS_FMT_SGBRG10_1X10,
+	},
+	{
+		.pixelformat = V4L2_PIX_FMT_SGRBG12P,
+		.mbus_code = MEDIA_BUS_FMT_SGRBG10_1X10,
+	},
+	{
+		.pixelformat = V4L2_PIX_FMT_SRGGB12P,
+		.mbus_code = MEDIA_BUS_FMT_SRGGB10_1X10,
+	},
+};
+
+static struct sg2000_capture_buffer *to_sg2000_buffer(struct vb2_buffer *vb)
+{
+	return container_of(to_vb2_v4l2_buffer(vb),
+			    struct sg2000_capture_buffer, vb);
+}
+
+static const struct sg2000_capture_format *
+sg2000_capture_find_format(u32 pixelformat)
+{
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(sg2000_capture_formats); i++)
+		if (sg2000_capture_formats[i].pixelformat == pixelformat)
+			return &sg2000_capture_formats[i];
+
+	return NULL;
+}
+
+/* Frame completion */
+
+static dma_addr_t sg2000_capture_next_buffer(struct sg2000_capture *cap)
+{
+	struct sg2000_capture_buffer *buf;
+
+	buf = list_first_entry_or_null(&cap->queued_bufs,
+				       struct sg2000_capture_buffer, queue);
+	if (buf)
+		list_del(&buf->queue);
+	cap->active = buf;
+
+	return buf ? buf->dma_addr : cap->scratch_dma;
+}
+
+static struct sg2000_capture_buffer *
+sg2000_capture_finish_frame(struct sg2000_capture *cap)
+{
+	struct sg2000_capture_buffer *done = cap->active;
+
+	if (done) {
+		done->vb.vb2_buf.timestamp = ktime_get_ns();
+		done->vb.sequence = cap->sequence;
+		done->vb.field = V4L2_FIELD_NONE;
+	}
+
+	cap->sequence++;
+	cap->frame_error = false;
+	sg2000_isp_fe_rearm(cap, sg2000_capture_next_buffer(cap));
+
+	return done;
+}
+
+void sg2000_isp_capture_irq(struct sg2000_capture *cap, bool frame_done)
+{
+	struct sg2000_capture_buffer *done = NULL;
+	enum vb2_buffer_state state = VB2_BUF_STATE_DONE;
+	struct sg2000_csibdg_status bridge;
+
+	scoped_guard(spinlock_irqsave, &cap->qlock) {
+		if (!cap->streaming)
+			return;
+
+		bridge = sg2000_isp_fe_read_status(cap);
+		if (bridge.error)
+			cap->frame_error = true;
+
+		if (frame_done) {
+			if (cap->stopping) {
+				complete(&cap->last_frame_done);
+			} else {
+				if (cap->frame_error)
+					state = VB2_BUF_STATE_ERROR;
+				done = sg2000_capture_finish_frame(cap);
+			}
+		}
+	}
+
+	if (bridge.error)
+		dev_warn_ratelimited(cap->isp->dev,
+				     "ch%u capture error: status=%#x/%#x\n",
+				     cap->id, bridge.int0, bridge.int1);
+
+	if (done)
+		vb2_buffer_done(&done->vb.vb2_buf, state);
+}
+
+/* Videobuf2 queue operations */
+
+static void sg2000_capture_return_buffers(struct sg2000_capture *cap,
+					  enum vb2_buffer_state state)
+{
+	struct sg2000_capture_buffer *buf, *tmp;
+
+	guard(spinlock_irqsave)(&cap->qlock);
+
+	if (cap->active) {
+		vb2_buffer_done(&cap->active->vb.vb2_buf, state);
+		cap->active = NULL;
+	}
+
+	list_for_each_entry_safe(buf, tmp, &cap->queued_bufs, queue) {
+		list_del(&buf->queue);
+		vb2_buffer_done(&buf->vb.vb2_buf, state);
+	}
+}
+
+/* Discard frames into scratch when userspace starves the queue. */
+static int sg2000_capture_alloc_scratch(struct sg2000_capture *cap)
+{
+	cap->scratch = dma_alloc_attrs(cap->isp->dev, cap->format.sizeimage,
+				       &cap->scratch_dma, GFP_KERNEL,
+				       DMA_ATTR_NO_KERNEL_MAPPING);
+	if (!cap->scratch)
+		return -ENOMEM;
+
+	return 0;
+}
+
+static void sg2000_capture_free_scratch(struct sg2000_capture *cap)
+{
+	dma_free_attrs(cap->isp->dev, cap->format.sizeimage, cap->scratch,
+		       cap->scratch_dma, DMA_ATTR_NO_KERNEL_MAPPING);
+	cap->scratch = NULL;
+}
+
+static void sg2000_capture_quiesce(struct sg2000_capture *cap)
+{
+	unsigned long left;
+
+	scoped_guard(spinlock_irqsave, &cap->qlock)
+		cap->stopping = true;
+
+	left = wait_for_completion_timeout(&cap->last_frame_done,
+					   msecs_to_jiffies(SG2000_EOF_MS));
+
+	scoped_guard(spinlock_irqsave, &cap->qlock) {
+		cap->stopping = false;
+		cap->streaming = false;
+		sg2000_isp_fe_stop(cap);
+		sg2000_isp_top_stop(cap);
+	}
+
+	synchronize_irq(cap->isp->irq);
+	if (!left)
+		sg2000_isp_fe_recover(cap);
+}
+
+static int sg2000_capture_queue_setup(struct vb2_queue *queue,
+				      unsigned int *num_buffers,
+				      unsigned int *num_planes,
+				      unsigned int sizes[],
+				      struct device *alloc_devs[])
+{
+	struct sg2000_capture *cap = vb2_get_drv_priv(queue);
+
+	if (*num_planes) {
+		if (*num_planes != 1 || sizes[0] < cap->format.sizeimage)
+			return -EINVAL;
+
+		return 0;
+	}
+
+	*num_planes = 1;
+	sizes[0] = cap->format.sizeimage;
+
+	return 0;
+}
+
+static int sg2000_capture_buf_prepare(struct vb2_buffer *vb)
+{
+	struct sg2000_capture *cap = vb2_get_drv_priv(vb->vb2_queue);
+	struct sg2000_capture_buffer *buf = to_sg2000_buffer(vb);
+
+	if (vb2_plane_size(vb, 0) < cap->format.sizeimage)
+		return -EINVAL;
+
+	vb2_set_plane_payload(vb, 0, cap->format.sizeimage);
+	buf->dma_addr = vb2_dma_contig_plane_dma_addr(vb, 0);
+
+	return 0;
+}
+
+static void sg2000_capture_buf_queue(struct vb2_buffer *vb)
+{
+	struct sg2000_capture *cap = vb2_get_drv_priv(vb->vb2_queue);
+	struct sg2000_capture_buffer *buf = to_sg2000_buffer(vb);
+
+	guard(spinlock_irqsave)(&cap->qlock);
+
+	list_add_tail(&buf->queue, &cap->queued_bufs);
+}
+
+static int sg2000_capture_start_streaming(struct vb2_queue *queue,
+					  unsigned int count)
+{
+	struct sg2000_capture *cap = vb2_get_drv_priv(queue);
+	struct sg2000_isp *isp = cap->isp;
+	struct media_pad *src_pad;
+	struct v4l2_subdev *src_sd;
+	int ret;
+
+	src_pad = media_pad_remote_pad_unique(&cap->pad);
+	if (IS_ERR(src_pad)) {
+		ret = PTR_ERR(src_pad);
+		goto err_buffers;
+	}
+	src_sd = media_entity_to_v4l2_subdev(src_pad->entity);
+
+	ret = video_device_pipeline_alloc_start(&cap->vdev);
+	if (ret)
+		goto err_buffers;
+
+	ret = sg2000_capture_alloc_scratch(cap);
+	if (ret)
+		goto err_pipeline;
+
+	ret = pm_runtime_resume_and_get(isp->dev);
+	if (ret < 0)
+		goto err_scratch;
+
+	ret = v4l2_subdev_enable_streams(src_sd, src_pad->index, BIT_ULL(0));
+	if (ret)
+		goto err_pm;
+
+	reinit_completion(&cap->last_frame_done);
+	cap->sequence = 0;
+	cap->frame_error = false;
+
+	scoped_guard(spinlock_irqsave, &cap->qlock) {
+		dma_addr_t addr = sg2000_capture_next_buffer(cap);
+
+		sg2000_isp_top_start(cap);
+		sg2000_isp_fe_start(cap, addr);
+		cap->streaming = true;
+	}
+
+	return 0;
+
+err_pm:
+	pm_runtime_put(isp->dev);
+err_scratch:
+	sg2000_capture_free_scratch(cap);
+err_pipeline:
+	video_device_pipeline_stop(&cap->vdev);
+err_buffers:
+	sg2000_capture_return_buffers(cap, VB2_BUF_STATE_QUEUED);
+	return ret;
+}
+
+static void sg2000_capture_stop_streaming(struct vb2_queue *queue)
+{
+	struct sg2000_capture *cap = vb2_get_drv_priv(queue);
+	struct media_pad *src_pad = media_pad_remote_pad_unique(&cap->pad);
+	struct v4l2_subdev *src_sd;
+	int ret;
+
+	sg2000_capture_quiesce(cap);
+
+	if (!IS_ERR(src_pad)) {
+		src_sd = media_entity_to_v4l2_subdev(src_pad->entity);
+		ret = v4l2_subdev_disable_streams(src_sd, src_pad->index,
+						  BIT_ULL(0));
+		if (ret)
+			dev_err(cap->isp->dev,
+				"ch%u failed to disable upstream stream: %d\n",
+				cap->id, ret);
+	}
+
+	pm_runtime_put(cap->isp->dev);
+	sg2000_capture_free_scratch(cap);
+	video_device_pipeline_stop(&cap->vdev);
+	sg2000_capture_return_buffers(cap, VB2_BUF_STATE_ERROR);
+}
+
+static const struct vb2_ops sg2000_capture_vb2_ops = {
+	.queue_setup = sg2000_capture_queue_setup,
+	.buf_prepare = sg2000_capture_buf_prepare,
+	.buf_queue = sg2000_capture_buf_queue,
+	.start_streaming = sg2000_capture_start_streaming,
+	.stop_streaming = sg2000_capture_stop_streaming,
+};
+
+/* V4L2 ioctl and file operations */
+
+static u32 sg2000_capture_calc_format(struct v4l2_pix_format *pix)
+{
+	const struct sg2000_capture_format *fmt;
+
+	fmt = sg2000_capture_find_format(pix->pixelformat);
+	if (!fmt)
+		fmt = &sg2000_capture_formats[0];
+
+	pix->width = clamp_t(u32, pix->width, SG2000_ISP_MIN_WIDTH,
+			     SG2000_ISP_MAX_WIDTH);
+	pix->width = round_down(pix->width, SG2000_RAW12P_PAIR_PIXELS);
+	pix->height = clamp_t(u32, pix->height, SG2000_ISP_MIN_HEIGHT,
+			      SG2000_ISP_MAX_HEIGHT);
+	pix->pixelformat = fmt->pixelformat;
+	pix->field = V4L2_FIELD_NONE;
+	pix->bytesperline = ALIGN(sg2000_format_bytesperline(pix),
+				  SG2000_DMA_STRIDE_ALIGN);
+	pix->sizeimage = pix->bytesperline * pix->height;
+	pix->colorspace = V4L2_COLORSPACE_RAW;
+	pix->ycbcr_enc = V4L2_YCBCR_ENC_DEFAULT;
+	pix->quantization = V4L2_QUANTIZATION_DEFAULT;
+	pix->xfer_func = V4L2_XFER_FUNC_NONE;
+	pix->flags = 0;
+
+	return fmt->mbus_code;
+}
+
+static int sg2000_capture_querycap(struct file *file, void *priv,
+				   struct v4l2_capability *cap)
+{
+	struct sg2000_capture *capture = video_drvdata(file);
+
+	strscpy(cap->driver, "sg2000-isp", sizeof(cap->driver));
+	snprintf(cap->card, sizeof(cap->card), "Sophgo SG2000 Capture %u",
+		 capture->id);
+
+	return 0;
+}
+
+static int sg2000_capture_enum_fmt(struct file *file, void *priv,
+				   struct v4l2_fmtdesc *f)
+{
+	const struct sg2000_capture_format *fmt;
+	unsigned int match = 0;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(sg2000_capture_formats); i++) {
+		fmt = &sg2000_capture_formats[i];
+
+		if (f->mbus_code && fmt->mbus_code != f->mbus_code)
+			continue;
+
+		if (match++ == f->index) {
+			f->pixelformat = fmt->pixelformat;
+			return 0;
+		}
+	}
+
+	return -EINVAL;
+}
+
+static int sg2000_capture_enum_framesizes(struct file *file, void *priv,
+					  struct v4l2_frmsizeenum *fsize)
+{
+	if (fsize->index || !sg2000_capture_find_format(fsize->pixel_format))
+		return -EINVAL;
+
+	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
+	fsize->stepwise.min_width = SG2000_ISP_MIN_WIDTH;
+	fsize->stepwise.max_width = SG2000_ISP_MAX_WIDTH;
+	fsize->stepwise.step_width = SG2000_RAW12P_PAIR_PIXELS;
+	fsize->stepwise.min_height = SG2000_ISP_MIN_HEIGHT;
+	fsize->stepwise.max_height = SG2000_ISP_MAX_HEIGHT;
+	fsize->stepwise.step_height = 1;
+
+	return 0;
+}
+
+static int sg2000_capture_g_fmt(struct file *file, void *priv,
+				struct v4l2_format *f)
+{
+	struct sg2000_capture *cap = video_drvdata(file);
+
+	f->fmt.pix = cap->format;
+
+	return 0;
+}
+
+static int sg2000_capture_try_fmt(struct file *file, void *priv,
+				  struct v4l2_format *f)
+{
+	sg2000_capture_calc_format(&f->fmt.pix);
+
+	return 0;
+}
+
+static int sg2000_capture_s_fmt(struct file *file, void *priv,
+				struct v4l2_format *f)
+{
+	struct sg2000_capture *cap = video_drvdata(file);
+
+	if (vb2_is_busy(&cap->queue))
+		return -EBUSY;
+
+	cap->mbus_code = sg2000_capture_calc_format(&f->fmt.pix);
+	cap->format = f->fmt.pix;
+
+	return 0;
+}
+
+static const struct v4l2_ioctl_ops sg2000_capture_ioctl_ops = {
+	.vidioc_querycap = sg2000_capture_querycap,
+	.vidioc_enum_fmt_vid_cap = sg2000_capture_enum_fmt,
+	.vidioc_enum_framesizes = sg2000_capture_enum_framesizes,
+	.vidioc_g_fmt_vid_cap = sg2000_capture_g_fmt,
+	.vidioc_s_fmt_vid_cap = sg2000_capture_s_fmt,
+	.vidioc_try_fmt_vid_cap = sg2000_capture_try_fmt,
+	.vidioc_reqbufs = vb2_ioctl_reqbufs,
+	.vidioc_querybuf = vb2_ioctl_querybuf,
+	.vidioc_qbuf = vb2_ioctl_qbuf,
+	.vidioc_expbuf = vb2_ioctl_expbuf,
+	.vidioc_dqbuf = vb2_ioctl_dqbuf,
+	.vidioc_create_bufs = vb2_ioctl_create_bufs,
+	.vidioc_prepare_buf = vb2_ioctl_prepare_buf,
+	.vidioc_streamon = vb2_ioctl_streamon,
+	.vidioc_streamoff = vb2_ioctl_streamoff,
+};
+
+static const struct v4l2_file_operations sg2000_capture_fops = {
+	.owner = THIS_MODULE,
+	.open = v4l2_fh_open,
+	.release = vb2_fop_release,
+	.unlocked_ioctl = video_ioctl2,
+	.mmap = vb2_fop_mmap,
+	.poll = vb2_fop_poll,
+};
+
+/* Media entity operations */
+
+static int sg2000_capture_link_validate(struct media_link *link)
+{
+	struct video_device *vdev;
+	struct sg2000_capture *cap;
+	struct v4l2_subdev *sd;
+	struct v4l2_subdev_format fmt = {
+		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
+		.pad = link->source->index,
+	};
+	int ret;
+
+	vdev = media_entity_to_video_device(link->sink->entity);
+	cap = video_get_drvdata(vdev);
+	sd = media_entity_to_v4l2_subdev(link->source->entity);
+
+	ret = v4l2_subdev_call_state_active(sd, pad, get_fmt, &fmt);
+	if (ret)
+		return ret;
+
+	if (fmt.format.width != cap->format.width ||
+	    fmt.format.height != cap->format.height ||
+	    fmt.format.field != cap->format.field ||
+	    fmt.format.code != cap->mbus_code) {
+		dev_dbg(cap->isp->dev,
+			"ch%u mismatch: CSI %ux%u/%#x, video %ux%u/%#x\n",
+			cap->id, fmt.format.width, fmt.format.height,
+			fmt.format.code, cap->format.width, cap->format.height,
+			cap->mbus_code);
+		return -EPIPE;
+	}
+
+	return 0;
+}
+
+static int sg2000_capture_get_fwnode_pad(struct media_entity *entity,
+					 struct fwnode_endpoint *endpoint)
+{
+	struct video_device *vdev = media_entity_to_video_device(entity);
+	struct sg2000_capture *cap = video_get_drvdata(vdev);
+
+	if (endpoint->port != cap->id)
+		return -ENXIO;
+
+	return 0;
+}
+
+static const struct media_entity_operations sg2000_capture_entity_ops = {
+	.get_fwnode_pad = sg2000_capture_get_fwnode_pad,
+	.link_validate = sg2000_capture_link_validate,
+};
+
+/* Capture entity lifecycle */
+
+static void sg2000_capture_release(struct video_device *vdev)
+{
+	struct sg2000_capture *cap = video_get_drvdata(vdev);
+
+	media_entity_cleanup(&vdev->entity);
+	mutex_destroy(&cap->vlock);
+}
+
+static int sg2000_capture_register_one(struct sg2000_isp *isp, unsigned int id)
+{
+	struct sg2000_capture *cap = &isp->captures[id];
+	struct video_device *vdev = &cap->vdev;
+	struct vb2_queue *queue = &cap->queue;
+	int ret;
+
+	mutex_init(&cap->vlock);
+	spin_lock_init(&cap->qlock);
+	init_completion(&cap->last_frame_done);
+	cap->isp = isp;
+	cap->id = id;
+	INIT_LIST_HEAD(&cap->queued_bufs);
+
+	cap->format.pixelformat = sg2000_capture_formats[0].pixelformat;
+	cap->format.width = SG2000_ISP_DEFAULT_WIDTH;
+	cap->format.height = SG2000_ISP_DEFAULT_HEIGHT;
+	cap->mbus_code = sg2000_capture_calc_format(&cap->format);
+
+	queue->type = V4L2_BUF_TYPE_VIDEO_CAPTURE;
+	queue->io_modes = VB2_MMAP | VB2_DMABUF;
+	queue->drv_priv = cap;
+	queue->buf_struct_size = sizeof(struct sg2000_capture_buffer);
+	queue->ops = &sg2000_capture_vb2_ops;
+	queue->mem_ops = &vb2_dma_contig_memops;
+	queue->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC;
+	queue->min_queued_buffers = 2;
+	queue->lock = &cap->vlock;
+	queue->dev = isp->dev;
+	ret = vb2_queue_init(queue);
+	if (ret)
+		goto err_mutex_destroy;
+
+	vdev->v4l2_dev = &isp->v4l2_dev;
+	vdev->queue = queue;
+	vdev->fops = &sg2000_capture_fops;
+	vdev->ioctl_ops = &sg2000_capture_ioctl_ops;
+	vdev->release = sg2000_capture_release;
+	vdev->lock = &cap->vlock;
+	vdev->vfl_dir = VFL_DIR_RX;
+	vdev->device_caps = V4L2_CAP_VIDEO_CAPTURE | V4L2_CAP_STREAMING |
+			    V4L2_CAP_IO_MC;
+	vdev->entity.ops = &sg2000_capture_entity_ops;
+	snprintf(vdev->name, sizeof(vdev->name), "sg2000-capture-%u", id);
+	video_set_drvdata(vdev, cap);
+
+	cap->pad.flags = MEDIA_PAD_FL_SINK | MEDIA_PAD_FL_MUST_CONNECT;
+	ret = media_entity_pads_init(&vdev->entity, 1, &cap->pad);
+	if (ret)
+		goto err_queue_release;
+
+	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
+	if (ret)
+		goto err_entity_cleanup;
+
+	return 0;
+
+err_entity_cleanup:
+	media_entity_cleanup(&vdev->entity);
+err_queue_release:
+	vb2_queue_release(queue);
+err_mutex_destroy:
+	mutex_destroy(&cap->vlock);
+	return ret;
+}
+
+int sg2000_isp_captures_register(struct sg2000_isp *isp)
+{
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < SG2000_ISP_NUM_CHANNELS; i++) {
+		ret = sg2000_capture_register_one(isp, i);
+		if (ret)
+			goto err_unregister;
+	}
+
+	return 0;
+
+err_unregister:
+	while (i--)
+		vb2_video_unregister_device(&isp->captures[i].vdev);
+	return ret;
+}
+
+void sg2000_isp_captures_unregister(struct sg2000_isp *isp)
+{
+	unsigned int i;
+
+	for (i = 0; i < SG2000_ISP_NUM_CHANNELS; i++)
+		vb2_video_unregister_device(&isp->captures[i].vdev);
+}
diff --git a/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-common.h b/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-common.h
new file mode 100644
index 000000000000..5dd05d42a83d
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-common.h
@@ -0,0 +1,130 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Sophgo SG2000 ISP RAW capture internal definitions
+ *
+ * Copyright (C) 2026 Shuwei Wu <shuwei.wu@mailbox.org>
+ */
+
+#ifndef _SG2000_ISP_COMMON_H_
+#define _SG2000_ISP_COMMON_H_
+
+#include <linux/clk.h>
+#include <linux/completion.h>
+#include <linux/io.h>
+#include <linux/list.h>
+#include <linux/mutex.h>
+#include <linux/reset.h>
+#include <linux/spinlock.h>
+#include <linux/types.h>
+
+#include <media/media-device.h>
+#include <media/v4l2-async.h>
+#include <media/v4l2-device.h>
+#include <media/videobuf2-v4l2.h>
+
+#define SG2000_ISP_NUM_CHANNELS		2
+
+#define SG2000_ISP_MIN_WIDTH		16
+#define SG2000_ISP_MAX_WIDTH		4096
+#define SG2000_ISP_MIN_HEIGHT		16
+#define SG2000_ISP_MAX_HEIGHT		4096
+#define SG2000_ISP_DEFAULT_WIDTH	1920
+#define SG2000_ISP_DEFAULT_HEIGHT	1080
+
+struct sg2000_isp;
+struct sg2000_capture_buffer;
+struct device;
+
+struct sg2000_csibdg_status {
+	u32 int0;
+	u32 int1;
+	bool error;
+};
+
+struct sg2000_capture {
+	struct sg2000_isp *isp;
+	unsigned int id;
+
+	struct video_device vdev;
+	struct media_pad pad;
+	struct vb2_queue queue;
+	struct mutex vlock; /* Serializes V4L2 ioctl and vb2 queue ops */
+	spinlock_t qlock; /* Protects buffers and frame state */
+
+	struct v4l2_pix_format format;
+	u32 mbus_code;
+
+	struct list_head queued_bufs;
+	struct sg2000_capture_buffer *active;
+	void *scratch;
+	dma_addr_t scratch_dma;
+	struct completion last_frame_done;
+	u32 sequence;
+	bool streaming;
+	bool stopping;
+	bool frame_error;
+};
+
+struct sg2000_isp {
+	struct device *dev;
+	void __iomem *regs;
+	struct clk_bulk_data *clks;
+	struct reset_control *resets;
+	int irq;
+	int num_clks;
+
+	struct media_device media_dev;
+	struct v4l2_device v4l2_dev;
+	struct v4l2_async_notifier notifier;
+
+	spinlock_t hw_lock; /* Protects ISP_TOP and active_channels */
+	unsigned long active_channels;
+
+	struct sg2000_capture captures[SG2000_ISP_NUM_CHANNELS];
+};
+
+static inline u32 sg2000_isp_read(void __iomem *base, u32 reg)
+{
+	return readl(base + reg);
+}
+
+static inline void sg2000_isp_write(void __iomem *base, u32 reg, u32 val)
+{
+	writel(val, base + reg);
+}
+
+static inline void sg2000_isp_update(void __iomem *base, u32 reg, u32 mask,
+				     u32 val)
+{
+	u32 orig = sg2000_isp_read(base, reg);
+
+	sg2000_isp_write(base, reg, (orig & ~mask) | (val & mask));
+}
+
+/* Write-1-to-clear only observed events. */
+static inline void sg2000_isp_irq_ack(void __iomem *base, u32 reg, u32 status)
+{
+	if (status)
+		sg2000_isp_write(base, reg, status);
+}
+
+/* Return the active bytes per line, excluding DMA stride padding. */
+static inline u32 sg2000_format_bytesperline(const struct v4l2_pix_format *pix)
+{
+	return pix->width / 2 * 3;
+}
+
+void sg2000_isp_top_start(struct sg2000_capture *cap);
+void sg2000_isp_top_stop(struct sg2000_capture *cap);
+
+void sg2000_isp_fe_start(struct sg2000_capture *cap, dma_addr_t addr);
+void sg2000_isp_fe_rearm(struct sg2000_capture *cap, dma_addr_t addr);
+void sg2000_isp_fe_stop(struct sg2000_capture *cap);
+void sg2000_isp_fe_recover(struct sg2000_capture *cap);
+struct sg2000_csibdg_status sg2000_isp_fe_read_status(struct sg2000_capture *cap);
+
+int sg2000_isp_captures_register(struct sg2000_isp *isp);
+void sg2000_isp_captures_unregister(struct sg2000_isp *isp);
+void sg2000_isp_capture_irq(struct sg2000_capture *cap, bool frame_done);
+
+#endif
diff --git a/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-dev.c b/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-dev.c
new file mode 100644
index 000000000000..338c0ea6bbf3
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-dev.c
@@ -0,0 +1,472 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Sophgo SG2000 ISP device core and shared ISP_TOP
+ *
+ * Copyright (C) 2026 Shuwei Wu <shuwei.wu@mailbox.org>
+ */
+
+#include <linux/bitops.h>
+#include <linux/cleanup.h>
+#include <linux/clk.h>
+#include <linux/container_of.h>
+#include <linux/dma-mapping.h>
+#include <linux/interrupt.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/slab.h>
+
+#include <media/v4l2-mc.h>
+
+#include "sg2000-isp-common.h"
+#include "sg2000-isp-regs.h"
+
+/*
+ *           MAC0                                   MAC1
+ *            |                                      |
+ *            v                                      v
+ *   +------ FE0 -------+    +---------+    +------ FE1 -------+
+ *   |   CSIBDG0 CH0    |    |         |    |   CSIBDG1 CH0    |
+ *   |        |         |....| ISP_TOP |....|        |         |
+ *   |        v         |    |         |    |        v         |
+ *   |     DMA_CTL6     |    |         |    |    DMA_CTL12     |
+ *   +------------------+    +---------+    +------------------+
+ *            |                                      |
+ *            v                                      v
+ *           DDR                                    DDR
+ *
+ * ISP_TOP bypasses the back end so FE0 and FE1 write RAW straight to DDR,
+ * and dispatches hardware triggers and the shared IRQ across both paths.
+ */
+
+#define SG2000_ISP_MODEL	"Sophgo SG2000 ISP"
+
+struct sg2000_isp_asc {
+	struct v4l2_async_connection asc;
+	unsigned int port;
+};
+
+struct sg2000_isp_top_status {
+	unsigned long active_channels;
+	u32 event0;
+	u32 event2;
+};
+
+static struct sg2000_isp *to_sg2000_isp(struct v4l2_device *v4l2_dev)
+{
+	return container_of(v4l2_dev, struct sg2000_isp, v4l2_dev);
+}
+
+static struct sg2000_isp_asc *
+to_sg2000_isp_asc(struct v4l2_async_connection *asc)
+{
+	return container_of(asc, struct sg2000_isp_asc, asc);
+}
+
+/* Shared ISP_TOP control and IRQ dispatch */
+
+static void sg2000_isp_top_init(struct sg2000_isp *isp)
+{
+	void __iomem *top = isp->regs + SG2000_ISP_TOP_OFFSET;
+
+	/* Bypass the ISP back end and allow FE1 to use DMA_CTL12. */
+	sg2000_isp_write(top, SG2000_ISPTOP_SCENARIOS_CTRL,
+			 SG2000_ISPTOP_FE_DMA_SHARE_ENABLE);
+
+	/* Let hardware start frames and update shadow registers for CH0. */
+	sg2000_isp_write(top, SG2000_ISPTOP_CTRL_MODE_SEL0,
+			 SG2000_ISPTOP_TRIG_STR_SEL_HW(0) |
+			 SG2000_ISPTOP_TRIG_STR_SEL_HW(1) |
+			 SG2000_ISPTOP_SHADOW_UP_SEL_HW(0) |
+			 SG2000_ISPTOP_SHADOW_UP_SEL_HW(1));
+
+	sg2000_isp_write(top, SG2000_ISPTOP_INT_EVENT0_EN, 0);
+	sg2000_isp_write(top, SG2000_ISPTOP_INT_EVENT1_EN, 0);
+	sg2000_isp_write(top, SG2000_ISPTOP_INT_EVENT2_EN, 0);
+}
+
+void sg2000_isp_top_start(struct sg2000_capture *cap)
+{
+	struct sg2000_isp *isp = cap->isp;
+	void __iomem *top = isp->regs + SG2000_ISP_TOP_OFFSET;
+
+	guard(spinlock_irqsave)(&isp->hw_lock);
+
+	if (!isp->active_channels) {
+		sg2000_isp_write(top, SG2000_ISPTOP_INT_EVENT0, ~0);
+		sg2000_isp_write(top, SG2000_ISPTOP_INT_EVENT2, ~0);
+		sg2000_isp_write(top, SG2000_ISPTOP_INT_EVENT2_EN,
+				 SG2000_ISPTOP_EVENT2_FRAME_ERROR |
+				 SG2000_ISPTOP_EVENT2_DMA_ERROR);
+	} else {
+		sg2000_isp_write(top, SG2000_ISPTOP_INT_EVENT0,
+				 SG2000_ISPTOP_EVENT0_FE_DONE(cap->id));
+	}
+
+	sg2000_isp_update(top, SG2000_ISPTOP_INT_EVENT0_EN,
+			  SG2000_ISPTOP_EVENT0_FE_DONE(cap->id),
+			  SG2000_ISPTOP_EVENT0_FE_DONE(cap->id));
+	isp->active_channels |= BIT(cap->id);
+}
+
+void sg2000_isp_top_stop(struct sg2000_capture *cap)
+{
+	struct sg2000_isp *isp = cap->isp;
+	void __iomem *top = isp->regs + SG2000_ISP_TOP_OFFSET;
+
+	guard(spinlock_irqsave)(&isp->hw_lock);
+
+	sg2000_isp_update(top, SG2000_ISPTOP_INT_EVENT0_EN,
+			  SG2000_ISPTOP_EVENT0_FE_DONE(cap->id),
+			  SG2000_ISPTOP_EVENT0_FE_DONE_DISABLE);
+	sg2000_isp_write(top, SG2000_ISPTOP_INT_EVENT0,
+			 SG2000_ISPTOP_EVENT0_FE_DONE(cap->id));
+
+	isp->active_channels &= ~BIT(cap->id);
+	if (!isp->active_channels) {
+		sg2000_isp_write(top, SG2000_ISPTOP_INT_EVENT2_EN, 0);
+		sg2000_isp_write(top, SG2000_ISPTOP_INT_EVENT2, ~0);
+	}
+}
+
+static struct sg2000_isp_top_status
+sg2000_isp_top_read_status(struct sg2000_isp *isp)
+{
+	void __iomem *top = isp->regs + SG2000_ISP_TOP_OFFSET;
+	struct sg2000_isp_top_status status;
+
+	guard(spinlock_irqsave)(&isp->hw_lock);
+
+	status.event0 = sg2000_isp_read(top, SG2000_ISPTOP_INT_EVENT0);
+	status.event2 = sg2000_isp_read(top, SG2000_ISPTOP_INT_EVENT2);
+	sg2000_isp_irq_ack(top, SG2000_ISPTOP_INT_EVENT0, status.event0);
+	sg2000_isp_irq_ack(top, SG2000_ISPTOP_INT_EVENT2, status.event2);
+	status.active_channels = isp->active_channels;
+
+	return status;
+}
+
+static irqreturn_t sg2000_isp_top_irq(int irq, void *data)
+{
+	struct sg2000_isp *isp = data;
+	struct sg2000_isp_top_status top;
+	bool frame_error, dma_error;
+	unsigned int i;
+
+	top = sg2000_isp_top_read_status(isp);
+	if (!top.event0 && !top.event2)
+		return IRQ_NONE;
+
+	frame_error = top.event2 & SG2000_ISPTOP_EVENT2_FRAME_ERROR;
+	dma_error = top.event2 & SG2000_ISPTOP_EVENT2_DMA_ERROR;
+	if (dma_error)
+		dev_warn_ratelimited(isp->dev,
+				     "ISP_TOP DMA error: event2=%#x\n",
+				     top.event2);
+
+	for_each_set_bit(i, &top.active_channels, SG2000_ISP_NUM_CHANNELS) {
+		bool frame_done = top.event0 & SG2000_ISPTOP_EVENT0_FE_DONE(i);
+
+		if (frame_done || frame_error || dma_error)
+			sg2000_isp_capture_irq(&isp->captures[i], frame_done);
+	}
+
+	return IRQ_HANDLED;
+}
+
+/* V4L2 async notifier operations */
+
+static int sg2000_isp_notify_bound(struct v4l2_async_notifier *notifier,
+				   struct v4l2_subdev *sd,
+				   struct v4l2_async_connection *asc)
+{
+	struct sg2000_isp *isp = to_sg2000_isp(notifier->v4l2_dev);
+	struct sg2000_isp_asc *conn = to_sg2000_isp_asc(asc);
+	struct media_pad *sink = &isp->captures[conn->port].pad;
+
+	return v4l2_create_fwnode_links_to_pad(sd, sink,
+					       MEDIA_LNK_FL_ENABLED |
+					       MEDIA_LNK_FL_IMMUTABLE);
+}
+
+static int sg2000_isp_notify_complete(struct v4l2_async_notifier *notifier)
+{
+	struct sg2000_isp *isp = to_sg2000_isp(notifier->v4l2_dev);
+
+	return v4l2_device_register_subdev_nodes(&isp->v4l2_dev);
+}
+
+static const struct v4l2_async_notifier_operations sg2000_isp_notify_ops = {
+	.bound = sg2000_isp_notify_bound,
+	.complete = sg2000_isp_notify_complete,
+};
+
+/* Runtime PM */
+
+static int sg2000_isp_runtime_resume(struct device *dev)
+{
+	struct sg2000_isp *isp = dev_get_drvdata(dev);
+	int ret;
+
+	ret = clk_bulk_prepare_enable(isp->num_clks, isp->clks);
+	if (ret)
+		return ret;
+
+	ret = reset_control_deassert(isp->resets);
+	if (ret) {
+		clk_bulk_disable_unprepare(isp->num_clks, isp->clks);
+		return ret;
+	}
+
+	sg2000_isp_top_init(isp);
+	enable_irq(isp->irq);
+
+	return 0;
+}
+
+static int sg2000_isp_runtime_suspend(struct device *dev)
+{
+	struct sg2000_isp *isp = dev_get_drvdata(dev);
+
+	disable_irq(isp->irq);
+	reset_control_assert(isp->resets);
+	clk_bulk_disable_unprepare(isp->num_clks, isp->clks);
+
+	return 0;
+}
+
+static const struct dev_pm_ops sg2000_isp_pm_ops = {
+	RUNTIME_PM_OPS(sg2000_isp_runtime_suspend,
+		       sg2000_isp_runtime_resume, NULL)
+};
+
+static void sg2000_isp_pm_disable(struct device *dev)
+{
+	pm_runtime_disable(dev);
+	if (!pm_runtime_status_suspended(dev))
+		sg2000_isp_runtime_suspend(dev);
+	pm_runtime_set_suspended(dev);
+}
+
+/* Platform driver */
+
+static int sg2000_isp_get_resources(struct platform_device *pdev,
+				    struct sg2000_isp *isp)
+{
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	/* DMA_CTL6 and DMA_CTL12 have an eight-bit high address field. */
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	if (ret)
+		return ret;
+
+	isp->regs = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(isp->regs))
+		return PTR_ERR(isp->regs);
+
+	isp->irq = platform_get_irq(pdev, 0);
+	if (isp->irq < 0)
+		return isp->irq;
+
+	isp->num_clks = devm_clk_bulk_get_all(dev, &isp->clks);
+	if (isp->num_clks < 0)
+		return dev_err_probe(dev, isp->num_clks,
+				     "failed to get clocks\n");
+
+	isp->resets = devm_reset_control_array_get_shared(dev);
+	if (IS_ERR(isp->resets))
+		return dev_err_probe(dev, PTR_ERR(isp->resets),
+				     "failed to get resets\n");
+
+	return 0;
+}
+
+/* Video nodes can outlive the platform driver binding. */
+static void sg2000_isp_release(struct v4l2_device *v4l2_dev)
+{
+	struct sg2000_isp *isp = to_sg2000_isp(v4l2_dev);
+
+	media_device_cleanup(&isp->media_dev);
+	kfree(isp);
+}
+
+static void sg2000_isp_media_unregister(void *data)
+{
+	struct sg2000_isp *isp = data;
+
+	media_device_unregister(&isp->media_dev);
+	v4l2_device_unregister(&isp->v4l2_dev);
+	v4l2_device_put(&isp->v4l2_dev);
+}
+
+static int sg2000_isp_media_register(struct sg2000_isp *isp)
+{
+	struct media_device *media_dev = &isp->media_dev;
+	struct v4l2_device *v4l2_dev = &isp->v4l2_dev;
+	int ret;
+
+	strscpy(media_dev->model, SG2000_ISP_MODEL, sizeof(media_dev->model));
+	media_dev->dev = isp->dev;
+	media_device_init(media_dev);
+
+	v4l2_dev->mdev = media_dev;
+	v4l2_dev->release = sg2000_isp_release;
+	ret = v4l2_device_register(isp->dev, v4l2_dev);
+	if (ret)
+		goto err_media_cleanup;
+
+	ret = media_device_register(media_dev);
+	if (ret)
+		goto err_v4l2_unregister;
+
+	return 0;
+
+err_v4l2_unregister:
+	v4l2_device_unregister(v4l2_dev);
+err_media_cleanup:
+	media_device_cleanup(media_dev);
+	return ret;
+}
+
+static int sg2000_isp_parse_ports(struct sg2000_isp *isp)
+{
+	unsigned int found = 0;
+	unsigned int port;
+
+	for (port = 0; port < SG2000_ISP_NUM_CHANNELS; port++) {
+		struct sg2000_isp_asc *conn;
+		struct fwnode_handle *ep __free(fwnode_handle) =
+			fwnode_graph_get_endpoint_by_id(dev_fwnode(isp->dev),
+							port, 0, 0);
+		if (!ep)
+			continue;
+
+		conn = v4l2_async_nf_add_fwnode_remote(&isp->notifier, ep,
+						       struct sg2000_isp_asc);
+		if (IS_ERR(conn))
+			return PTR_ERR(conn);
+
+		conn->port = port;
+		found++;
+	}
+
+	if (!found)
+		return -ENOLINK;
+
+	return 0;
+}
+
+static int sg2000_isp_async_nf_register(struct sg2000_isp *isp)
+{
+	int ret;
+
+	v4l2_async_nf_init(&isp->notifier, &isp->v4l2_dev);
+	isp->notifier.ops = &sg2000_isp_notify_ops;
+
+	ret = sg2000_isp_parse_ports(isp);
+	if (ret)
+		goto err_cleanup;
+
+	ret = v4l2_async_nf_register(&isp->notifier);
+	if (ret)
+		goto err_cleanup;
+
+	return 0;
+
+err_cleanup:
+	v4l2_async_nf_cleanup(&isp->notifier);
+	return ret;
+}
+
+static void sg2000_isp_async_nf_unregister(struct sg2000_isp *isp)
+{
+	v4l2_async_nf_unregister(&isp->notifier);
+	v4l2_async_nf_cleanup(&isp->notifier);
+}
+
+static int sg2000_isp_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct sg2000_isp *isp;
+	int ret;
+
+	isp = kzalloc_obj(*isp);
+	if (!isp)
+		return -ENOMEM;
+
+	isp->dev = dev;
+	spin_lock_init(&isp->hw_lock);
+
+	ret = sg2000_isp_get_resources(pdev, isp);
+	if (ret)
+		goto err_free;
+
+	ret = sg2000_isp_media_register(isp);
+	if (ret)
+		goto err_free;
+
+	/* Release the IRQ before dropping the V4L2 reference to isp. */
+	ret = devm_add_action_or_reset(dev, sg2000_isp_media_unregister, isp);
+	if (ret)
+		return ret;
+
+	ret = devm_request_irq(dev, isp->irq, sg2000_isp_top_irq,
+			       IRQF_NO_AUTOEN, dev_name(dev), isp);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to request IRQ\n");
+
+	platform_set_drvdata(pdev, isp);
+	pm_runtime_enable(dev);
+
+	ret = sg2000_isp_captures_register(isp);
+	if (ret)
+		goto err_pm_disable;
+
+	ret = sg2000_isp_async_nf_register(isp);
+	if (ret)
+		goto err_captures_unregister;
+
+	return 0;
+
+err_captures_unregister:
+	sg2000_isp_captures_unregister(isp);
+err_pm_disable:
+	sg2000_isp_pm_disable(dev);
+	return ret;
+
+err_free:
+	kfree(isp);
+	return ret;
+}
+
+static void sg2000_isp_remove(struct platform_device *pdev)
+{
+	struct sg2000_isp *isp = platform_get_drvdata(pdev);
+
+	sg2000_isp_captures_unregister(isp);
+	sg2000_isp_async_nf_unregister(isp);
+	sg2000_isp_pm_disable(&pdev->dev);
+}
+
+static const struct of_device_id sg2000_isp_of_match[] = {
+	{ .compatible = "sophgo,sg2000-isp" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, sg2000_isp_of_match);
+
+static struct platform_driver sg2000_isp_driver = {
+	.probe = sg2000_isp_probe,
+	.remove = sg2000_isp_remove,
+	.driver = {
+		.name = "sg2000-isp",
+		.of_match_table = sg2000_isp_of_match,
+		.pm = pm_ptr(&sg2000_isp_pm_ops),
+	},
+};
+module_platform_driver(sg2000_isp_driver);
+
+MODULE_AUTHOR("Shuwei Wu <shuwei.wu@mailbox.org>");
+MODULE_DESCRIPTION("Sophgo SG2000 ISP RAW capture");
+MODULE_LICENSE("GPL");
diff --git a/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-fe.c b/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-fe.c
new file mode 100644
index 000000000000..089ca58cf265
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-fe.c
@@ -0,0 +1,174 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Sophgo SG2000 ISP RAW capture front ends
+ *
+ * Copyright (C) 2026 Shuwei Wu <shuwei.wu@mailbox.org>
+ */
+
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/lockdep.h>
+
+#include "sg2000-isp-common.h"
+#include "sg2000-isp-regs.h"
+
+/*
+ *   MAC0 ---> FE0: CSIBDG0 CH0 ---> DMA_CTL6  ---> DDR
+ *   MAC1 ---> FE1: CSIBDG1 CH0 ---> DMA_CTL12 ---> DDR
+ */
+
+static void __iomem *sg2000_isp_fe_base(struct sg2000_capture *cap)
+{
+	return cap->isp->regs + SG2000_ISP_FE_OFFSET(cap->id);
+}
+
+static void sg2000_dma_config(void __iomem *dma,
+			      const struct v4l2_pix_format *fmt)
+{
+	sg2000_isp_write(dma, SG2000_DMA_SEGLEN,
+			 sg2000_format_bytesperline(fmt));
+	sg2000_isp_write(dma, SG2000_DMA_STRIDE, fmt->bytesperline);
+	sg2000_isp_write(dma, SG2000_DMA_SEGNUM, fmt->height);
+
+	sg2000_isp_update(dma, SG2000_DMA_SYS_CONTROL,
+			  SG2000_DMA_BASE_SEL_MASK |
+			  SG2000_DMA_STRIDE_SEL_MASK |
+			  SG2000_DMA_SEGLEN_SEL_MASK |
+			  SG2000_DMA_SEGNUM_SEL_MASK,
+			  SG2000_DMA_BASE_SEL_SW |
+			  SG2000_DMA_STRIDE_SEL_SW |
+			  SG2000_DMA_SEGLEN_SEL_SW |
+			  SG2000_DMA_SEGNUM_SEL_SW);
+}
+
+static void sg2000_dma_set_addr(void __iomem *dma, dma_addr_t addr)
+{
+	sg2000_isp_write(dma, SG2000_DMA_BASE_ADDR_LOW, lower_32_bits(addr));
+	sg2000_isp_update(dma, SG2000_DMA_SYS_CONTROL,
+			  SG2000_DMA_BASE_ADDR_HIGH_MASK,
+			  SG2000_DMA_BASE_ADDR_HIGH(upper_32_bits(addr)));
+}
+
+static void sg2000_csibdg_clear_irqs(void __iomem *bridge)
+{
+	sg2000_isp_write(bridge, SG2000_CSIBDG_INT_STATUS0, ~0);
+	sg2000_isp_write(bridge, SG2000_CSIBDG_INT_STATUS1, ~0);
+}
+
+static void sg2000_csibdg_start(void __iomem *bridge,
+				const struct v4l2_pix_format *fmt)
+{
+	sg2000_isp_write(bridge, SG2000_CSIBDG_CH0_SIZE,
+			 SG2000_CSIBDG_CH0_WIDTH(fmt->width) |
+			 SG2000_CSIBDG_CH0_HEIGHT(fmt->height));
+	sg2000_isp_write(bridge, SG2000_CSIBDG_DPCM_MODE,
+			 SG2000_CSIBDG_DPCM_OFF);
+	sg2000_isp_write(bridge, SG2000_CSIBDG_WDMA_CH0_CROP_EN,
+			 SG2000_CSIBDG_WDMA_CH0_CROP_DISABLE);
+
+	sg2000_csibdg_clear_irqs(bridge);
+	sg2000_isp_write(bridge, SG2000_CSIBDG_INT_CTRL,
+			 SG2000_CSIBDG_ERROR_IRQS);
+
+	sg2000_isp_update(bridge, SG2000_CSIBDG_TOP_CTRL,
+			  SG2000_CSIBDG_MODE_MASK |
+			  SG2000_CSIBDG_CSI_IN_FORMAT_MASK |
+			  SG2000_CSIBDG_CH_NUM_MASK |
+			  SG2000_CSIBDG_CH0_DMA_WR_MASK |
+			  SG2000_CSIBDG_PXL_DATA_SEL_MASK |
+			  SG2000_CSIBDG_RESET_MODE_MASK |
+			  SG2000_CSIBDG_VS_MODE_MASK |
+			  SG2000_CSIBDG_ENABLE_MASK |
+			  SG2000_CSIBDG_TGEN_MASK,
+			  SG2000_CSIBDG_MODE_ONLINE |
+			  SG2000_CSIBDG_CSI_IN_FORMAT_RAW |
+			  SG2000_CSIBDG_CH_NUM(1) |
+			  SG2000_CSIBDG_CH0_DMA_WR_ENABLE |
+			  SG2000_CSIBDG_PXL_DATA_SEL_CSI |
+			  SG2000_CSIBDG_RESET_MODE_IMMEDIATE |
+			  SG2000_CSIBDG_VS_MODE_NORMAL |
+			  SG2000_CSIBDG_ENABLE |
+			  SG2000_CSIBDG_TGEN_DISABLE);
+}
+
+static void sg2000_csibdg_stop(void __iomem *bridge)
+{
+	sg2000_isp_update(bridge, SG2000_CSIBDG_TOP_CTRL,
+			  SG2000_CSIBDG_CH0_DMA_WR_MASK |
+			  SG2000_CSIBDG_ENABLE_MASK,
+			  SG2000_CSIBDG_CH0_DMA_WR_DISABLE |
+			  SG2000_CSIBDG_DISABLE);
+	sg2000_isp_write(bridge, SG2000_CSIBDG_INT_CTRL, 0);
+	sg2000_csibdg_clear_irqs(bridge);
+}
+
+struct sg2000_csibdg_status
+sg2000_isp_fe_read_status(struct sg2000_capture *cap)
+{
+	void __iomem *bridge = sg2000_isp_fe_base(cap) + SG2000_FE_CSIBDG_OFFSET;
+	struct sg2000_csibdg_status status;
+
+	lockdep_assert_held(&cap->qlock);
+
+	status.int0 = sg2000_isp_read(bridge, SG2000_CSIBDG_INT_STATUS0);
+	status.int1 = sg2000_isp_read(bridge, SG2000_CSIBDG_INT_STATUS1);
+
+	status.error = (status.int0 & SG2000_CSIBDG_INT0_ERRORS) ||
+		       (status.int1 & SG2000_CSIBDG_INT1_ERRORS);
+
+	sg2000_isp_irq_ack(bridge, SG2000_CSIBDG_INT_STATUS0, status.int0);
+	sg2000_isp_irq_ack(bridge, SG2000_CSIBDG_INT_STATUS1, status.int1);
+
+	return status;
+}
+
+void sg2000_isp_fe_rearm(struct sg2000_capture *cap, dma_addr_t addr)
+{
+	void __iomem *fe = sg2000_isp_fe_base(cap);
+
+	sg2000_dma_set_addr(fe + SG2000_FE_DMA_OFFSET, addr);
+	sg2000_isp_write(fe, SG2000_FE_FRAME_VLD, SG2000_FE_FRAME_VLD_CH0);
+}
+
+void sg2000_isp_fe_start(struct sg2000_capture *cap, dma_addr_t addr)
+{
+	void __iomem *fe = sg2000_isp_fe_base(cap);
+
+	sg2000_dma_config(fe + SG2000_FE_DMA_OFFSET, &cap->format);
+	sg2000_isp_fe_rearm(cap, addr);
+	sg2000_csibdg_start(fe + SG2000_FE_CSIBDG_OFFSET, &cap->format);
+}
+
+void sg2000_isp_fe_stop(struct sg2000_capture *cap)
+{
+	void __iomem *fe = sg2000_isp_fe_base(cap);
+
+	sg2000_csibdg_stop(fe + SG2000_FE_CSIBDG_OFFSET);
+	sg2000_isp_write(fe, SG2000_FE_FRAME_VLD, 0);
+}
+
+/* Called in process context after stopping writes and draining the IRQ. */
+void sg2000_isp_fe_recover(struct sg2000_capture *cap)
+{
+	void __iomem *bridge = sg2000_isp_fe_base(cap) + SG2000_FE_CSIBDG_OFFSET;
+	u32 mask = SG2000_CSIBDG_CH0_IDLE_MASK;
+	u32 status;
+	int ret;
+
+	status = sg2000_isp_read(bridge, SG2000_CSIBDG_CH0_IDLE_STATUS);
+	if ((status & mask) == mask)
+		return;
+
+	dev_warn(cap->isp->dev, "ch%u frame end timeout, resetting bridge\n",
+		 cap->id);
+	sg2000_isp_update(bridge, SG2000_CSIBDG_TOP_CTRL,
+			  SG2000_CSIBDG_RESET_MASK, SG2000_CSIBDG_RESET);
+
+	ret = read_poll_timeout(sg2000_isp_read, status,
+				(status & mask) == mask, 10, 1000, false,
+				bridge, SG2000_CSIBDG_CH0_IDLE_STATUS);
+	if (ret)
+		dev_err(cap->isp->dev,
+			"ch%u bridge still busy after reset: %#x\n",
+			cap->id, status);
+}
diff --git a/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-regs.h b/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-regs.h
new file mode 100644
index 000000000000..0d56a74cf646
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-regs.h
@@ -0,0 +1,143 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Sophgo SG2000 ISP front-end and ISP_TOP register definitions
+ *
+ * Copyright (C) 2026 Shuwei Wu <shuwei.wu@mailbox.org>
+ */
+
+#ifndef _SG2000_ISP_REGS_H_
+#define _SG2000_ISP_REGS_H_
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+
+/* Block offsets inside the ISP window */
+#define SG2000_ISP_FE_OFFSET(id)			((id) * 0x8000)
+#define SG2000_ISP_TOP_OFFSET				0x70000
+
+/* Sub-block offsets inside each FE window */
+#define SG2000_FE_CSIBDG_OFFSET				0x0800
+#define SG2000_FE_DMA_OFFSET				0x0b00
+
+/* PRERAW_FE */
+/* Latches the next DMA buffer for hardware-triggered frame start. */
+#define SG2000_FE_FRAME_VLD				0x28
+#define SG2000_FE_FRAME_VLD_CH0				BIT(0)
+
+/* CSIBDG0 and CSIBDG1 CH0 */
+#define SG2000_CSIBDG_TOP_CTRL				0x00
+#define SG2000_CSIBDG_MODE_MASK				GENMASK(1, 0)
+#define SG2000_CSIBDG_MODE_ONLINE \
+	FIELD_PREP_CONST(SG2000_CSIBDG_MODE_MASK, 1)
+#define SG2000_CSIBDG_CSI_IN_FORMAT_MASK		BIT(2)
+#define SG2000_CSIBDG_CSI_IN_FORMAT_RAW			0
+#define SG2000_CSIBDG_CH_NUM_MASK			GENMASK(5, 4)
+#define SG2000_CSIBDG_CH_NUM(n) \
+	FIELD_PREP(SG2000_CSIBDG_CH_NUM_MASK, (n) - 1)
+#define SG2000_CSIBDG_CH0_DMA_WR_MASK			BIT(6)
+#define SG2000_CSIBDG_CH0_DMA_WR_ENABLE			BIT(6)
+#define SG2000_CSIBDG_CH0_DMA_WR_DISABLE		0
+#define SG2000_CSIBDG_PXL_DATA_SEL_MASK			BIT(10)
+#define SG2000_CSIBDG_PXL_DATA_SEL_CSI			0
+#define SG2000_CSIBDG_RESET_MODE_MASK			BIT(13)
+#define SG2000_CSIBDG_RESET_MODE_IMMEDIATE		0
+#define SG2000_CSIBDG_VS_MODE_MASK			BIT(14)
+#define SG2000_CSIBDG_VS_MODE_NORMAL			0
+#define SG2000_CSIBDG_RESET_MASK			BIT(16)
+#define SG2000_CSIBDG_RESET				BIT(16)
+#define SG2000_CSIBDG_ENABLE_MASK			BIT(24)
+#define SG2000_CSIBDG_ENABLE				BIT(24)
+#define SG2000_CSIBDG_DISABLE				0
+#define SG2000_CSIBDG_TGEN_MASK				BIT(25)
+#define SG2000_CSIBDG_TGEN_DISABLE			0
+
+/* Enable bits and status bits have different positions. */
+#define SG2000_CSIBDG_INT_CTRL				0x04
+#define SG2000_CSIBDG_INT_EN_CH0_FRAME_DROP		BIT(2)
+#define SG2000_CSIBDG_INT_EN_CH0_SIZE_ERROR		BIT(3)
+#define SG2000_CSIBDG_INT_EN_DMA_ERROR			BIT(29)
+#define SG2000_CSIBDG_INT_EN_FIFO_OVERFLOW		BIT(31)
+
+#define SG2000_CSIBDG_ERROR_IRQS \
+	(SG2000_CSIBDG_INT_EN_CH0_FRAME_DROP | \
+	 SG2000_CSIBDG_INT_EN_CH0_SIZE_ERROR | \
+	 SG2000_CSIBDG_INT_EN_DMA_ERROR | \
+	 SG2000_CSIBDG_INT_EN_FIFO_OVERFLOW)
+
+#define SG2000_CSIBDG_DPCM_MODE				0x08
+#define SG2000_CSIBDG_DPCM_OFF				0
+
+#define SG2000_CSIBDG_CH0_SIZE				0x10
+#define SG2000_CSIBDG_CH0_WIDTH_MASK			GENMASK(12, 0)
+#define SG2000_CSIBDG_CH0_WIDTH(w) \
+	FIELD_PREP(SG2000_CSIBDG_CH0_WIDTH_MASK, (w) - 1)
+#define SG2000_CSIBDG_CH0_HEIGHT_MASK			GENMASK(28, 16)
+#define SG2000_CSIBDG_CH0_HEIGHT(h) \
+	FIELD_PREP(SG2000_CSIBDG_CH0_HEIGHT_MASK, (h) - 1)
+
+#define SG2000_CSIBDG_CH0_IDLE_STATUS			0xac
+#define SG2000_CSIBDG_CH0_IDLE_MASK			GENMASK(2, 0)
+
+#define SG2000_CSIBDG_INT_STATUS0			0xe0
+#define SG2000_CSIBDG_INT0_CH0_FRAME_DROP		BIT(0)
+#define SG2000_CSIBDG_INT0_CH0_SIZE_ERROR		GENMASK(7, 4)
+
+#define SG2000_CSIBDG_INT0_ERRORS \
+	(SG2000_CSIBDG_INT0_CH0_FRAME_DROP | \
+	 SG2000_CSIBDG_INT0_CH0_SIZE_ERROR)
+
+#define SG2000_CSIBDG_INT_STATUS1			0xe4
+#define SG2000_CSIBDG_INT1_FIFO_OVERFLOW		BIT(0)
+#define SG2000_CSIBDG_INT1_RESOLUTION_OVER_MAX		BIT(1)
+#define SG2000_CSIBDG_INT1_DMA_ERROR			BIT(4)
+
+#define SG2000_CSIBDG_INT1_ERRORS \
+	(SG2000_CSIBDG_INT1_FIFO_OVERFLOW | \
+	 SG2000_CSIBDG_INT1_RESOLUTION_OVER_MAX | \
+	 SG2000_CSIBDG_INT1_DMA_ERROR)
+
+#define SG2000_CSIBDG_WDMA_CH0_CROP_EN			0x110
+#define SG2000_CSIBDG_WDMA_CH0_CROP_DISABLE		0
+
+/* RAW DMA */
+#define SG2000_DMA_SYS_CONTROL				0x00
+/* SYS_CONTROL holds address bits 39:32, BASE_ADDR holds bits 31:0. */
+#define SG2000_DMA_BASE_ADDR_HIGH_MASK			GENMASK(15, 8)
+#define SG2000_DMA_BASE_ADDR_HIGH(v) \
+	FIELD_PREP(SG2000_DMA_BASE_ADDR_HIGH_MASK, (v))
+#define SG2000_DMA_BASE_SEL_MASK			BIT(16)
+#define SG2000_DMA_BASE_SEL_SW				BIT(16)
+#define SG2000_DMA_STRIDE_SEL_MASK			BIT(17)
+#define SG2000_DMA_STRIDE_SEL_SW			BIT(17)
+#define SG2000_DMA_SEGLEN_SEL_MASK			BIT(18)
+#define SG2000_DMA_SEGLEN_SEL_SW			BIT(18)
+#define SG2000_DMA_SEGNUM_SEL_MASK			BIT(19)
+#define SG2000_DMA_SEGNUM_SEL_SW			BIT(19)
+
+#define SG2000_DMA_BASE_ADDR_LOW			0x04
+#define SG2000_DMA_SEGLEN				0x08
+#define SG2000_DMA_STRIDE				0x0c
+#define SG2000_DMA_SEGNUM				0x10
+
+/* Shared ISP_TOP */
+#define SG2000_ISPTOP_INT_EVENT0			0x00
+#define SG2000_ISPTOP_INT_EVENT2			0x08
+#define SG2000_ISPTOP_INT_EVENT0_EN			0x10
+#define SG2000_ISPTOP_INT_EVENT1_EN			0x14
+#define SG2000_ISPTOP_INT_EVENT2_EN			0x18
+#define SG2000_ISPTOP_EVENT0_FE_DONE(id)		BIT((id) * 4)
+#define SG2000_ISPTOP_EVENT0_FE_DONE_DISABLE		0
+#define SG2000_ISPTOP_EVENT2_FRAME_ERROR		BIT(8)
+#define SG2000_ISPTOP_EVENT2_DMA_ERROR			BIT(16)
+
+#define SG2000_ISPTOP_CTRL_MODE_SEL0			0x28
+/* FE0 CH0 and FE1 CH0 use bits 0 and 4 in each selector group. */
+#define SG2000_ISPTOP_SHADOW_UP_SHIFT			16
+#define SG2000_ISPTOP_TRIG_STR_SEL_HW(id)		BIT((id) * 4)
+#define SG2000_ISPTOP_SHADOW_UP_SEL_HW(id) \
+	BIT(SG2000_ISPTOP_SHADOW_UP_SHIFT + (id) * 4)
+
+#define SG2000_ISPTOP_SCENARIOS_CTRL			0x30
+#define SG2000_ISPTOP_FE_DMA_SHARE_ENABLE		BIT(22)
+
+#endif

-- 
2.55.0

