Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630628;
	b=dylPaqGT5XVaW4Iquiv1c3PRebCN6W+d1HnhUsRYZg3x66DQBou9PNwklZQrLf+Hol4b
	 FA0rUulmC+fLn5bDeXE2L9DbjEzAjaMfAIRw8MMqAXUtPd27Wnqway1F5ES8PHPtz9isy
	 qJF0I6deHJS67aoJzVajpr5csDZynGZefbicMCuQTysngpE54SxbTgRPdyL4K9IjOgrQs
	 VyAEnndkbUF6NSsJSuhb/W0lvw3T00/S3v98BDK+CGOZWh3wp/sLQkN3+LceAtVmo2pxj
	 tzDf6Y7t/xxSQLyOhdfg/PDdQulGXeyQj0hv7/bsE8m6ea8WtBzVJhzdI2S3HxH2jTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MNbSwPe+egNSJwA8bdNDfHTFRM6y/iOGD9C60zUg2Gg=;
	b=OH/bkwfZCZPc4j1BKk3vBr4zEJMCXP8IJRYOUWeiyjZ1YjX3juobNKuGqIloF4H+ELa1
	 lIVVjYgjpeboWawKvREW34NIXhmZO/dE7KtvdmU9z64zyJSpso8dzEUD6nLb+zkydEH9J
	 CWqhQHqFEyzb0NwC8P1Cj0YDkvR6RJ9iREYwmMSMSPDLxkKG7xeDncrSuvUsWFLVwffC9
	 lg1x9LFC+RisA28ENqfNgLy1kKAbU3/cZIaAKioXKyhdcbzowHckMRceeD+yIurC2sBps
	 w/0m+IRVbbc/7AHQkTWKA83lpdaDzglRw4wkvkECLEF8gXkZs6J5OsgSBs6z7EtsKNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Scs3oj9L;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7C760A381B
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C7C760A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Scs3oj9L
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so48243015e9.0
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630627; x=1799235427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNbSwPe+egNSJwA8bdNDfHTFRM6y/iOGD9C60zUg2Gg=;
        b=Scs3oj9LAG36Jc99fNxszOK/g3Lxhk/Ap31CDyX7k8lXy4BlhG1Roo8U0ZKwqzSvYW
         rIPcAvE9ASE5/AJmPd/OvZxVu4Rm/GjIiCsG0HOy2NQ6UJGrC2ZT/5WhjBMoRBd0cmGf
         P4XwVevvA9NAR7UCYEd7zzghC1XzAHf9ohDJNeGWNCFQ+vBcTWPenXY+yp8MrHoSE08r
         J8IjknvUdyu01EQnqT/UDsRtRWiQRu0R0FndYkR62SgYlFMjmihJt99u5j1+wWUEgeNu
         zxLJpV7wc+tVrxCtCcjxjx1SkVB6k5Y6iQJFKJIKkSTpe7RaeJ+c4JxEkurqeh9jOfTm
         b9UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630627; x=1799235427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNbSwPe+egNSJwA8bdNDfHTFRM6y/iOGD9C60zUg2Gg=;
        b=xwwSy4f6jKoLDoxY++p7gU3yQqPhHgrgpoEHJZkbNnXVd/0ycUIdr7XECVWwGX/udE
         Hczjo9ooSLW3+0xeiRdAuvWEGpb6sXkVw+LUD0rsEEnWMm1X8vT2VEGa6zqX2A79075x
         BZ4o2CIuQIWeGWOdEAAW3eE6AHk+CTXsbgfwN7qNVFI1tZs0ZAD3kZKadn9dN8bYNDr/
         N0Jek65jWxWdyNmXQGEoSgG/+is6UVCcr8XB2CwneqbhrHgKD7PUoaeF8csnpIP9NlZQ
         hPgWhyKeyioqT699pcVSUkJ5zmzMXGuvH+ikBjP9RbSOWY7OEIK6+yVSRb5Hu4k7W891
         QcWA==
X-Forwarded-Encrypted: i=1; AL+hErGUhDeykVZHctbq44xpxZZJcfJg8u7ecGjFbuqlkqyif1g3kP9MoBxSKhtYCDJK0GC4ver4VQK8JWFx6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGKXHPtXPI8ILWnzOhD8ls+Q/fRvzrzEeiWUEsjTXD/FvcKtQUM
	zeBDq5QfbNz7krpfNokgJGiEXiPth5YjC/b4SwNSWb6sDYO5o85CAxit
X-Gm-Gg: AZFdTZftMB4VOn2y61TCSrbQbEAvf+KWARy0dASvazaInlGrMN9qxtA6FUJrJh5ea/B
	Rc1wkEmxNeu7xusiOfYDdTu125bSET4wa/GTR2rOhJH8+vr5g6FPM2n3tISNmvriDFuyubvBwwY
	YNj2+XReAR5eYSN67N9Tr2BRiHDz0zcSGV6OJX1JiorC30Rrf5cSc4Nnfohtucn/Al2rbv/uocc
	MlHQwv0q+LB0l0i03joGUq0ZXKf3QXU1JLZN+Quq3NxTvqg/TFFtBpgtRSxZyYkxgH7NMD+XK5f
	vj9fzDzE2spELr7GYshAyPH4axIoW8QKQVb9ADRgUomhtvEntV34hfOwS4DSHKH7SJG5lwJI75x
	fkUJ+g1RBTlPMXFEWwrrMRgpCLbmlDn5QeFr6/6k/9zH/HldrYsehmDpy2X1AjrQAaJutC7Bmsj
	EYUYll1Dphd9TRBQPt8mIRG9pHp2g2ueageGnQicTr2Hd48fLoHJqAUzIrGhMaTuJINhCwT7MlM
	tkJpjUtMlBQN8CfJPB7W977tB2TlYaz4l6WAqyxkzTK9ljvWQpFlesnTCWrpPiC2xtHe21DYDhy
	H8Yuk4M+ayYAuxlKPCmFeGTCPgK1cwk5lmTkm2EjYeTjuksvObe3sg4sgOkJf4gPuc7wEx3KieU
	qJvq76QByAbovkjWBNK4RSbeVrXSNiKUSxFPRFSWb9moNKY9kn/c=
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bdcf85c8e6mr444510765e9.1.1798630626582;
        Wed, 30 Dec 2026 03:37:06 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:06 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/5] media: rockchip: rkvenc: Accept packed YUV 4:2:2 and RGB pictures
Date: Wed, 30 Dec 2026 12:37:00 +0100
Message-ID: <20261230113702.1817047-4-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113702.1817047-1-b2rancourt@gmail.com>
References: <cover.1794666330.git.daniel@makrotopia.org>
 <20261230113702.1817047-1-b2rancourt@gmail.com>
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

The encoder reads packed YUV 4:2:2 and RGB natively, and converts RGB to
limited range BT.601. Offer YUYV, UYVY, RGB24, BGR24 and XBGR32 on the
OUTPUT queue, so that HDMI captures are encoded without a conversion.

The matrix used for RGB is fixed: the colorspace set by user space is
ignored, and the stream does not signal the matrix.

Tested on an RK3566 at 1280x720, in H.264 and in HEVC: the luma PSNR is
at least 42 dB on each frame with every format, as with NV12.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../media/platform/rockchip/rkvenc/Kconfig    |  5 +-
 .../platform/rockchip/rkvenc/rkvenc-v4l2.c    | 70 +++++++++++++++++--
 .../rockchip/rkvenc/rkvenc-vepu541-regs.h     | 17 +++++
 .../platform/rockchip/rkvenc/rkvenc-vepu541.c | 25 ++++++-
 .../platform/rockchip/rkvenc/rkvenc-vepu541.h |  2 +
 .../media/platform/rockchip/rkvenc/rkvenc.h   |  4 +-
 6 files changed, 113 insertions(+), 10 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvenc/Kconfig b/drivers/media/platform/rockchip/rkvenc/Kconfig
index f4dd8d5..6539a3d 100644
--- a/drivers/media/platform/rockchip/rkvenc/Kconfig
+++ b/drivers/media/platform/rockchip/rkvenc/Kconfig
@@ -13,8 +13,9 @@ config VIDEO_ROCKCHIP_RKVENC
 	  Support for the Rockchip RKVENC v1 hardware video encoder found
 	  in the RV1109/RV1126 (vepu541) and RK3566/RK3568 (vepu540) SoCs.
 
-	  It encodes NV12 raw frames into H.264 (AVC) or HEVC (H.265)
-	  bitstreams using a stateful memory-to-memory V4L2 interface.
+	  It encodes NV12, packed YUV 4:2:2 and RGB raw frames into H.264 (AVC)
+	  or HEVC (H.265) bitstreams using a stateful memory-to-memory V4L2
+	  interface.
 
 	  To compile this driver as a module, choose M here: the module
 	  will be called rockchip-rkvenc.
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
index 0bc4196..ab72dc0 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
@@ -13,6 +13,7 @@
 #include <media/videobuf2-dma-contig.h>
 
 #include "rkvenc.h"
+#include "rkvenc-vepu541-regs.h"
 
 static inline struct rkvenc_ctx *fh_to_rkvenc_ctx(void *priv)
 {
@@ -22,11 +23,60 @@ static inline struct rkvenc_ctx *fh_to_rkvenc_ctx(void *priv)
 struct rkvenc_fmt {
 	u32 fourcc;
 	u8 num_planes;
+	u8 cpp; /* bytes per pixel in the first plane */
+	bool packed; /* no chroma plane */
+	bool rgb;
+	u32 hw_fmt; /* RKVENC_SRC_FMT register */
 };
 
+#define RKVENC_FMT(cfmt) \
+	FIELD_PREP_CONST(RKVENC_SRC_FMT_CFMT, RKVENC_SRC_FMT_CFMT_##cfmt)
+
 static const struct rkvenc_fmt rkvenc_output_fmts[] = {
-	{ V4L2_PIX_FMT_NV12, 1 },
-	{ V4L2_PIX_FMT_NV12M, 2 },
+	{
+		.fourcc = V4L2_PIX_FMT_NV12,
+		.num_planes = 1,
+		.cpp = 1,
+		.hw_fmt = RKVENC_FMT(NV12),
+	}, {
+		.fourcc = V4L2_PIX_FMT_NV12M,
+		.num_planes = 2,
+		.cpp = 1,
+		.hw_fmt = RKVENC_FMT(NV12),
+	}, {
+		.fourcc = V4L2_PIX_FMT_YUYV,
+		.num_planes = 1,
+		.cpp = 2,
+		.packed = true,
+		.hw_fmt = RKVENC_FMT(YUYV),
+	}, {
+		.fourcc = V4L2_PIX_FMT_UYVY,
+		.num_planes = 1,
+		.cpp = 2,
+		.packed = true,
+		.hw_fmt = RKVENC_FMT(UYVY),
+	}, {
+		.fourcc = V4L2_PIX_FMT_RGB24,
+		.num_planes = 1,
+		.cpp = 3,
+		.packed = true,
+		.rgb = true,
+		.hw_fmt = RKVENC_FMT(RGB888),
+	}, {
+		.fourcc = V4L2_PIX_FMT_BGR24,
+		.num_planes = 1,
+		.cpp = 3,
+		.packed = true,
+		.rgb = true,
+		.hw_fmt = RKVENC_FMT(RGB888) | RKVENC_SRC_FMT_RBUV_SWAP,
+	}, {
+		.fourcc = V4L2_PIX_FMT_XBGR32,
+		.num_planes = 1,
+		.cpp = 4,
+		.packed = true,
+		.rgb = true,
+		.hw_fmt = RKVENC_FMT(BGRX8888),
+	},
 };
 
 static const struct rkvenc_fmt rkvenc_capture_fmts[] = {
@@ -186,6 +236,8 @@ static u32 rkvenc_output_plane_size(struct rkvenc_ctx *ctx, unsigned int plane)
 	u32 bpl = ctx->bytesperline;
 	u32 h = ctx->height;
 
+	if (ctx->src_fmt->packed)
+		return bpl * h;
 	if (ctx->src_num_planes == 1)
 		return bpl * h * 3 / 2;
 	return plane == 0 ? bpl * h : bpl * h / 2;
@@ -427,13 +479,17 @@ static void rkvenc_device_run(void *priv)
 	f.vepu540 = dev->variant->vepu540;
 	f.intra = idr;
 	f.referenced = true;
+	f.src.fmt = ctx->src_fmt->hw_fmt;
+	f.src.rgb = ctx->src_fmt->rgb;
 	f.src.width = ctx->width;
 	f.src.height = ctx->height;
 	f.src.stride[0] = ctx->bytesperline;
 	f.src.stride[1] = ctx->bytesperline;
 	f.src.plane[0] = lower_32_bits(
 		vb2_dma_contig_plane_dma_addr(&src->vb2_buf, 0));
-	if (ctx->src_num_planes == 1)
+	if (ctx->src_fmt->packed)
+		f.src.plane[1] = f.src.plane[0];
+	else if (ctx->src_num_planes == 1)
 		f.src.plane[1] = f.src.plane[0] + ctx->bytesperline * ctx->height;
 	else
 		f.src.plane[1] = lower_32_bits(
@@ -722,12 +778,14 @@ static void rkvenc_try_fmt_vid_out(struct rkvenc_ctx *ctx, struct v4l2_format *f
 	pix->height = clamp(round_up(pix->height, 2), 16, ctx->dev->max_height);
 	pix->num_planes = fmt->num_planes;
 
-	bpl = ALIGN(pix->width, 16);
+	bpl = ALIGN(pix->width * fmt->cpp, 16);
 	pix->plane_fmt[0].bytesperline = bpl;
 	if (fmt->num_planes == 2) {
 		pix->plane_fmt[0].sizeimage = bpl * pix->height;
 		pix->plane_fmt[1].bytesperline = bpl;
 		pix->plane_fmt[1].sizeimage = bpl * pix->height / 2;
+	} else if (fmt->packed) {
+		pix->plane_fmt[0].sizeimage = bpl * pix->height;
 	} else {
 		pix->plane_fmt[0].sizeimage = bpl * pix->height * 3 / 2;
 	}
@@ -793,6 +851,9 @@ static int rkvenc_s_fmt_vid_out(struct file *file, void *priv,
 		return -EBUSY;
 
 	rkvenc_try_fmt_vid_out(ctx, f);
+	ctx->src_fmt = rkvenc_find_fmt(rkvenc_output_fmts,
+				       ARRAY_SIZE(rkvenc_output_fmts),
+				       f->fmt.pix_mp.pixelformat);
 	ctx->src_fourcc = f->fmt.pix_mp.pixelformat;
 	ctx->src_num_planes = f->fmt.pix_mp.num_planes;
 	ctx->width = f->fmt.pix_mp.width;
@@ -939,6 +1000,7 @@ static int rkvenc_open(struct file *filp)
 	ctx->codec = RKVENC_CODEC_H264;
 	ctx->coded_fourcc = V4L2_PIX_FMT_H264;
 	ctx->src_fourcc = V4L2_PIX_FMT_NV12;
+	ctx->src_fmt = &rkvenc_output_fmts[0];
 	ctx->src_num_planes = 1;
 	ctx->width = 1920;
 	ctx->height = 1080;
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
index c6fd3fb..4564e65 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
@@ -60,10 +60,27 @@
 #define   RKVENC_DTRNS_CFG_DSPR_OTSD		BIT(7)
 
 #define RKVENC_SRC_FMT				0x044
+#define   RKVENC_SRC_FMT_RBUV_SWAP		BIT(1)
 #define   RKVENC_SRC_FMT_CFMT			GENMASK(5, 2)
+#define   RKVENC_SRC_FMT_CFMT_BGRX8888		0
+#define   RKVENC_SRC_FMT_CFMT_RGB888		1
 #define   RKVENC_SRC_FMT_CFMT_NV12		6
+#define   RKVENC_SRC_FMT_CFMT_YUYV		8
+#define   RKVENC_SRC_FMT_CFMT_UYVY		9
 #define   RKVENC_SRC_FMT_RANGE			BIT(6)
 
+/* RGB to YUV conversion, signed weights in 1/256 units */
+#define RKVENC_SRC_UDFY				0x048
+#define RKVENC_SRC_UDFU				0x04c
+#define RKVENC_SRC_UDFV				0x050
+#define   RKVENC_SRC_UDF_WGT_B			GENMASK(8, 0)
+#define   RKVENC_SRC_UDF_WGT_G			GENMASK(17, 9)
+#define   RKVENC_SRC_UDF_WGT_R			GENMASK(26, 18)
+#define RKVENC_SRC_UDFO				0x054
+#define   RKVENC_SRC_UDFO_V			GENMASK(7, 0)
+#define   RKVENC_SRC_UDFO_U			GENMASK(15, 8)
+#define   RKVENC_SRC_UDFO_Y			GENMASK(20, 16)
+
 #define RKVENC_SRC_PROC				0x058
 #define   RKVENC_SRC_PROC_TXA_EN		BIT(29)
 
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.c
index 8bca4f6..80e464c 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.c
@@ -107,15 +107,34 @@ static void rkvenc_rc_build(const struct rkvenc_frame *f, u32 blocks,
 	rkvenc_img_l1(img, RKVENC_RC_ADJ1, adj1);
 }
 
+static u32 rkvenc_udf(s32 r, s32 g, s32 b)
+{
+	return FIELD_PREP(RKVENC_SRC_UDF_WGT_R, rkvenc_s2u(r, 9)) |
+	       FIELD_PREP(RKVENC_SRC_UDF_WGT_G, rkvenc_s2u(g, 9)) |
+	       FIELD_PREP(RKVENC_SRC_UDF_WGT_B, rkvenc_s2u(b, 9));
+}
+
+/* Full range RGB to limited range BT.601 */
+static void rkvenc_csc_build(struct rkvenc_img *img)
+{
+	rkvenc_img_l1(img, RKVENC_SRC_UDFY, rkvenc_udf(66, 129, 25));
+	rkvenc_img_l1(img, RKVENC_SRC_UDFU, rkvenc_udf(-38, -74, 112));
+	rkvenc_img_l1(img, RKVENC_SRC_UDFV, rkvenc_udf(112, -94, -18));
+	rkvenc_img_l1(img, RKVENC_SRC_UDFO,
+		      FIELD_PREP(RKVENC_SRC_UDFO_Y, 16) |
+		      FIELD_PREP(RKVENC_SRC_UDFO_U, 128) |
+		      FIELD_PREP(RKVENC_SRC_UDFO_V, 128));
+}
+
 static void rkvenc_buffers_build(const struct rkvenc_frame *f,
 				 struct rkvenc_img *img)
 {
 	const struct rkvenc_src *src = &f->src;
 	const struct rkvenc_bs *bs = &f->bs;
 
-	rkvenc_img_l1(img, RKVENC_SRC_FMT,
-		      FIELD_PREP(RKVENC_SRC_FMT_CFMT,
-				 RKVENC_SRC_FMT_CFMT_NV12));
+	rkvenc_img_l1(img, RKVENC_SRC_FMT, src->fmt);
+	if (src->rgb)
+		rkvenc_csc_build(img);
 	rkvenc_img_l1(img, RKVENC_SRC_PROC, RKVENC_SRC_PROC_TXA_EN);
 	rkvenc_img_l1(img, RKVENC_SRC_STRID,
 		      FIELD_PREP(RKVENC_SRC_STRID_STRD0, src->stride[0]) |
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
index 11765ca..024f543 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
@@ -20,6 +20,8 @@ enum rkvenc_codec {
 };
 
 struct rkvenc_src {
+	u32 fmt; /* RKVENC_SRC_FMT register */
+	bool rgb;
 	u32 plane[3];
 	u32 stride[2];
 	u32 width;
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc.h b/drivers/media/platform/rockchip/rkvenc/rkvenc.h
index 45b0c56..e99246a 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc.h
@@ -150,6 +150,8 @@ struct rkvenc_gop {
 	u16 poc_lsb;
 };
 
+struct rkvenc_fmt;
+
 struct rkvenc_ctx {
 	struct v4l2_fh fh;
 	struct rkvenc_dev *dev;
@@ -164,7 +166,7 @@ struct rkvenc_ctx {
 	u32 width;
 	u32 height;
 	u32 bytesperline;
-	u32 src_cfmt;
+	const struct rkvenc_fmt *src_fmt;
 
 	struct rkvenc_ctrls c;
 
-- 
2.56.1

