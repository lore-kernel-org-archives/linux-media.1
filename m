Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752699;
	b=VJa6qMWTUUndtFpuhAoh36iF+wkrQI1vro5mpUqMuByAZdpLa+GsbgLpxGxKDI771EIt
	 K6rqhmKoa/i/onI4xSeBHHi4s5fxiyDxD4QRonAgMn2vPLTrb7poEbzMCGAFeDfhVisrp
	 rAfGBwq2ierwQJ7OxzL50Sl4HRBjilJeywh6vupwaboC99ComnSUwfgBqtnCBqxl+righ
	 vGBHcWdtHb+KTOPGKEZWECqZokVdM7WRrQ/YDnwKnx+OXVXvCJoEr0rJqiTPCSYezeugE
	 djngXdzyLV9R/4DC6S0gwD6Dm+BIjUuRiEdXrXXvjhYX1KU9mV4Ja2J1HBGAk9YQUNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752699;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W1ElqhU7T+GQcg14yfMXH8AnvBfmmXkpQR6VfQy2UTE=;
	b=z7qaQaBMf6LwYeBODxZCSgmQD2Eid0BzPIUwpP2hWIXqxKYbhSg1UMl7TC55CM1MHwLC
	 Q8gASsnKzwIHTeexUNxW2+2McMEKU/87Z45+5w2uuhhHhnTfnzBtPnuSP1nmZLBv2FzAg
	 9L9hCWpFfKIdRdYX5TwTacmidilYzsgXw1TZRAfXh9kVtoWIlDlXtExp8IMDWDgWKGEAr
	 1fNEUkRfEMZ73BkyANgZ2bqNKGibYjX62pvXyX1bRvmRvE0sAbPmnrBTaVgrLiJvhu45I
	 TbKKe4P+urZ7H9xMTwXTVzjEMfrGBCby6a7cPRd13kySS4h7LoCIeXCFjqXRxiD5Byg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="QD1w1/GE";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 487FC606A680;
	Tue,  8 Dec 2026 17:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 487FC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QD1w1/GE
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E835A1575;
	Tue,  8 Dec 2026 09:58:15 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EEB103F871;
	Tue,  8 Dec 2026 09:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752698; bh=hCQvb6fhD27WSgg+zSLVOyLFiKedm4Vqoawkxpi22No=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QD1w1/GEIuMpDit63b7TQ7yj87RP3EKQpWFIxEVImt+UWJYFhQdKuEEAZHMmc9xCd
	 Fl7szw4QdvfgQaDFhsAbkszZ+2lWxWtqGKCM0Qn3U/XFHqyDx6s8PevBuxytNY66IC
	 UAw8I3WC6ONtfHDH53jNsHxZDNqP+ymMjSVwVy2Y=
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
Subject: [PATCH v2 05/27] media: mali-vpu: add V4L2 mem2mem and VB2 queue support
Date: Tue,  8 Dec 2026 17:57:18 +0000
Message-ID: <20261208175752.2626037-6-charvi.mehta@arm.com>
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

Initialize the V4L2 mem2mem device and create a mem2mem context for each
session.

Add VB2 operations for queue setup, buffer initialization, validation,
preparation and queueing using the DMA scatter-gather allocator. Wire
up the standard mem2mem buffer ioctls together with mmap and poll support.

Use one mutex to serialize operations on both VB2 queues and a separate
mutex to protect session state.

Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
---
 drivers/media/platform/arm/mali-vpu/Kconfig   |   2 +
 drivers/media/platform/arm/mali-vpu/Makefile  |   4 +-
 .../platform/arm/mali-vpu/mali-vpu-buffer.c   |  54 +++++++++
 .../platform/arm/mali-vpu/mali-vpu-buffer.h   |  21 ++++
 .../platform/arm/mali-vpu/mali-vpu-device.h   |   3 +
 .../platform/arm/mali-vpu/mali-vpu-probe.c    |  12 +-
 .../platform/arm/mali-vpu/mali-vpu-session.c  |  41 ++++++-
 .../platform/arm/mali-vpu/mali-vpu-session.h  |  14 +++
 .../platform/arm/mali-vpu/mali-vpu-v4l2.c     |  35 +++++-
 .../platform/arm/mali-vpu/mali-vpu-v4l2.h     |   2 +
 .../platform/arm/mali-vpu/mali-vpu-vb2.c      | 103 ++++++++++++++++++
 .../platform/arm/mali-vpu/mali-vpu-vb2.h      |  13 +++
 12 files changed, 298 insertions(+), 6 deletions(-)
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.h

diff --git a/drivers/media/platform/arm/mali-vpu/Kconfig b/drivers/media/platform/arm/mali-vpu/Kconfig
index d98872f2b7ec0..2728830f11a4a 100644
--- a/drivers/media/platform/arm/mali-vpu/Kconfig
+++ b/drivers/media/platform/arm/mali-vpu/Kconfig
@@ -4,6 +4,8 @@ config VIDEO_MALI_VPU
 	depends on V4L_MEM2MEM_DRIVERS
 	depends on VIDEO_DEV
 	depends on !CPU_BIG_ENDIAN
+	select V4L2_MEM2MEM_DEV
+	select VIDEOBUF2_DMA_SG
 	help
 	  Enable this to support Arm's Mali Video hardware accelerator.
 	  This is a V4L2 driver.
diff --git a/drivers/media/platform/arm/mali-vpu/Makefile b/drivers/media/platform/arm/mali-vpu/Makefile
index 2498553ba5ce4..8d43f0eefe70a 100644
--- a/drivers/media/platform/arm/mali-vpu/Makefile
+++ b/drivers/media/platform/arm/mali-vpu/Makefile
@@ -4,6 +4,8 @@ mali-vpu-objs := mali-vpu-probe.o \
 		mali-vpu-variant-v76.o \
 		mali-vpu-v4l2.o \
 		mali-vpu-session.o \
-		mali-vpu-dec.o
+		mali-vpu-dec.o \
+		mali-vpu-buffer.o \
+		mali-vpu-vb2.o
 
 obj-$(CONFIG_VIDEO_MALI_VPU) += mali-vpu.o
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
new file mode 100644
index 0000000000000..52491c0721d2c
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
@@ -0,0 +1,54 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#include <linux/errno.h>
+#include <linux/mutex.h>
+
+#include "mali-vpu-buffer.h"
+#include "mali-vpu-session.h"
+
+int mali_vpu_vb2_buffer_init(struct vb2_buffer *vb2_buf)
+{
+	struct mali_vpu_session *sess = vb2_get_drv_priv(vb2_buf->vb2_queue);
+
+	if (vb2_buf->num_planes > MALI_VPU_BUFFER_MAX_PLANES) {
+		dev_err(sess->vpu_dev->dev,
+			"buffer has too many planes: %u\n",
+			vb2_buf->num_planes);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+int mali_vpu_vb2_buffer_prepare(struct vb2_buffer *vb2_buf)
+{
+	struct mali_vpu_session *sess = vb2_get_drv_priv(vb2_buf->vb2_queue);
+	struct mali_vpu_port *port;
+	struct v4l2_pix_format_mplane *pix_mp;
+	u32 i;
+
+	guard(mutex)(&sess->lock);
+
+	port = V4L2_TYPE_IS_OUTPUT(vb2_buf->vb2_queue->type) ? &sess->src_port :
+							       &sess->dst_port;
+	pix_mp = &port->curr_fmt.fmt.pix_mp;
+
+	for (i = 0; i < pix_mp->num_planes; i++) {
+		if (vb2_plane_size(vb2_buf, i) < pix_mp->plane_fmt[i].sizeimage)
+			return -EINVAL;
+	}
+
+	return 0;
+}
+
+int mali_vpu_vb2_buffer_out_validate(struct vb2_buffer *vb2_buf)
+{
+	struct vb2_v4l2_buffer *v4l2_buf = to_vb2_v4l2_buffer(vb2_buf);
+
+	v4l2_buf->field = V4L2_FIELD_NONE;
+
+	return 0;
+}
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.h
new file mode 100644
index 0000000000000..f5d67d48e5921
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#ifndef __MALI_VPU_BUFFER_H__
+#define __MALI_VPU_BUFFER_H__
+
+#include <media/v4l2-mem2mem.h>
+
+#define MALI_VPU_BUFFER_MAX_PLANES 3
+
+struct mali_vpu_buffer {
+	struct v4l2_m2m_buffer m2m_buf;
+};
+
+int mali_vpu_vb2_buffer_init(struct vb2_buffer *vb2_buf);
+int mali_vpu_vb2_buffer_prepare(struct vb2_buffer *vb2_buf);
+int mali_vpu_vb2_buffer_out_validate(struct vb2_buffer *vb2_buf);
+
+#endif /* __MALI_VPU_BUFFER_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-device.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-device.h
index d9b0801cbb520..26b2bf9e1588e 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-device.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-device.h
@@ -12,6 +12,7 @@
 #define MALI_VPU_DRV_NAME "mali-vpu"
 
 struct clk_bulk_data;
+struct v4l2_m2m_dev;
 struct mali_vpu_variant;
 struct reset_control_bulk_data;
 
@@ -35,6 +36,7 @@ enum mali_vpu_session_role {
  * @variant: Structure describing variant-specific features and capabilities.
  * @v4l2_dev: V4L2 device structure for mali vpu.
  * @vdev_dec: Video device structure for decoder.
+ * @m2m_dev: V4L2 mem2mem device structure for mali vpu.
  */
 struct mali_vpu_dev {
 	struct device			*dev;
@@ -48,6 +50,7 @@ struct mali_vpu_dev {
 	const struct mali_vpu_variant	*variant;
 	struct v4l2_device		v4l2_dev;
 	struct video_device		*vdev_dec;
+	struct v4l2_m2m_dev		*m2m_dev;
 };
 
 #endif /* __MALI_VPU_DEVICE_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
index 0914bbc677355..01d30f31c0301 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
@@ -17,6 +17,7 @@
 #include <linux/string.h>
 #include <media/v4l2-dev.h>
 #include <media/v4l2-device.h>
+#include <media/v4l2-mem2mem.h>
 
 #include "mali-vpu-device.h"
 #include "mali-vpu-registers.h"
@@ -207,14 +208,22 @@ static int mali_vpu_probe(struct platform_device *pdev)
 		goto err_rst_clk;
 	}
 
+	vpu_dev->m2m_dev = v4l2_m2m_init(&mali_vpu_m2m_ops);
+	if (IS_ERR(vpu_dev->m2m_dev)) {
+		ret = PTR_ERR(vpu_dev->m2m_dev);
+		goto err_unreg_v4l2;
+	}
+
 	ret = mali_vpu_register_video_device(vpu_dev, MALI_VPU_DECODER);
 	if (ret)
-		goto err_unreg_v4l2;
+		goto err_release_m2m;
 
 	platform_set_drvdata(pdev, vpu_dev);
 
 	return 0;
 
+err_release_m2m:
+	v4l2_m2m_release(vpu_dev->m2m_dev);
 err_unreg_v4l2:
 	v4l2_device_unregister(&vpu_dev->v4l2_dev);
 err_rst_clk:
@@ -230,6 +239,7 @@ static void mali_vpu_remove(struct platform_device *pdev)
 	struct mali_vpu_dev *vpu_dev = platform_get_drvdata(pdev);
 
 	video_unregister_device(vpu_dev->vdev_dec);
+	v4l2_m2m_release(vpu_dev->m2m_dev);
 	v4l2_device_unregister(&vpu_dev->v4l2_dev);
 
 	mali_vpu_assert_reset(vpu_dev);
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
index 140b882bcb351..fc4445467fdc6 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -3,15 +3,18 @@
  * Copyright (C) 2026 ARM Limited.
  */
 
+#include <linux/err.h>
 #include <linux/errno.h>
 #include <linux/minmax.h>
 #include <linux/mm.h>
 #include <linux/string.h>
 #include <media/v4l2-common.h>
+#include <media/v4l2-mem2mem.h>
 
 #include "mali-vpu-session.h"
 #include "mali-vpu-dec.h"
 #include "mali-vpu-variant.h"
+#include "mali-vpu-vb2.h"
 
 static int mali_vpu_set_default_port_fmt(struct mali_vpu_port *port,
 					 enum v4l2_buf_type type,
@@ -75,14 +78,46 @@ int mali_vpu_session_init(struct mali_vpu_session *sess)
 {
 	int ret;
 
-	if (sess->role != MALI_VPU_DECODER)
-		return -EINVAL;
+	mutex_init(&sess->vq_lock);
+	mutex_init(&sess->lock);
+
+	if (sess->role != MALI_VPU_DECODER) {
+		ret = -EINVAL;
+		goto err_mutex_destroy;
+	}
 
 	mali_vpu_session_init_dec(sess);
 
 	ret = mali_vpu_set_port_defaults(sess);
 	if (ret)
-		return ret;
+		goto err_mutex_destroy;
+
+	sess->m2m_ctx = v4l2_m2m_ctx_init(sess->vpu_dev->m2m_dev, sess,
+					  mali_vpu_queue_init);
+	if (IS_ERR(sess->m2m_ctx)) {
+		ret = PTR_ERR(sess->m2m_ctx);
+		goto err_mutex_destroy;
+	}
 
 	return 0;
+
+err_mutex_destroy:
+	mutex_destroy(&sess->lock);
+	mutex_destroy(&sess->vq_lock);
+	return ret;
+}
+
+void mali_vpu_session_cleanup(struct mali_vpu_session *sess)
+{
+	mutex_lock(&sess->vq_lock);
+
+	if (sess->m2m_ctx) {
+		v4l2_m2m_ctx_release(sess->m2m_ctx);
+		sess->m2m_ctx = NULL;
+		sess->fh.m2m_ctx = NULL;
+	}
+
+	mutex_unlock(&sess->vq_lock);
+	mutex_destroy(&sess->lock);
+	mutex_destroy(&sess->vq_lock);
 }
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
index a4578a7f67a39..439dfb0c215e5 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
@@ -6,12 +6,15 @@
 #ifndef __MALI_VPU_SESSION_H__
 #define __MALI_VPU_SESSION_H__
 
+#include <linux/mutex.h>
 #include <linux/videodev2.h>
 #include <media/v4l2-fh.h>
 
 #include "mali-vpu-device.h"
 #include "mali-vpu-formats.h"
 
+struct v4l2_m2m_ctx;
+
 /**
  * struct mali_vpu_port - format state of a src/dst queue in a session.
  * @curr_fmt: V4L2 format currently configured for the port
@@ -28,17 +31,28 @@ struct mali_vpu_port {
  * @role: Role of this session.
  * @src_port: Source (OUTPUT) port for this session.
  * @dst_port: Destination (CAPTURE) port for this session.
+ * @vq_lock: Serializes per-session queue operations. Shared by both vb2
+ *           queues. video_device::lock is unset so sessions can run
+ *           independently. Queue ioctls acquire this mutex through the
+ *           V4L2 core. Acquire this mutex before @lock when both are
+ *           needed.
+ * @lock: Protects session state, including formats.
  * @fh: V4L2 file handle for this session.
+ * @m2m_ctx: V4L2 mem2mem context for this session.
  */
 struct mali_vpu_session {
 	struct mali_vpu_dev		*vpu_dev;
 	enum mali_vpu_session_role	role;
 	struct mali_vpu_port		src_port;
 	struct mali_vpu_port		dst_port;
+	struct mutex			vq_lock;	/* Serialise queue ioctls */
+	struct mutex			lock;		/* Protects session state */
 
 	struct v4l2_fh		fh;
+	struct v4l2_m2m_ctx	*m2m_ctx;
 };
 
 int mali_vpu_session_init(struct mali_vpu_session *sess);
+void mali_vpu_session_cleanup(struct mali_vpu_session *sess);
 
 #endif /* __MALI_VPU_SESSION_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
index a5e5ff030eab7..b315c56638369 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
@@ -10,6 +10,7 @@
 #include <media/v4l2-dev.h>
 #include <media/v4l2-fh.h>
 #include <media/v4l2-ioctl.h>
+#include <media/v4l2-mem2mem.h>
 
 #include "mali-vpu-session.h"
 #include "mali-vpu-v4l2.h"
@@ -41,6 +42,8 @@ static int mali_vpu_open(struct file *filp)
 	if (ret)
 		goto err_v4l2_fh_deinit;
 
+	sess->fh.m2m_ctx = sess->m2m_ctx;
+
 	return 0;
 
 err_v4l2_fh_deinit:
@@ -56,6 +59,7 @@ static int mali_vpu_release(struct file *filp)
 	struct mali_vpu_session *sess = container_of(file_to_v4l2_fh(filp),
 						     struct mali_vpu_session, fh);
 
+	mali_vpu_session_cleanup(sess);
 	v4l2_fh_del(&sess->fh, filp);
 	v4l2_fh_exit(&sess->fh);
 	kfree(sess);
@@ -67,6 +71,27 @@ const struct v4l2_file_operations mali_vpu_fops = {
 	.open		= mali_vpu_open,
 	.release	= mali_vpu_release,
 	.unlocked_ioctl = video_ioctl2,
+	.poll		= v4l2_m2m_fop_poll,
+	.mmap		= v4l2_m2m_fop_mmap,
+};
+
+static int mali_vpu_m2m_job_ready(void *priv)
+{
+	/*
+	 * The Mali scheduler/LSID path owns hardware dispatch.
+	 * v4l2-mem2mem is used only for vb2 queue bookkeeping.
+	 */
+	return 0;
+}
+
+static void mali_vpu_m2m_device_run(void *priv)
+{
+	WARN_ON_ONCE(1);
+}
+
+const struct v4l2_m2m_ops mali_vpu_m2m_ops = {
+	.job_ready = mali_vpu_m2m_job_ready,
+	.device_run = mali_vpu_m2m_device_run,
 };
 
 static int mali_vpu_querycap(struct file *filp, void *fh,
@@ -81,5 +106,13 @@ static int mali_vpu_querycap(struct file *filp, void *fh,
 }
 
 const struct v4l2_ioctl_ops mali_vpu_ioctl_ops_dec = {
-	.vidioc_querycap = mali_vpu_querycap,
+	.vidioc_querycap	= mali_vpu_querycap,
+	.vidioc_reqbufs		= v4l2_m2m_ioctl_reqbufs,
+	.vidioc_querybuf	= v4l2_m2m_ioctl_querybuf,
+	.vidioc_create_bufs	= v4l2_m2m_ioctl_create_bufs,
+	.vidioc_prepare_buf	= v4l2_m2m_ioctl_prepare_buf,
+	.vidioc_expbuf		= v4l2_m2m_ioctl_expbuf,
+	.vidioc_qbuf		= v4l2_m2m_ioctl_qbuf,
+	.vidioc_dqbuf		= v4l2_m2m_ioctl_dqbuf,
+	.vidioc_remove_bufs	= v4l2_m2m_ioctl_remove_bufs,
 };
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.h
index c1f095685673d..b677928cbdb79 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.h
@@ -8,8 +8,10 @@
 
 struct v4l2_file_operations;
 struct v4l2_ioctl_ops;
+struct v4l2_m2m_ops;
 
 extern const struct v4l2_file_operations mali_vpu_fops;
+extern const struct v4l2_m2m_ops mali_vpu_m2m_ops;
 extern const struct v4l2_ioctl_ops mali_vpu_ioctl_ops_dec;
 
 #endif /* __MALI_VPU_V4L2_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
new file mode 100644
index 0000000000000..1f44a2d73c97f
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
@@ -0,0 +1,103 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#include <linux/errno.h>
+#include <linux/mutex.h>
+#include <media/v4l2-mem2mem.h>
+#include <media/videobuf2-dma-sg.h>
+
+#include "mali-vpu-buffer.h"
+#include "mali-vpu-session.h"
+#include "mali-vpu-vb2.h"
+
+#define MALI_VPU_MIN_BUFFERS 1
+
+static int mali_vpu_vb2_queue_setup(struct vb2_queue *q,
+				    unsigned int *num_buffers __always_unused,
+				    unsigned int *num_planes,
+				    unsigned int sizes[],
+				    struct device *alloc_devs[] __always_unused)
+{
+	struct mali_vpu_session *sess = vb2_get_drv_priv(q);
+	struct mali_vpu_port *port = V4L2_TYPE_IS_OUTPUT(q->type) ?
+					&sess->src_port :
+					&sess->dst_port;
+	struct v4l2_pix_format_mplane *pix_mp = &port->curr_fmt.fmt.pix_mp;
+	u32 i;
+
+	lockdep_assert_held(&sess->vq_lock);
+	guard(mutex)(&sess->lock);
+
+	if (!pix_mp->num_planes || pix_mp->num_planes > MALI_VPU_BUFFER_MAX_PLANES)
+		return -EINVAL;
+
+	for (i = 0; i < pix_mp->num_planes; i++) {
+		if (!pix_mp->plane_fmt[i].sizeimage)
+			return -EINVAL;
+	}
+
+	if (*num_planes) {
+		if (*num_planes != pix_mp->num_planes)
+			return -EINVAL;
+
+		for (i = 0; i < pix_mp->num_planes; i++) {
+			if (sizes[i] < pix_mp->plane_fmt[i].sizeimage)
+				return -EINVAL;
+		}
+	} else {
+		*num_planes = pix_mp->num_planes;
+		for (i = 0; i < pix_mp->num_planes; i++)
+			sizes[i] = pix_mp->plane_fmt[i].sizeimage;
+	}
+
+	return 0;
+}
+
+static void mali_vpu_vb2_buffer_queue(struct vb2_buffer *vb2_buf)
+{
+	struct mali_vpu_session *sess = vb2_get_drv_priv(vb2_buf->vb2_queue);
+	struct vb2_v4l2_buffer *v4l2_buf = to_vb2_v4l2_buffer(vb2_buf);
+
+	v4l2_m2m_buf_queue(sess->m2m_ctx, v4l2_buf);
+}
+
+static const struct vb2_ops mali_vpu_vb2_ops = {
+	.queue_setup		= mali_vpu_vb2_queue_setup,
+	.buf_out_validate	= mali_vpu_vb2_buffer_out_validate,
+	.buf_init		= mali_vpu_vb2_buffer_init,
+	.buf_prepare		= mali_vpu_vb2_buffer_prepare,
+	.buf_queue		= mali_vpu_vb2_buffer_queue,
+};
+
+static void mali_vpu_queue_init_type(struct mali_vpu_session *sess,
+				     struct vb2_queue *vq,
+				     enum v4l2_buf_type type)
+{
+	vq->type = type;
+	vq->io_modes = VB2_MMAP | VB2_DMABUF;
+	vq->dev = sess->vpu_dev->dev;
+	vq->lock = &sess->vq_lock;
+	vq->ops = &mali_vpu_vb2_ops;
+	vq->mem_ops = &vb2_dma_sg_memops;
+	vq->drv_priv = sess;
+	vq->buf_struct_size = sizeof(struct mali_vpu_buffer);
+	vq->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_COPY;
+	vq->min_queued_buffers = MALI_VPU_MIN_BUFFERS;
+}
+
+int mali_vpu_queue_init(void *priv, struct vb2_queue *src_vq,
+			struct vb2_queue *dst_vq)
+{
+	struct mali_vpu_session *sess = priv;
+	int ret;
+
+	mali_vpu_queue_init_type(sess, src_vq, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);
+	ret = vb2_queue_init(src_vq);
+	if (ret)
+		return ret;
+
+	mali_vpu_queue_init_type(sess, dst_vq, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+	return vb2_queue_init(dst_vq);
+}
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.h
new file mode 100644
index 0000000000000..4aa80d2136c2f
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#ifndef __MALI_VPU_VB2_H__
+#define __MALI_VPU_VB2_H__
+
+struct vb2_queue;
+
+int mali_vpu_queue_init(void *priv, struct vb2_queue *src_vq, struct vb2_queue *dst_vq);
+
+#endif /* __MALI_VPU_VB2_H__ */
-- 
2.43.0

