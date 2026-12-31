Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742113;
	b=gHtdsrr7Tee9y/xre44mxBL2g9pkNW5IWvEwMcTV2H5eYvrt4G+j59NRIyK7zTwv7zY1
	 Zcycu2uJd0YZQnTubqqTZkiXkDh6kbywd14LT2oxiiqiX9E9tWuJQ/b6kfedQ6svzgL62
	 GQqSxZ7KyFKYHSFc2JcBUXRvlxlb+jW61rLCZCfJjTZuNx+pANIt9RCJwO6l7zKmlmfLb
	 XhfN05eL6zcOdyPuFz9hgZcXMPwSUyH7fDdRBXNJltVmM6s3MJN3ha97W3jpJ/biw1VTD
	 iyHTZiW+52+HOyj3Z3tBVHhE2r0Oq1A7xH0TmK0rIXUHSrV5XxbCQ24KqGkg0viW3dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742113;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=tUxByiOsAK/Z38pQWJ0ewvl7Nff2ePb4uG4u0LbNl8w=;
	b=Mepkcs+zOtoPnSWN+XzIvp6hPREX/t/skI+r63EK9Z7Pa2sG+uljyAeuZVRo/VKeQoPg
	 TrJA2p9XY1OqSiFoMbP+YVT0z6uX31u6ENHdos/ufpOApyRPVOVRnKwY/qCCo6IhzzauL
	 9rup/ZMlXdJlcM+CWlcrGZJfZuUE52MONOy4uzwytDD6GwxcFBAWSijOQGmX+fsBYVKlW
	 QKJJI04IJh/UxI/96ryxNdb8Swi7DGntMEzWsiEGtEHKx5OnhB8ckxKdNHLz7urn4b/UA
	 4g5NXh73GywT1SryE2xQ4lGRGvR8BpR9J95vUKl8yYOeTgP+pmnyIeOfbZjxIhO6X4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=1alIaFR2;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b="se1UT/Gr";
	arc=none smtp.remote-ip=23.251.234.58
Received: from e234-58.smtp-out.ap-northeast-1.amazonses.com (e234-58.smtp-out.ap-northeast-1.amazonses.com [23.251.234.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D92606A31F;
	Thu, 31 Dec 2026 18:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5D92606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=1alIaFR2;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=se1UT/Gr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798742111;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=a8qqIaJ8a6sZ/esBRn5LMknkYIBYKfNHJTKkkZV6yoM=;
	b=1alIaFR2JRcrPqnfAEnQhczdq5Cm97dKxMTWoa9Kql5aHOwt8gPRZyrJT9vN37cr
	q39xvUkneMdQ8GhsK+6ZTpb3SpuxHcgN3EhjhQ/vitSs8pJYZ93onl0Ze7zSUp1UgFY
	p5Xvc/1lYh0OqGnHC83Ys8zWHL8HZHD5XyK1WyVY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798742111;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=a8qqIaJ8a6sZ/esBRn5LMknkYIBYKfNHJTKkkZV6yoM=;
	b=se1UT/Grz+vvy223rJG1/SgJMA/OCQgyir4dScw6UGvFi80oZ1yhhPERYiTdvH/8
	uR4D1s/dGO9SL+aDP9V7eqpO51f3pTKz+Jrw/griANYDLArJRfFDkoUfvk6xdlSd3hb
	0BjLvZanj7BbiX4pQWszu6E3zSOwP1Lfi4NdV0nQ=
In-Reply-To:
 <010601a2cd50e4d4-de8bba07-106b-4998-960e-898c50975ad1-000000@ap-northeast-1.amazonses.com>
References:
 <010601a2cd50e4d4-de8bba07-106b-4998-960e-898c50975ad1-000000@ap-northeast-1.amazonses.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: vladimir.zapolskiy@linaro.org, loic.poulain@oss.qualcomm.com, 
	mchehab@kernel.org, wenmeng.liu@oss.qualcomm.com, 
	william.bright@imd-tec.com, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/4] media: qcom: camss: Drive VFE680 through output
 descriptors
Message-ID: <010601a2cd627411-c3b91831-5380-48e3-8918-4126e6222f99-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 31 Dec 2026 18:35:11 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.31-23.251.234.58

Describe the full and Lite RDI clients at subdevice setup. Program
each write master from its output descriptor using byte addresses.
For NV12 the chroma client uses the luma stride and half the height.

Share the full-resolution pixel processing stages with IFE880.
Keep the histogram and downscaled outputs specific to IFE880.
Use the IFE680 white balance gain field at bit 17. Writing the
IFE880 value leaves the IFE680 gains at zero and produces black
frames even when the write masters complete at the sensor rate.

Assisted-by: Codex:GPT-6
Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
 .../media/platform/qcom/camss/camss-vfe-680.c | 126 +++++++++++-------
 .../platform/qcom/camss/camss-vfe-880-pp.c    |  31 +++--
 .../platform/qcom/camss/camss-vfe-880-pp.h    |   1 +
 3 files changed, 102 insertions(+), 56 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-680.c =
b/drivers/media/platform/qcom/camss/camss-vfe-680.c
index d9a6402e8d..258a1b5b59 100644
--- a/drivers/media/platform/qcom/camss=
/camss-vfe-680.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-680.c
@@ -14,6 +14,7 @@
=20
 #include "camss.h"
 #include "camss-vfe.h"
+#include "camss-vfe-880-pp.h"
=20
 #define VFE_TOP_IRQn_STATUS(vfe, n)		=
((vfe_is_lite(vfe) ? 0x1c : 0x44) + (n) * 4)
 #define VFE_TOP_IRQn_MASK(vfe=
, n)		((vfe_is_lite(vfe) ? 0x24 : 0x34) + (n) * 4)
@@ -47,6 +48,7 @@
 #define VFE_BUS_IMAGE_CFG1(vfe, c)		((vfe_is_lite(vfe) ? 0x410 : 0xe10) + =
(c) * 0x100)
 #define VFE_BUS_IMAGE_CFG2(vfe, c)		((vfe_is_lite(vfe) ? =
0x414 : 0xe14) + (c) * 0x100)
 #define VFE_BUS_PACKER_CFG(vfe, c)		=
((vfe_is_lite(vfe) ? 0x418 : 0xe18) + (c) * 0x100)
+#define =
VFE_BUS_BURST_LIMIT(c)			(0xe1c + (c) * 0x100)
 #define =
VFE_BUS_IRQ_SUBSAMPLE_PERIOD(vfe, c)	((vfe_is_lite(vfe) ? 0x430 : 0xe30) + =
(c) * 0x100)
 #define VFE_BUS_IRQ_SUBSAMPLE_PATTERN(vfe, c)	=
((vfe_is_lite(vfe) ? 0x434 : 0xe34) + (c) * 0x100)
 #define =
VFE_BUS_FRAMEDROP_PERIOD(vfe, c)	((vfe_is_lite(vfe) ? 0x438 : 0xe38) + (c) =
* 0x100)
@@ -100,11 +102,7 @@
  * BE			5
  */
=20
-/* TODO: assign an ENUM =
in resources and use the provided master
- *       id directly for RDI, =
STATS, AWB_BG, BHIST.
- *       This macro only works because RDI is all we=
 support right now.
- */
-#define RDI_WM(n)			((vfe_is_lite(vfe) ? 0 : 24) =
+ (n))
+#define VFE_680_WM_RDI0			24
=20
 static void =
vfe_global_reset(struct vfe_device *vfe)
 {
@@ -144,60 +142,81 @@ static =
void vfe_disable_irq(struct vfe_device *vfe)
 	writel(0u, vfe->base + =
VFE_BUS_IRQn_MASK(vfe, 1));
 }
=20
-static void vfe_wm_update(struct =
vfe_device *vfe, u8 rdi, u32 addr,
-			  struct vfe_line *line)
+static void vfe_output_start(struct vfe_device *vfe, struct vfe_output =
*output)
 {
-	u8 wm =3D RDI_WM(rdi);
+	const struct v4l2_pix_format_mplane =
*pix =3D &output->video_out.active_fmt.fmt.pix_mp;
+	u32 stride =3D =
pix->plane_fmt[0].bytesperline;
+	unsigned int i;
=20
-	writel(addr, vfe->base + VFE_BUS_IMAGE_ADDR(vfe, wm));
+	vfe_disable_irq(vfe);
+	for (i =3D 0; i < output->wm_num; i++) {
+		u8 wm =3D output->wm[i].bus_client;
+		u32 height =3D pix->height;
+		u32 packer =3D 0;
+		u32 cfg;
+
+		if (output->line->is_pix) {
+			if (output->wm[i].plane)
+				height /=3D 2;
+			cfg =3D height << 16 |=
 pix->width;
+			packer =3D VFE_BUS_WM_PACKER_FMT_V3_PLAIN_8_LSB_MSB_10;
+			writel(0xf, vfe->base + VFE_BUS_BURST_LIMIT(wm));
+		} else {
+			cfg =3D VFE_BUS_IMAGE_CFG0_DATA(height, stride);
+		}
+
+		writel(cfg, vfe->base + VFE_BUS_IMAGE_CFG0(vfe, wm));
+		writel(0, vfe->base + VFE_BUS_IMAGE_CFG1(vfe, wm));
+		writel(stride, vfe->base + VFE_BUS_IMAGE_CFG2(vfe, wm));
+		writel(packer, vfe->base + VFE_BUS_PACKER_CFG(vfe, wm));
+		writel(stride * height, vfe->base + VFE_BUS_FRAME_INCR(vfe, wm));
+
+		/* MMU */
+		writel(VFE_BUS_MMU_PREFETCH_CFG_EN, vfe->base + =
VFE_BUS_MMU_PREFETCH_CFG(vfe, wm));
+		writel(~0u, vfe->base + =
VFE_BUS_MMU_PREFETCH_MAX_OFFSET(vfe, wm));
+
+		/* no dropped frames, one =
irq per frame */
+		writel(1, vfe->base + VFE_BUS_FRAMEDROP_PATTERN(vfe, =
wm));
+		writel(0, vfe->base + VFE_BUS_FRAMEDROP_PERIOD(vfe, wm));
+		writel(1, vfe->base + VFE_BUS_IRQ_SUBSAMPLE_PATTERN(vfe, wm));
+		writel(0, vfe->base + VFE_BUS_IRQ_SUBSAMPLE_PERIOD(vfe, wm));
+
+		writel(VFE_BUS_WRITE_CLIENT_CFG_EN,
+		       vfe->base + =
VFE_BUS_WRITE_CLIENT_CFG(vfe, wm));
+	}
 }
=20
-static void =
vfe_wm_start(struct vfe_device *vfe, u8 rdi, struct vfe_line *line)
+static void vfe_output_stop(struct vfe_device *vfe, struct vfe_output =
*output)
 {
-	struct v4l2_pix_format_mplane *pix =3D
-		&line->output[0].video_out.active_fmt.fmt.pix_mp;
-	u32 stride =3D pix->plane_fmt[0].bytesperline;
-	u32 cfg;
-	u8 wm;
-
-	cfg =3D VFE_BUS_IMAGE_CFG0_DATA(pix->height, stride);
-	wm =3D RDI_WM(rdi);
-
-	writel(cfg, vfe->base + VFE_BUS_IMAGE_CFG0(vfe, =
wm));
-	writel(0, vfe->base + VFE_BUS_IMAGE_CFG1(vfe, wm));
-	writel(stride, vfe->base + VFE_BUS_IMAGE_CFG2(vfe, wm));
-	writel(0, vfe->base + VFE_BUS_PACKER_CFG(vfe, wm));
+	unsigned int i;
=20
-	/* Set total frame increment value */
-	writel(pix->plane_fmt[0].=
bytesperline * pix->height,
-	       vfe->base + VFE_BUS_FRAME_INCR(vfe, =
wm));
+	for (i =3D 0; i < output->wm_num; i++) {
+		u8 wm =3D output->wm[i]=
.bus_client;
=20
-	/* MMU */
-	writel(VFE_BUS_MMU_PREFETCH_CFG_EN, =
vfe->base + VFE_BUS_MMU_PREFETCH_CFG(vfe, wm));
-	writel(~0u, vfe->base + =
VFE_BUS_MMU_PREFETCH_MAX_OFFSET(vfe, wm));
-
-	/* no dropped frames, one =
irq per frame */
-	writel(1, vfe->base + VFE_BUS_FRAMEDROP_PATTERN(vfe, =
wm));
-	writel(0, vfe->base + VFE_BUS_FRAMEDROP_PERIOD(vfe, wm));
-	writel(1, vfe->base + VFE_BUS_IRQ_SUBSAMPLE_PATTERN(vfe, wm));
-	writel(0, vfe->base + VFE_BUS_IRQ_SUBSAMPLE_PERIOD(vfe, wm));
+		writel(0, vfe->base + VFE_BUS_WRITE_CLIENT_CFG(vfe, wm));
+	}
+}
=20
-	/* We don't process IRQs for VFE in RDI mode at the moment */
-	vfe_disable_irq(vfe);
+static void vfe_output_update(struct vfe_device =
*vfe, struct vfe_output *output,
+			      struct camss_buffer *buf)
+{
+	unsigned int i;
=20
-	/* Enable WM */
-	writel(VFE_BUS_WRITE_CLIENT_CFG_E=
N,
-	       vfe->base + VFE_BUS_WRITE_CLIENT_CFG(vfe, wm));
+	for (i =3D 0; i < output->wm_num; i++) {
+		u8 wm =3D output->wm[i].=
bus_client;
+		u8 plane =3D output->wm[i].plane;
=20
-	dev_dbg(vfe->camss->dev, "RDI%d WM:%d width %d height %d stride %d\n",
-		rdi, wm, pix->width, pix->height, stride);
+		/* Unlike VFE780, VFE680 =
uses byte addresses. */
+		writel(buf->addr[plane], vfe->base + =
VFE_BUS_IMAGE_ADDR(vfe, wm));
+	}
 }
=20
-static void vfe_wm_stop(struct =
vfe_device *vfe, u8 rdi, struct vfe_line *line)
+static void =
vfe_line_prepare(struct vfe_line *line)
 {
-	u8 wm =3D RDI_WM(rdi);
+	const struct v4l2_pix_format_mplane *pix =3D &line->output[0].video_out.=
active_fmt.fmt.pix_mp;
=20
-	writel(0, vfe->base + VFE_BUS_WRITE_CLIENT_CFG=
(vfe, wm));
+	if (line->is_pix)
+		vfe_680_setup_pixel_pipe(to_vfe(line), =
pix->width, pix->height);
 }
=20
 static const struct camss_video_ops =
vfe_video_ops_680 =3D {
@@ -207,7 +226,17 @@ static const struct =
camss_video_ops vfe_video_ops_680 =3D {
=20
 static void =
vfe_subdev_init(struct device *dev, struct vfe_device *vfe)
 {
+	unsigned int i;
+
 	vfe->video_ops =3D vfe_video_ops_680;
+	for (i =3D 0; i < vfe->res->line_num; i++) {
+		struct vfe_output *out =
=3D &vfe->line[i].output[0];
+
+		if (vfe_is_lite(vfe))
+			vfe_add_rdi(out, i, VFE_V3_COMP_GRP_1 + i);
+		else
+			vfe_add_rdi(out, VFE_680_WM_RDI0 + i, VFE_V3_COMP_GRP_14 + i);
+	}
 }
=20
 static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id =
line_id)
@@ -235,10 +264,11 @@ const struct vfe_hw_ops vfe_ops_680 =3D {
 	.vfe_disable =3D vfe_disable,
 	.vfe_enable =3D vfe_enable_v2,
 	.vfe_halt =3D vfe_halt,
-	.vfe_wm_start =3D vfe_wm_start,
-	.vfe_wm_stop =3D vfe_wm_stop,
+	.vfe_line_prepare =3D vfe_line_prepare,
+	.vfe_output_start =3D vfe_output_start,
+	.vfe_output_stop =3D =
vfe_output_stop,
+	.vfe_output_update =3D vfe_output_update,
 	.vfe_buf_done =3D vfe_buf_done,
-	.vfe_wm_update =3D vfe_wm_update,
 	.reg_update =3D vfe_reg_update,
 	.reg_update_clear =3D =
vfe_reg_update_clear,
 };
diff --git a/drivers/media/platform/qcom/camss/ca=
mss-vfe-880-pp.c b/drivers/media/platform/qcom/camss/camss-vfe-880-pp.c
index 9b4bdad6d3..149b163691 100644
--- a/drivers/media/platform/qcom/camss=
/camss-vfe-880-pp.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-880-p=
p.c
@@ -313,8 +313,8 @@ static void vfe_setup_chroma_downscale_nv12(struct =
vfe_device *vfe, u32 w, u32 h
 	writel_relaxed(0x00000000, vfe->base + =
IFE_DOWNSCALE_MN_C_VID_OUT_DOWNSCALE_MN_C_V_PHASE_CFG);
 }
=20
-/* Demosaic + WB: sub offsets 0, gains 4.0, add offsets 0 */
-static void vfe_setup_demosaic(struct vfe_device *vfe)
+/* The gain field starts at bit 17 on IFE680 and bit 0 on IFE880. */
+static void vfe_setup_demosaic(struct vfe_device *vfe, u32 wb_gain)
 {
 	writel_relaxed(0x00000001, vfe->base + IFE_DEMOSAIC_MODULE_CFG);
 	writel_relaxed(0x00000080, vfe->base + IFE_DEMOSAIC_INTERP_COEFF_CFG_0);
@@ -322,9 +322,9 @@ static void vfe_setup_demosaic(struct vfe_device *vfe)
 	writel_relaxed(0x00000040, vfe->base + IFE_DEMOSAIC_INTERP_CLASSIFIER_CFG=
_0);
 	writel_relaxed(0x00000066, vfe->base + IFE_DEMOSAIC_INTERP_CLASSIFIE=
R_CFG_1);
 	writel_relaxed(0x00000001, vfe->base + IFE_WB_GAIN_MODULE_CFG);
-	writel_relaxed(0x00001000, vfe->base + IFE_WB_GAIN_WB_CFG_0);
-	writel_relaxed(0x00001000, vfe->base + IFE_WB_GAIN_WB_CFG_1);
-	writel_relaxed(0x00001000, vfe->base + IFE_WB_GAIN_WB_CFG_2);
+	writel_relaxed(wb_gain, vfe->base + IFE_WB_GAIN_WB_CFG_0);
+	writel_relaxed(wb_gain, vfe->base + IFE_WB_GAIN_WB_CFG_1);
+	writel_relaxed(wb_gain, vfe->base + IFE_WB_GAIN_WB_CFG_2);
 	writel_relaxed(0x00000000, vfe->base + IFE_WB_GAIN_WB_OFFSET_CFG_0);
 	writel_relaxed(0x00000000, vfe->base + IFE_WB_GAIN_WB_OFFSET_CFG_1);
 	writel_relaxed(0x00000000, vfe->base + IFE_WB_GAIN_WB_OFFSET_CFG_2);
@@ -610,15 +610,30 @@ static void vfe_setup_ds16(struct vfe_device *vfe, =
u32 w, u32 h)
 	writel_relaxed(0x000003ff, vfe->base + =
IFE_CROP_RND_CLAMP_POST_DOWNSCALE_4TO1_C_VID_DS16_OUT_CH2_CLAMP_MAX);
 }
=20
-/* Called from vfe_line_prepare() for NV12, ahead of the write masters=
 and the IPP reg update */
-void vfe_880_setup_pixel_pipe(struct vfe_device=
 *vfe, u32 w, u32 h)
+/* Full-resolution NV12 only. No statistics or =
downscaled outputs. */
+static void vfe_setup_full_nv12(struct vfe_device =
*vfe, u32 w, u32 h,
+				u32 wb_gain)
 {
 	vfe_setup_core_config(vfe);
 	vfe_setup_chroma_downscale_nv12(vfe, w, h);
-	vfe_setup_demosaic(vfe);
+	vfe_setup_demosaic(vfe, wb_gain);
 	vfe_setup_color_correction(vfe);
 	vfe_setup_gamma_luts(vfe);
 	vfe_setup_color_transform(vfe);
+}
+
+void vfe_680_setup_pixel_pipe(struct vfe_device *vfe, u32 w, u32 h)
+{
+	/* Unity gain in Q10. */
+	vfe_setup_full_nv12(vfe, w, h, 1024U << 17);
+	vfe_setup_main_output_round_clamp(vfe);
+	/* Publish the complete =
pipeline before resuming IPP. */
+	wmb();
+}
+
+void =
vfe_880_setup_pixel_pipe(struct vfe_device *vfe, u32 w, u32 h)
+{
+	vfe_setup_full_nv12(vfe, w, h, 0x00001000);
 	vfe_setup_aec_bhist(vfe, w,=
 h);
 	vfe_setup_main_output_round_clamp(vfe);
 	vfe_setup_ds4(vfe, w, h);
diff --git a/drivers/media/platform/qcom/camss/camss-vfe-880-pp.h =
b/drivers/media/platform/qcom/camss/camss-vfe-880-pp.h
index e033880e55..6d68dd5434 100644
--- a/drivers/media/platform/qcom/camss=
/camss-vfe-880-pp.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe-880-p=
p.h
@@ -6,6 +6,7 @@
=20
 struct vfe_device;
=20
+void =
vfe_680_setup_pixel_pipe(struct vfe_device *vfe, u32 width, u32 height);
 void vfe_880_setup_pixel_pipe(struct vfe_device *vfe, u32 width, u32 =
height);
 void vfe_880_set_aec_bhist_region(struct vfe_device *vfe, u32 =
h_offset,
 				  u32 v_offset, u32 h_num, u32 v_num);
