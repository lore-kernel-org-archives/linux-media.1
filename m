Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630628;
	b=f+MDK3LwlgCvoXbUF6uhwxcCnXrjAdzy46BUrgutI1owbnBSSBW53IzWA+Gdw7MAHrun
	 mctNtfpi9WwdMZYn3rqNOcS+w9NwvEOqzQ07lQJwTAtWinhon185EiNX/7z29BAqVab+a
	 mC1AjAQib6G/wBK/0JmJaUii5Da6jcY2PmH1niq8lB8prH+z+YAsLh8hoaCrgB1oDqub4
	 bAPa+Q+bHSfmQebOTp1yofjRcuNFEQ+k3ej5RR1975Eze1ZU93m81Em6DD2jUb3+AWXgB
	 M5ERLG4ABhyJqKSykH5WxoZI8AHFuHYa6jouh6r+CVx3ok6v2WJJLjb3A5smpm/4AKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7XXhQJpZ2kPCpgPQknKEApGjhgVGwfAFw0FdWsJg3Dk=;
	b=oD4+rqOQslVKIc1m7XN6V/nRYRT5lh2yN/Cf30F3CBZykydAA8falFSteGw2ohFiAu4X
	 uL12lVTFLlvdVRR4dI9NhKkFg/63xzXxjboz4fmct+yKZIXEwgKY6JF28NdFkh7rSnSsk
	 5E+rBJqAGd3Crsz0gDvphTul47nHIWxFZ/vWTi9ah4Yz/KDckVbUna3EOM9ACfl2wqYr/
	 fa2S1HI+CdcEHiFLQ0buakz8VQshExrPo0zz0bkoQUroYOPMWB0PEW1Hwgu2NsYihIZuD
	 dDcbDXvL6I6+Ht71zu0ESScYU5li310G8TZPl6mQTRn+351BC/06Ib4tIRmOw5XHEnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MIjxIj/5";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583B560A380C
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 583B560A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIjxIj/5
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso50846115e9.3
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630626; x=1799235426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7XXhQJpZ2kPCpgPQknKEApGjhgVGwfAFw0FdWsJg3Dk=;
        b=MIjxIj/50HnD2gCf1m4iYHK7z4z20v0kI5UZ6ZZfLNW7IRwo1dJ24fNPPE7JpMRDoi
         MF3pfHe/mD6EYsaTV/htj7iV/mEvZOIsOX1dalQxThNGR3YJTtFUrXkpr5go0OLT+v64
         cGfokGeugGdFJ9Oopqp1Vrq9uK9M64WjPa5pfGKdCloSxJA6QLoJvpBqnv1DpsG7k8aM
         vDxZjQuROFs4KFe6FF9zrocNQQo4rldg5bU8Kupisl5xsyvcaYGC8x3pYEr1YXPqf5FH
         PPAjpK7V/qhaBCILGeThCu7e4oIaRNk9ogrlTc+y2IaBWeZpfpm3FMrZqaUq7TXgzZBT
         fbGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630626; x=1799235426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7XXhQJpZ2kPCpgPQknKEApGjhgVGwfAFw0FdWsJg3Dk=;
        b=WPEF5zzHvMroirROf2gP7mRkZGdjmzpyHZHlTwy1jAGINbdJGFRDAU3iV4/mK6WAnn
         ppDT+UeiKBauEqkbY7uNG9Hw2/ActHxrz9Gq6Ka0t8b2z5UpXJe7N1LVuBV6BPIowL3o
         DqxZeTcr6y7WdOOzgotciSKmFgfaJPeRn/yAKH0GtkXq4vwP7x/JoPCjh5GzFhZ5r2v/
         p4GqyfcTqOrvunwZC2t0eMHz38FX1wvaSAF291EmUKdwFtJT/UTfqYtPPF4+5glVPLGz
         MvJU38kuG1a6kGSEGDOQZQkRBsRQs1ewAuy7D5TcSLVWV3tK/T4KKQFG3DV4NIcz17KM
         R9dw==
X-Forwarded-Encrypted: i=1; AL+hErEL4KUhBNvll7VznOlMquiLFxoYNBty10isxEZF/UJaA5Iz7rhVIsF+s1om+cmgAQ6vcBd5b+UBBsagqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3Un2A8PPLuy0deRfZaTSvJ/8HcvFXY3RqtVLnT5tr96O22rly
	6XD3PXfUrltuhF1kh2IBY2YCMXBMO3tkV+Suyr2LPfMsMxC6E/jRxtQF9gdl/IFXMqo=
X-Gm-Gg: AZFdTZcOz9mZYt4vpg/vG6yjLJM8G3NcB7W/M+blxqhfcw2evYZJcd4WB5iJWCuVveu
	8bL0I/CP90urJwyP7YYUCPPb9CTK1u0EG89w4cOr5DUSpwRF97IhdXtmKmvFZrIEAJWYZDzjfkY
	fvKAjnNHz0PvjQk6ZktF8/LVzW3dB8j4VUpyk3OQnf6tWEXhej7f7TuY6KOYRqlhsGWBBFQhLQq
	wjnGY9HwKLC0HNVh5nGx81HlNQw8VLDqT8wyUCmzk/Ma3qWgrNTyAecem5Y4jcCSHwM9gO99ddN
	XxUTko5PZEnTWabTLU7PrVwZdnfE1to5jGUUpkUFsnlqWvswviFxnz4bG01O+Dty6y7AheCArNX
	udbOIUgdo3n757OSmdACx9qCWgi3Typ7EgwPPFdMv5L4HpS8IaoMo/NherEm1otXQk6WmH7uwOI
	N8uUdU8lr582QO36Iian3sHKfg4BJAiQFct5MJCr+nMF2LL1yNXyYpJBUDHzFoaqMEdw+INiF2u
	tBY0dJBWK2KJGcaPC0mIpkmVn1DTU2+Nxusgu2OLELP+z2lL6RH0t4zEzPsyqBSZ+2MxrKMKnEv
	uTN5evg8DgwgiG6HZ6OnNeoY/3+5x2DZTAEYwSkSTu4OIYsjw7/EvULN6Kgo0f6mVQJ28jzem8z
	Q644fwA/y1blh6iT6m9dZ1e8SXWyX51ivxLfb0S20gz/AApyvIIKm
X-Received: by 2002:a05:600c:198b:b0:4bd:d50f:5342 with SMTP id 5b1f17b1804b1-4bdd50f5b43mr491018835e9.15.1798630625653;
        Wed, 30 Dec 2026 03:37:05 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:05 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/5] media: rockchip: rkvenc: Size the motion search RAM of the vepu540
Date: Wed, 30 Dec 2026 12:36:59 +0100
Message-ID: <20261230113702.1817047-3-b2rancourt@gmail.com>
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

The RK3566 and RK3568 encoder has a smaller coarse motion search RAM
than the RV1126, shared between the search window and the line buffer of
the down-sampled reference picture. The driver sizes the search window
as for the RV1126, and does not set the width of the line buffer.

The streams decode correctly, but the motion search is less efficient,
and at 1920x1080 its result changes from one run to the next. Compute
the height of the search window that fits, and program the width of the
line buffer, which only exists on the vepu540.

On an RK3566, with a scrolling test pattern at a fixed QP, the streams
get 5% to 7% smaller at 1280x720 and 10% smaller at 1920x1080, in H.264
and in HEVC, and are identical from one run to the next. For pictures
wider than 1920 pixels, they still change from one run to the next.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../rockchip/rkvenc/rkvenc-vepu541-h264.c     | 20 +++++++++++++------
 .../rockchip/rkvenc/rkvenc-vepu541-hevc.c     |  9 +++++++--
 .../rockchip/rkvenc/rkvenc-vepu541-regs.h     |  1 +
 .../platform/rockchip/rkvenc/rkvenc-vepu541.h | 18 +++++++++++++++++
 4 files changed, 40 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
index 8f3f248..87d5d92 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
@@ -47,19 +47,27 @@ static void h264_me_build(const struct rkvenc_frame *f, struct rkvenc_img *img)
 		      FIELD_PREP(RKVENC_ME_CNST_MV_LIMIT, 2) |
 		      FIELD_PREP(RKVENC_ME_CNST_PMV_NUM, 2));
 
-	rama_h = 17;
-	for (i = 0; i < ARRAY_SIZE(h264_rama_h_width); i++) {
-		if (w16 > h264_rama_h_width[i]) {
-			rama_h = 8 + i;
-			break;
+	if (f->vepu540) {
+		rama_h = rkvenc_vepu540_rama_h(w64, 1, 18);
+	} else {
+		rama_h = 17;
+		for (i = 0; i < ARRAY_SIZE(h264_rama_h_width); i++) {
+			if (w16 > h264_rama_h_width[i]) {
+				rama_h = 8 + i;
+				break;
+			}
 		}
 	}
 	v = 2 * srch_v + 1;
 	hc = (srch_h * 4 + 15) / 16 * 2 + 1;
+	if (f->vepu540 && w64 < hc)
+		hc = w64 * 2;
 	rkvenc_img_l1(img, RKVENC_ME_RAM,
 		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_MAX,
 				 (min(v, rama_h) - 1) * w64 + hc) |
-		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_H, rama_h));
+		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_H, rama_h) |
+		      FIELD_PREP(RKVENC_ME_RAM_CME_LINEBUF_W,
+				 f->vepu540 ? w64 : 0));
 }
 
 /*
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-hevc.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-hevc.c
index 0a6dea9..fbf2072 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-hevc.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-hevc.c
@@ -30,7 +30,10 @@ static void hevc_me_build(const struct rkvenc_frame *f, struct rkvenc_img *img)
 		      FIELD_PREP(RKVENC_ME_CNST_PMV_MDST_V, 5) |
 		      FIELD_PREP(RKVENC_ME_CNST_PMV_NUM, 2));
 
-	rama_h = w > 2688 ? 12 : w > 2048 ? 16 : 20;
+	if (f->vepu540)
+		rama_h = rkvenc_vepu540_rama_h(wc, 4, 24);
+	else
+		rama_h = w > 2688 ? 12 : w > 2048 ? 16 : 20;
 	s = 2 * ((srch_h + 4) / 4) + 1;
 	m = min(2 * ((srch_v + 3) / 4) + 1, rama_h / 4);
 	if (wc * 64 <= 512)
@@ -45,7 +48,9 @@ static void hevc_me_build(const struct rkvenc_frame *f, struct rkvenc_img *img)
 		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_MAX,
 				 wc * (m - 1) + (wc >= s ? s : 2 * wc)) |
 		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_H, rama_h) |
-		      FIELD_PREP(RKVENC_ME_RAM_CACH_L2_MAP, l2map));
+		      FIELD_PREP(RKVENC_ME_RAM_CACH_L2_MAP, l2map) |
+		      FIELD_PREP(RKVENC_ME_RAM_CME_LINEBUF_W,
+				 f->vepu540 ? wc : 0));
 }
 
 static void hevc_syntax_build(const struct rkvenc_frame *f,
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
index cb44f13..c6fd3fb 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
@@ -144,6 +144,7 @@
 #define   RKVENC_ME_RAM_CME_RAMA_MAX		GENMASK(10, 0)
 #define   RKVENC_ME_RAM_CME_RAMA_H		GENMASK(15, 11)
 #define   RKVENC_ME_RAM_CACH_L2_MAP		GENMASK(17, 16)
+#define   RKVENC_ME_RAM_CME_LINEBUF_W		GENMASK(25, 18) /* vepu540 */
 
 #define RKVENC_IPRD_CSTS			0x194
 #define   RKVENC_IPRD_CSTS_VTHD_Y		GENMASK(11, 0)
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
index 16fa1f3..11765ca 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
@@ -122,6 +122,24 @@ struct rkvenc_frame {
 
 #define RKVENC_L1_CFG_WORDS		(RKVENC_L1_CFG_END / 4)
 
+/*
+ * On the vepu540, the coarse ME RAM (1296 words) is shared between the search
+ * window and the line buffer of the down-sampled reference. Return the window
+ * height, a multiple of @step, for a picture of @w64 units of 64 pixels. @max is
+ * the constant that Rockchip's MPP uses for the line buffer of each codec.
+ */
+static inline u32 rkvenc_vepu540_rama_h(u32 w64, u32 step, u32 max)
+{
+	u32 h = step;
+
+	while (h < 17 && 1296 > (h - step) * w64 * 4 + (max - h) * 4 * 7)
+		h += step;
+	if (1296 < (h - step) * w64 * 4 + (max - h) * 4 * 7)
+		h -= step;
+
+	return h;
+}
+
 struct rkvenc_img {
 	u32 l1[RKVENC_L1_CFG_WORDS];
 	u32 l2[RKVENC_L2_WORDS];
-- 
2.56.1

