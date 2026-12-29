Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575242;
	b=r1ZCaFnjVFXyJbFqYrmY8q6gh0BHrsra2MU/H1Ojq8Yagt+Ei1zhy2wWmPjFI4KOmCRh
	 +o66LcB4T2jB/Aw320St6+PTeZ4S4CVCJufqFUOPhBh8LyTospUQDi8/Iso+2l+RreA14
	 7H4qJXUIx3WmWkTT0/1ldDXZkbrf1rXQmS7RGZRkzWSWhfp2y+OeVaSvS0YMJWNl/Mdno
	 RHSBdhQgVzCKsHk2u+lSjoYa6rcR8Q00pbUFns932z/N1nyNwHm4YdhBShiaaPqujnCa0
	 XM2b5/GUUeDZ6nKC/Oandao4rjI8zs2Tj5g5RzoOt5R7mKbpwyrI4GhMhOyFbRcnCaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3VkCzGiRamq1GtVk0/+uCJnykJwEMRNRIgJFOoPk+1k=;
	b=vwq5h0vkO/axh9d3tkOo4jLuAd1X/1dMoQy/WxuB3EOB+jxM18AMKhMUHiDNBh2gbRXv
	 T7teHvO6B/ObiDMGHV9P/nQbXKyXugk+csDrcqtZVdF9FORNt3LJew0Uuwl7FKkM2YTdR
	 3OW+o0NrKAH4cponcU1TQ60WkaCcPLEC9KjLYUMKqMevd1ZfKx5oGSTZUdcH4PeqOIIvl
	 L/Rl5FdOVeNtD4FcTYfr9zznUC7EmEd+VTPRMCSJB+qpamdQLZfy6x0fkpUvbu93Tcz1R
	 btXsLGARQeEY4kAZJ6MMQ6ZdyxD5hvWuf/8FgAbcRMZUMc5CQof6Xj+mE0pajitAx+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPSn4l1T;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9F9606A31F
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 20:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB9F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPSn4l1T
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbe3eafe2aso913636a91.1
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 12:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575241; x=1799180041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VkCzGiRamq1GtVk0/+uCJnykJwEMRNRIgJFOoPk+1k=;
        b=fPSn4l1T8/USP8jlFI30qvqE9c3y8KVa161T5b3ICZ+QFm1MVBz+JAFWbbozLYLf28
         uSCS+D1nUHcYQgwDrWd8UY7dSRtrb3iIJKT+oxpg9dpx/1rqciGe1PyM0sLPiY/oeski
         Teamr54DyIMt7FvLCGW3c4JwRSe25l1yP3sylrxVUYECCsQgOG5rck7Js8+ukoejQnDS
         yhhJARxpvsMYq1sgnc7VGgy6CN+WulvpYmpV8IRBEWTjkPKfFXJQTpk3NuyjOCZ12aWx
         BtpsNmIi5qlaadZaH2HTBrIsEs9NHnfqYYEyAyt6vHFMGFko2NjVFdi3S2oM4Dw0MLem
         dLMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575241; x=1799180041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VkCzGiRamq1GtVk0/+uCJnykJwEMRNRIgJFOoPk+1k=;
        b=xVunSMkwk9cADsm0mDh8RbSgtN/hPGZ8fBWnLJvlvJ8wZbxihqYlhjoKroCtl+gFFb
         Ne+Bk2/Bnpbgv3W98QgLcwzJhTul7FkBjjbXaUiYGQlYV5WTNBpiEnk4pK75DEIsKo+K
         adRoA49mAxNEIlH9+DyuYDd+Ee12gc3MxMSCQfLukCb2KAIAar35//HnuKI15lfiYNXU
         Q7sSeAjKXIeNVWe+4qY9hRMavDlwbQwM0td6zbOC5a9J0Po9MxpRsioxXctHVmo8yVPv
         wxXxYv6y3sSMQCgunWkIviQJk4F+lz/lBi2jP9MkWh0KPdGevGlI5Dymy2veegpXOQkO
         wZ+w==
X-Gm-Message-State: AB4q+uEtK6j5VWHh+Io3SVHokcI3ehVMYskfgkDFKM2fPNulHd5hoYRj
	VgbvdJGII+Yoh7erE0cpIhHnfzTVGflu7rBhZXBRtPp9W9psx6S608cyCPQgYP2Z
X-Gm-Gg: AZFdTZed1uIptaL2AkJDPirdUSt5coU2vxYjvT2gLnmymvagmYBm/joazWtET6CCOog
	Fd/pOI+uOqPXVNQkxIkPVW1gqAP32DHL8Kcw8Prdm0qp8SG4SC1Me1thDmwYUYWMKEB226WX2P0
	aejLVt7HOW6xUEexnmA+dmaxo/WijgX0Y2Qvd+s9JnQmanP9bEGxipGnxnxNHLfLkv2aDrVCTIk
	rTyvEpOYVQHTbMZqWzS9p3xerwyJD/RElQTqHDwRa8CCqXiHlDmcvP245CPuf6Yd23oM9DilSj9
	lPUmz3nV1BRcAMR67N33IdWalpnWysVCCn8bvfYgrrr0WnQcHgnB1kbNiw28xXl95Azb7MpygqF
	Svfuon+SWrYVv81nv14DngYP1wAduOvdPPKaXbPQF8wQX/ErUF/Pv+S9R56V0KyfjITEwjTq4zO
	YVetrhiJMjQNVv2bId8YReoRB0w+1Nl45Nz7zzeDU9HAsh/dJ9gLXsSoFfvw81VSjL7hhdLhgIf
	FueFxsjDAnjIcDi9RY41vFQ6gCW0uuPAdLkV0K9kOxLsxg/k/FgEIYA0Qqoj5anE+2GFZm+YWMK
	BKiPHy20M3aroLjkTpelBbrKp4yh772ZUAtHBi4bIoaZyuPGnGyQJa2Ke9kOvOWEQrZ0PmC8IqK
	E7dNB91U=
X-Received: by 2002:a17:90b:2807:b0:3b9:8f5a:9b2a with SMTP id 98e67ed59e1d1-3bbbaf8b614mr32545817a91.1.1798575241150;
        Tue, 29 Dec 2026 12:14:01 -0800 (PST)
Received: from FAIZEL-KB.. ([2001:569:52f5:4b00:be8f:1611:d40d:b485])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm48067088a91.5.2026.12.29.12.13.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:14:00 -0800 (PST)
From: Faizel K B <faizel.kb@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Robert Mader <robert.mader@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	libcamera-devel@lists.libcamera.org,
	linux-kernel@vger.kernel.org,
	Faizel K B <faizel.kb@gmail.com>
Subject: [PATCH v3 1/2] media: v4l2-common: Add max_bytesperline to v4l2_fill_pixfmt_mp_aligned()
Date: Tue, 29 Dec 2026 13:13:34 -0700
Message-ID: <20261229201335.583822-2-faizel.kb@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229201335.583822-1-faizel.kb@gmail.com>
References: <20261229201335.583822-1-faizel.kb@gmail.com>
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

v4l2_fill_pixfmt_mp_aligned() always sets bytesperline to the minimum
for the given width, so a larger bytesperline requested by userspace is
lost, and drivers that support it have to handle it themselves.

Add a max_bytesperline argument. If it is not 0, a larger bytesperline
requested for plane 0 is aligned and kept, up to that limit. The strides
of the other planes are derived from it, and sizeimage is updated.
Existing callers pass 0 and are unchanged.

Move the stride alignment multiplier from v4l2_format_plane_stride()
to a new v4l2_format_plane_alignment() function, so that it is also
used for the requested bytesperline.

Signed-off-by: Faizel K B <faizel.kb@gmail.com>
---
 drivers/media/platform/rockchip/rga/rga.c |   6 +-
 drivers/media/v4l2-core/v4l2-common.c     | 113 ++++++++++++++++++----
 include/media/v4l2-common.h               |  14 ++-
 3 files changed, 108 insertions(+), 25 deletions(-)

diff --git a/drivers/media/platform/rockchip/rga/rga.c b/drivers/media/platform/rockchip/rga/rga.c
index 543a0da75572..0e84a1a72855 100644
--- a/drivers/media/platform/rockchip/rga/rga.c
+++ b/drivers/media/platform/rockchip/rga/rga.c
@@ -280,11 +280,11 @@ static int rga_open(struct file *file)
 
 	ctx->in.fmt = rga->hw->adjust_and_map_format(ctx, &ctx->in.pix, true);
 	v4l2_fill_pixfmt_mp_aligned(&ctx->in.pix, ctx->in.pix.pixelformat,
-				    def_width, def_height, rga->hw->stride_alignment);
+				    def_width, def_height, rga->hw->stride_alignment, 0);
 	ctx->out.fmt =
 		rga->hw->adjust_and_map_format(ctx, &ctx->out.pix, false);
 	v4l2_fill_pixfmt_mp_aligned(&ctx->out.pix, ctx->out.pix.pixelformat,
-				    def_width, def_height, rga->hw->stride_alignment);
+				    def_width, def_height, rga->hw->stride_alignment, 0);
 
 	if (mutex_lock_interruptible(&rga->mutex)) {
 		ret = -ERESTARTSYS;
@@ -438,7 +438,7 @@ static int vidioc_try_fmt(struct file *file, void *priv, struct v4l2_format *f)
 
 	v4l2_apply_frmsize_constraints(&pix_fmt->width, &pix_fmt->height, &frmsize);
 	v4l2_fill_pixfmt_mp_aligned(pix_fmt, pix_fmt->pixelformat,
-				    pix_fmt->width, pix_fmt->height, hw->stride_alignment);
+				    pix_fmt->width, pix_fmt->height, hw->stride_alignment, 0);
 	pix_fmt->field = V4L2_FIELD_NONE;
 
 	return 0;
diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-core/v4l2-common.c
index 8d5020e3d5e2..f4d4a3260119 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -433,6 +433,30 @@ static inline unsigned int v4l2_format_block_height(const struct v4l2_format_inf
 	return info->block_h[plane];
 }
 
+static inline unsigned int v4l2_format_plane_alignment(const struct v4l2_format_info *info,
+						       int plane, unsigned int byte_alignment)
+{
+	/*
+	 * Formats with a single memory plane derive the stride of the
+	 * other planes from the y stride. To avoid hardware or software
+	 * deriving a different stride for the composite plane,
+	 * multiply the alignment accordingly.
+	 *
+	 * It assumes the following format properties:
+	 * - bpp_div[0] == bpp_div[1]
+	 * - The multiplication factor doesn't differ between the non y planes
+	 * - The multiplication factor is a power of 2
+	 */
+	if (info->mem_planes == 1 && info->comp_planes > 1) {
+		if (plane == 0)
+			byte_alignment *= DIV_ROUND_UP(info->hdiv * info->bpp[0], info->bpp[1]);
+		else
+			byte_alignment *= DIV_ROUND_UP(info->bpp[1], info->hdiv * info->bpp[0]);
+	}
+
+	return byte_alignment;
+}
+
 static inline unsigned int v4l2_format_plane_stride(const struct v4l2_format_info *info, int plane,
 						    unsigned int width, unsigned int byte_alignment)
 {
@@ -440,27 +464,9 @@ static inline unsigned int v4l2_format_plane_stride(const struct v4l2_format_inf
 	unsigned int aligned_width =
 		ALIGN(width, v4l2_format_block_width(info, plane));
 
-	/*
-	 * Formats with a single memory plane derive the stride of the
-	 * other planes from the y stride. To avoid hardware or software
-	 * deriving a different stride for the composite plane,
-	 * multiply the alignment accordingly.
-	 *
-	 * It assumes the following format properties:
-	 * - bpp_div[0] == bpp_div[1]
-	 * - The multiplication factor doesn't differ between the non y planes
-	 * - The multiplication factor is a power of 2
-	 */
-	if (info->mem_planes == 1 && info->comp_planes > 1) {
-		if (plane == 0)
-			byte_alignment *= DIV_ROUND_UP(info->hdiv * info->bpp[0], info->bpp[1]);
-		else
-			byte_alignment *= DIV_ROUND_UP(info->bpp[1], info->hdiv * info->bpp[0]);
-	}
-
 	return ALIGN(DIV_ROUND_UP(aligned_width, hdiv) * info->bpp[plane] /
 			     info->bpp_div[plane],
-		     byte_alignment);
+		     v4l2_format_plane_alignment(info, plane, byte_alignment));
 }
 
 static inline unsigned int v4l2_format_plane_height(const struct v4l2_format_info *info, int plane,
@@ -498,18 +504,80 @@ void v4l2_apply_frmsize_constraints(u32 *width, u32 *height,
 }
 EXPORT_SYMBOL_GPL(v4l2_apply_frmsize_constraints);
 
+/*
+ * Keep the requested plane 0 bytesperline if it is larger than the minimum
+ * already filled in. The strides of the other planes are derived from it,
+ * and each stride is aligned as in v4l2_format_plane_stride(). If any stride
+ * is larger than max_bytesperline, or any sizeimage doesn't fit in 32 bits,
+ * the minimum is kept.
+ */
+static void v4l2_fill_requested_bytesperline(struct v4l2_pix_format_mplane *pixfmt,
+					     const struct v4l2_format_info *info,
+					     u32 height, u8 stride_alignment,
+					     u32 req_bpl, u32 max_bytesperline)
+{
+	u32 stride[4], size[4];
+	u64 bpl = 0, total = 0;
+	int i;
+
+	if (req_bpl <= pixfmt->plane_fmt[0].bytesperline ||
+	    v4l2_format_block_width(info, 0) > 1)
+		return;
+
+	for (i = 0; i < info->comp_planes; i++) {
+		u64 s, sz;
+
+		if (i == 0)
+			s = req_bpl;
+		else
+			s = div_u64(bpl * info->bpp[i],
+				    info->hdiv * info->bpp[0]);
+
+		s = ALIGN(s, v4l2_format_plane_alignment(info, i,
+							 stride_alignment));
+		if (i == 0)
+			bpl = s;
+
+		sz = s * v4l2_format_plane_height(info, i, height);
+
+		if (s > max_bytesperline || sz > U32_MAX)
+			return;
+
+		stride[i] = s;
+		size[i] = sz;
+		total += sz;
+	}
+
+	if (info->mem_planes == 1) {
+		if (total > U32_MAX)
+			return;
+		pixfmt->plane_fmt[0].bytesperline = stride[0];
+		pixfmt->plane_fmt[0].sizeimage = total;
+	} else {
+		for (i = 0; i < info->comp_planes; i++) {
+			pixfmt->plane_fmt[i].bytesperline = stride[i];
+			pixfmt->plane_fmt[i].sizeimage = size[i];
+		}
+	}
+}
+
 int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
 				u32 pixelformat, u32 width, u32 height,
-				u8 stride_alignment)
+				u8 stride_alignment, u32 max_bytesperline)
 {
 	const struct v4l2_format_info *info;
 	struct v4l2_plane_pix_format *plane;
+	u32 req_bpl = 0;
 	int i;
 
 	info = v4l2_format_info(pixelformat);
 	if (!info)
 		return -EINVAL;
 
+	/* Read the requested bytesperline before it is overwritten. */
+	if (max_bytesperline && pixfmt->num_planes)
+		req_bpl = pixfmt->plane_fmt[0].bytesperline;
+
 	pixfmt->width = width;
 	pixfmt->height = height;
 	pixfmt->pixelformat = pixelformat;
@@ -535,6 +603,11 @@ int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
 				v4l2_format_plane_height(info, i, height);
 		}
 	}
+
+	if (req_bpl)
+		v4l2_fill_requested_bytesperline(pixfmt, info, height,
+						 stride_alignment, req_bpl,
+						 max_bytesperline);
 	return 0;
 }
 EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt_mp_aligned);
diff --git a/include/media/v4l2-common.h b/include/media/v4l2-common.h
index 33f5713734cb..9beca133d083 100644
--- a/include/media/v4l2-common.h
+++ b/include/media/v4l2-common.h
@@ -600,6 +600,8 @@ static inline int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt,
  * @width: image width in pixels
  * @height: image height in pixels
  * @stride_alignment: stride alignment in bytes; must be a power of 2
+ * @max_bytesperline: largest bytesperline supported, or 0 to always use
+ *	the minimum
  *
  * Fills all fields of @pixfmt for the given pixel format, dimensions, and
  * stride alignment.
@@ -616,16 +618,24 @@ static inline int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt,
  * bytesperline is independently rounded up to @stride_alignment, and each
  * plane's sizeimage is set to bytesperline multiplied by the plane height.
  *
+ * If @max_bytesperline is not 0, @pixfmt->plane_fmt[0].bytesperline is read
+ * as the requested stride, so it must be initialised. If it is larger than
+ * the minimum, it is aligned and kept, and the strides of the other planes
+ * are derived from it. If any resulting stride is larger than
+ * @max_bytesperline, or any sizeimage doesn't fit in 32 bits, the minimum
+ * is used. Tiled formats always use the minimum.
+ *
  * Return: 0 on success, -EINVAL if @pixelformat is unknown.
  */
 int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
 				u32 pixelformat, u32 width, u32 height,
-				u8 stride_alignment);
+				u8 stride_alignment, u32 max_bytesperline);
 
 static inline int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *pixfmt,
 				      u32 pixelformat, u32 width, u32 height)
 {
-	return v4l2_fill_pixfmt_mp_aligned(pixfmt, pixelformat, width, height, 1);
+	return v4l2_fill_pixfmt_mp_aligned(pixfmt, pixelformat, width, height,
+					   1, 0);
 }
 
 /**
-- 
2.43.0

