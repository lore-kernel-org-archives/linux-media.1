Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832202;
	b=wdIaW6InXS0E+fB6iGB3Z4FRiyyFfEMFBtG3Mv1So+2mxx0GVNnEFbPuoJkBWHfU1u+z
	 ccZv1/kpMTrbNCYXrTQFt95WUC9qy4Ocp90QjxFnftmEjt33jrRdVzehHq4dAGexmuD2f
	 QupFTHskp/iGuRVmASC5ai/hA21lGzKNsdn08owT2Ifi6ndlRV0Uw4hB94/gaPd092fGz
	 d2PIb/24gG8XCAsEiSCyKvc9IdR8j8lanpGGrOvFBp0cIH9PxlS/Vam9dwquu7mhSbE5S
	 dw8ShZBEqVijsiWSLCA3ZmlsMk3+quWu0/g+fRvsIhKdwkj/PqNYN5GtF6G5Ps1a7oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hjStRDQi1QwWM9dHQp7vJ47cxsniNTfuUWNzZCAK+BA=;
	b=LTnBbG0WYiZWcbrRaC9adGp/sggtrrGu89sVxUbCaqRDyNzFSyqm+E6s1tSUVEp0o8aQ
	 CZT69iMu3S8jFv9EldWkta29KoFweh8X76CRgjAbPfZJa5FSjUo04aLA12YPzXNZqIaIc
	 665XWpB6Unhdkouf6GwNUEu+YDTE01ytzUNm8dEUmmzPk+G0MVOnogr+EgkyyVwF0Auuk
	 BIEO/kdLdoAVT7Z4zqVdkk4Sv9TOODXewOI8D8v1ktB2+qiCSVRtMBMcF3d8Sy/oHzeoG
	 bi43u3IvjqDsdbRZ4SKh2kezNCre232tyt4XeQgwDIgccNbjTKb2NO65W4jK6A+tdjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PawW0i7I;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15D4606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 05:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PawW0i7I
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so3117725c88.0
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 21:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832201; x=1798437001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjStRDQi1QwWM9dHQp7vJ47cxsniNTfuUWNzZCAK+BA=;
        b=PawW0i7INOGdlHjnGAy6qd8bvLi5obmOmQLOKoAkj30lhJUH1wDXmUzyg+ZfWOkwDA
         b2jF08SKXwEVayucfYrkC4ZKU4KN32kAfG+jCq5wUH5BaMJ/LJ68UevRM0xDrML/CT46
         RTq9YRUROyj7Vd3+irPgNYrgNzGO6as5PZY+iTkj4I/gmjy3I9Bftr004UHGItMRH+Cq
         dk/pF8DpnO1+xubd0zqZufUIkVr4Y17S/ono0tUa8hnJuOx6MROAflWG+bKotqrxEXIh
         XH/P/07xV/9xqDnxRg6+Q03qa/+pX5Ds9cmkH0SbDlZmC0fGzVdC42+b/xdNgVtwnq1C
         DBeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832201; x=1798437001;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjStRDQi1QwWM9dHQp7vJ47cxsniNTfuUWNzZCAK+BA=;
        b=R+Q3ckfoMtpjBlYAdOmg8jqq1mXj3qPq9XeGO4hDn15E1lSOZW1ZODPVYanDu+oq8q
         av1tYspc11OZcACvKvKJah8+gHIO9/XvvnC8xxdjaelldFz89ygTETDgKuDWKmhuiBpS
         bVIJFEAKD5HnUfMGdi7FayIBJiP66vgXliaTQVsBhiKcpC1omardsc5+IHV7GiImLjVC
         T6+MBpQgweROAvniLu6CntJLYWPg8m8peB+hb9CD2YUI47vIH6Y1dmS+k01yvRskiWC0
         Jg5pjVtoiJQLgtuPS1p1YDFyisc+SQ3CCtT+ThvyZ7mjIgxmbiGYS9DAIFN3XMZnW1fp
         SX2g==
X-Gm-Message-State: AB4q+uFaehk+vSEvZxTf+J+HGpE7T95kwSMKfXE4hE/JAxGALK+DjY+A
	LIPMP43xNTgsHqMel2CPR+IV57rPQMaGs3cW8QLl33Ul19+vb8QLtoxk
X-Gm-Gg: AZFdTZdRapc88M0ocF2me1e9Q+Gii4151CY3YDoo+woV6LfoqKi+4jXp26S7xcQRFH5
	76SBXlPFcKqq/4GB++wgLC5E4k4MIUs1nrIZMTq1XbaIQmTtJBDbjoiOW+Ruta2uZNzDzrC7CH+
	1NgA2Iri6ivHke+JlQck5H9l1uIFv6W1U0BSB3Y88VKB234+Ix/S5f4INssLd5d52HWcUEdsYFJ
	HZQLPQyQTnM2M8y+HqYqyZFU+iX8asJD/o5Rs23VS7E4Ag6VyFcEWd6qt36sVF08JtTtaNHnxPs
	BQWN86jSg5DK0ZqsLTmFXRrSDuGyGWeQX4D1YHRjjN5QsegldgmBgpPrjMXgaGzdA690ufTf41H
	8bGOyVjQR4F7IH958pe4iRwPj+bIO+kWW27bT90qTWwpX3pioqPsvg0dw6aYAkf3i8Utavi1a8r
	lKDj+KiECMr1IHL8O326SFiwL2lKH+Ziv4oxeAoQAGxglmPvbNwqRhQiEtrC7dtIz6bWOwc1Vzy
	NBGL8e7drLcsypyuX+iK6iI/qha3E56g2vc+jiSfKbmRTXBSL8y5JL9yHmV22M3thA6PAYWTdJL
	sB1WbwO26bojARX1SZ0wDBzjv5Q2c5wiJz6BKkzZ0QlIfbvWVyXErUw5ZqUQcbvbn9/1sKrL+Kv
	GSGqxaGhfKYZErtWcKuq7T6Gemco8LWSjdrk=
X-Received: by 2002:a05:701b:4192:10b0:1c4:b62b:d6c4 with SMTP id a92af1059eb24-1c4b64a7abfmr2694702c88.25.1797832200847;
        Sun, 20 Dec 2026 21:50:00 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([58.103.2.201])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm20471470c88.12.2026.12.20.21.49.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:50:00 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: s5p-jpeg: Do not read past the source buffer when parsing tables
Date: Mon, 21 Dec 2026 14:49:45 +0900
Message-Id: <20261221054945.67284-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On Exynos5433 the decoder reads the Huffman and quantisation tables and
the SOF0 and SOS headers from the source buffer again in device_run(),
at the positions that s5p_jpeg_parse_hdr() stored when the buffer was
queued. Nothing limits these reads to the buffer:

- s5p_jpeg_parse_hdr() stops as soon as it has seen the SOS marker. If
  the marker is in the last two bytes of the buffer,
  exynos4_jpeg_parse_decode_h_tbl() reads the SOS header length, and
  then up to that many bytes, from behind the buffer.
- The SOF0 length is stored without checking that the segment fits in
  the buffer, and exynos4_jpeg_parse_decode_q_tbl() takes the number of
  components from the buffer again. The buffer is shared with
  userspace, so that number can differ from the one that was checked
  in s5p_jpeg_parse_hdr().

Add a helper that sets up the reader for a part of the source buffer
and limits it to the payload, and use it in the four functions.

Fixes: 6c96dbbc2aa9 ("[media] s5p-jpeg: add support for 5433")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
I do not have an Exynos5433 board, so this is not tested on a device.

What I did check:
- A userspace model built from the unchanged function bodies with ASan.
  With the SOS marker in the last two bytes of a 4096 byte buffer, and
  with an SOF0 segment at the end of the buffer whose component count
  is changed after s5p_jpeg_parse_hdr(), it reports a read behind the
  buffer before this patch and none with it. A well-formed header gives
  the same register writes before and after.
- Compile-tested on arm64 with COMPILE_TEST and W=1.

Found and fixed with the help of an LLM (Claude) while reading how media
drivers use the OUTPUT buffers they get from userspace. I went through
the code and the results myself before sending.

 .../platform/samsung/s5p-jpeg/jpeg-core.c     | 52 +++++++++++--------
 1 file changed, 29 insertions(+), 23 deletions(-)

diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
index fdc9d7e0be66..12edd87ce457 100644
--- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
+++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
@@ -762,6 +762,22 @@ static int get_byte(struct s5p_jpeg_buffer *buf);
 static int get_word_be(struct s5p_jpeg_buffer *buf, unsigned int *word);
 static void skip(struct s5p_jpeg_buffer *buf, long len);
 
+/*
+ * Set up @buf to read @size bytes at @offset of the source buffer, without
+ * going past its payload.
+ */
+static void exynos4_jpeg_buffer_init(struct s5p_jpeg_buffer *buf,
+				     struct vb2_buffer *vb,
+				     unsigned long offset, unsigned long size)
+{
+	unsigned long payload = vb2_get_plane_payload(vb, 0);
+
+	offset = min(offset, payload);
+	buf->size = min(size, payload - offset);
+	buf->data = (unsigned long)vb2_plane_vaddr(vb, 0) + offset;
+	buf->curr = 0;
+}
+
 static void exynos4_jpeg_parse_decode_h_tbl(struct s5p_jpeg_ctx *ctx)
 {
 	struct s5p_jpeg *jpeg = ctx->jpeg;
@@ -770,21 +786,15 @@ static void exynos4_jpeg_parse_decode_h_tbl(struct s5p_jpeg_ctx *ctx)
 	unsigned int word;
 	int c, x, components;
 
-	jpeg_buffer.size = 2; /* Ls */
-	jpeg_buffer.data =
-		(unsigned long)vb2_plane_vaddr(&vb->vb2_buf, 0) + ctx->out_q.sos + 2;
-	jpeg_buffer.curr = 0;
+	/* Ls */
+	exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf,
+				 ctx->out_q.sos + 2, 2);
 
 	if (get_word_be(&jpeg_buffer, &word))
 		return;
 
-	if (word < 2)
-		jpeg_buffer.size = 0;
-	else
-		jpeg_buffer.size = (long)word - 2;
-
-	jpeg_buffer.data += 2;
-	jpeg_buffer.curr = 0;
+	exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf,
+				 ctx->out_q.sos + 4, word < 2 ? 0 : word - 2);
 
 	components = get_byte(&jpeg_buffer);
 	if (components == -1)
@@ -811,10 +821,9 @@ static void exynos4_jpeg_parse_huff_tbl(struct s5p_jpeg_ctx *ctx)
 	int c, i, n, j;
 
 	for (j = 0; j < ctx->out_q.dht.n; ++j) {
-		jpeg_buffer.size = ctx->out_q.dht.len[j];
-		jpeg_buffer.data = (unsigned long)vb2_plane_vaddr(&vb->vb2_buf, 0) +
-				   ctx->out_q.dht.marker[j];
-		jpeg_buffer.curr = 0;
+		exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf,
+					 ctx->out_q.dht.marker[j],
+					 ctx->out_q.dht.len[j]);
 
 		word = 0;
 		while (jpeg_buffer.curr < jpeg_buffer.size) {
@@ -868,10 +877,8 @@ static void exynos4_jpeg_parse_decode_q_tbl(struct s5p_jpeg_ctx *ctx)
 	struct s5p_jpeg_buffer jpeg_buffer;
 	int c, x, components;
 
-	jpeg_buffer.size = ctx->out_q.sof_len;
-	jpeg_buffer.data =
-		(unsigned long)vb2_plane_vaddr(&vb->vb2_buf, 0) + ctx->out_q.sof;
-	jpeg_buffer.curr = 0;
+	exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf, ctx->out_q.sof,
+				 ctx->out_q.sof_len);
 
 	skip(&jpeg_buffer, 5); /* P, Y, X */
 	components = get_byte(&jpeg_buffer);
@@ -901,10 +908,9 @@ static void exynos4_jpeg_parse_q_tbl(struct s5p_jpeg_ctx *ctx)
 	int c, i, j;
 
 	for (j = 0; j < ctx->out_q.dqt.n; ++j) {
-		jpeg_buffer.size = ctx->out_q.dqt.len[j];
-		jpeg_buffer.data = (unsigned long)vb2_plane_vaddr(&vb->vb2_buf, 0) +
-				   ctx->out_q.dqt.marker[j];
-		jpeg_buffer.curr = 0;
+		exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf,
+					 ctx->out_q.dqt.marker[j],
+					 ctx->out_q.dqt.len[j]);
 
 		word = 0;
 		while (jpeg_buffer.size - jpeg_buffer.curr >= 65) {

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.34.1

