Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985699;
	b=LG+SI5oiW6WU5eI6G6SYkE8azoG+d795I1KGHxDC3IDVLkoqnari2YO3CJVyZMXbPuVE
	 2MPG/nTFUQb66wWH4qULjDpHSh2owPQsbvGpzUpgSmdq3BHbXuINEajmt8Lv8dpe0YS3d
	 2k2tP82gHrc0aj2M+VZRn4iCCEv3kbx2q3kGJIYVikULFKqr+AouJvnr9z93b3W5ZimS4
	 P7w/64gA49OjIwqEs1g2taUkHLQo5JxXmfBCiGoDNpmqJyQNsMWEE7cCXzbrZ+bb9/E4Y
	 TDOj0/r0vOMGu9Tg/AMOuEQuO0sMvzjZw7aNdQQAkeAmvEFFmxlyjiE1cnOUv9oujnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985699;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=MYBzvIZ+9lMBUrHP6aiIGyuIhQztxfwejHECqmtJhRo=;
	b=Kj126Qi1nfs5yn7qUXq7pGpX0qg2eA1IUQCOyCjAab6VsYNfCmGzoktg4B7D+Yg8GEvu
	 59i3dV71tKubXJkyaGnpoeU0MwWNf1Ua7AzQrWSTcqwNYeQ2GIiH5gkLd8LMiRGOCC6JY
	 JluEeW3CB6vpANk5c8sgG1ZtBZ7dZn7RY1GNT0UVBKG7lK4JXKbIJq3nWkyEEa9aE5uqP
	 8e22sw8zWYVa/RR+RsaonVa1Z5ryGbSxsZsWL1j2Dcjf+VP5ZKF6AJkDXFvTQ2g7BBDdr
	 0YhlUGiBrmdZZ8zpdo7m5y7eoGHZWz6t9Hlun9ak8BCZ3okyLoYiQAjE00+8tGlgJ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Tu+AUHb3;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5EB606A31A;
	Wed, 23 Dec 2026 00:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D5EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Tu+AUHb3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=MY
	BzvIZ+9lMBUrHP6aiIGyuIhQztxfwejHECqmtJhRo=; b=Tu+AUHb3zTU1IlK1n0
	AbVpoXQWPPHZo8ROsx5+qJXc514IcYfzdo+jqHKnljoq5bjjdFEH/77m1uQ0uETU
	7hXSzvmCZtDc8BeKPPqnKgwOEIlkXeQwoXm+CQvjTl3ZiQ0ZsD0njLGywyk3mtGo
	QPz6jbGyFRxUwzg7os7xeJWhM=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXtCFzFStr1WKEQg--.40947S2;
	Wed, 23 Dec 2026 08:27:32 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: cedrus: align linear YUV output stride to 64 bytes
Date: Wed, 23 Dec 2026 08:27:24 +0800
Message-ID: <20261223002724.1901229-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wDXtCFzFStr1WKEQg--.40947S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuryDWry3Wr1xCFWxuryUKFg_yoW5Cr1rpr
	4jka1qya9rJa1rK3y7JF18XFy5W34kXFyF93s3A3W7uFyrJF97Xryfta4UArs8u393u342
	yF15Gw1xCw1vyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U6GQgUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hQIPGsrFXR7GAAA3M

On H616, a 720-pixel-wide H.264 stream decodes I-frames correctly but
P/B frames are corrupted with the current 16-byte aligned stride, while
widths that are already 32-byte aligned (704, 736, 768) work.

Align the linear NV12/NV21/YUV420/YVU420 stride to 64 bytes in
cedrus_prepare_format().  cedrus_dst_format_set() now uses the
negotiated bytesperline for the chroma plane size and stride registers,
so the hardware configuration always matches the buffer layout.

Tested on RG35XX-SP (H616): 720x480, 720x540 and 720x544 H.264 P/B now
match software decode 60/60; 640x480, 704x480, 736x480, 768x480 and
1280x720 are unchanged.

AI assistance: the code change and commit message were drafted with
the help of an AI coding assistant (Claude), then reviewed and edited
by the submitter.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_hw.c b/drivers/staging/media/sunxi/cedrus/cedrus_hw.c
index fd22115..f43dfb2 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_hw.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_hw.c
@@ -84,8 +84,8 @@ void cedrus_engine_disable(struct cedrus_dev *dev)
 void cedrus_dst_format_set(struct cedrus_dev *dev,
 			   struct v4l2_pix_format *fmt)
 {
-	unsigned int width = fmt->width;
 	unsigned int height = fmt->height;
+	unsigned int stride = fmt->bytesperline;
 	u32 chroma_size;
 	u32 reg;
 
@@ -94,7 +94,7 @@ void cedrus_dst_format_set(struct cedrus_dev *dev,
 	case V4L2_PIX_FMT_NV21:
 	case V4L2_PIX_FMT_YUV420:
 	case V4L2_PIX_FMT_YVU420:
-		chroma_size = ALIGN(width, 16) * ALIGN(height, 16) / 2;
+		chroma_size = stride * ALIGN(height, 16) / 2;
 
 		switch (fmt->pixelformat) {
 		case V4L2_PIX_FMT_NV12:
@@ -116,8 +116,8 @@ void cedrus_dst_format_set(struct cedrus_dev *dev,
 		reg = chroma_size / 2;
 		cedrus_write(dev, VE_PRIMARY_CHROMA_BUF_LEN, reg);
 
-		reg = VE_PRIMARY_FB_LINE_STRIDE_LUMA(ALIGN(width, 16)) |
-		      VE_PRIMARY_FB_LINE_STRIDE_CHROMA(ALIGN(width, 16) / 2);
+		reg = VE_PRIMARY_FB_LINE_STRIDE_LUMA(stride) |
+		      VE_PRIMARY_FB_LINE_STRIDE_CHROMA(stride / 2);
 		cedrus_write(dev, VE_PRIMARY_FB_LINE_STRIDE, reg);
 
 		break;
diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_video.c b/drivers/staging/media/sunxi/cedrus/cedrus_video.c
index 2521315..e9db601 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_video.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_video.c
@@ -148,8 +148,12 @@ void cedrus_prepare_format(struct v4l2_pix_format *pix_fmt)
 	case V4L2_PIX_FMT_NV21:
 	case V4L2_PIX_FMT_YUV420:
 	case V4L2_PIX_FMT_YVU420:
-		/* 16-aligned stride. */
-		bytesperline = ALIGN(width, 16);
+		/*
+		 * Use a 64-byte aligned stride.  With the previous 16-byte
+		 * alignment a 720-pixel-wide H.264 stream on H616 decodes
+		 * I-frames but corrupts P/B frames.
+		 */
+		bytesperline = ALIGN(width, 64);
 
 		/* 16-aligned height. */
 		height = ALIGN(height, 16);

-- 
2.56.1

