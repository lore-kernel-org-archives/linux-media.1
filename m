Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370038;
	b=bhPhK/qO4TwhrPX62zBhIb3T6IZ5mRq0bzkjG07XY1dMvakPWINDJuBhpAIV1Z/OPNoU
	 V/V0aBwkdsY8CvqZsKSivrW0FRpZ2CZtfJNUoDGjSfvSy1VvU/M2GYyrSS+si5Blw6zT9
	 h5mjGmQuX3yWYaS9cuMvM8PZes/KHlFQOsrd5zKlLR8f1W0TpGVpTUzOoo4Xr7+Qb3OIq
	 lEMXO4LlX21sYdOTiz2pxiM7Bh4KjbtBgshU1zFwC1QzLseQ7iRsBJKmqPHz5AFjdsdby
	 afDlE40MFhTn6nT3gdcNbT3udsTMyX8SQMccUgqfqTCFWZWr83GSqeCcDjPgWBrUrWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370038;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BHtqfXKZaQh33UV+koBu/5mTrPi8Dm2UFNRsft8l2xs=;
	b=CxnuGKexDjgtsfYmj+jBHAbScWFiFhwcq54C/LSgAMjAzwkvjtQ4SKXh6b2/2uiuDqOQ
	 eRMqussNpTTu30F4cX7nBOkXT4hSkvp5sGLjkM4bcuCLA/Hqy/et58M+F5VWBXwOh05r3
	 p9ctIHSucWG2iO/ZLSwIysNjuhaaXS/ERupI1OVyShHRxZSlK0OUR6nlPzRITEXkEEl5Z
	 vpcLExrKA7al6/TTLubxPSNXJ6mYs0LwalAXC/Qym0UyjMRoHdxzMqDlgCIFvyl3+yh2G
	 jzeuEiovskw88TGcbt+ZSKq3XRSioUBlWL9j4DcLLjH+UJbnctvMe5J0Nc4iTTltGtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=FSFVdoTl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iHF56761;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C53606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 21:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=FSFVdoTl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iHF56761
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 653207A0090
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 16:27:17 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 16:27:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797370036;
	 x=1797456436; bh=BHtqfXKZaQh33UV+koBu/5mTrPi8Dm2UFNRsft8l2xs=; b=
	FSFVdoTl+g7xEaH0qWd9DeBaIk2JawqT40c2x1LK8kU0+4XmFOA5+pc8cwK70fx/
	q5WB9bTdEaGQcCeDu9l/C5gJ4y7ith+jJSgds9JqJuk3OgE7IsOlCEKLhoNwyMeg
	4y1OOWvqJhe2x77M0I8ucJmdZWHC+gROqqGTwCGgchysppsKY98RNv5Nh+htDoJa
	miCSK3OpEcGxKlQPQglDygXl7RpeHNk+VkwoH6aJ/e2MAnIKA5jCMVXC9Lrv0eUo
	2mRse/x5mlczDGUgVZtZjlqN026Xiod0KILUOTXWOw8sMn1Y7Tu9SMFce4Zr8n0d
	MiQJ1Sz335OBQYm3veXZTw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797370036; x=
	1797456436; bh=BHtqfXKZaQh33UV+koBu/5mTrPi8Dm2UFNRsft8l2xs=; b=i
	HF56761krvJ89INDN3z8jvElra1X/p6Li3rqDWC3djbGK0dtI13NO+lEz7o2Ef3d
	W14kHgOHbFYzSn9j/y7UOwc2lkEq4MU6+2VeUpRW5S3S5GvH9kKwcJxDGfFXB03X
	eU96q6qXAxDQNGVGM0Fy9uQTVcPqT+36EeGn9DvsT1zByP503TddjWScjHhKoeCu
	/UTqDCBjYIbuMmMXbg0/QMKNhbXK/tK/mmsCmKfFmI0RE+2i+BiJGWtfn1sPVLyY
	WrFGV76WJLjakvR8mPKcmlVDhLc0mE4fSTSEtbGEI7B9AJgP5qtN2DjgE3Ay1DRD
	Bo3/GnZCasxcggCw+O6Ew==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797370036; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:ADW17Cj5VG4u7aA8+oUQ3AGs4Jn8AWOMX7upFOKlLMclmQO
	4Ku0WpXdAwqhWKPVqncMD5mPU6cK9Lm5X3yf+EoBaZzbqMl8RXDAxQhcgxpiXBVx
	57NO2RDYaqIDi6h6S0kvuFwXik9LNxhGk/Fc6MCw8M5VMcZ20EZ//n2uGsEqPAPO
	/PQZS8QrCbkyNUctd31UfaIEMmx0DLjXm1JZ79ZOjNzUHnzeKMdICwGHzchfSdHC
	8pptQnQkwxiGQeKkblXHPQ2FNMLKyq9b8cTO+xQrUtcEnKuj/WGkaj44yRmENW6D
	4Z9pI68/tWWXDFmFFVTPvh4L/4H6zK0L9hel1ow==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:xpIMd/RVGmLv0tVNwPe9opEOxx5NGZr9l9ndPMQMJSE=:1Fs3Xlv3pfYVPjKt3ZwWqmfe9UMJcw9ZlcoWj5Ikd5Q=;
X-ME-Sender: <xms:tLAha5AWJUwsN9xAXUsW3guTEZqvgag1sFw-CdSzhcLiiYFOjJmT3Q>
    <xme:tLAha1UJ8EOrr2xn_PAc3N_xf14EqpmRNlscnt656N5YRV3GPDN75iviXDEifz5bv
    S_rQRdB9LEZ3plXxb4t8SZIdeyKksat8paaqBnr3PagTQRerbkm7ycT>
X-ME-Received: <xmr:tLAha_CMM5P0gf0zkvWPcFW4ckgegeJDkN7ud1ExKB-7tk7dKUVeFqaBzRpJJjq280tz7hGDv92rbBScLypvUd-azEzQ_w0>
X-ME-Proxy-Cause: dmFkZTExroiPXFrKZDgpPQmc6cflCMxQcZg30oWYgzo9cpDCDeiONhO7cKYWAFMIi9pwEY
    HuZIyry9+pZGumtUb8xB4jnLIZsYRPiCGOC0H+5zb6NJtkpGJKIddclnm75njZ5sYB5EPg
    Fvya9meVJjG6zfT/hpXwO/smyrtjSxdlcs9Km8jHBWMiMkVf288w/6Y9QCouNL4B9rBwNU
    DPcnHhtctWwr4xuuP92Mf/buvokKEeYEPZLcouy+VVqrsnVvhYkND+ictE/8QeR2TqBXuI
    wa4//k3+IkxGqZxabS1RqS18vEIE4Mdq45KJgwvyQajCC61vLulT6ruC6w5KEQrOWsIZfa
    Qnk80+Dm8mkWPNoVkZln2S+vYL8TA9kEbKx1esxFsfV9PcJtzBdeFciBlEippoYjTgLUPP
    dj5FIB/orGmhAKDlzzCzfcr9MA8u+1779z3YYu1EYJdWFNl9e1d/xthPiP7rPI9rT7nWlL
    tXcZ2agoNMSdl8yGaf1ktsxWTtBvmWfYiXlRagUoNab7jBlkLS0u/MkamEy9BtXadEeO2u
    vyq7jWswi7qrt61jW/G/fKpR9g10aE8lQPRk1RE4wEa4OrMO68axvE2bniuTStF/8UNRY1
    wCHoYfn/fI/1t7aI6iLoZFlXjCQqtEkwDU3XhQvLxdjoEFs3lpYo7BYlir0A
X-ME-Proxy: <xmx:tLAhaw_waFmsFgIgDjiav0u2SP9iMwpXZHEG8XG0GVBZ2633vRSBfA>
    <xmx:tLAha-HDGjGzfQAEf6xl0dAJpwDYMpPOWgOZRtsLFUvIHsUHYoykiw>
    <xmx:tLAha2Nz-sAx0F1pqufp-ImKMp83ETLIvbwgo-S8io6Rc2PxNNIR0Q>
    <xmx:tLAhawempAoVWL3_wMwCgnjAp5-7KRlmWf-nkhDh-KfH7Leve1kWkA>
    <xmx:tLAha4BXqpyyIiptQLv2tTo2YgApbUC-V98V7T6NQnijOg0Lv6bwXKxl>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 16:27:16 -0500 (EST)
From: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-media@vger.kernel.org,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Subject: [raw2rgbpnm PATCH 2/4] Move padding calculation out of read_pixel_data()
Date: Tue, 15 Dec 2026 22:26:25 +0100
Message-ID: <20261215212627.3703393-3-niklas.soderlund+renesas@ragnatech.se>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215212627.3703393-1-niklas.soderlund+renesas@ragnatech.se>
References: <20261215212627.3703393-1-niklas.soderlund+renesas@ragnatech.se>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the read_pixel_data() dumber by feeding it all the parameters it
needs to extract image data from a frame. The calculations of how many
lines and how much of each line is data or padding is left to the
caller.

For now keep the same calculation as before but create a helper function
to automatically calculate the padding which can be used at each call
site. This will be reused in later work.

Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
 raw2rgbpnm.c | 74 +++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 53 insertions(+), 21 deletions(-)

diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
index 501e818a0a22..aae2c77f318b 100644
--- a/raw2rgbpnm.c
+++ b/raw2rgbpnm.c
@@ -91,6 +91,29 @@ static void *xalloc(int size)
 	return b;
 }
 
+/**
+ * Calculate padding at end of each line assuming the full frame is used.
+ *
+ * @file_size: The complete frame size
+ * @nlines: Number of lines that contain data
+ * @line_data: Number of bytes per line that contains data
+ */
+static unsigned int calc_line_padding(unsigned int file_size,
+				      unsigned int nlines,
+				      unsigned int line_data)
+{
+	unsigned int line_padding = 0;
+
+	if (file_size % nlines == 0) {
+		line_padding = file_size / nlines - line_data;
+		printf("%u padding bytes detected at end of line\n", line_padding);
+	} else if (file_size % (line_data * nlines) != 0) {
+		printf("warning: input size not multiple of frame size\n");
+	}
+
+	return line_padding;
+}
+
 static void check_pixel_dimensions(unsigned int width, unsigned int height,
 				  unsigned int stride, unsigned int bpp)
 {
@@ -108,14 +131,17 @@ static void check_pixel_dimensions(unsigned int width, unsigned int height,
  * Read a file and extract the useful pixel data.
  *
  * @f: File to read
- * @stride: Length in bytes data in one line, excluding padding
  * @nlines: Number of lines to read
+ * @line_data: Length in bytes data in one line, excluding padding
+ * @line_padding: Length in bytes padding in one line, if any
  */
-static unsigned char *read_pixel_data(FILE *f, unsigned int stride, unsigned int nlines)
+static unsigned char *read_pixel_data(FILE *f, unsigned int nlines,
+				      unsigned int line_data,
+				      unsigned int line_padding)
 {
+	const unsigned int stride = line_data + line_padding;
 	unsigned int file_size = get_file_size(f);
 	unsigned char *buf = NULL;
-	unsigned int padding = 0;
 
 	if (file_size < stride * nlines)
 		error("out of input data %u < %u * %u", file_size, stride, nlines);
@@ -123,24 +149,17 @@ static unsigned char *read_pixel_data(FILE *f, unsigned int stride, unsigned int
 	if (file_size > stride * nlines)
 		printf("warning: too large image file\n");
 
-	if (file_size % nlines == 0) {
-		padding = file_size / nlines - stride;
-		printf("%u padding bytes detected at end of line\n", padding);
-	} else if (file_size % (stride * nlines) != 0) {
-		printf("warning: input size not multiple of frame size\n");
-	}
-
 	/* Read data */
-	buf = xalloc(stride * nlines);
-	if (padding == 0) {
-		if (fread(buf, stride * nlines, 1, f) != 1)
+	buf = xalloc(line_data * nlines);
+	if (line_padding == 0) {
+		if (fread(buf, line_data * nlines, 1, f) != 1)
 			error("fread");
 	} else {
 		for (unsigned int i = 0; i < nlines; ++i) {
-			if (fread(buf + i * stride, stride, 1, f) != 1)
+			if (fread(buf + i * line_data, line_data, 1, f) != 1)
 				error("fread");
 
-			if (fseek(f, padding, SEEK_CUR))
+			if (fseek(f, line_padding, SEEK_CUR))
 				error("fseek");
 		}
 	}
@@ -153,6 +172,8 @@ static unsigned char *read_bpp_data(FILE *f, unsigned int *width,
 				    unsigned int *height, unsigned int stride,
 				    const struct format_info *info)
 {
+	unsigned int line_padding;
+	unsigned int line_data;
 	unsigned int file_size;
 	int bpp = info->bpp;
 
@@ -169,9 +190,12 @@ static unsigned char *read_bpp_data(FILE *f, unsigned int *width,
 		stride = (*width * bpp + 7) / 8;
 	}
 
-	check_pixel_dimensions(*width, *height, stride, bpp);
+	line_data = (*width * bpp + 7) / 8;
+	line_padding = calc_line_padding(file_size, *height, line_data);
 
-	return read_pixel_data(f, stride, *height);
+	check_pixel_dimensions(*width, *height, line_data + line_padding, bpp);
+
+	return read_pixel_data(f, *height, line_data, line_padding);
 }
 
 static unsigned char *read_nv12_data(FILE *f,
@@ -179,6 +203,8 @@ static unsigned char *read_nv12_data(FILE *f,
 				     unsigned int stride,
 				     const struct format_info *info)
 {
+	unsigned int line_padding;
+	unsigned int line_data;
 	unsigned int file_size;
 	int bpc = info->bpc;
 	unsigned int nlines;
@@ -198,12 +224,14 @@ static unsigned char *read_nv12_data(FILE *f,
 	}
 
 	nlines = (*height * 3) / 2;
+	line_data = (*width * bpc + 7) / 8;
+	line_padding = calc_line_padding(file_size, nlines, line_data);
 
-	check_pixel_dimensions(*width, nlines, stride, bpc);
+	check_pixel_dimensions(*width, nlines, line_data + line_padding, bpc);
 
 	printf("Read NV12 %ux%u with %u lines\n", *width, *height, nlines);
 
-	return read_pixel_data(f, stride, nlines);
+	return read_pixel_data(f, nlines, line_data, line_padding);
 }
 
 static unsigned char *read_nv16_data(FILE *f,
@@ -211,6 +239,8 @@ static unsigned char *read_nv16_data(FILE *f,
 				     unsigned int stride,
 				     const struct format_info *info)
 {
+	unsigned int line_padding;
+	unsigned int line_data;
 	unsigned int file_size;
 	int bpc = info->bpc;
 	unsigned int nlines;
@@ -230,12 +260,14 @@ static unsigned char *read_nv16_data(FILE *f,
 	}
 
 	nlines = *height * 2;
+	line_data = (*width * bpc + 7) / 8;
+	line_padding = calc_line_padding(file_size, nlines, line_data);
 
-	check_pixel_dimensions(*width, nlines, stride, bpc);
+	check_pixel_dimensions(*width, nlines, line_data + line_padding, bpc);
 
 	printf("Read NV16 %ux%u with %u lines\n", *width, *height, nlines);
 
-	return read_pixel_data(f, stride, nlines);
+	return read_pixel_data(f, nlines, line_data, line_padding);
 }
 
 static const struct format_info v4l2_pix_fmt_str[] = {
-- 
2.56.1

