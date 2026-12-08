Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752697;
	b=IZogyYmmoT06myS2I7l7V8lRMrx1RzujAXHmIvCsuRIO1ZiC7Ha+LZrCeOb7T0AttL2C
	 WdiF8lKQV6tDC7gOa1eY+XDOz8llGlsKtKEV/cM3ikEXu0Ldd2d70ZKC4f82pfgZnyVky
	 +gGjJ12ZnPccUx1RvNnMMufRBz3l45oltZPujm910F7by0dwtTYFOt9CYylu4YWIuhu3g
	 IhMZnsIqdjZ0bYkbpSpQFH9w0RS2JffVoYw4xPD6BOVXAUl9DTWBtd0qWsFjwnh3x4jXu
	 NlLUrB4W3S6YNTAVccylMThQ+Sp+ND/jP67dt6pt24PAhuZk+tMgNbz0gsNz/0UQKdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752697;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YMMe+hI913AMIISUQKvYVU21MwDyyNnLVcp8QZgNLOs=;
	b=YCcf1vHtrXmuxQpjXhIdQBJMfkdJW30vZZmWWDiG3BgAaoBESp5qpzz7RqtJCqtxSshH
	 K+7PySCvl0HS9DQ6OMvkdkjTdoRwYvKNTYvXZ7v7joVOFVjgryHmFmyLVyD2PUvUjfL/u
	 K0bWjdz2O/wat0eII+iHyKv/qHX+7AtO4xYzsTSjmHY8W0upOfSs0FU95SfwXKyF8S1ub
	 NpRyJ0OzW4z+QzdzTpVZ7moTZU7WwCsOnIFUEMjBqNeGaPGIxRYP6qPTRPzzRPJzpxW/v
	 jjNE7zvCXAcseMH0+NjtcQ1ksXbtWV3wf2yUuNDu2ieCoQdCtqmiLKkMOefss9Sjqhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nR5Vi9eb;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3FDA3606A33F;
	Tue,  8 Dec 2026 17:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FDA3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nR5Vi9eb
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E30061477;
	Tue,  8 Dec 2026 09:58:13 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EA1023F86F;
	Tue,  8 Dec 2026 09:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752696; bh=Rb3kS1MyOFht5bwdGDizd02uNhAN5fX1WGDH7jhtf10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nR5Vi9ebwLNoSHKsAI5aZRXeF0A+IreHy6GjjgsE+Quwy9cPO6bppIhcH+6Zjn4Hq
	 MUeOIM24o/+XUJOrXGtyKXVIx8nRf2SdSRRTxdyx3gVjO0ewh5e9wtC5Df2KjeFQ3l
	 HvCzJNuryss0oXMVr3IKFDfJh6EnxZxoiZei21pM=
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
Subject: [PATCH v2 04/27] media: mali-vpu: initialize decoder format state
Date: Tue,  8 Dec 2026 17:57:17 +0000
Message-ID: <20261208175752.2626037-5-charvi.mehta@arm.com>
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

Describe the H.264 OUTPUT format and YUV420M, NV12M and NV21M CAPTURE
formats supported by Mali-V76, together with its frame-size limits.

Add source and destination format state to each decoder session. Point
each port at its const format list in the variant and initialize both
formats from variant defaults. Add the MVE format identifiers required
by the format descriptors.

Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
---
 drivers/media/platform/arm/mali-vpu/Makefile  |  4 +-
 .../platform/arm/mali-vpu/mali-vpu-dec.c      | 16 ++++
 .../platform/arm/mali-vpu/mali-vpu-dec.h      | 13 +++
 .../platform/arm/mali-vpu/mali-vpu-formats.h  | 27 ++++++
 .../arm/mali-vpu/mali-vpu-protocol-def-v3.h   | 51 +++++++++++
 .../platform/arm/mali-vpu/mali-vpu-session.c  | 88 +++++++++++++++++++
 .../platform/arm/mali-vpu/mali-vpu-session.h  | 18 ++++
 .../platform/arm/mali-vpu/mali-vpu-v4l2.c     |  7 ++
 .../arm/mali-vpu/mali-vpu-variant-v76.c       | 63 +++++++++++++
 .../platform/arm/mali-vpu/mali-vpu-variant.h  | 30 +++++++
 10 files changed, 316 insertions(+), 1 deletion(-)
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-session.c

diff --git a/drivers/media/platform/arm/mali-vpu/Makefile b/drivers/media/platform/arm/mali-vpu/Makefile
index e56d245691dbc..2498553ba5ce4 100644
--- a/drivers/media/platform/arm/mali-vpu/Makefile
+++ b/drivers/media/platform/arm/mali-vpu/Makefile
@@ -2,6 +2,8 @@
 
 mali-vpu-objs := mali-vpu-probe.o \
 		mali-vpu-variant-v76.o \
-		mali-vpu-v4l2.o
+		mali-vpu-v4l2.o \
+		mali-vpu-session.o \
+		mali-vpu-dec.o
 
 obj-$(CONFIG_VIDEO_MALI_VPU) += mali-vpu.o
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
new file mode 100644
index 0000000000000..d7eb04776c8d5
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#include "mali-vpu-dec.h"
+#include "mali-vpu-session.h"
+#include "mali-vpu-variant.h"
+
+void mali_vpu_session_init_dec(struct mali_vpu_session *sess)
+{
+	const struct mali_vpu_format_caps *variant_fmts = &sess->vpu_dev->variant->fmt_caps;
+
+	sess->src_port.supported_fmts = &variant_fmts->dec_src_fmts;
+	sess->dst_port.supported_fmts = &variant_fmts->dec_dst_fmts;
+}
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h
new file mode 100644
index 0000000000000..2514c897587c4
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#ifndef __MALI_VPU_DEC_H__
+#define __MALI_VPU_DEC_H__
+
+struct mali_vpu_session;
+
+void mali_vpu_session_init_dec(struct mali_vpu_session *sess);
+
+#endif /* __MALI_VPU_DEC_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h
new file mode 100644
index 0000000000000..13031809fdb4d
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#ifndef __MALI_VPU_FORMATS_H__
+#define __MALI_VPU_FORMATS_H__
+
+#include <linux/types.h>
+
+enum mali_vpu_codec_fmt {
+	MALI_VPU_FORMAT_CODEC_H264,
+};
+
+struct mali_vpu_format_desc {
+	u32 fourcc;
+	u16 mve_frame_fmt;
+	u16 codec_fmt;
+	u32 flags;
+};
+
+struct mali_vpu_format_list {
+	const struct mali_vpu_format_desc *fmts;
+	u32 num_fmts;
+};
+
+#endif /* __MALI_VPU_FORMATS_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
new file mode 100644
index 0000000000000..aed51eec6ca9c
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
@@ -0,0 +1,51 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#ifndef __MALI_VPU_PROTOCOL_DEF_V3_H__
+#define __MALI_VPU_PROTOCOL_DEF_V3_H__
+
+/*****************************************************************************
+ *
+ * Communication protocol between the host/driver and the MVE firmware,
+ * the 'host interface'.
+ *
+ * MVE == MALI Video Engine
+ *
+ * Protocol version 3.1
+ *
+ * Note: Message structs may be expanded in the future; the host should
+ * use the 'size' of the message to determine how many bytes to
+ * read from the message queue, rather than a sizeof(struct).
+ *
+ * All multibyte integer fields in the shared-memory interface are little-endian.
+ * The driver supports only little-endian kernels and therefore accesses these
+ * fields in native byte order.
+ *
+ ****************************************************************************/
+
+ #define MVE_CHROMA_FORMAT_420 (0x1)
+
+/* format bitfield: */
+#define MVE_FORMAT_BF_C  (0) /* 3 bits, chroma subsampling   */
+#define MVE_FORMAT_BF_B  (4) /* 4 bits, max bitdepth minus 8 */
+#define MVE_FORMAT_BF_N  (8) /* 2 bits, number of planes     */
+#define MVE_FORMAT_BF_V (12) /* 2 bits, format variant       */
+/* formats: */
+#define MVE_FORMAT_YUV420_I420	((MVE_CHROMA_FORMAT_420  << MVE_FORMAT_BF_C) | \
+				((8 - 8) << MVE_FORMAT_BF_B) | \
+				(3 << MVE_FORMAT_BF_N) | \
+				(0 << MVE_FORMAT_BF_V))
+
+#define MVE_FORMAT_YUV420_NV12	((MVE_CHROMA_FORMAT_420  << MVE_FORMAT_BF_C) | \
+				((8 - 8) << MVE_FORMAT_BF_B) | \
+				(2 << MVE_FORMAT_BF_N) | \
+				(0 << MVE_FORMAT_BF_V))
+
+#define MVE_FORMAT_YUV420_NV21	((MVE_CHROMA_FORMAT_420  << MVE_FORMAT_BF_C) | \
+				((8 - 8) << MVE_FORMAT_BF_B) | \
+				(2 << MVE_FORMAT_BF_N) | \
+				(1 << MVE_FORMAT_BF_V))
+
+#endif /* __MALI_VPU_PROTOCOL_DEF_V3_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
new file mode 100644
index 0000000000000..140b882bcb351
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -0,0 +1,88 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#include <linux/errno.h>
+#include <linux/minmax.h>
+#include <linux/mm.h>
+#include <linux/string.h>
+#include <media/v4l2-common.h>
+
+#include "mali-vpu-session.h"
+#include "mali-vpu-dec.h"
+#include "mali-vpu-variant.h"
+
+static int mali_vpu_set_default_port_fmt(struct mali_vpu_port *port,
+					 enum v4l2_buf_type type,
+					 u32 width, u32 height)
+{
+	struct v4l2_pix_format_mplane *pix_mp = &port->curr_fmt.fmt.pix_mp;
+	const struct mali_vpu_format_desc *fmt_default;
+	int ret;
+
+	if (!port->supported_fmts || !port->supported_fmts->fmts ||
+	    !port->supported_fmts->num_fmts)
+		return -EINVAL;
+
+	fmt_default = &port->supported_fmts->fmts[0];
+
+	memset(&port->curr_fmt, 0, sizeof(port->curr_fmt));
+	port->curr_fmt.type = type;
+
+	if (fmt_default->flags & V4L2_FMT_FLAG_COMPRESSED) {
+		pix_mp->pixelformat = fmt_default->fourcc;
+		pix_mp->num_planes = 1;
+		pix_mp->width = width;
+		pix_mp->height = height;
+		pix_mp->plane_fmt[0].bytesperline = 0;
+
+		/*
+		 * Use one byte per pixel as the default compressed sizeimage,
+		 * with a minimum of one page, aligned to a page boundary.
+		 */
+		pix_mp->plane_fmt[0].sizeimage = PAGE_ALIGN(max_t(u32, PAGE_SIZE, width * height));
+	} else {
+		ret = v4l2_fill_pixfmt_mp(pix_mp, fmt_default->fourcc, width, height);
+		if (ret)
+			return ret;
+	}
+
+	pix_mp->field = V4L2_FIELD_NONE;
+
+	return 0;
+}
+
+static int mali_vpu_set_port_defaults(struct mali_vpu_session *sess)
+{
+	const struct mali_vpu_framesize_caps *fmsz = &sess->vpu_dev->variant->frmsz_caps;
+	int ret;
+
+	ret = mali_vpu_set_default_port_fmt(&sess->src_port,
+					    V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE,
+					    fmsz->width_default,
+					    fmsz->height_default);
+	if (ret)
+		return ret;
+
+	return mali_vpu_set_default_port_fmt(&sess->dst_port,
+					     V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE,
+					     fmsz->width_default,
+					     fmsz->height_default);
+}
+
+int mali_vpu_session_init(struct mali_vpu_session *sess)
+{
+	int ret;
+
+	if (sess->role != MALI_VPU_DECODER)
+		return -EINVAL;
+
+	mali_vpu_session_init_dec(sess);
+
+	ret = mali_vpu_set_port_defaults(sess);
+	if (ret)
+		return ret;
+
+	return 0;
+}
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
index 7166c53236f1a..a4578a7f67a39 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
@@ -6,21 +6,39 @@
 #ifndef __MALI_VPU_SESSION_H__
 #define __MALI_VPU_SESSION_H__
 
+#include <linux/videodev2.h>
 #include <media/v4l2-fh.h>
 
 #include "mali-vpu-device.h"
+#include "mali-vpu-formats.h"
+
+/**
+ * struct mali_vpu_port - format state of a src/dst queue in a session.
+ * @curr_fmt: V4L2 format currently configured for the port
+ * @supported_fmts: Pointer to the immutable format list in the device variant.
+ */
+struct mali_vpu_port {
+	struct v4l2_format		curr_fmt;
+	const struct mali_vpu_format_list *supported_fmts;
+};
 
 /**
  * struct mali_vpu_session - holds per session state and resources.
  * @vpu_dev: Reference to the parent device structure.
  * @role: Role of this session.
+ * @src_port: Source (OUTPUT) port for this session.
+ * @dst_port: Destination (CAPTURE) port for this session.
  * @fh: V4L2 file handle for this session.
  */
 struct mali_vpu_session {
 	struct mali_vpu_dev		*vpu_dev;
 	enum mali_vpu_session_role	role;
+	struct mali_vpu_port		src_port;
+	struct mali_vpu_port		dst_port;
 
 	struct v4l2_fh		fh;
 };
 
+int mali_vpu_session_init(struct mali_vpu_session *sess);
+
 #endif /* __MALI_VPU_SESSION_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
index 14be64d977a38..a5e5ff030eab7 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
@@ -37,8 +37,15 @@ static int mali_vpu_open(struct file *filp)
 	v4l2_fh_init(&sess->fh, vdev);
 	v4l2_fh_add(&sess->fh, filp);
 
+	ret = mali_vpu_session_init(sess);
+	if (ret)
+		goto err_v4l2_fh_deinit;
+
 	return 0;
 
+err_v4l2_fh_deinit:
+	v4l2_fh_del(&sess->fh, filp);
+	v4l2_fh_exit(&sess->fh);
 err_free_sess:
 	kfree(sess);
 	return ret;
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-variant-v76.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-variant-v76.c
index 88224d30e5164..aa01ebbfda7aa 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-variant-v76.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-variant-v76.c
@@ -4,19 +4,82 @@
  */
 
 #include <linux/array_size.h>
+#include <linux/videodev2.h>
 
+#include "mali-vpu-formats.h"
+#include "mali-vpu-protocol-def-v3.h"
 #include "mali-vpu-variant.h"
 
 #define MALI_VPU_HW_PID_V76 0x56627
 
+#define MALI_V76_MAX_FRAME_WIDTH 8192
+#define MALI_V76_MAX_FRAME_HEIGHT 8192
+#define MALI_V76_MIN_FRAME_WIDTH 2
+#define MALI_V76_MIN_FRAME_HEIGHT 2
+#define MALI_V76_DEFAULT_FRAME_WIDTH 640
+#define MALI_V76_DEFAULT_FRAME_HEIGHT 480
+
 static const char * const mali_v76_rst_names[] = {
 	"warm",
 };
 
+static const struct mali_vpu_format_desc mali_v76_dec_src_fmts[] = {
+	{
+		.fourcc		= V4L2_PIX_FMT_H264,
+		.mve_frame_fmt	= 0,
+		.codec_fmt	= MALI_VPU_FORMAT_CODEC_H264,
+		.flags		= V4L2_FMT_FLAG_COMPRESSED | V4L2_FMT_FLAG_DYN_RESOLUTION,
+	},
+};
+
+static const struct mali_vpu_format_desc mali_v76_dec_dst_fmts[] = {
+	{
+		.fourcc		= V4L2_PIX_FMT_YUV420M,
+		.mve_frame_fmt	= MVE_FORMAT_YUV420_I420,
+		.codec_fmt	= 0,
+		.flags		= 0,
+	},
+	{
+		.fourcc		= V4L2_PIX_FMT_NV12M,
+		.mve_frame_fmt	= MVE_FORMAT_YUV420_NV12,
+		.codec_fmt	= 0,
+		.flags		= 0,
+	},
+	{
+		.fourcc		= V4L2_PIX_FMT_NV21M,
+		.mve_frame_fmt	= MVE_FORMAT_YUV420_NV21,
+		.codec_fmt	= 0,
+		.flags		= 0,
+	},
+};
+
 const struct mali_vpu_variant mali_vpu_v76_variant = {
 	.fw_subdir = "V76",
 	.expected_hw_pid = MALI_VPU_HW_PID_V76,
 
 	.rst_names = mali_v76_rst_names,
 	.num_rsts = ARRAY_SIZE(mali_v76_rst_names),
+
+	.fmt_caps = {
+		.dec_src_fmts = {
+			.fmts = mali_v76_dec_src_fmts,
+			.num_fmts = ARRAY_SIZE(mali_v76_dec_src_fmts),
+		},
+		.dec_dst_fmts = {
+			.fmts = mali_v76_dec_dst_fmts,
+			.num_fmts = ARRAY_SIZE(mali_v76_dec_dst_fmts),
+		},
+	},
+	.frmsz_caps = {
+		.stepwise = {
+			.min_width = MALI_V76_MIN_FRAME_WIDTH,
+			.max_width = MALI_V76_MAX_FRAME_WIDTH,
+			.step_width = 2,
+			.min_height = MALI_V76_MIN_FRAME_HEIGHT,
+			.max_height = MALI_V76_MAX_FRAME_HEIGHT,
+			.step_height = 2,
+		},
+		.width_default = MALI_V76_DEFAULT_FRAME_WIDTH,
+		.height_default = MALI_V76_DEFAULT_FRAME_HEIGHT,
+	},
 };
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-variant.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-variant.h
index 3f932ea1143c1..a5c4eb0019e6e 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-variant.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-variant.h
@@ -7,6 +7,31 @@
 #define __MALI_VPU_VARIANT_H__
 
 #include <linux/types.h>
+#include <linux/videodev2.h>
+
+#include "mali-vpu-formats.h"
+
+/**
+ * struct mali_vpu_framesize_caps - Variant-specific frame size capability.
+ * @stepwise: Stepwise frame size limits and increments supported by the hardware.
+ * @width_default: Default width used when userspace does not request one.
+ * @height_default: Default height used when userspace does not request one.
+ */
+struct mali_vpu_framesize_caps {
+	struct v4l2_frmsize_stepwise stepwise;
+	u32 width_default;
+	u32 height_default;
+};
+
+/**
+ * struct mali_vpu_format_caps - Pixel/coded format capability tables.
+ * @dec_src_fmts: List of formats supported on decoder OUTPUT queue (compressed bitstream in).
+ * @dec_dst_fmts: List of formats supported on decoder CAPTURE queue (decoded raw frames).
+ */
+struct mali_vpu_format_caps {
+	const struct mali_vpu_format_list dec_src_fmts;
+	const struct mali_vpu_format_list dec_dst_fmts;
+};
 
 /**
  * struct mali_vpu_variant - Variant-specific hardware capability descriptor.
@@ -14,12 +39,17 @@
  * @num_rsts: Number of reset controls for this variant.
  * @expected_hw_pid: Expected hardware product ID read from the version register.
  * @fw_subdir: Firmware subdirectory for this hardware variant.
+ * @fmt_caps: Format capability tables for encode/decode paths.
+ * @frmsz_caps: Frame dimension limits and defaults.
  */
 struct mali_vpu_variant {
 	const char * const *rst_names;
 	unsigned int num_rsts;
 	u32 expected_hw_pid;
 	const char *fw_subdir;
+
+	struct mali_vpu_format_caps	fmt_caps;
+	struct mali_vpu_framesize_caps	frmsz_caps;
 };
 
 extern const struct mali_vpu_variant mali_vpu_v76_variant;
-- 
2.43.0

