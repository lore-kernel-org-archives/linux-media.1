Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630631;
	b=uXELtnrl8IXTLyGf8CjUuVC/wCXKW9tbE26m6xFbizDbq8JyP3jFqBXYEfjzSEpqZJg7
	 9bz6NDu/B01t4vhCIFgFVIhWb0D6572YUCCkQT5JIyPqr1jzV/t81H1zlEBDtED1iV6sN
	 UCDl6L98ilNREAjbEAQ/rSIyetUpA2azm5PTYYCv7x/hqD0bua0OHvVK29d8oVi8T/5ca
	 ExlFCrBYij7td4tIVsMuqysKYq3lYH79i2iCtV8IPsJ+sPpCGBq4l/rnLqrBkDsUVq3Df
	 5WrtI4wjsnyCB9xVf+/ZvTNE02i3Yx5BgBmKIZnGIZg1PVMgZYpuL1OuvzSZp3nVW3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2xnyyGPWVza5Z36picHLY/q+HIKx5/ZgIFgBDIj5Pfk=;
	b=aoZh+T+UGGLbJQc88rYC0z7fuarfnI+J8Z4e6pJzJRY7PT1rFxa0/n/CcJChPXVd3sw4
	 hCD2MhmMBlnENadHUdTWqueFHnLVWZ4wxiiDmqc1vlpA9P/u1T5lFXITH+7OLWbgpp03+
	 W5mJUC+YPyTV/qUrL9VLQTB7KEfh6F/hKLlteiGvJahVabDZnUgEyW/Vtqyywqvm7WdRm
	 32+X18ASYwEWx7Umzi1vn7dg5tXskFDCDQmPOphuly9rSg8qKu3VfaDSlWBc16UdPBciX
	 aZIzT6Sdo4dE8Cs0reL8AX3uCQtSd+aAILlsYR0WwVg0eV067PCk7ab+un7vVGv77bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXMe+B8X;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F8960A260D
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F8960A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXMe+B8X
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so63789325e9.3
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630629; x=1799235429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2xnyyGPWVza5Z36picHLY/q+HIKx5/ZgIFgBDIj5Pfk=;
        b=tXMe+B8X4ox9f4gwY2poS+jIrhAobR8b4Lqc8TMPc+MsiOBzdSJf7JJ8iwh62DkME/
         dsYlqrZGHNhYNmKhlJBdwogWc9aLot6BwyNEQEhrhzoQDqIPNT/h1CsUw/x1wN6jk6l8
         HFh04/R+MgkCp5CMzWh1hGYii8XPij6x9VCOHOfa/ChecdixQvMiJNSoXTUNEYkOd83z
         dtrvvJMWsHCHwhB6Tvl3N0UPMtZSbYajhTU0Wk9iqNt21tRfsCm9VnpeP+WUHbzrAcXP
         sy0EJPI39rR3LLx6YJaQT71FDyhs603iakUvXLCBa53jek0hPa3bFDLtk5wR8ELozhED
         qPAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630629; x=1799235429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2xnyyGPWVza5Z36picHLY/q+HIKx5/ZgIFgBDIj5Pfk=;
        b=MiBjPQgDc/DNow7HOkYSbaKmNn+4kXyP4tXjjjdtGNfYJjivl4XCVgKQMBdrUxKMw+
         F6nHENml81rFiYQ1Iz+YJtMfHNZr6+mhBnZvZbt88rzJbqAQq1zLBHJ6WcLGmVFYvRIi
         PhvVr7kSUReJSAXPJqMiQnRmU1/M4KkA6mtYfYS1scT2mJubC9MJbdnUcwYPJeqXn1vo
         hvUMk9tVOTWfHVgBoTlUroEBTOjzaDmEyUmcQO0N6K1rFu/cT6jU2H+BEaeTMS2iBz6N
         CbgO+f0177arhvTJwcUBRzeyHcgEtBBtxqeLfoEPN3uQ314fMFWY8Yowm42S8bAX9INO
         GBzA==
X-Forwarded-Encrypted: i=1; AL+hErFmsztwD4cW5ESz60/sKWa0Gt24nxLenL7lvKGMIjm/ICk3scXh4CPGdHMl9/TIq2GHBTYVWck+MOx3ww==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5+BNzaxnfGB1kUKYdxcF2Qy4mhJKrxFhKYCmptPZOkepDk3os
	RCSeOqGHArXsIZHyV5GjrEV7pCMgSz4qd8IQE9XMzA87+YIHcRksomet2DyeUUQCpKI=
X-Gm-Gg: AZFdTZeL32aVHPPljPEsIq8fUdSigob6cH+E//XVyTpb1msu8PW2Ui7/1Z3RvqJDINc
	vPh9d2tlD21kBBJQIoWAIYFzf9Pzy943dopv5KUOGWnQC1UtKZIDEv/V7FOEcDEaYiOV+BUh4tA
	yI2Z01wgbA9nqsE1STZ8USPaKlGB6oU7zveFNSPnsgYvDx044vdDgVUe2EZkgag2PP+BNw9xJo8
	GIiPVABZjv0h1FZmXUgyvDHIprSdRY8M8XaQKxxzZORrRq4Q4ku+AGne7KV8DEDMPror/lRX6yQ
	KSzVGtSCnAWSn7BlNZ3abbkkdRpF4xFATHsrbTI3T+e9O42tp09J28pCyd4A0F862gd7mlAZNrR
	Ka08tgGTzSXmcqWvUwk3ZI+0g140Uoz30qLxfja/LBNT/wQ2NX9h1gXQqI8lU/n+5FVn0hScopS
	kIuop1qHkRy2Bp0akyub+8LqP2vRyrX4rRqZhDeth+TdGKH9aERC4jO/+P6ziDzQOKpEMBALK9O
	6Sr3W/kXbjo1UFHXBuEdXJagzfNlsa7zzKFlxrEdFZN1CfcAlZj4rPzrG3/rhcpA3Z4Sv4klve8
	SH7ZLhi1iqXyR5wVkpKHmL4C/WkgfgH2aa5YgISkjJFU6YtW92Zv81KXmHUZTkI813afXFNSLIa
	dGE3KmEwZi5IR1HUIbwRYxrCZUA4jIScdEn+zA55E0HvBFkVk9iY=
X-Received: by 2002:a05:600c:4e54:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bdcf8b9323mr423096005e9.6.1798630629360;
        Wed, 30 Dec 2026 03:37:09 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:08 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 5/5] media: rockchip: rkvenc: Honour the requested size of the coded buffers
Date: Wed, 30 Dec 2026 12:37:02 +0100
Message-ID: <20261230113702.1817047-6-b2rancourt@gmail.com>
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

The driver ignores the sizeimage of the CAPTURE format. A picture that
does not fit at the highest QP allowed by the application is lost,
although the application asked for a larger buffer: at 1920x1080 in
H.264, with a highest QP of 32, an I frame of noise takes 1.19 MB and
the buffer has 1.04 MB.

Use the requested size, clamped between the current default and the size
of a raw picture. Both depend on the OUTPUT format, which is set after
the CAPTURE format in the stateful encoder interface, so keep the
request as is.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../platform/rockchip/rkvenc/rkvenc-v4l2.c    | 42 +++++++++++--------
 .../media/platform/rockchip/rkvenc/rkvenc.h   |  1 +
 2 files changed, 25 insertions(+), 18 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
index f0a565a..b2f0d36 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
@@ -244,16 +244,28 @@ static u32 rkvenc_output_plane_size(struct rkvenc_ctx *ctx, unsigned int plane)
 	return plane == 0 ? bpl * h : bpl * h / 2;
 }
 
-static u32 rkvenc_capture_size(struct rkvenc_ctx *ctx)
+/*
+ * User space may ask for larger buffers, up to the size of a raw frame, so that
+ * a complex picture fits without going over its highest QP.
+ */
+static u32 rkvenc_coded_size(u32 fourcc, u32 width, u32 height, u32 requested)
 {
-	if (ctx->codec == RKVENC_CODEC_H264) {
-		u32 mbw = ALIGN(ctx->width, 16) / 16;
-		u32 mbh = ALIGN(ctx->height, 16) / 16;
+	u32 size = width * height / 2;
 
-		return min(mbw * mbh * 400, ctx->width * ctx->height / 2) +
-		       RKVENC_HDR_MAX;
+	if (rkvenc_is_h264(fourcc)) {
+		u32 mbw = ALIGN(width, 16) / 16;
+		u32 mbh = ALIGN(height, 16) / 16;
+
+		size = min(mbw * mbh * 400, size);
 	}
-	return ctx->width * ctx->height / 2 + RKVENC_HDR_MAX;
+	return clamp(requested, size + RKVENC_HDR_MAX,
+		     width * height * 3 / 2 + RKVENC_HDR_MAX);
+}
+
+static u32 rkvenc_capture_size(struct rkvenc_ctx *ctx)
+{
+	return rkvenc_coded_size(ctx->coded_fourcc, ctx->width, ctx->height,
+				 ctx->coded_size);
 }
 
 static int rkvenc_queue_setup(struct vb2_queue *vq, unsigned int *num_buffers,
@@ -815,17 +827,9 @@ static void rkvenc_try_fmt_vid_cap(struct rkvenc_ctx *ctx, struct v4l2_format *f
 	pix->num_planes = 1;
 	pix->plane_fmt[0].bytesperline = 0;
 
-	if (fmt->fourcc == V4L2_PIX_FMT_H264) {
-		u32 mbw = ALIGN(pix->width, 16) / 16;
-		u32 mbh = ALIGN(pix->height, 16) / 16;
-
-		pix->plane_fmt[0].sizeimage =
-			min(mbw * mbh * 400, pix->width * pix->height / 2) +
-			RKVENC_HDR_MAX;
-	} else {
-		pix->plane_fmt[0].sizeimage =
-			pix->width * pix->height / 2 + RKVENC_HDR_MAX;
-	}
+	pix->plane_fmt[0].sizeimage =
+		rkvenc_coded_size(fmt->fourcc, pix->width, pix->height,
+				  pix->plane_fmt[0].sizeimage);
 }
 
 static int rkvenc_try_fmt_vid_out_ioctl(struct file *file, void *priv,
@@ -876,6 +880,8 @@ static int rkvenc_s_fmt_vid_cap(struct file *file, void *priv,
 	if (vb2_is_busy(vq))
 		return -EBUSY;
 
+	/* The limits depend on the OUTPUT format, which may be set later */
+	ctx->coded_size = f->fmt.pix_mp.plane_fmt[0].sizeimage;
 	rkvenc_try_fmt_vid_cap(ctx, f);
 	ctx->coded_fourcc = f->fmt.pix_mp.pixelformat;
 	ctx->codec = rkvenc_is_h264(f->fmt.pix_mp.pixelformat) ?
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc.h b/drivers/media/platform/rockchip/rkvenc/rkvenc.h
index e99246a..9d027d8 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc.h
@@ -162,6 +162,7 @@ struct rkvenc_ctx {
 
 	u32 src_fourcc;
 	u32 coded_fourcc;
+	u32 coded_size; /* requested by user space */
 	enum rkvenc_codec codec;
 	u32 width;
 	u32 height;
-- 
2.56.1

