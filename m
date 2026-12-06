Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.155.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573306;
	b=zg8LVptyoJ+DiDpwWYHMudF45d4gkxixPBXoRJA15Pg6f9AqPVrfLBycQiFMBMKqg0X+
	 WWUVnyXF0SFx5hvlMzaok9wA++7wp7Edhf0tZMvsZ8Jrjzs8SwE6aFQgjtNnmnhSkbPYa
	 nALWN6jVR+T1CdxuCb7BXg2Sqx/F6wNy9IgYSbGeuEBRiU7GN2Jja1Ln6WvPr6w5QwvxI
	 kKif5NFvR3xlmTLvvKAH7Jje4LkmG4HNrUL+jjrw0ALvRptMzVT4tkCmN9jiQ4fnYBOhT
	 QIgRhdLE10XnOk41cer1QUl0Ke9b1/Bt6UJi/C41MuYIn4SIvbXQAuxao68IZbh2kvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573306;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CMAE-Envelope;
	bh=lQNoLmeUHrDXmUvt8icdrxLKBIZ8W8f1KrqTFlOtfMg=;
	b=4wq5FJ6eXXDugYyep4VI8xAQ/I3Koct1zkvQJcDwzgkKjuDtOKmWmxH0wu8SQTpBzK8/
	 sSVvLd9F1TlzIFux9ZaxT/l0aln8JZ0UUL7ihaXp/kkr4S8i+tNfKKPKnvAZwra6JxBL1
	 C9gD/tbkD14tX3jEd5snfRxcxsS2E8vFrvSU9+4z2Q4/dnKtc1ntmVG5kDy6HF02IhID/
	 CoG3rRmxg6fttoe5vT66Fb1g945nDfF7Nz+za5a9dtpR9vEucAYZyD9J3+Rx/G3Qm69EN
	 IILxqfOL9nITxqArSfJSbjG3DliuQqvAkqOqtB18V5hGhcw2ik3w+T27lqwIdsFGvZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nHytT2T1;
	arc=none smtp.remote-ip=62.149.155.165
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC480606A31F
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 16:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC480606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nHytT2T1
Received: from localhost.localdomain ([87.20.76.210])
	by Aruba SMTP with ESMTPSA
	id aEmkxaZDWPJBKaEmkx0X6c; Sun, 06 Dec 2026 17:08:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1796573302; bh=O5w+v/8ycbKWd2zfB8NKR5bTKCXRMv1SOH2G5AANd0A=;
	h=From:To:Subject:Date:MIME-Version;
	b=nHytT2T1ACSOm7IHgZTkMXAwn9FuGaXBAKJatheS9/NfdVESdcYsiGyt+tFqJH/bJ
	 D2hsd5i9qlmZh1VOesM1nLQ/1DbyNqzMqQlRpgerRYZG9Wid9hKhhKy+BL7YHaMXdO
	 hkpdaJcDzdo1s/eWSFtSBHTcenJdC/BH/PFggymGi9eAtNi+y6mJbfg3pc7a8l61fj
	 669WijvScjcNB+NfOp+gkN9eXEOQSHcamvp9qo7PL7wINkar41qmLktIFe65+PZYEd
	 O8r1WlkcQTeWLGga/WiPtqtqi5aVdC4QThpBdfuHi07VMNjp/PIw49uOI8WxDDomy4
	 0qE/euuqQ3TDw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: linux-media@vger.kernel.org,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Paul Elder <paul.elder@ideasonboard.com>
Subject: [PATCH raw2rgbpnm] Fix build with GCC < 7
Date: Sun,  6 Dec 2026 17:08:15 +0100
Message-ID: <20261206160819.479904-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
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
X-CMAE-Envelope: MS4xfA461qfF1HttHvCSgn9EymqKsdzv7vlbO5wobCwqxq0zd63EqNj9Q4GSrhv1DIulbmg3SnTIq2ctRp8uzQlwgzv0q316hjKENkZbCjRWNtDkQbi7VqU0
 LJvXDmGZcL67X8LVH3R4K582zNJICq0r8LmeZ0qQMtzJgQepC//49j2tBn07MMPMjLfFA4DElE5uTqBn5S5nLCDLEqgoTHt22ekC1A8+dwIfdaljLyQidF6T
 z/dgiwiVAHUjQdB8MPThzXQX2DyUwkZNIqMSbYccXMwLQp9CSrU/rER/OGQamM8xWKsmYvmgg51jjWDtfFr0caFp7D+IeYtz0/p/5rgrppsaKLnbH1yAD3+T
 JC1MXyF6AWewi1wuWI7zDkqfJ/SOwadHOZ1Yq4Ft+ch/0lNTILHBf30uQg3nn6Mertlm2OVe

The fallthrough attribute is only supported since GCC 7, so older
versions warn about an empty declaration, which breaks the build as
werror is enabled by default:

raw2rgbpnm.c:471:3: error: empty declaration [-Werror]
   __attribute__((fallthrough));
   ^~~~~~~~~~~~~

Add a fallthrough macro, as done in the Linux kernel, that expands to
the attribute when the compiler supports it and to a no-op statement
otherwise. Compilers without the attribute don't warn about implicit
fallthrough anyway.

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
This was found while testing raw2rgbpnm in Buildroot with an aarch64
GCC 6.3 toolchain.

 raw2rgbpnm.c |  8 ++++----
 utils.h      | 16 ++++++++++++++++
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
index 0c71be3..6440896 100644
--- a/raw2rgbpnm.c
+++ b/raw2rgbpnm.c
@@ -468,7 +468,7 @@ static void raw_to_rgb(const struct format_info *info,
 
 	case V4L2_PIX_FMT_NV21:
 		color_pos = 0;
-		__attribute__((fallthrough));
+		fallthrough;
 	case V4L2_PIX_FMT_NV12:
 		src_luma = src;
 		src_chroma = &src[src_width * src_height];
@@ -682,7 +682,7 @@ static void raw_to_rgb(const struct format_info *info,
 	case V4L2_PIX_FMT_SRGGB10:
 		if (raw_layout_to_grbg(info, src, src_width, src_height, src_stride))
 			error("Can't convert RAW layout to GRBG");
-		__attribute__((fallthrough));
+		fallthrough;
 	case V4L2_PIX_FMT_SGRBG16:
 	case V4L2_PIX_FMT_SGRBG14:
 	case V4L2_PIX_FMT_SGRBG12:
@@ -726,7 +726,7 @@ static void raw_to_rgb(const struct format_info *info,
 	case V4L2_PIX_FMT_SRGGB8:
 		if (raw_layout_to_grbg(info, src, src_width, src_height, src_stride))
 			error("Can't convert RAW layout to GRBG");
-		__attribute__((fallthrough));
+		fallthrough;
 	case V4L2_PIX_FMT_SGRBG8:
 		buf = malloc(src_width * src_height * 3);
 		if (buf==NULL) error("out of memory");
@@ -794,7 +794,7 @@ static void raw_to_rgb(const struct format_info *info,
 
 	case V4L2_PIX_FMT_BGR24:
 		swaprb = !swaprb;
-		__attribute__((fallthrough));
+		fallthrough;
 	case V4L2_PIX_FMT_RGB24:
 		for (src_y = 0, dst_y = 0; dst_y < src_height; src_y++, dst_y++) {
 			for (src_x = 0, dst_x = 0; dst_x < src_width; ) {
diff --git a/utils.h b/utils.h
index 281b520..b32fc44 100644
--- a/utils.h
+++ b/utils.h
@@ -28,4 +28,20 @@
 
 void error(const char *format, ...);
 
+/*
+ * Mark an explicit switch case fallthrough. The fallthrough attribute is
+ * only supported by GCC >= 7 and Clang >= 10, so fall back to a no-op
+ * statement with older compilers, which don't warn about implicit
+ * fallthrough anyway.
+ */
+#if defined(__has_attribute)
+#if __has_attribute(__fallthrough__)
+#define fallthrough	__attribute__((__fallthrough__))
+#endif
+#endif
+
+#ifndef fallthrough
+#define fallthrough	do {} while (0)
+#endif
+
 #endif /* __UTILS_H__*/
-- 
2.47.3

