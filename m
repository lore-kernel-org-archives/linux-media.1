Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742154;
	b=s04wTgTgeMbE65UxZvDdoos3WvRC7KT4hwvfWzJzWV/5uJThlyxlCBa2MYR7khLRd5ib
	 Q8ZUEf6qW4a3/AlIqVtKw42GszvfChpNySQrbl5PjFUYxBP2KBA4sEkbttblA9b221+wP
	 BG5+6axj3E9ivr3oBB8FR+iDMVryAEqSNEQSgiN2n8rrpNwYw8n4qToKnnZw9Mn4cNNh7
	 3AMdhI3FIVBh9/iBtNJXN1K336I8Z9vq9clviCRRg7N8rmyf9JE25h2TqiE5viwUcogID
	 X+490SfhZylIqcUoA6Q3UmXEYpAQGO5XBh0QpUdaVmalelY0GdLaVaxTBhKRkrRVSNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742154;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=JY3QtinRVvKs4C09Kw2wzblRPo9vL8pqUc8iauwVja4=;
	b=SNLFsuMj7g0/vbVWKZr9mzPPliN4Wk8rgp2UPgUtrDcGKZmZX0XsaQC6CFNDbNIB3c5c
	 nwpYm5eYLV1gcFrM7FznKBoAo83mHHSafcI2EkWWBqDs9v4zYb+vy5+x0gjXgRwAl6bfv
	 2GUK7xjVMjDneexNft2PisIEOrgF97YAym2RJPTW21R0wEqiKMESfH0IE90YYG5r1FHMt
	 LKxFbPgmz/m8R3GmxlZKlc0I5A/QbhSCIoLkl7c2eCHl30e4BR2w3jWzyENRmfzq+K9B7
	 xX9NVEdRWjaeGnHA9JI9PFX2iQ6nPqiCweaKPi8E6dZbU3hPRoc3xNkIjk1Kssh+mAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=oTB9BGbc;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=Pxcl4gDs;
	arc=none smtp.remote-ip=23.251.234.50
Received: from e234-50.smtp-out.ap-northeast-1.amazonses.com (e234-50.smtp-out.ap-northeast-1.amazonses.com [23.251.234.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF691606A31F;
	Thu, 31 Dec 2026 18:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF691606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=oTB9BGbc;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=Pxcl4gDs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798742152;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=2LYtyjM3TN5aQImXI/DFurM0YNL286iCGko2h5rWoBE=;
	b=oTB9BGbcILcDODbTvc3Z9ClfogeN/A2tNEHtmDtqR+dM6qEnPr3qn206efyRVZ1f
	c5s+zGmgYCPAVZtjjYhiVkCN3H0Ze4tSbu/76WbKpmQEvSgFMydfYGAh3zEUyjRYotJ
	05AYIL8/nl+cpKPJSmzmipaUymQH/EaYOm/CzbzQ=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798742152;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=2LYtyjM3TN5aQImXI/DFurM0YNL286iCGko2h5rWoBE=;
	b=Pxcl4gDsoBLE8Fg2zfeFAJ50VQ8amGQUb082o7wnAF3mt4oJnVvZUnhc2TBF1FtX
	l0MmOG90bEocHi+PEtDRmdZfjUfYQI82Zmgg+DzKBLSMhLXbxSxhuhCKuUtNSPoCv/E
	T4qolFWyRrUx7vMKPVpWnDXCPbymB38rFmd2O0fc=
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
Subject: [RFC PATCH 4/4] media: qcom: camss: Enable full-resolution NV12 on
 X1E80100
Message-ID: <010601a2cd6313e6-c16e7f2f-18fb-4a78-bcbf-4ccc427b3f29-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 31 Dec 2026 18:35:52 +0000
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
X-SES-Outgoing: 2026.12.31-23.251.234.50

Expose the fourth port on each full IFE680 as a pixel line. Link
it to the CSID that reports its completions. Accept the four RAW10
Bayer orders and produce NV12 without cropping or scaling.

Use even dimensions up to the 4096 by 4096 full output limit. For
the multiplanar capture API, advertise one contiguous memory plane
with a 16-byte aligned stride. Derive the chroma address from the
padded luma size on each buffer preparation and check that the
entire image fits in the 32-bit DMA address range.

Assisted-by: Codex:GPT-6
Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
 .../media/platform/qcom/camss/camss-vfe-680.c | 12 ++++
 drivers/media/platform/qcom/camss/camss-vfe.c | 61 ++++++++++++++++---
 .../media/platform/qcom/camss/camss-video.c   | 55 +++++++++++++++++
 .../media/platform/qcom/camss/camss-video.h   | 10 +++
 drivers/media/platform/qcom/camss/camss.c     | 12 +++-
 5 files changed, 140 insertions(+), 10 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-680.c =
b/drivers/media/platform/qcom/camss/camss-vfe-680.c
index 258a1b5b59..cad32bf39e 100644
--- a/drivers/media/platform/qcom/camss=
/camss-vfe-680.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-680.c
@@ -226,17 +226,29 @@ static const struct camss_video_ops vfe_video_ops_680=
 =3D {
=20
 static void vfe_subdev_init(struct device *dev, struct =
vfe_device *vfe)
 {
+	struct vfe_line *pix =3D &vfe->line[VFE_LINE_PIX];
 	unsigned int i;
=20
 	vfe->video_ops =3D vfe_video_ops_680;
 	for (i =3D 0; i < vfe->res->line_num; i++) {
 		struct vfe_output *out =
=3D &vfe->line[i].output[0];
=20
+		if (i =3D=3D VFE_LINE_PIX && !=
vfe_is_lite(vfe))
+			break;
+
 		if (vfe_is_lite(vfe))
 			vfe_add_rdi(out, i, VFE_V3_COMP_GRP_1 + i);
 		else
 			vfe_add_rdi(out, VFE_680_WM_RDI0 + i, VFE_V3_COMP_GRP_14 + i);
 	}
+
+	if (vfe_is_lite(vfe) || vfe->res->line_num <=3D VFE_LINE_PIX)
+		return;
+
+	/* A single source pad feeds both full-resolution write masters. */
+	pix->is_pix =3D true;
+	pix->output[0].video_out.fixed_nv12 =3D true;
+	vfe_add_yuv(&pix->output[0], 0, 1, VFE_V3_COMP_GRP_0);
 }
=20
 static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id =
line_id)
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c =
b/drivers/media/platform/qcom/camss/camss-vfe.c
index 6d37ac3228..=
659c5c0117 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -176,6 +176,27 @@ static const struct camss_format_info =
formats_rdi_845[] =3D {
 	  PER_PLANE_DATA(0, 1, 1, 1, 1, 16) },
 };
=20
+static const struct camss_format_info formats_680_raw10[] =3D {
+	{ MEDIA_BUS_FMT_SBGGR10_1X10, 10, V4L2_PIX_FMT_SBGGR10P, 1,
+	  PER_PLANE_DATA(0, 1, 1, 1, 1, 10) },
+	{ MEDIA_BUS_FMT_SGBRG10_1X10, 10=
, V4L2_PIX_FMT_SGBRG10P, 1,
+	  PER_PLANE_DATA(0, 1, 1, 1, 1, 10) },
+	{ MEDIA_BUS_FMT_SGRBG10_1X10, 10, V4L2_PIX_FMT_SGRBG10P, 1,
+	  PER_PLANE_DATA(0, 1, 1, 1, 1, 10) },
+	{ MEDIA_BUS_FMT_SRGGB10_1X10, 10=
, V4L2_PIX_FMT_SRGGB10P, 1,
+	  PER_PLANE_DATA(0, 1, 1, 1, 1, 10) },
+};
+
+static const struct camss_formats vfe_formats_680_raw10 =3D {
+	.nformats =3D ARRAY_SIZE(formats_680_raw10),
+	.formats =3D =
formats_680_raw10,
+};
+
+static const struct camss_format_info =
formats_680_nv12[] =3D {
+	{ MEDIA_BUS_FMT_YUYV8_1_5X8, 8, =
V4L2_PIX_FMT_NV12, 1,
+	  PER_PLANE_DATA(0, 1, 1, 2, 3, 8) },
+};
+
 static const struct camss_format_info formats_pix_845[] =3D {
 	/* Passthrought formats */
 	{ MEDIA_BUS_FMT_UYVY8_1X16, 8, =
V4L2_PIX_FMT_UYVY, 1,
@@ -445,11 +466,23 @@ static u32 =
__vfe_src_pad_default(unsigned int index, u32 sink_code)
 	return sink_code;
 }
=20
+static bool vfe_fixed_nv12(struct vfe_line =
*line)
+{
+	return line->output[0].video_out.fixed_nv12;
+}
+
 static u32 vfe_src_pad_code(struct vfe_line *line, u32 sink_code,
 			    unsigned int index, u32 src_req_code)
 {
 	struct vfe_device *vfe =
=3D to_vfe(line);
=20
+	if (vfe_fixed_nv12(line)) {
+		if (index || !__vfe_pix_fmt_is_raw(&vfe_formats_680_raw10, sink_code))
+			return 0;
+
+		return formats_680_nv12[0].code;
+	}
+
 	switch (vfe->camss->res->version) {
 	case CAMSS_8x16:
 	case CAMSS_8x39:
@@ -1820,9 +1853,13 @@ static void vfe_try_format(struct vfe_line *line,
 			if (fmt->code =3D=3D line->formats[i].code)
 				break;
=20
-		/* If not found, use UYVY as default */
 		if (i >=3D line->nformats)
-			fmt->code =3D MEDIA_BUS_FMT_UYVY8_1X16;
+			fmt->code =3D =
vfe_fixed_nv12(line) ? line->formats[0].code :
+				    =
MEDIA_BUS_FMT_UYVY8_1X16;
+		if (vfe_fixed_nv12(line)) {
+			fmt->width =3D camss_nv12_dimension(fmt->width);
+			fmt->height =3D camss_nv12_dimension(fmt->height);
+		}
=20
 		fmt->width =3D clamp_t(u32, fmt->width, 1, 8191);
 		fmt->height =3D clamp_t(u32, fmt->height, 1, 8191);
@@ -1841,7 +1878,7 @@ static void vfe_try_format(struct vfe_line *line,
=20
 		fmt->code =3D vfe_src_pad_code(line, fmt->code, 0, code);
=20
-		if (line->is_pix) {
+		if (line->is_pix && !vfe_fixed_nv12(line)) {
 			struct v4l2_rect *rect;
=20
 			rect =3D __vfe_get_crop(line, sd_state,=
 which);
@@ -2119,7 +2156,7 @@ static int vfe_set_format(struct v4l2_subdev=
 *sd,
 		vfe_try_format(line, sd_state, MSM_VFE_PAD_SRC, format,
 			       fmt->which);
=20
-		if (!line->is_pix)
+		if (!line->is_pix || =
vfe_fixed_nv12(line))
 			return 0;
=20
 		/* Reset sink pad compose =
selection */
@@ -2153,7 +2190,7 @@ static int vfe_get_selection(struct =
v4l2_subdev *sd,
 	struct v4l2_rect *rect;
 	int ret;
=20
-	if (!line->is_pix)
+	if (!line->is_pix || vfe_fixed_nv12(line))
 		return -EINVAL;
=20
 	if (sel->pad =3D=3D MSM_VFE_PAD_SINK)
@@ -2224,7 +2261,7 @@ static int vfe_set_selection(struct v4l2_subdev *sd,
 	struct v4l2_rect *rect;
 	int ret;
=20
-	if (!line->is_pix)
+	if (!line->is_pix || vfe_fixed_nv12(line))
 		return -EINVAL;
=20
 	if (sel->target =3D=3D V4L2_SEL_TGT_COMPOSE &&
@@ -2463,6 +2500,8 @@ int =
msm_vfe_subdev_init(struct camss *camss, struct vfe_device *vfe,
 		const struct camss_formats *f =3D l->is_pix ? res->vfe.formats_pix :
 							    res->vfe.formats_rdi;
=20
+		if (vfe_fixed_nv12(l))
+			f =3D &vfe_formats_680_raw10;
 		l->nformats =3D f->nformats;
 		l->formats =3D f->formats;
 	}
@@ -2578,6 +2617,7 @@ static bool =
vfe_pix_line_based(struct vfe_device *vfe)
 {
 	switch =
(vfe->camss->res->version) {
 	case CAMSS_8650:
+	case CAMSS_X1E80100:
 		return false;
 	default:
 		return true;
@@ -2774,8 +2814,13 @@ int =
msm_vfe_register_entities(struct vfe_device *vfe,
 			video_out->line_based=
 =3D 0;
 		}
=20
-		video_out->nformats =3D vfe->line[i].nformats;
-		video_out->formats =3D vfe->line[i].formats;
+		if =
(video_out->fixed_nv12) {
+			video_out->formats =3D formats_680_nv12;
+			video_out->nformats =3D ARRAY_SIZE(formats_680_nv12);
+		} else {
+			video_out->nformats =3D vfe->line[i].nformats;
+			video_out->formats =
=3D vfe->line[i].formats;
+		}
=20
 		snprintf(name, ARRAY_SIZE(name), =
"%s%d_%s%d",
 			 MSM_VFE_NAME, vfe->id, "video", i);
diff --git a/drivers/media/platform/qcom/camss/camss-video.c =
b/drivers/media/platform/qcom/camss/camss-video.c
index 7b4f826e67..=
1737cc3ee7 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -156,6 +156,9 @@ static int video_buf_init(struct vb2_buffer *vb)
 						&video->active_fmt.fmt.pix_mp;
 	unsigned int i;
=20
+	if (video->fixed_nv12)
+		return 0;
+
 	for (i =3D 0; i < =
format->num_planes; i++)
 		buffer->addr[i] =3D vb2_dma_contig_plane_dma_ad=
dr(vb, i);
=20
@@ -170,6 +173,36 @@ static int video_buf_init(struct =
vb2_buffer *vb)
 	return 0;
 }
=20
+/* One contiguous VB2 allocation feeds =
two byte-addressed write masters. */
+static int video_prepare_nv12(struct =
vb2_buffer *vb,
+			      const struct v4l2_pix_format_mplane *fmt)
+{
+	struct camss_buffer *buf =3D container_of(to_vb2_v4l2_buffer(vb),
+						struct camss_buffer, vb);
+	const struct v4l2_plane_pix_format =
*plane =3D &fmt->plane_fmt[0];
+	u32 stride =3D plane->bytesperline;
+	u64 base, y, bytes;
+
+	if (fmt->pixelformat !=3D V4L2_PIX_FMT_NV12 || =
fmt->num_planes !=3D 1 ||
+	    vb->num_planes !=3D 1 || fmt->width !=3D =
camss_nv12_dimension(fmt->width) ||
+	    fmt->height !=3D =
camss_nv12_dimension(fmt->height) ||
+	    stride !=3D ALIGN(fmt->width, =
16))
+		return -EINVAL;
+
+	y =3D (u64)stride * fmt->height;
+	bytes =3D y + y / 2;
+	if (bytes !=3D plane->sizeimage || bytes > =
vb2_plane_size(vb, 0))
+		return -EINVAL;
+
+	base =3D =
vb2_dma_contig_plane_dma_addr(vb, 0);
+	if (base > U32_MAX || bytes - 1 > =
U32_MAX - base)
+		return -ERANGE;
+
+	buf->addr[0] =3D base;
+	buf->addr[1] =3D base + y;
+	return 0;
+}
+
 static int =
video_buf_prepare(struct vb2_buffer *vb)
 {
 	struct vb2_v4l2_buffer *vbuf =
=3D to_vb2_v4l2_buffer(vb);
@@ -177,6 +210,13 @@ static int =
video_buf_prepare(struct vb2_buffer *vb)
 	const struct =
v4l2_pix_format_mplane *format =3D
 						&video->active_fmt.fmt.pix_mp;
 	unsigned int i;
+	int ret;
+
+	if (video->fixed_nv12) {
+		ret =3D video_prepare_nv12(vb, format);
+		if (ret)
+			return ret;
+	}
=20
 	for (i =3D 0; i < format->num_planes; i++) {
 		if =
(format->plane_fmt[i].sizeimage > vb2_plane_size(vb, i))
@@ -573,6 +613,17 @@ static int video_enum_framesizes(struct file *file, =
void *fh,
 	if (i =3D=3D video->nformats)
 		return -EINVAL;
=20
+	if (video->fixed_nv12) {
+		fsize->type =3D V4L2_FRMSIZE_TYPE_STEPWISE;
+		fsize->stepwise.min_width =3D 2;
+		fsize->stepwise.max_width =3D =
CAMSS_NV12_MAX_DIMENSION;
+		fsize->stepwise.min_height =3D 2;
+		fsize->stepwise.max_height =3D CAMSS_NV12_MAX_DIMENSION;
+		fsize->stepwise.step_width =3D 2;
+		fsize->stepwise.step_height =3D 2;
+		return 0;
+	}
+
 	fsize->type =3D V4L2_FRMSIZE_TYPE_CONTINUOUS;
 	fsize->stepwise.min_width =3D CAMSS_FRAME_MIN_WIDTH;
 	fsize->stepwise.max_width =3D CAMSS_FRAME_MAX_WIDTH;
@@ -630,6 +681,10 @@ static int __video_try_fmt(struct camss_video *video, =
struct v4l2_format *f)
 	pix_mp->pixelformat =3D fi->pixelformat;
 	pix_mp->width =3D clamp_t(u32, width, 1, CAMSS_FRAME_MAX_WIDTH);
 	pix_mp->height =3D clamp_t(u32, height, 1, max_height);
+	if (video->fixed_nv12) {
+		pix_mp->width =3D camss_nv12_dimension(width)=
;
+		pix_mp->height =3D camss_nv12_dimension(height);
+	}
 	pix_mp->num_planes =3D fi->planes;
 	for (i =3D 0; i < =
pix_mp->num_planes; i++) {
 		struct v4l2_plane_pix_format *p =3D =
&pix_mp->plane_fmt[i];
diff --git a/drivers/media/platform/qcom/camss/camss=
-video.h b/drivers/media/platform/qcom/camss/camss-video.h
index 21a951b7fe..0ecab90659 100644
--- a/drivers/media/platform/qcom/camss=
/camss-video.h
+++ b/drivers/media/platform/qcom/camss/camss-video.h
@@ -10,6 +10,7 @@
 #ifndef QC_MSM_CAMSS_VIDEO_H
 #define =
QC_MSM_CAMSS_VIDEO_H
=20
+#include <linux/minmax.h>
 #include <linux/mutex.h>
 #include <linux/videodev2.h>
 #include <media/media-entity.h>
@@ -19,6 +20,14 @@
 #include <media/v4l2-mediabus.h>
 #include <media/videobuf2-v4l2.h>
=20
+/* The full-resolution PIX path has no scaler and subsamples both axes. */
+#define CAMSS_NV12_MAX_DIMENSION	4096
+
+static inline u32 =
camss_nv12_dimension(u32 size)
+{
+	return clamp_t(u32, size, 2, =
CAMSS_NV12_MAX_DIMENSION) & ~1U;
+}
+
 struct camss_buffer {
 	struct vb2_v4l2_buffer vb;
 	dma_addr_t addr[3];
@@ -54,6 +63,7 @@ struct=
 camss_video {
 	struct mutex q_lock;
 	unsigned int bpl_alignment;
 	unsigned int line_based;
+	bool fixed_nv12;
 	const struct =
camss_format_info *formats;
 	unsigned int nformats;
 };
diff --git a/drivers/media/platform/qcom/camss/camss.c =
b/drivers/media/platform/qcom/camss/camss.c
index 123df1d259..f90d8c6ccc =
100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4430,7 +4430,7 @@ =
static const struct camss_subdev_resources vfe_res_x1e80100[] =3D {
 		.reg =3D { "vfe0" },
 		.interrupt =3D { "vfe0" },
 		.vfe =3D {
-			.line_num =3D 3,
+			.line_num =3D 4,
 			.pd_name =3D "ife0",
 			.hw_ops =3D &vfe_ops_680,
 			.formats_rdi =3D &vfe_formats_rdi_845,
@@ -4454,7 +4454,7 @@ static const struct camss_subdev_resources =
vfe_res_x1e80100[] =3D {
 		.reg =3D { "vfe1" },
 		.interrupt =3D { "vfe1"=
 },
 		.vfe =3D {
-			.line_num =3D 3,
+			.line_num =3D 4,
 			.pd_name =3D "ife1",
 			.hw_ops =3D &vfe_ops_680,
 			.formats_rdi =3D &vfe_formats_rdi_845,
@@ -5005,6 +5005,14 @@ static =
int camss_link_entities(struct camss *camss)
 					struct v4l2_subdev *csid=
 =3D &camss->csid[i].subdev;
 					struct v4l2_subdev *vfe =3D =
&camss->vfe[k].line[j].subdev;
=20
+					/* IPP completions are routed by =
hardware instance. */
+					if (camss->res->version =3D=3D CAMSS_X1E80100 =
&&
+					    j =3D=3D VFE_LINE_PIX && i !=3D k &&
+					    (camss->vfe[k].=
line[j].is_pix ||
+					     (i < camss->res->vfe_num &&
+					      camss->vfe[i].line[j].is_pix)))
+						continue;
+
 					ret =3D media_create_pad_link(&csid->entity,
 								    =
MSM_CSID_PAD_FIRST_SRC + j,
 								    &vfe->entity,
