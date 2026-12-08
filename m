Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752705;
	b=wj6WqdTcQAPsH8xNo8IOMWXckJIlB7C73wI3VncPwWVa16YoQhyJKe6CvAJ2BX5C5jTy
	 Do5xYdgN/wMBbOOWHeJzI/6Ny1wqfJeONuxBzKHDQ6birZVUAxIe3OZer55D9drAcEYja
	 AYiNDd4qUHAKPehRPdT0sO5yyL+NmshjOheyFxcWA737y0TOB6sje4p6dErS8HVSDbIkS
	 7ZWDlNmb3ptf2+JIEnjtEI0wGTIIjXDo5XZDrl7SkIQ8URkhAOhUT9M//Ak63S2GuwN2N
	 pPjSTOQRhik/T05WSAIcW5BkanYgxiBYw6rn4aHo9sGpWsrUCTRszLD7rl1Tbbm7X0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752705;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fkL55sMQ4+JjoWpDgklLmtsb9sDTP7owkzUEtvU9eH8=;
	b=oIUMGFY7obG+Vo3DUkHaWal++YfwWH9095P11Lz4oT3lO+jkwLVp4AkKqg1Oo46Hw/55
	 O9TTG+FxxYHA/sKvbYbIhaycAuU6YvXJ7f0IOtW8n+vBx4EDq5+ZBAFdtInnsW1xHJqbZ
	 eWDPdhVmM+p8KIUPOfy9KSG1eYnEkEvljnEKBKvCwz/tB6MK4L2tqgjcUhaABmwNwox3S
	 6mvUawpGCks859ERpKFAkhVrCogQZ4k+rgS7mqiDP7AJpRXIl6RryWej3ArBdkfLacKGF
	 XsAG3pCGQ5FF66aFuaoHqSBIcjpmdoc0XwASUU2mKqjDngDpCqMQzDvOzDkzy1Jr1DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="V/UJTuav";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52982606A6BF;
	Tue,  8 Dec 2026 17:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52982606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=V/UJTuav
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 023C41477;
	Tue,  8 Dec 2026 09:58:22 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 08D0A3F86F;
	Tue,  8 Dec 2026 09:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752704; bh=PAiN9RNudcIDEVBiftVQvOayRt08X1tX+nNz+v9yWSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=V/UJTuavZEsUurnTcMc0emeUXLRHllvDwYLs8M936g4exl9fRa8cbKeqi3RgicFr8
	 u6dumDkG2/RqjoIeB+G9QzK31uauT0B6/qVggZGs9mDxr5DQKUwe/03UNDbcejlH4j
	 gEkQF7IKTUnY6StmofBIwp5FT4nIwJ0j5AE8OEBE=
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
Subject: [PATCH v2 08/27] media: mali-vpu: register decoder minimum-buffer control
Date: Tue,  8 Dec 2026 17:57:21 +0000
Message-ID: <20261208175752.2626037-9-charvi.mehta@arm.com>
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

Register a V4L2 control handler for each decoder session and attach it to
the session file handle. Expose V4L2_CID_MIN_BUFFERS_FOR_CAPTURE as a
read-only volatile control backed by the session's minimum buffer count.

Serialize control access with the session mutex and allow userspace
to subscribe to control events.

Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
---
 drivers/media/platform/arm/mali-vpu/Makefile  |  3 +-
 .../platform/arm/mali-vpu/mali-vpu-controls.c | 67 +++++++++++++++++++
 .../platform/arm/mali-vpu/mali-vpu-controls.h | 14 ++++
 .../platform/arm/mali-vpu/mali-vpu-dec.c      |  2 +
 .../platform/arm/mali-vpu/mali-vpu-session.c  | 13 ++++
 .../platform/arm/mali-vpu/mali-vpu-session.h  |  8 +++
 .../platform/arm/mali-vpu/mali-vpu-v4l2.c     | 19 ++++++
 7 files changed, 125 insertions(+), 1 deletion(-)
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-controls.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-controls.h

diff --git a/drivers/media/platform/arm/mali-vpu/Makefile b/drivers/media/platform/arm/mali-vpu/Makefile
index 37e3764ba6826..3d61648df2ffa 100644
--- a/drivers/media/platform/arm/mali-vpu/Makefile
+++ b/drivers/media/platform/arm/mali-vpu/Makefile
@@ -7,6 +7,7 @@ mali-vpu-objs := mali-vpu-probe.o \
 		mali-vpu-dec.o \
 		mali-vpu-buffer.o \
 		mali-vpu-vb2.o \
-		mali-vpu-formats.o
+		mali-vpu-formats.o \
+		mali-vpu-controls.o
 
 obj-$(CONFIG_VIDEO_MALI_VPU) += mali-vpu.o
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-controls.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-controls.c
new file mode 100644
index 0000000000000..4aaa6b523c27b
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-controls.c
@@ -0,0 +1,67 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#include <linux/errno.h>
+#include <media/v4l2-ctrls.h>
+
+#include "mali-vpu-controls.h"
+#include "mali-vpu-session.h"
+
+static int mali_vpu_get_volatile_ctrl(struct v4l2_ctrl *ctrl)
+{
+	struct mali_vpu_session *sess = container_of(ctrl->handler,
+						     struct mali_vpu_session,
+						     ctrl_handler);
+
+	switch (ctrl->id) {
+	case V4L2_CID_MIN_BUFFERS_FOR_CAPTURE:
+		if (sess->role != MALI_VPU_DECODER)
+			return -EINVAL;
+		ctrl->val = sess->min_buffers_required;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static const struct v4l2_ctrl_ops mali_vpu_ctrl_ops = {
+	.g_volatile_ctrl = mali_vpu_get_volatile_ctrl,
+};
+
+int mali_vpu_ctrls_init(struct mali_vpu_session *sess)
+{
+	struct v4l2_ctrl *ctrl;
+	int ret;
+
+	if (sess->role != MALI_VPU_DECODER)
+		return -EINVAL;
+
+	ret = v4l2_ctrl_handler_init(&sess->ctrl_handler, 1);
+	if (ret)
+		return ret;
+
+	sess->ctrl_handler.lock = &sess->lock;
+
+	ctrl = v4l2_ctrl_new_std(&sess->ctrl_handler, &mali_vpu_ctrl_ops,
+				 V4L2_CID_MIN_BUFFERS_FOR_CAPTURE, 1, 32, 1, 1);
+	if (!ctrl || sess->ctrl_handler.error) {
+		ret = sess->ctrl_handler.error ? sess->ctrl_handler.error : -EINVAL;
+		v4l2_ctrl_handler_free(&sess->ctrl_handler);
+		return ret;
+	}
+
+	ctrl->flags |= V4L2_CTRL_FLAG_VOLATILE | V4L2_CTRL_FLAG_READ_ONLY;
+	sess->fh.ctrl_handler = &sess->ctrl_handler;
+
+	return 0;
+}
+
+void mali_vpu_ctrls_cleanup(struct mali_vpu_session *sess)
+{
+	v4l2_ctrl_handler_free(&sess->ctrl_handler);
+	sess->fh.ctrl_handler = NULL;
+}
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-controls.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-controls.h
new file mode 100644
index 0000000000000..14f2b5f269300
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-controls.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#ifndef __MALI_VPU_CONTROLS_H__
+#define __MALI_VPU_CONTROLS_H__
+
+struct mali_vpu_session;
+
+int mali_vpu_ctrls_init(struct mali_vpu_session *sess);
+void mali_vpu_ctrls_cleanup(struct mali_vpu_session *sess);
+
+#endif /* __MALI_VPU_CONTROLS_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
index d7eb04776c8d5..75f7372933653 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
@@ -13,4 +13,6 @@ void mali_vpu_session_init_dec(struct mali_vpu_session *sess)
 
 	sess->src_port.supported_fmts = &variant_fmts->dec_src_fmts;
 	sess->dst_port.supported_fmts = &variant_fmts->dec_dst_fmts;
+
+	sess->min_buffers_required = 3;	/* For CAPTURE/dst queue */
 }
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
index 1880c6f2d6f78..c5bf6b048efc2 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -3,12 +3,14 @@
  * Copyright (C) 2026 ARM Limited.
  */
 
+#include <linux/device.h>
 #include <linux/err.h>
 #include <linux/errno.h>
 #include <linux/string.h>
 #include <media/v4l2-mem2mem.h>
 
 #include "mali-vpu-session.h"
+#include "mali-vpu-controls.h"
 #include "mali-vpu-dec.h"
 #include "mali-vpu-formats.h"
 #include "mali-vpu-variant.h"
@@ -84,8 +86,17 @@ int mali_vpu_session_init(struct mali_vpu_session *sess)
 		goto err_mutex_destroy;
 	}
 
+	ret = mali_vpu_ctrls_init(sess);
+	if (ret) {
+		dev_err(sess->vpu_dev->dev, "failed to initialise controls: %d\n", ret);
+		goto err_m2m_ctx_release;
+	}
+
 	return 0;
 
+err_m2m_ctx_release:
+	v4l2_m2m_ctx_release(sess->m2m_ctx);
+
 err_mutex_destroy:
 	mutex_destroy(&sess->lock);
 	mutex_destroy(&sess->vq_lock);
@@ -103,6 +114,8 @@ void mali_vpu_session_cleanup(struct mali_vpu_session *sess)
 	}
 
 	mutex_unlock(&sess->vq_lock);
+
+	mali_vpu_ctrls_cleanup(sess);
 	mutex_destroy(&sess->lock);
 	mutex_destroy(&sess->vq_lock);
 }
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
index b7bf7bf7928bf..d82ed831aa26d 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
@@ -8,6 +8,7 @@
 
 #include <linux/mutex.h>
 #include <linux/videodev2.h>
+#include <media/v4l2-ctrls.h>
 #include <media/v4l2-fh.h>
 
 #include "mali-vpu-device.h"
@@ -39,6 +40,10 @@ struct mali_vpu_port {
  *           before @lock when both are needed.
  * @lock: Protects session state, including formats.
  *        G_FMT and TRY_FMT acquire it explicitly.
+ *        The control handler shares this mutex.
+ * @min_buffers_required: Latest CAPTURE buffer minimum, protected by
+ *                        @lock.
+ * @ctrl_handler: V4L2 control handler bound to this session.
  * @fh: V4L2 file handle for this session.
  * @m2m_ctx: V4L2 mem2mem context for this session.
  */
@@ -50,6 +55,9 @@ struct mali_vpu_session {
 	bool				capture_dims_parsed;
 	struct mutex			vq_lock;	/* Serialise queue ioctls */
 	struct mutex			lock;		/* Protects session state */
+	u32				min_buffers_required;
+
+	struct v4l2_ctrl_handler	ctrl_handler;
 
 	struct v4l2_fh		fh;
 	struct v4l2_m2m_ctx	*m2m_ctx;
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
index 5cc44890c9528..2f3f39c500218 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
@@ -8,7 +8,9 @@
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <media/v4l2-common.h>
+#include <media/v4l2-ctrls.h>
 #include <media/v4l2-dev.h>
+#include <media/v4l2-event.h>
 #include <media/v4l2-fh.h>
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-mem2mem.h>
@@ -337,6 +339,21 @@ static int mali_vpu_enum_framesizes(struct file *filp, void *fh,
 	return 0;
 }
 
+static int mali_vpu_subscribe_event(struct v4l2_fh *fh, const struct v4l2_event_subscription *sub)
+{
+	switch (sub->type) {
+	case V4L2_EVENT_CTRL:
+		return v4l2_ctrl_subscribe_event(fh, sub);
+	case V4L2_EVENT_EOS:
+		return v4l2_event_subscribe(fh, sub, 2, NULL);
+	case V4L2_EVENT_SOURCE_CHANGE:
+		return v4l2_event_subscribe(fh, sub, 2, NULL);
+
+	default:
+		return -EINVAL;
+	}
+}
+
 const struct v4l2_ioctl_ops mali_vpu_ioctl_ops_dec = {
 	.vidioc_querycap		= mali_vpu_querycap,
 	.vidioc_enum_fmt_vid_out	= mali_vpu_enum_fmt,
@@ -356,4 +373,6 @@ const struct v4l2_ioctl_ops mali_vpu_ioctl_ops_dec = {
 	.vidioc_dqbuf			= v4l2_m2m_ioctl_dqbuf,
 	.vidioc_remove_bufs		= v4l2_m2m_ioctl_remove_bufs,
 	.vidioc_enum_framesizes		= mali_vpu_enum_framesizes,
+	.vidioc_subscribe_event		= mali_vpu_subscribe_event,
+	.vidioc_unsubscribe_event	= v4l2_event_unsubscribe,
 };
-- 
2.43.0

