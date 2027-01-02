Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798876111;
	b=ABb/87NWy/mwt2C+FoJED8PUvvT4Xt7UZSF+vT3p0WPWSHr6UXnxPVuM96OWWzPPZ4L/
	 i7Qh1STZmxMgxIilueKg/fGBitpoK+qwwk8Wcu7XsAJnJpbKPlai0lCXSb8m7U2hHcNnx
	 g8ET/lS4ErCeehvD4wkjcxtlpdxRd4iPPQi8fEK74qBCzvX+E0IiNAdb2yYqKP8ZvgnTa
	 OW+XGtt+qKUdnw5+uduye3HOSgvRBfpf/hkkWGBORz6gqAQBcwWHUvMPFgP8kiiWQSiTk
	 FvRYHV9N4OI13Lt/BTz9x1FiFhWVAxSg47w+zNbtOhPEhYeZzxLxjqlb6nZJVncbVPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798876111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Subject;
	bh=3JG5bmJQInPHTJvFc9kWJb0xZ+b0UijCiSX5VUTcG8k=;
	b=BQ7YHzxmUJXOghPMUBsxc1c+qeLExEjsMq1uchRC2y5um90Ml5PFIEEQFKVO9SJtMnEn
	 R0C8YeqkBJ9R0yaP2lyapzSkioxE6tQAT//07/WbHo64low/1fBlvyvor2Wd6qURTRYBM
	 9mKfq14aYRWWEfJ9iTU7nj5gDL9pcdoWyWVm815tshGmwb++kbO1hD5D+PcoG4QroR5bx
	 Plcwbe6BuzhUPnQ9Xjv2Us9oBQC0w9uKdxMyTnjIkAS7YjatU+yBy9mnZqjfzvBuURM6A
	 YQ74vL0jWBl7qdvki2+VX2g9+RmYGBYJfGzILWlb8JZg8ifgLbMjYkbQO5vY3omWKpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WG3yxbln;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AC1606A683
	for <linux-media@vger.kernel.org>; Sat,  2 Jan 2027 07:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AC1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WG3yxbln
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-926505c05cbso78000536d6.3
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 23:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798876110; x=1799480910; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:from:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3JG5bmJQInPHTJvFc9kWJb0xZ+b0UijCiSX5VUTcG8k=;
        b=WG3yxblniZGLEl9I2QPaL+otmvOQ5LhtY6sNmexCjWAenCC8Lro+s5tOVFygqOv5qI
         jrMb/FMlFOCqKMfROczGy4avZ49DM6E2wPSiBKM3pKHildHVLnlWlZXv1dwuPJ/EHSfF
         P3JuWpeo7n6F2cUa9ItcUJ2tj/CG3scIrxiSeH4aCAZnLuwvDTv74A43FKsOUvldlLxP
         2ZB2fqGOXUTomsrcOBXrfs12gv3Hn7WH8xM6J62LdVr47lq1uW/HmCUt+XEg/AF/F8NL
         N1N36j1kfYIbZkjTCYeZYcIUuBx9xOqY4X/3v8LV9l9iqxyrDxjjEUHLL5CpsGMPmX4p
         6GdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798876110; x=1799480910;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3JG5bmJQInPHTJvFc9kWJb0xZ+b0UijCiSX5VUTcG8k=;
        b=z9OWZXTwp7KTSQxfPs/0ExUttdDm/MEXLj5gmArwNvhMhHEPJRSOPfDMYyaam2Flzs
         jDtXQHcj1k1jzqqpbL6Tqobp7oaCpboOMBoUbYP8MTUkcFx/uSdPUk9jVswIi/+YSsI5
         /f7yYluMNEH04QdeZm4haqud+rEi0vEE80EAwUp+kpi77m1Y9uHxnkweSOeJrnYN0Abv
         hkzJ0cQRQ3aYpe4ShVI86eTjCQjDxlAMIJAVANBNWCg7qwenj30gMbCVqQJbqRsw30nw
         hIYmXdeV0lvo4tYst52mHFcD5tw+m+3EfHGV7ZJ+ucY1PP45FFTrg9ekte/8lmM2tVVm
         +H/Q==
X-Gm-Message-State: AB4q+uEu6a9UbcwAP1aty17VKKrWw0th41S3oXhZ7UkAYnNuVsf4nNPc
	G64e5g3ZqQUyMJY/EitUwlT3555ysFh17j8lzUPZ/OjEoxvFT2oXBUVJj4OB+q9ux/U=
X-Gm-Gg: AZFdTZd77L0dvfRnmJQXnh+OQyVGK59hsagUPCG4n2kvQPF7l7kkv884W7q73JEGHDN
	n3IUITVa/mflxsbjeaalH7QOwSp3ZYtXBitK02bIvteMO2wo7ZiQsoIPAqWeInHt+A8nmqGaZx3
	wyJ3qNbANCawhQnt+zkvtUSd9rFyfWOqpqK9/f/HKiRx7xv1VTmg/PAo03YrOjJT8pRRryamcu2
	zaPooRKxb7SSmH3YtClTkpDfeQIc44H7jMNoBkkYtPxmrrrtvbmak/K5s9xnEMg4pOAmvzDuwpc
	yw/zTkgMQReEKQYCS4cYCL0zMu/VWZkFrf53XP+OIRtCPDQwu0WvMm1Is5vWJycgDKyAN4veraF
	M9k2ghDpRO5CpPUhgOFbZNBYH847YFN7+sb++kaYqpohPGYDp5ofPh9dXkTTbRl9pOXpquoRmav
	t/WuJNVX0C2f8u5CTN7a5z8JhReoORnOj8M1Zb7embIrWZwavkunlCCmeKJBsJZz9FndPLknphB
	Db+KhJrSs6VDUKdYgzELuly5cwH1qqlwHw4tCeDAHMMbsLORkvtnY4CFI3Vm9EklzgqupdsU4wQ
	+gQEYqEx3QCwZPj5sAPxXX7H1pnB0riFUXsj7gQSkA==
X-Received: by 2002:a05:6214:4992:b0:924:8fab:cb9d with SMTP id 6a1803df08f44-9249fde0b3cmr583361136d6.48.1798876110282;
        Fri, 01 Jan 2027 23:48:30 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f5e4sm348793816d6.27.2027.01.01.23.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:48:29 -0800 (PST)
Date: Sat, 02 Jan 2027 02:48:27 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <20270102-vivid-bufsize-v2-ba01f673e031@mail.gmail.com>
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
Subject: [PATCH v2] media: vivid: fix capture buffer size calculation

For formats that put several planes in one buffer, tpg_g_line_width()
divides each plane's bytesperline by its vertical subsampling, drops the
remainder, and the caller then multiplies the sum by the height.
vivid_thread_vid_cap() places the planes multiplying first. The buffer
can therefore be too small for the planes written into it.

Replace tpg_g_line_width() with tpg_g_buffer_size(), which multiplies by
the height before dividing.

Found and fixed with the help of Claude, an AI assistant.

Fixes: ba01f673e031 ("[media] vivid-tpg: add hor/vert downsampling fields")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-sonnet-5-6
Signed-off-by: Chase Fiore <chasefiore@gmail.com>
---
Tested on 4282ca8931bb in QEMU with KASAN: the out-of-bounds write is
reported without the patch and not with it.

Changes in v2:
- add Cc: stable
- use unsigned int in the new function
- say in the changelog that an AI assistant was used
- match the case of the From and Signed-off-by addresses
Link to v1: https://lore.kernel.org/r/20270102-vivid-bufsize-ba01f673e031@mail.gmail.com

diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
index 147af0f9b077..9922d1ce933c 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
@@ -109,15 +109,13 @@ static int vid_cap_queue_setup(struct vb2_queue *vq,
 		if (*nplanes != buffers)
 			return -EINVAL;
 		for (p = 0; p < buffers; p++) {
-			if (sizes[p] < tpg_g_line_width(&dev->tpg, p) * h /
-					dev->fmt_cap->vdownsampling[p] +
+			if (sizes[p] < tpg_g_buffer_size(&dev->tpg, p, h) +
 					dev->fmt_cap->data_offset[p])
 				return -EINVAL;
 		}
 	} else {
 		for (p = 0; p < buffers; p++)
-			sizes[p] = (tpg_g_line_width(&dev->tpg, p) * h) /
-					dev->fmt_cap->vdownsampling[p] +
+			sizes[p] = tpg_g_buffer_size(&dev->tpg, p, h) +
 					dev->fmt_cap->data_offset[p];
 	}
 
@@ -151,9 +149,8 @@ static int vid_cap_buf_prepare(struct vb2_buffer *vb)
 		return -EINVAL;
 	}
 	for (p = 0; p < buffers; p++) {
-		size = (tpg_g_line_width(&dev->tpg, p) *
-			dev->fmt_cap_rect.height) /
-			dev->fmt_cap->vdownsampling[p] +
+		size = tpg_g_buffer_size(&dev->tpg, p,
+					 dev->fmt_cap_rect.height) +
 			dev->fmt_cap->data_offset[p];
 
 		if (vb2_plane_size(vb, p) < size) {
@@ -554,8 +551,7 @@ int vivid_g_fmt_vid_cap(struct file *file, void *priv,
 	for (p = 0; p < mp->num_planes; p++) {
 		mp->plane_fmt[p].bytesperline = tpg_g_bytesperline(&dev->tpg, p);
 		mp->plane_fmt[p].sizeimage =
-			(tpg_g_line_width(&dev->tpg, p) * mp->height) /
-			dev->fmt_cap->vdownsampling[p] +
+			tpg_g_buffer_size(&dev->tpg, p, mp->height) +
 			dev->fmt_cap->data_offset[p];
 	}
 	return 0;
diff --git a/include/media/tpg/v4l2-tpg.h b/include/media/tpg/v4l2-tpg.h
index a55088921d1d..88ee131092fe 100644
--- a/include/media/tpg/v4l2-tpg.h
+++ b/include/media/tpg/v4l2-tpg.h
@@ -478,19 +478,26 @@ static inline void tpg_s_bytesperline(struct tpg_data *tpg, unsigned plane, unsi
 }
 
 
-static inline unsigned tpg_g_line_width(const struct tpg_data *tpg, unsigned plane)
+/*
+ * Size of one buffer holding @height lines. The planes of a single-buffer
+ * format follow each other, each bytesperline * height / vdownsampling bytes
+ * long, so multiply before dividing: dividing bytesperline first loses bytes
+ * on every line when it is not a multiple of vdownsampling.
+ */
+static inline unsigned int tpg_g_buffer_size(const struct tpg_data *tpg,
+					     unsigned int buffer,
+					     unsigned int height)
 {
-	unsigned w = 0;
-	unsigned p;
+	unsigned int size = 0;
+	unsigned int p;
 
 	if (tpg->buffers > 1)
-		return tpg_g_bytesperline(tpg, plane);
-	for (p = 0; p < tpg_g_planes(tpg); p++) {
-		unsigned plane_w = tpg_g_bytesperline(tpg, p);
-
-		w += plane_w / tpg->vdownsampling[p];
-	}
-	return w;
+		return tpg_g_bytesperline(tpg, buffer) * height /
+		       tpg->vdownsampling[buffer];
+	for (p = 0; p < tpg_g_planes(tpg); p++)
+		size += tpg_g_bytesperline(tpg, p) * height /
+			tpg->vdownsampling[p];
+	return size;
 }
 
 static inline unsigned tpg_calc_line_width(const struct tpg_data *tpg,
