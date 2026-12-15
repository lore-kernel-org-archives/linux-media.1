Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370034;
	b=x+wypgGpp4ZSW3P74ojJrWmOr1ckd5QKJCTo+ccQLcr3pZ27dlLWNrx+9El/f6cPCEB1
	 rnQbq5nh4NFuOv7sDSz7Hd36HKVQ3Zghhu/XA0KrYnAymg8Qt4Ac6rpYkbQA1WtXd+8q4
	 HfrVfctzpfW722xF+RGywJv9KAolZwzsLgl5QVTA0fBpGMHnMr4eIZeRzDpU6zXQb7VjG
	 Dq5oSvtZjL1AcN2zKxiO2SCQU3ToTQIHDAp4+ZuikvA42gXEKQ7DTG6te7925ljWtfCk2
	 bxC937Q/0e72rNI+4N95G3Tz9A+RhVoixTMhWJTsysdyP1c2lJLuHv+kg+4xLgCuEfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370034;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2FWm3W85YuZ0yWKcWDBIbVj1e1Euly4v6+TaM+gF8Kw=;
	b=CDMLyy9zUnSxizL9A/ptuLss37AWK29QxO5VAvdn0p5ye+s1yADi4og3EVJtXO5SZcuL
	 MyRSFrZoRa+TyU/wfxtjscsHViqe0AxstdU7AJuiYoTjIN4Ohq65WR4GGe8+uKdZE8nc5
	 LgjQfXx68/vxVIWA4H0e4S69/GTdGWSnWAFi9pU4XBu5RNuSz0FngVJg3KAvpZz2StDdu
	 V2WZg9UmzJ+xd+RTMk6RJlM5kk8AiWRINF6UIheEEMY7LSQ7QHIElCRl8wgkn8w5fewj4
	 zfzAEEhrE3LmrYilY8HGhDInMSTwuDhEwyAr9YmAjN92PWN/iWGfENOufoPeI/SCpjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b="Kl/RqdYp";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=g6oqXp2R;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D62606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 21:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=Kl/RqdYp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=g6oqXp2R
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 7DCBF1D000F7
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 16:27:13 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 16:27:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797370033;
	 x=1797456433; bh=2FWm3W85YuZ0yWKcWDBIbVj1e1Euly4v6+TaM+gF8Kw=; b=
	Kl/RqdYpjcyIKzj1VO5T/o3rFW6lkYEwPYYEtud5d5A5p0LNfec7nqyVU3fa37f6
	cZhNC73cIIYZdfJZtfaNu/iIWjRDncsG9ied5Iei0grTJauIgTd+mFA9nLnTLRBF
	R96zWkVRg0ylDUaC22nrOo1Y6U/zqzWZD69Qc2S8cZ7gqnfwJ61y/ZKDqrubZfdV
	Bxeo+hJIcP2z1Xf0NTJqw1suChdnpFfYukxyJWeatCSz4HdoX7Wq9/hQoD/ZWmMd
	IJGTomLl2MQdk3y+ZbGcPGkAJwSnbm0ThHp/BpSVwFy31cj2m+/gxKFxSKb6nUKM
	HTWx2oBpspFFC/C7xOXtnA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797370033; x=
	1797456433; bh=2FWm3W85YuZ0yWKcWDBIbVj1e1Euly4v6+TaM+gF8Kw=; b=g
	6oqXp2RVyJzuiuUNKm955nbSLohUJ/6nouOvS42WdsJrr4cAmYVu75FOUkL2kr9W
	45B38D2R4jY/8yh978dxM74FPUfGPzx4NH0XUPFC5fXI2Qzo6MiKWwgqHSUnZgLf
	KsCKlnb0zZrcHdear9zRN40+wJTzl4nRvfCdQZ9KcpB3DdqcVHBx5YrHukRIdlHv
	NiZZWnVDwXVDyo8Wzq9uYGsxuTbAAsZuWMWbwY+fuWPoD4poFu2O2dCWTV5kpFfz
	N7ubAf7ODBKLcxa7U2qJf3o1aTvWccImfKmSe+deQ9sIMb1pNPaPshtSjU5W72lf
	TIIa/LySxyL9avr/E7IvA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797370033; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:40sis/iJzgVNVsb5grotDO5tVf+RB7asEiL8Cb1sNIlssWB
	V9TAX1nOZslM7sqA572KDxNKpAymf10jcqF6H4IZetrZyt6dEsP/Eo1/ywmuODs8
	PuLgx+uo6AfX/HtB9p/qu6Ru7Wh1sDC8OsKoSN/Y/60YHermgv6+mcNPvIHG6V3u
	DssS4kHTE/iHeMyNG1zmVbI4fgrD++S/i6Aqj+/dCMcnIvoaUpWfr9NzIMwKGWJQ
	/aZfrMMkeedxMdf3isAvSAqXu5IpNkLH+GwRZ4rlw9MhKq0L7HWBhpljD8yYXj2R
	Chi2xQBsWc4MkxaFTBIDYEGYnDhevRNzgxG9/bQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2/sC1eGHDh7/3InT3VUGQ6Sk8VNfv9YRtaVwL2pqyjI=:mERT1cxt3lw5QZXVCT7mMsv758PXy2LPw1aUZDXj/bM=;
X-ME-Sender: <xms:sLAhaxHGXxNEKlHuHNy2HS6zl4yGyfOI7RlL6WH515K8Lmbyee6Z1Q>
    <xme:sLAha0Kphnpccc91QUsGr7mnpIk-yvYtTJXVlxsyT4d-s6ykBKhW2Bmvf60OkIlfy
    mr_wAHbH5riZ90XrgL2M4rU5EjL_Hfh5pzkL1rMaqxuaEOQY8s5tjzMgw>
X-ME-Received: <xmr:sLAha9mSgBm_5VrINT0ZRX4bHdy5Kqr1KO8YbMpWnox-0OKSSq-TB6Ylhg5ghiKQ0o6Az7m-_luUJ_e--RGlmt85Lmg2oxg>
X-ME-Proxy-Cause: dmFkZTExroiPXFrKZDgpPQmc6cflCMxQcZg30oWYgzo9cpDCDeiONhO7cKYWAFMIi9pwEY
    HuZIyry9+pZGumtUb8xB4jnLIZsYRPiCGOC0H+5zb6NJtkpGJKIddclnm75njZ5sYB5EPg
    Fvya9meVJjG6zfT/hpXwO/smyrtjSxdlcs9Km8jHBWMiMkVf288w/6Y9QCouNL4B9rBwNU
    DPcnHhtctWwr4xuuP92Mf/buvokKEeYEPZLcouy+VVqrsnVvhYkND+ictE/8QeR2TqBXuI
    wa4//k3+IkxGqZxabS1RqS18vEIE4Mdq45KJgwvyQajCC61vLulT6ruC6w5KEQrOWsIZCC
    DJSExtDwCYVR+DiwWfO+PtvFDBgnlGmka/csXc15hf8p/Qv1MsyefqWqcw7Ak4h3rWfxtw
    6bdnmNqaXInkA6/OyOgMmRLbZU93Ep0miDyOlDWQu2Jqy/weUCPtw2So5codpa38ZyehQ7
    eyP42JTmEDIMm35D6UOEtrnqHlT2+YstUxocKdR3DmEgMrAZl2k90NAeuzmL1keYX+aMGQ
    NH34taz/OcIoJaao34wcO6sJXvoNllBfEK+uG1pIsUpDq9G/uCPqafEnGEsEsRciBwayYj
    Is2VCJyyHYpuL+DqD4NbT2/Q/arWqv+TD7v/KqHjfga4NKUVpoGf/b+gHy0A
X-ME-Proxy: <xmx:sLAha0TKTzyJ3dPXtQdnao4JxcZ3r2C1IeC8lltLjGctVW1DzuMnDg>
    <xmx:sLAha3JKTVT4EhXF7j6eAqmZw2vtZzHsi6AzxYhMpXeHLp_OOYQI5Q>
    <xmx:sLAhayAFEO7WtEF4rafFl_COX8FgQLHR4X62VfWrflYroQBi9F07yw>
    <xmx:sLAha4CB_90WATUEYp5NI04BDx4oTF2YPdMBXwIeeUdXmlBJMAgZ9g>
    <xmx:sbAha5mJa5TuFONmmGVe07eRD-NZk-KJq7zJqARF6q-hH2YLyYTv9iSm>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 16:27:11 -0500 (EST)
From: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-media@vger.kernel.org,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Subject: [raw2rgbpnm PATCH 1/4] Align variable name for frame stride
Date: Tue, 15 Dec 2026 22:26:24 +0100
Message-ID: <20261215212627.3703393-2-niklas.soderlund+renesas@ragnatech.se>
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

The variable name use for a frame stride (line data + line padding) is
mixed between 'stride' and 'line_length'. Align all sites to use stride
to match the cli argument.

There are no functional change.

Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
 raw2rgbpnm.c | 76 ++++++++++++++++++++++++++--------------------------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
index e1d31711f41e..501e818a0a22 100644
--- a/raw2rgbpnm.c
+++ b/raw2rgbpnm.c
@@ -60,7 +60,7 @@ struct format_info {
 	unsigned int cb_pos;
 	unsigned int cr_pos;
 	unsigned char *(*read_data)(FILE *f, unsigned int *width, unsigned int *height,
-				    unsigned int line_length, const struct format_info *info);
+				    unsigned int stride, const struct format_info *info);
 	__u32 compat_fmt;
 };
 
@@ -92,52 +92,52 @@ static void *xalloc(int size)
 }
 
 static void check_pixel_dimensions(unsigned int width, unsigned int height,
-				  unsigned int line_length, unsigned int bpp)
+				  unsigned int stride, unsigned int bpp)
 {
-	if (!width || !height || !line_length || !bpp)
+	if (!width || !height || !stride || !bpp)
 		error("Missing dimensions");
 
 	if (UINT_MAX / width / MAX(8, bpp) < height)
 		error("width or height is bad");
 
-	if (UINT_MAX / line_length < height || line_length < width * bpp / 8)
-		error("stride %u is bad", line_length);
+	if (UINT_MAX / stride < height || stride < width * bpp / 8)
+		error("stride %u is bad", stride);
 }
 
 /**
  * Read a file and extract the useful pixel data.
  *
  * @f: File to read
- * @line_length: Length in bytes data in one line, excluding padding
+ * @stride: Length in bytes data in one line, excluding padding
  * @nlines: Number of lines to read
  */
-static unsigned char *read_pixel_data(FILE *f, unsigned int line_length, unsigned int nlines)
+static unsigned char *read_pixel_data(FILE *f, unsigned int stride, unsigned int nlines)
 {
 	unsigned int file_size = get_file_size(f);
 	unsigned char *buf = NULL;
 	unsigned int padding = 0;
 
-	if (file_size < line_length * nlines)
-		error("out of input data %u < %u * %u", file_size, line_length, nlines);
+	if (file_size < stride * nlines)
+		error("out of input data %u < %u * %u", file_size, stride, nlines);
 
-	if (file_size > line_length * nlines)
+	if (file_size > stride * nlines)
 		printf("warning: too large image file\n");
 
 	if (file_size % nlines == 0) {
-		padding = file_size / nlines - line_length;
+		padding = file_size / nlines - stride;
 		printf("%u padding bytes detected at end of line\n", padding);
-	} else if (file_size % (line_length * nlines) != 0) {
+	} else if (file_size % (stride * nlines) != 0) {
 		printf("warning: input size not multiple of frame size\n");
 	}
 
 	/* Read data */
-	buf = xalloc(line_length * nlines);
+	buf = xalloc(stride * nlines);
 	if (padding == 0) {
-		if (fread(buf, line_length * nlines, 1, f) != 1)
+		if (fread(buf, stride * nlines, 1, f) != 1)
 			error("fread");
 	} else {
 		for (unsigned int i = 0; i < nlines; ++i) {
-			if (fread(buf + i * line_length, line_length, 1, f) != 1)
+			if (fread(buf + i * stride, stride, 1, f) != 1)
 				error("fread");
 
 			if (fseek(f, padding, SEEK_CUR))
@@ -150,7 +150,7 @@ static unsigned char *read_pixel_data(FILE *f, unsigned int line_length, unsigne
 
 /* Read and return image data at given width, height and format information. */
 static unsigned char *read_bpp_data(FILE *f, unsigned int *width,
-				    unsigned int *height, unsigned int line_length,
+				    unsigned int *height, unsigned int stride,
 				    const struct format_info *info)
 {
 	unsigned int file_size;
@@ -158,25 +158,25 @@ static unsigned char *read_bpp_data(FILE *f, unsigned int *width,
 
 	file_size = get_file_size(f);
 
-	if (line_length) {
+	if (stride) {
 		if (!*height) {
 			if (UINT_MAX / bpp < file_size)
 				error("line length too large");
-			*height = file_size / line_length;
-			*width = line_length * 8 / bpp;
+			*height = file_size / stride;
+			*width = stride * 8 / bpp;
 		}
 	} else {
-		line_length = (*width * bpp + 7) / 8;
+		stride = (*width * bpp + 7) / 8;
 	}
 
-	check_pixel_dimensions(*width, *height, line_length, bpp);
+	check_pixel_dimensions(*width, *height, stride, bpp);
 
-	return read_pixel_data(f, line_length, *height);
+	return read_pixel_data(f, stride, *height);
 }
 
 static unsigned char *read_nv12_data(FILE *f,
 				     unsigned int *width, unsigned int *height,
-				     unsigned int line_length,
+				     unsigned int stride,
 				     const struct format_info *info)
 {
 	unsigned int file_size;
@@ -185,30 +185,30 @@ static unsigned char *read_nv12_data(FILE *f,
 
 	file_size = get_file_size(f);
 
-	if (line_length) {
+	if (stride) {
 		if (!*height) {
 			/* Calculate width and height assuming no padding. */
-			*height = ((file_size / line_length) * 3) / 2;
-			*width = line_length * 8 / bpc;
+			*height = ((file_size / stride) * 3) / 2;
+			*width = stride * 8 / bpc;
 			printf("Calculated %u width and %u height from stride %u\n",
-			       *width, *height, line_length);
+			       *width, *height, stride);
 		}
 	} else {
-		line_length = (*width * bpc + 7) / 8;
+		stride = (*width * bpc + 7) / 8;
 	}
 
 	nlines = (*height * 3) / 2;
 
-	check_pixel_dimensions(*width, nlines, line_length, bpc);
+	check_pixel_dimensions(*width, nlines, stride, bpc);
 
 	printf("Read NV12 %ux%u with %u lines\n", *width, *height, nlines);
 
-	return read_pixel_data(f, line_length, nlines);
+	return read_pixel_data(f, stride, nlines);
 }
 
 static unsigned char *read_nv16_data(FILE *f,
 				     unsigned int *width, unsigned int *height,
-				     unsigned int line_length,
+				     unsigned int stride,
 				     const struct format_info *info)
 {
 	unsigned int file_size;
@@ -217,25 +217,25 @@ static unsigned char *read_nv16_data(FILE *f,
 
 	file_size = get_file_size(f);
 
-	if (line_length) {
+	if (stride) {
 		if (!*height) {
 			/* Calculate width and height assuming no padding. */
-			*height = (file_size / line_length) / 2;
-			*width = line_length * 8 / bpc;
+			*height = (file_size / stride) / 2;
+			*width = stride * 8 / bpc;
 			printf("Calculated %u width and %u height from stride %u\n",
-			       *width, *height, line_length);
+			       *width, *height, stride);
 		}
 	} else {
-		line_length = (*width * bpc + 7) / 8;
+		stride = (*width * bpc + 7) / 8;
 	}
 
 	nlines = *height * 2;
 
-	check_pixel_dimensions(*width, nlines, line_length, bpc);
+	check_pixel_dimensions(*width, nlines, stride, bpc);
 
 	printf("Read NV16 %ux%u with %u lines\n", *width, *height, nlines);
 
-	return read_pixel_data(f, line_length, nlines);
+	return read_pixel_data(f, stride, nlines);
 }
 
 static const struct format_info v4l2_pix_fmt_str[] = {
-- 
2.56.1

