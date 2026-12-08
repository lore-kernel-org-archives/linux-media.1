Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752703;
	b=4Xv0tpAZ/k8vnWHeIgp4TJd19+0rE0repJigwLYqppCLASdRhWxWf4jC2XBSLfpG3RTm
	 Z4FMWKJcvEdf4wqnfHAQi0RU8EbFGTJ0Xm3Jr5U2c4/H0ZIIDpb3A8bpB/vYvIvHh76jP
	 h5yJJ48/Ba4IaAeE6InOO6LXu3czTiMlJp93lzO1cGqofRASt2Igxnpx6Bx+wMf97TJsv
	 yLng0yoHTye35sd9Dis+/bxke1y/FRyj/tDjp6urUkXRfrj5QqKbZCWExsXPELvpFhNAN
	 PxBztMFrQWHho5V8+cdEQE0/QMo4xXDOdLXDxewIhl+iyYJaWhXD/h3dGmSa7tqdFtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752703;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qDSHARRRUYirVYCOiwoAqXF1LgO9pnwyfEuzvPck4DE=;
	b=IhR470SPbSVqcI0J+KeGrAc8sen/+49eeJejQh2oPGADkr0lUi3rM9EvCAB/8lx7WIFk
	 LwYrSQQJrkvr8L0lbb2XGj1Ncn81N2K3nFg81FhOpO7TnUGD3CGnh+tgQrzuyrjvTqEq7
	 KeAnLvCEjzHlyqSnFMNAdyh7bbqcfU3jc8lHoTsPpAg6lpH31zvJiVqMebJQZmOaXSfOa
	 1S+JnheaCnq1GYjqCbMPIcsDzrSdu7RqEjyX8UixAX90B17SwsomLXqPmgkISPO2lOk6p
	 NYJJg3Q0GIXRn0yO/ZsYYz9sRT1XZXIkCrVM9zpVs+hiof276lDn8lc1Y7b92MtpHsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Nvwa6Cv4;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 455F3606A6B0;
	Tue,  8 Dec 2026 17:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455F3606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Nvwa6Cv4
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F1B2D1476;
	Tue,  8 Dec 2026 09:58:19 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0487F3F86F;
	Tue,  8 Dec 2026 09:58:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752702; bh=mwuXYVtQTfde4w6MN3usEFmrMkn0YM8Ez+hJ1a8AUug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Nvwa6Cv4O6bwNu+Npo/HQOnnwujue9thbzgGPssnBiW6snIVxQp6YGvi1klBc2N1z
	 G6z2Ims3pydD5qiyd1ERuwInXtv/45Bz90O7E6tEEoi4Q/O2xV2qlOdICgfI5BcoWy
	 OMmYtinu9NrziVhuTZ1i0a+32kcqLg02s8Dmnzjs=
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
Subject: [PATCH v2 07/27] media: mali-vpu: implement TRY_FMT and S_FMT ioctls
Date: Tue,  8 Dec 2026 17:57:20 +0000
Message-ID: <20261208175752.2626037-8-charvi.mehta@arm.com>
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

Implement format negotiation for the decoder OUTPUT and CAPTURE queues.
Share format lookup and buffer layout calculation with session setup.
Fall back to the current port's format descriptor for an unknown FourCC
and continue validating the requested dimensions.

Use firmware-parsed CAPTURE dimensions once available. Reset that state
when setting the OUTPUT format, and reject OUTPUT S_FMT while either
queue has allocated buffers because it can also change CAPTURE geometry.

Return OUTPUT colorimetry in CAPTURE TRY_FMT and S_FMT, and update the
stored CAPTURE colorimetry when setting the OUTPUT format.

Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
---
 drivers/media/platform/arm/mali-vpu/Makefile  |   3 +-
 .../platform/arm/mali-vpu/mali-vpu-formats.c  |  72 +++++++++
 .../platform/arm/mali-vpu/mali-vpu-formats.h  |  10 ++
 .../platform/arm/mali-vpu/mali-vpu-session.c  |  25 +--
 .../platform/arm/mali-vpu/mali-vpu-session.h  |   8 +-
 .../platform/arm/mali-vpu/mali-vpu-v4l2.c     | 151 +++++++++++++++---
 .../platform/arm/mali-vpu/mali-vpu-variant.h  |   4 +-
 7 files changed, 227 insertions(+), 46 deletions(-)
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c

diff --git a/drivers/media/platform/arm/mali-vpu/Makefile b/drivers/media/platform/arm/mali-vpu/Makefile
index 8d43f0eefe70a..37e3764ba6826 100644
--- a/drivers/media/platform/arm/mali-vpu/Makefile
+++ b/drivers/media/platform/arm/mali-vpu/Makefile
@@ -6,6 +6,7 @@ mali-vpu-objs := mali-vpu-probe.o \
 		mali-vpu-session.o \
 		mali-vpu-dec.o \
 		mali-vpu-buffer.o \
-		mali-vpu-vb2.o
+		mali-vpu-vb2.o \
+		mali-vpu-formats.o
 
 obj-$(CONFIG_VIDEO_MALI_VPU) += mali-vpu.o
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c
new file mode 100644
index 0000000000000..d20a8768c00d4
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c
@@ -0,0 +1,72 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#include <linux/minmax.h>
+#include <linux/mm.h>
+#include <linux/string.h>
+#include <media/v4l2-common.h>
+
+#include "mali-vpu-formats.h"
+#include "mali-vpu-session.h"
+
+const struct mali_vpu_format_desc *
+mali_vpu_find_format(struct mali_vpu_session *sess, u32 pixfmt,
+		     enum v4l2_buf_type type)
+{
+	const struct mali_vpu_format_list *fmt_list;
+	u32 i;
+
+	switch (type) {
+	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
+		fmt_list = sess->src_port.supported_fmts;
+		break;
+	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
+		fmt_list = sess->dst_port.supported_fmts;
+		break;
+	default:
+		return NULL;
+	}
+
+	for (i = 0; i < fmt_list->num_fmts; i++) {
+		if (fmt_list->fmts[i].fourcc == pixfmt)
+			return &fmt_list->fmts[i];
+	}
+
+	return NULL;
+}
+
+int mali_vpu_fill_pixmp_fmt(const struct mali_vpu_format_desc *fmt,
+			    u32 width, u32 height,
+			    struct v4l2_pix_format_mplane *pix_mp)
+{
+	int ret;
+
+	memset(pix_mp->reserved, 0, sizeof(pix_mp->reserved));
+	memset(pix_mp->plane_fmt, 0, sizeof(pix_mp->plane_fmt));
+	pix_mp->flags = 0;
+
+	if (fmt->flags & V4L2_FMT_FLAG_COMPRESSED) {
+		pix_mp->width = width;
+		pix_mp->height = height;
+		pix_mp->pixelformat = fmt->fourcc;
+		pix_mp->num_planes = 1;
+		pix_mp->plane_fmt[0].bytesperline = 0;
+
+		/*
+		 * Use one byte per pixel as the default compressed sizeimage,
+		 * with a minimum of one page, aligned to a page boundary.
+		 */
+		pix_mp->plane_fmt[0].sizeimage =
+					PAGE_ALIGN(max_t(u32, PAGE_SIZE,
+							 width * height));
+
+	} else {
+		ret = v4l2_fill_pixfmt_mp(pix_mp, fmt->fourcc, width, height);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h
index 13031809fdb4d..5703142b93b46 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h
@@ -7,6 +7,9 @@
 #define __MALI_VPU_FORMATS_H__
 
 #include <linux/types.h>
+#include <linux/videodev2.h>
+
+struct mali_vpu_session;
 
 enum mali_vpu_codec_fmt {
 	MALI_VPU_FORMAT_CODEC_H264,
@@ -24,4 +27,11 @@ struct mali_vpu_format_list {
 	u32 num_fmts;
 };
 
+const struct mali_vpu_format_desc *mali_vpu_find_format(struct mali_vpu_session *sess,
+							u32 pixfmt,
+							enum v4l2_buf_type type);
+int mali_vpu_fill_pixmp_fmt(const struct mali_vpu_format_desc *fmt,
+			    u32 width, u32 height,
+			    struct v4l2_pix_format_mplane *pix_mp);
+
 #endif /* __MALI_VPU_FORMATS_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
index fc4445467fdc6..1880c6f2d6f78 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -5,14 +5,12 @@
 
 #include <linux/err.h>
 #include <linux/errno.h>
-#include <linux/minmax.h>
-#include <linux/mm.h>
 #include <linux/string.h>
-#include <media/v4l2-common.h>
 #include <media/v4l2-mem2mem.h>
 
 #include "mali-vpu-session.h"
 #include "mali-vpu-dec.h"
+#include "mali-vpu-formats.h"
 #include "mali-vpu-variant.h"
 #include "mali-vpu-vb2.h"
 
@@ -33,23 +31,9 @@ static int mali_vpu_set_default_port_fmt(struct mali_vpu_port *port,
 	memset(&port->curr_fmt, 0, sizeof(port->curr_fmt));
 	port->curr_fmt.type = type;
 
-	if (fmt_default->flags & V4L2_FMT_FLAG_COMPRESSED) {
-		pix_mp->pixelformat = fmt_default->fourcc;
-		pix_mp->num_planes = 1;
-		pix_mp->width = width;
-		pix_mp->height = height;
-		pix_mp->plane_fmt[0].bytesperline = 0;
-
-		/*
-		 * Use one byte per pixel as the default compressed sizeimage,
-		 * with a minimum of one page, aligned to a page boundary.
-		 */
-		pix_mp->plane_fmt[0].sizeimage = PAGE_ALIGN(max_t(u32, PAGE_SIZE, width * height));
-	} else {
-		ret = v4l2_fill_pixfmt_mp(pix_mp, fmt_default->fourcc, width, height);
-		if (ret)
-			return ret;
-	}
+	ret = mali_vpu_fill_pixmp_fmt(fmt_default, width, height, pix_mp);
+	if (ret)
+		return ret;
 
 	pix_mp->field = V4L2_FIELD_NONE;
 
@@ -80,6 +64,7 @@ int mali_vpu_session_init(struct mali_vpu_session *sess)
 
 	mutex_init(&sess->vq_lock);
 	mutex_init(&sess->lock);
+	sess->capture_dims_parsed = false;
 
 	if (sess->role != MALI_VPU_DECODER) {
 		ret = -EINVAL;
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
index 2cd9c9326585a..b7bf7bf7928bf 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
@@ -31,13 +31,14 @@ struct mali_vpu_port {
  * @role: Role of this session.
  * @src_port: Source (OUTPUT) port for this session.
  * @dst_port: Destination (CAPTURE) port for this session.
+ * @capture_dims_parsed: Firmware has supplied the parsed CAPTURE dimensions.
  * @vq_lock: Serializes per-session queue operations. Shared by both vb2
  *           queues. video_device::lock is unset so sessions can run
  *           independently. Queue ioctls acquire this mutex through the
- *           V4L2 core. Acquire this mutex before @lock when both are
- *           needed.
+ *           V4L2 core. S_FMT acquires it explicitly. Acquire this mutex
+ *           before @lock when both are needed.
  * @lock: Protects session state, including formats.
- *        G_FMT acquires it explicitly.
+ *        G_FMT and TRY_FMT acquire it explicitly.
  * @fh: V4L2 file handle for this session.
  * @m2m_ctx: V4L2 mem2mem context for this session.
  */
@@ -46,6 +47,7 @@ struct mali_vpu_session {
 	enum mali_vpu_session_role	role;
 	struct mali_vpu_port		src_port;
 	struct mali_vpu_port		dst_port;
+	bool				capture_dims_parsed;
 	struct mutex			vq_lock;	/* Serialise queue ioctls */
 	struct mutex			lock;		/* Protects session state */
 
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
index fff975381d45d..5cc44890c9528 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/slab.h>
 #include <linux/string.h>
+#include <media/v4l2-common.h>
 #include <media/v4l2-dev.h>
 #include <media/v4l2-fh.h>
 #include <media/v4l2-ioctl.h>
@@ -168,32 +169,138 @@ static int mali_vpu_g_fmt(struct file *filp, void *fh, struct v4l2_format *fmt)
 	return ret;
 }
 
-static const struct mali_vpu_format_desc *mali_vpu_find_format(struct mali_vpu_session *sess,
-							       u32 pixfmt, u32 type)
+static void mali_vpu_copy_colorimetry(struct v4l2_pix_format_mplane *dst,
+				      const struct v4l2_pix_format_mplane *src)
 {
-	const struct mali_vpu_format_desc *fmt_list;
-	u32 num_fmts;
-	u32 i;
+	dst->colorspace   = src->colorspace;
+	dst->ycbcr_enc	  = src->ycbcr_enc;
+	dst->quantization = src->quantization;
+	dst->xfer_func	  = src->xfer_func;
+}
 
-	switch (type) {
-	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
-		fmt_list = sess->src_port.supported_fmts->fmts;
-		num_fmts = sess->src_port.supported_fmts->num_fmts;
-		break;
-	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
-		fmt_list = sess->dst_port.supported_fmts->fmts;
-		num_fmts = sess->dst_port.supported_fmts->num_fmts;
-		break;
-	default:
-		return NULL;
+static int mali_vpu_try_format_common(struct mali_vpu_session *sess, struct v4l2_format *fmt)
+{
+	const struct mali_vpu_framesize_caps *fmsz = &sess->vpu_dev->variant->frmsz_caps;
+	struct v4l2_pix_format_mplane *pix_mp = &fmt->fmt.pix_mp;
+	const struct mali_vpu_format_desc *vpu_fmt;
+	const struct v4l2_format *port_fmt;
+	u32 w, h;
+	int ret = 0;
+
+	vpu_fmt = mali_vpu_find_format(sess, pix_mp->pixelformat, fmt->type);
+	if (!vpu_fmt) {
+		port_fmt = mali_vpu_get_current_port_fmt(sess, fmt->type);
+		if (!port_fmt)
+			return -EINVAL;
+
+		vpu_fmt = mali_vpu_find_format(sess,
+					       port_fmt->fmt.pix_mp.pixelformat,
+					       fmt->type);
+		if (!vpu_fmt)
+			return -EINVAL;
+	}
+
+	/* Requested format found, validate other fields */
+	w = pix_mp->width;
+	h = pix_mp->height;
+
+	v4l2_apply_frmsize_constraints(&w, &h, &fmsz->stepwise);
+
+	/* Firmware parameters determine CAPTURE geometry once available. */
+	if (sess->role == MALI_VPU_DECODER &&
+	    fmt->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
+	    sess->capture_dims_parsed) {
+		port_fmt = &sess->dst_port.curr_fmt;
+		w = port_fmt->fmt.pix_mp.width;
+		h = port_fmt->fmt.pix_mp.height;
+	}
+
+	ret = mali_vpu_fill_pixmp_fmt(vpu_fmt, w, h, pix_mp);
+	if (ret)
+		return ret;
+
+	/* The bitstream determines the decoder's CAPTURE field layout. */
+	pix_mp->field = V4L2_FIELD_NONE;
+	if (sess->role == MALI_VPU_DECODER && V4L2_TYPE_IS_CAPTURE(fmt->type))
+		pix_mp->field = sess->dst_port.curr_fmt.fmt.pix_mp.field;
+
+	if (V4L2_TYPE_IS_CAPTURE(fmt->type))
+		mali_vpu_copy_colorimetry(pix_mp,
+					  &sess->src_port.curr_fmt.fmt.pix_mp);
+
+	return 0;
+}
+
+static int mali_vpu_try_fmt(struct file *filp, void *fh, struct v4l2_format *fmt)
+{
+	struct mali_vpu_session *sess = mali_vpu_get_session(filp);
+	int ret;
+
+	mutex_lock(&sess->lock);
+
+	ret = mali_vpu_try_format_common(sess, fmt);
+
+	mutex_unlock(&sess->lock);
+	return ret;
+}
+
+static int mali_vpu_s_fmt(struct file *filp, void *fh, struct v4l2_format *fmt)
+{
+	struct mali_vpu_session *sess = mali_vpu_get_session(filp);
+	struct vb2_queue *vq;
+	struct v4l2_pix_format_mplane *src_pixmp = &sess->src_port.curr_fmt.fmt.pix_mp;
+	struct v4l2_pix_format_mplane *dst_pixmp = &sess->dst_port.curr_fmt.fmt.pix_mp;
+	int ret = 0;
+
+	mutex_lock(&sess->vq_lock);
+	mutex_lock(&sess->lock);
+
+	vq = v4l2_m2m_get_vq(sess->m2m_ctx, fmt->type);
+
+	/* Changing the OUTPUT format can also change the CAPTURE format. */
+	if (vb2_is_busy(vq) ||
+	    (V4L2_TYPE_IS_OUTPUT(fmt->type) &&
+	     vb2_is_busy(v4l2_m2m_get_dst_vq(sess->m2m_ctx)))) {
+		ret = -EBUSY;
+		goto mutex_unlock_return;
 	}
 
-	for (i = 0; i < num_fmts; i++) {
-		if (fmt_list[i].fourcc == pixfmt)
-			return &fmt_list[i];
+	ret = mali_vpu_try_format_common(sess, fmt);
+	if (ret)
+		goto mutex_unlock_return;
+
+	/* OUTPUT provides initial CAPTURE geometry */
+	if (V4L2_TYPE_IS_OUTPUT(fmt->type)) {
+		const struct mali_vpu_format_desc *cap_fmt;
+		struct v4l2_pix_format_mplane *cap;
+		struct v4l2_pix_format_mplane *fmt_mp = &fmt->fmt.pix_mp;
+
+		cap = &sess->dst_port.curr_fmt.fmt.pix_mp;
+		cap_fmt = mali_vpu_find_format(sess, cap->pixelformat,
+					       V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		if (!cap_fmt) {
+			ret = -EINVAL;
+			goto mutex_unlock_return;
+		}
+
+		ret = mali_vpu_fill_pixmp_fmt(cap_fmt, fmt_mp->width, fmt_mp->height, cap);
+		if (ret)
+			goto mutex_unlock_return;
+		cap->field = V4L2_FIELD_NONE;
+	}
+
+	if (V4L2_TYPE_IS_OUTPUT(fmt->type)) {
+		sess->src_port.curr_fmt = *fmt;
+		sess->capture_dims_parsed = false;
+		mali_vpu_copy_colorimetry(dst_pixmp, src_pixmp);
+	} else {
+		sess->dst_port.curr_fmt = *fmt;
 	}
 
-	return NULL;
+mutex_unlock_return:
+	mutex_unlock(&sess->lock);
+	mutex_unlock(&sess->vq_lock);
+	return ret;
 }
 
 static int mali_vpu_validate_format(struct mali_vpu_session *sess, u32 pixfmt)
@@ -236,6 +343,10 @@ const struct v4l2_ioctl_ops mali_vpu_ioctl_ops_dec = {
 	.vidioc_enum_fmt_vid_cap	= mali_vpu_enum_fmt,
 	.vidioc_g_fmt_vid_out_mplane	= mali_vpu_g_fmt,
 	.vidioc_g_fmt_vid_cap_mplane	= mali_vpu_g_fmt,
+	.vidioc_s_fmt_vid_out_mplane	= mali_vpu_s_fmt,
+	.vidioc_s_fmt_vid_cap_mplane	= mali_vpu_s_fmt,
+	.vidioc_try_fmt_vid_out_mplane	= mali_vpu_try_fmt,
+	.vidioc_try_fmt_vid_cap_mplane	= mali_vpu_try_fmt,
 	.vidioc_reqbufs			= v4l2_m2m_ioctl_reqbufs,
 	.vidioc_querybuf		= v4l2_m2m_ioctl_querybuf,
 	.vidioc_create_bufs		= v4l2_m2m_ioctl_create_bufs,
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-variant.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-variant.h
index a5c4eb0019e6e..a3b19996c69cb 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-variant.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-variant.h
@@ -14,8 +14,8 @@
 /**
  * struct mali_vpu_framesize_caps - Variant-specific frame size capability.
  * @stepwise: Stepwise frame size limits and increments supported by the hardware.
- * @width_default: Default width used when userspace does not request one.
- * @height_default: Default height used when userspace does not request one.
+ * @width_default: Default width for session initialisation.
+ * @height_default: Default height for session initialisation.
  */
 struct mali_vpu_framesize_caps {
 	struct v4l2_frmsize_stepwise stepwise;
-- 
2.43.0

