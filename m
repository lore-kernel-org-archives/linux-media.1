Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630626;
	b=VgYoNuWAoEQlKzaCH963v3lxyBZ4vXKnvH4zMQsSbnyOrs/YnwDu/SCATWaX7JGgpRlc
	 KUzdSW+ug0tfe00tyvtnVaYFBsVUfE3wbIYE89eOvU+c5FOGZO3kfgNUPQhC8iKa+DmDx
	 FV5mlAdp/qrEiKMFwkoenZUUXPtx6i3/BsADeLyTrD9Gw40p6vPWsSqxT1dzwNd9sdSM4
	 IaBoiYP4NXxJL8Eo6NMx3pl+DnwSRKBKBeEXBWd2V7FuWUDshYtIO7EK2v0m9jveUD9iL
	 WzClL3WPP0eISeEvyiXpCcUdSjzh5+k8il+5qKGCwpLDboi/+k8w+ANZ+PbePh/zZeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iv/M4HWiUvVa/kJTRsO/N7fXdcSKdRrGwsW60ExLrhU=;
	b=x2mGK+/3kjbU/JGQEfUvB/qZ4vCf+gNaO3rih9qP/kEIB4bQdvsmgUO3dglfARGRlZ/1
	 cEPbzHGvFHVwu69QCu41MkDFJftQ/nugIbOYUg+NeeyDPKsCqSXrdvTNLOmCxHVUQlhst
	 XVmYt9ISbcyWpfqwM8+uM8X22mvtFM4xZi4lrkRqZ0rnX4AfRKRs781rO/dgrM3PL41iB
	 oE+M6SkObBzCwRDskzLW2jx/XiJLDNSXwW54JSzFuHrGpe0wqFhwXo7iQ0yUNtCndP48Y
	 zx3fx7N0vfo4r0crzKoXblFOIXnhUFqp5TCExAo8FU8q6GEF1gPRlUJLAUcbfx0/5FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvjAUQbP;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAFD60A2639
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DAFD60A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvjAUQbP
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so9110955e9.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630625; x=1799235425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iv/M4HWiUvVa/kJTRsO/N7fXdcSKdRrGwsW60ExLrhU=;
        b=NvjAUQbPeVGdH6aztZA7NJpIsKwrV0irVVOTz32uNJtIW0NVruaC6t0fLGLvPqxNzE
         zI1mfXxM6USg36ggmoPejwXSiO+zJpcMDOqxWiaoWa5QZL9oFRUmvB+DOhiq2QnfvTvi
         TZjuqogWIdGfqevC3XTbGi8YmgH/dWaQkCm8YY4WYCZoIKoyN6DGr91nUKp1YdAPTvvH
         fhyyUgNVctrd+1+HEeiuJf/iAc8oSQiafJfIVyXmpEVkJ6i9LLwM54ZRycLQCh+a2LgE
         DGKeAD5A/o3OwNQ/kkTS6PqNXJjpAxbCBkLDaUPEJsG2Wvx/iysSH27RLf4HWIWUZBrH
         5EbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630625; x=1799235425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iv/M4HWiUvVa/kJTRsO/N7fXdcSKdRrGwsW60ExLrhU=;
        b=xQswCJqWcHaHssFYr8WyXkufwVWZtyu28H1cV09779oN+CEz9BUr2LSM0lwbLuhF+n
         9UIyu5HO6yR1zyiyUf1JgHk3Mh5pWFxd6u6hbQNOVvxhiicc4vLCGLZCZXdjx/gEP6DK
         Qj1v/IvG1OzMDcs6bJu0PETQpIRNJMGSbOciThO6cIgn7D4pT/bgHgioORh5uhFaHYEP
         kB+xmCe3Fs43CErzN0jfkRTYqwg4sg9iEYt/oFmXBB3MEyYARn8WSaWj/MPVNlFQfS/V
         3jxWWiMhgJnXCnOl4LUNqpzhGA9cYCZj7fygOO9jfB3v3ZyUZplSdcCh8/464YwSAyVD
         TU+w==
X-Forwarded-Encrypted: i=1; AL+hErH1cX6XaQEPLYWDUYhVAI6nM4onxTZRSI+iVXERgMCYXxO+6eyyFkZUyRfW+Q0z/zwrGVlM1IDdI7j6gQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAAS7UZmu36yGsP/tZ3iFdsuPyKMamHk8GqoP51HnPu84ndVCP
	NPndbq1zWdzXcCJGpir8TAeTAXfNQir3QuaPN0V5E00ddyIygB3dkrTl
X-Gm-Gg: AZFdTZcHdHwWbkEaMlBGGgAtFizxKb8VaKgdw5KlVdRMU2wjhxPiJD8wy0hGZ1H6eVc
	rZPq+HdfTxfMT0JAWtDtDPoRNiZyYktnbGQKex0R1wm0goSSLiaKBBMmOz2lIxPlhQKc8c6zU1A
	YJkmlz65apTuqjJG2xFRt7KDGP/EdhMpbzYDd8BoJ2hs7TANOm8w9Xm0Y2aRmrFrH811/j6x9Dx
	gt7i3a+PE1n+lGp7v2fK987QQPFN3zjT1hJCCKwPvAHEM2BZ3E/3daLxaWT0SvA1tZRQrRHk1zJ
	yJb4wK8s8g9i5pUgDVxbIYHeJCeXlIBR2CVhh0qkdlHHgA3dzhZVLjZua2IIeuC97Hy8vLBv4WH
	HwpgA0WANMvRRrzKI2epOrLClhVhmRFkuGdz1kqDIS+UkoJ4gzdgmRrZsEOz5+1t/DYBrjAQ+dH
	VPJqMZUHv5ZEV4FbYGAc5jIZR8p+9l9UOlTZkvpAjqPLVfVhiIZcwVIwyGrDnXphGNytsa/5QO3
	zFPo7dYVrnigSXy7ToGvPmm0sr7hids+U34wHQXd7DEou0X6GQwzcOMLsssC3HVLVlNwoWkqYEg
	cShbOoBo2Kk5qy4AQIa9KPKLy/yyNRmIrGdPVQ0sVd5e55hmBsfnqbxUmgUsBjNXL1leEik8kly
	Oq46kC4P16E3R6VfkqrRmqoTtGd34OFoComZNeiSDiCrqgav4DcVlZ2BTvAYjwDmGP8YF2D58
X-Received: by 2002:a05:600c:840f:b0:4bd:ca48:ad9c with SMTP id 5b1f17b1804b1-4bdcf85bademr424650765e9.1.1798630624802;
        Wed, 30 Dec 2026 03:37:04 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:04 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/5] media: rockchip: rkvenc: Encode H.264 slices of several rows correctly
Date: Wed, 30 Dec 2026 12:36:58 +0100
Message-ID: <20261230113702.1817047-2-b2rancourt@gmail.com>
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

A slice made of several rows of macroblocks needs the "cross lines" bit.
Without it, the encoder predicts every row but the first from memory
that it never wrote. The pictures do not match what was encoded. Up to
1920 pixels wide, the stream still decodes without any error; wider
pictures can also give decoding errors.

Set the bit. The vepu540 only supports it up to 1920 pixels, so use one
slice per row for wider pictures. This is what Rockchip's MPP does: it
sets the bit on both the vepu540 and the vepu541.

On an RK3566, with test patterns of 8 to 10 frames at a fixed QP, the
mean luma PSNR goes from 9-14 dB to 46 dB at 640x480, 1280x720 and
1920x1080, and from 16 dB to 47 dB at 2560x1440. Not tested on the
RV1126.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../platform/rockchip/rkvenc/rkvenc-v4l2.c    |  1 +
 .../rockchip/rkvenc/rkvenc-vepu541-h264.c     | 28 +++++++++++++++++++
 .../rockchip/rkvenc/rkvenc-vepu541-regs.h     |  8 ++++++
 .../platform/rockchip/rkvenc/rkvenc-vepu541.h |  1 +
 4 files changed, 38 insertions(+)

diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
index 4ff17e1..0bc4196 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
@@ -424,6 +424,7 @@ static void rkvenc_device_run(void *priv)
 	ctx->cur_prepend = hdr_len;
 
 	f.codec = ctx->codec;
+	f.vepu540 = dev->variant->vepu540;
 	f.intra = idr;
 	f.referenced = true;
 	f.src.width = ctx->width;
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
index 2023916..8f3f248 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
@@ -13,6 +13,8 @@
 #define H264_SLICE_P		0
 #define H264_SLICE_I		2
 
+#define H264_VEPU540_MAX_CRS_WIDTH	1920
+
 /* Coarse-ME RAM height by MB-aligned width */
 static const u16 h264_rama_h_width[] = {
 	3584, 3136, 2816, 2560, 2368, 2176, 2048, 1856, 1792,
@@ -60,6 +62,31 @@ static void h264_me_build(const struct rkvenc_frame *f, struct rkvenc_img *img)
 		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_H, rama_h));
 }
 
+/*
+ * A slice made of several rows of macroblocks needs the "cross lines" bit:
+ * without it the encoder predicts every row but the first from memory that it
+ * never wrote, and the stream does not decode to what was encoded.
+ *
+ * The vepu540 only supports it up to 1920 pixels, so wider pictures get one
+ * slice per row.
+ */
+static void h264_slice_build(const struct rkvenc_frame *f,
+			     struct rkvenc_img *img)
+{
+	u32 mbw = DIV_ROUND_UP(f->src.width, 16);
+
+	if (!f->vepu540 || f->src.width <= H264_VEPU540_MAX_CRS_WIDTH) {
+		rkvenc_img_l1(img, RKVENC_SLI_CFG, RKVENC_H264_SLI_CFG_CRS_EN);
+		return;
+	}
+
+	rkvenc_img_l1(img, RKVENC_SLI_SPLT,
+		      RKVENC_SLI_SPLT_EN | RKVENC_SLI_SPLT_MODE_CTU |
+		      FIELD_PREP(RKVENC_SLI_SPLT_MAX_NUM_M1, 500) |
+		      RKVENC_SLI_SPLT_FLSH |
+		      FIELD_PREP(RKVENC_SLI_SPLT_CNUM_M1, mbw - 1));
+}
+
 static void h264_syntax_build(const struct rkvenc_frame *f,
 			      struct rkvenc_img *img)
 {
@@ -201,6 +228,7 @@ void rkvenc_vepu541_h264_build(const struct rkvenc_frame *f,
 		rkvenc_img_l1(img, RKVENC_KLUT_WGT(i), rkvenc_h264_klut[i]);
 
 	h264_me_build(f, img);
+	h264_slice_build(f, img);
 	h264_syntax_build(f, img);
 	h264_l2_build(f, img);
 }
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
index 9abe662..cb44f13 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
@@ -67,6 +67,9 @@
 #define RKVENC_SRC_PROC				0x058
 #define   RKVENC_SRC_PROC_TXA_EN		BIT(29)
 
+#define RKVENC_SLI_CFG				0x05c
+#define   RKVENC_H264_SLI_CFG_CRS_EN		BIT(31)
+
 #define RKVENC_KLUT_OFST			0x064
 #define RKVENC_KLUT_WGT(n)			(0x068 + 4 * (n))
 #define   RKVENC_KLUT_WORDS			24
@@ -117,6 +120,11 @@
 #define RKVENC_ADR_BSBS				0x158
 
 #define RKVENC_SLI_SPLT				0x15c
+#define   RKVENC_SLI_SPLT_EN			BIT(0)
+#define   RKVENC_SLI_SPLT_MODE_CTU		BIT(1)
+#define   RKVENC_SLI_SPLT_MAX_NUM_M1		GENMASK(12, 3)
+#define   RKVENC_SLI_SPLT_FLSH			BIT(13)
+#define   RKVENC_SLI_SPLT_CNUM_M1		GENMASK(31, 16)
 #define RKVENC_SLI_BYTE				0x160
 
 #define RKVENC_ME_RNGE				0x164
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
index 33a1340..16fa1f3 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
@@ -101,6 +101,7 @@ struct rkvenc_rc {
 
 struct rkvenc_frame {
 	enum rkvenc_codec codec;
+	bool vepu540;
 	bool intra;
 	bool referenced;
 	struct rkvenc_src src;
-- 
2.56.1

