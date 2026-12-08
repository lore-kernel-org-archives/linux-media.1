Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774063;
	b=eLRRC1n43R/rftuMtvCYldEVsTDnGpp365zpNnd6eMOy929l6aNd2sNce51+r3maT4v3
	 Gt6oV+kUvroPFjcq7KkbK+Z9jnPwl/83Q+oklsxwe1GjXil5rbz/bQfWf5hEGj3laDEoX
	 yI9DmMwgfPFaelE8+iDwn7WbboOS9T1ko8zlBIYnkdXyRv0VTp1KrSI1CpvPbJvIhhCQk
	 ndQ1AjUXk1BbZVhzSwF3mrogTdrrjD2Do4CYZlTs3viGBLUvDKXHtpMys6ALh7hk2RxiD
	 NMc9XmBX1v6xH5p0WsKL0nLmWtuIXvdANyPJbZ/Fn/p99KmQgxsnj+ZMofTnu23evAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774063;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=cU7I1fm6pc1OXbTuCFY9uX2NclhCijcclYriXcDHkxk=;
	b=rzZn8QNSvNHI75Trperu5ysj2UtZh7ornqfNh19d6d/fUkV76aHE9KtrClq16GSte5kk
	 OXaIgxmfe0lPkqstTNGRVrUiKRZg/Gu+G5KmdPLxYG5La4iXhLk1V5PUeoZeh2v1qpAx0
	 rI+VHf57FDSnbihsG8SXE7bm4l343X/Z4nzc4NN14Ya3yphWhbcR9MNTBffWABXxNidoR
	 yU/U5WMloFB3mIQwYKUup4TDNSG+7sD9/K97Gsu0g4BGGQS/eACM8Qipct/OHQZNzOTh9
	 +TInr7WTtrbSonOJxB1kHc4uWe+AoiKLUVD+hIrJATH+T/NBgNeZhXXj7h1WfpYGOZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvBKwQkY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F6E606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 23:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvBKwQkY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DE1F1F00936;
	Tue,  8 Dec 2026 23:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796774063;
	bh=cU7I1fm6pc1OXbTuCFY9uX2NclhCijcclYriXcDHkxk=;
	h=From:Date:Subject:To:Cc;
	b=kvBKwQkYzZTirU7YDR5pRp7ZMTrYYVCs4DLfu/RIO4tQjB+T8UmN1iAcHTE6uLSGM
	 U6NdXySEBwQoDnfdgB4mtO2IcCtrLTJJECqVQK1VHXCtQyR4If3SjliFfF7jUJ4Kf7
	 7iy1RVFj/iGRfeI5WCSNQsqH/pt6li+KdRQq4GLD0ou5OyIkGHxDWAjozj/iVyE6rB
	 IjEjshM8pm9lPstSXdv6LZGd+Hb4ub3/iC5GEkcn++Lzr4QD3cGQD+8tOtm1aiYZNq
	 ND5EifqcIqvQmIibboUD5LTHH5EVhqDQfQqfg1xeItwwLdTo1rukpQGPYLOCYV58Y3
	 qsgLVBj+d2hVA==
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 09 Dec 2026 00:54:16 +0100
Subject: [PATCH] media: rzv2h-ivc: Preserve the requested input stride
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
Message-Id: <20261209-b4-mali-c55-renesas-ivc-fix-v1-1-411fdc716852@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwG4KuE/9lAzabMXmXsoda4BbY6GhBBv
 Lvgd4Bvh2s1dUTaUXU1t6UgUtsQ8ieVt7JNiAQJ0rcSBh7v/Etf49x1XLWoJ2dbM8+2sdzCMIm
 k0MsDDeFfdbbt2p+v4zgBvMQ9eG0AAAA=
X-Change-ID: 20261209-b4-mali-c55-renesas-ivc-fix-2309d22a0628
To: linux-media@vger.kernel.org
Cc: Daniel Scally <dan.scally@ideasonboard.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

The IVC resets bytesperline to the minimum packed line size even
when userspace supplies the stride of the input buffer.

The CRU on RZ/V2H aligns its capture stride to 128 bytes.
For 3864-pixel CRU-packed RAW10 frames the CRU writes rows
5248 bytes apart, while the IVC advances 5152 bytes per row,
corrupting the image fed to the ISP.

Keep the requested stride within the minimum line size and
the 16-bit stride register's range. Recalculate sizeimage from
the selected stride so buffer size checks include padding.

This fixes image capture with the imx415 camera module.

Fixes: f0b3984d821b ("media: platform: Add Renesas Input Video Control block driver")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
LLM-assisted patch.
---
 drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc-video.c | 7 +++++++
 drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc.h       | 1 +
 2 files changed, 8 insertions(+)

diff --git a/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc-video.c b/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc-video.c
index 932fed38cf3f..d5fb9dc3b029 100644
--- a/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc-video.c
+++ b/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc-video.c
@@ -370,6 +370,9 @@ static int rzv2h_ivc_g_fmt_vid_out(struct file *file, void *fh,
 static void rzv2h_ivc_try_fmt(struct v4l2_pix_format_mplane *pix,
 			      const struct rzv2h_ivc_format *fmt)
 {
+	struct v4l2_plane_pix_format *plane = &pix->plane_fmt[0];
+	u32 stride = plane->bytesperline;
+
 	pix->pixelformat = fmt->fourcc;
 
 	pix->width = clamp(pix->width, RZV2H_IVC_MIN_WIDTH,
@@ -385,6 +388,10 @@ static void rzv2h_ivc_try_fmt(struct v4l2_pix_format_mplane *pix,
 							  pix->ycbcr_enc);
 
 	v4l2_fill_pixfmt_mp(pix, pix->pixelformat, pix->width, pix->height);
+	/* The input buffer may have padding added by the capture device. */
+	plane->bytesperline = clamp_t(u32, stride, plane->bytesperline,
+				    FIELD_MAX(RZV2H_IVC_AXIRX_STRD_FIELD_STR));
+	plane->sizeimage = plane->bytesperline * pix->height;
 }
 
 static void rzv2h_ivc_set_format(struct rzv2h_ivc *ivc,
diff --git a/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc.h b/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc.h
index 6f644ba796a9..e5a1b45fcb95 100644
--- a/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc.h
+++ b/drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc.h
@@ -37,6 +37,7 @@
 #define RZV2H_IVC_REG_AXIRX_BLANK			0x0028
 #define RZV2H_IVC_AXIRX_BLANK_FIELD_VBLANK		GENMASK(25, 16)
 #define RZV2H_IVC_REG_AXIRX_STRD			0x0030
+#define RZV2H_IVC_AXIRX_STRD_FIELD_STR		GENMASK(15, 0)
 #define RZV2H_IVC_REG_AXIRX_ISSU			0x0040
 #define RZV2H_IVC_REG_AXIRX_ERACT			0x0048
 #define RZV2H_IVC_REG_FM_CONTEXT			0x0100

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261209-b4-mali-c55-renesas-ivc-fix-2309d22a0628

Best regards,
--  
Linus Walleij <linusw@kernel.org>

