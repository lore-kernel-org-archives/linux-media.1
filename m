Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872347;
	b=l7e9MJ5RCtdCY0dPVtut6iqcIVow63E2E/Tqgy/tGta6X7PY/yyHaeo/iwz4NB2jKS7D
	 I2JoP7+eaOl3Q5tZRFBlc0eRwZ7Sj+nMDb31kppUFLFH7YxBCVAcbgXkH+thoYga6U7Eh
	 1KjQbIZA4SlEqR1AD+S0D2MbzczvgWkAMx0oVG/+JMXVJOYPXrnSj5hqO+WthAd53sv4L
	 8AlPNnmXHa13Puhq8e53A0DSYKm4SK0JxXbwB+TdspxevbDlfHALkr9fGpB0XXFnxXm/O
	 L9+MUYdOzr8GyzqVDLb80LIYwqK98UNs7BlpfXJ/IjNt7odsBatKn74SJy8Ke3rm04g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject;
	bh=I64JMD2+o2mBeEtHoFPSHJidjlJtlwKN26oe/5hESyc=;
	b=JWL4za+PeNX8nTIgfr0X+q4Dv+XowazMHQ3FW2sGd+huB70TaTfB9iy90QygU8XKyJeG
	 2nwnpUdcN9sORPz/jxgS32ybrukETYSktWdTK7ZJvoOqwQOV0Wh4sqfXcbP03F/NrJlgZ
	 v8BvGdmJz0qJDX7txZofLthshiNOCGLfc89TgPodUcEkm1idV9m2OdyAH1aXIb4moSpAI
	 Krn0oeAF+hxo37beswB2oCCJkaWRzkkX4Qo4QEA7arLvLz1uyPsdEf+L6ZTf7zQ2V58SX
	 HQvLpShkAOT9/fcFeSO7hdRxahgYyv5BB/nTgiZmzFimAybHk+v4SW9EGlDgNRQWUhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kWyT3b/W";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A56C606A31F
	for <linux-media@vger.kernel.org>; Sat,  2 Jan 2027 06:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A56C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWyT3b/W
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c91e29ebaso1263798685a.0
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 22:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798872346; x=1799477146; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I64JMD2+o2mBeEtHoFPSHJidjlJtlwKN26oe/5hESyc=;
        b=kWyT3b/W/cMkXDbyIwmCwhe4p5nQV6ZliWgon7s1wpl5OyHWxa4lI+MPjJlM+NSXwm
         epE5bwFES5izOf3cVT2nPSuuWmmaF6fmvIscfRrfbH5e0VYEIF4vqpz/qgiCfNTO5Oe3
         LIGnCYiUkIuwYNh5a5WdlRxNKeto6GnxgMpA6nIrBGz+tG+OCV2/bQMVePTfEQg5c2ms
         AwDv2CemsUcTLUQRpo56EN3BB8oUXV5T/I8Pus3qEQniCzGVyYfsp9uJR+Aj1MXdV664
         gdtjUpraiC2aSrCNeKhe4G4oNHfNjP6fV6qjtK4TivbJ5qMTigxXwzfuhTJofzHnIyWf
         OS7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798872346; x=1799477146;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I64JMD2+o2mBeEtHoFPSHJidjlJtlwKN26oe/5hESyc=;
        b=MXueJYny4FMbXI0Ru57KnMIg67lwnPJ07KpTRpIZAu5MKbjnqOQu9Io8xLXVJqK0RG
         iBHpzrVY+WHwY49k1a5yrQcWMR9QDqYZGDVw4BVjDmkJ6yfCxECzUqOn9djCDjqctj2b
         6Vab31URI9pqwDyfvBPX/XM4yJfnpmTEaDPwRiQlmpJKJCX4crlDQe5zA6BwsQvLrpt+
         JP/6PTwe8CvIxFaI4G3HvlOaiyevzT609l2H6VnXHtuheTAJ9DulKguoGjMOnR0kKaiC
         ISb2pTa8o1MpfIm3oMzn0kUGQ22ZMZLu53CRuTtSBZ3k5ruaxU7dyKosVke3VkY9l4gU
         ZU9g==
X-Gm-Message-State: AB4q+uFZnprTD9XTN11+5dMGF+DYGsL475rZ5btP8vpKUxVp7NAQb/vP
	4y4lY5SK8C2ZuL/bqDD/L2Wb3OF2atQvaq9hldwQouw+RPz1uk9ewL6C
X-Gm-Gg: AZFdTZcBJlu2zgfEtrIWlCeoWBKUgFapMbN370qBsdzsinJjiyhMuVwhMFweROCi1TJ
	WLnxH+lq4XmL7bB+Jkr3Nizb12a992/bA5A14lU/KrI6pSsudmaqwLzObSKbj8i/y2RYWbr/1y8
	cEF/bHaJWXP19d6LFYYcjCWqf14V9a7k52S0NZ2AylqrAJRR0hVJWBtnnLgprtpK5mtNVGQxvsP
	xI4pXfvc19j4yXOAAWNomkpK0NAYvXEJpYP+6wt7M2MMl13Lu4icwzQ8Wt3qQ5AIbmZ/JRhlnrU
	u6I9kW1ehGFpUaHBT0TDRW/MAPxqqHLSxpgtSDgGNfzj1A9Id0OHGe8s/q0bXlWepYNt/TkNz4K
	YLZT9kFrfUPE52Mjdd5Rr1D0i351ziWYnTs0mhyqGJN8SCjuysApJR/mxmM3pFM8cKxvJ19Ste+
	gXnt41xORETaxHZ/Hr1+7g4DMBlIGQ2DF7K7lfqwVeDsHi5aVXtaNx25xoqSZYoU4shLWhQ1Nrt
	b9tqiQyIdw/M6sg5CF+Qr6wGGN8LT3jFauHlY60d8XDWxP9Vw1JU/bPfTxhwbDrpsNXbbPQzkfw
	TPz0ybHRwOB2asS4LFeRCZFdCqR+bxmqgqocv3L3MQ==
X-Received: by 2002:a05:620a:46a7:b0:949:733e:dde5 with SMTP id af79cd13be357-9562c6cc5e3mr6627757185a.66.1798872346071;
        Fri, 01 Jan 2027 22:45:46 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm3200980785a.26.2027.01.01.22.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:45:45 -0800 (PST)
From: Chase Fiore <chasefiore@gmail.com>
X-Google-Original-From: Chase Fiore <ChaseFiore@gmail.com>
Date: Sat, 02 Jan 2027 01:45:35 -0500
To: Hans Verkuil <hverkuil@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <20270102-vivid-bufsize-ba01f673e031@mail.gmail.com>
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
Subject: [PATCH] media: vivid: fix capture buffer size calculation

For formats that put several planes in one buffer, tpg_g_line_width()
divides each plane's bytesperline by its vertical subsampling, drops the
remainder, and the caller then multiplies the sum by the height.
vivid_thread_vid_cap() places the planes multiplying first. The buffer
can therefore be too small for the planes written into it.

Replace tpg_g_line_width() with tpg_g_buffer_size(), which multiplies by
the height before dividing.

Fixes: ba01f673e031 ("[media] vivid-tpg: add hor/vert downsampling fields")
Signed-off-by: Chase Fiore <ChaseFiore@gmail.com>
Assisted-by: Claude:claude-sonnet-5-6
---
Tested on 4282ca8931bb with KASAN.

diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
index 147af0f9b..9922d1ce9 100644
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
index a55088921..98e2b5b17 100644
--- a/include/media/tpg/v4l2-tpg.h
+++ b/include/media/tpg/v4l2-tpg.h
@@ -478,19 +478,25 @@ static inline void tpg_s_bytesperline(struct tpg_data *tpg, unsigned plane, unsi
 }
 
 
-static inline unsigned tpg_g_line_width(const struct tpg_data *tpg, unsigned plane)
+/*
+ * Size of one buffer holding @height lines. The planes of a single-buffer
+ * format follow each other, each bytesperline * height / vdownsampling bytes
+ * long, so multiply before dividing: dividing bytesperline first loses bytes
+ * on every line when it is not a multiple of vdownsampling.
+ */
+static inline unsigned tpg_g_buffer_size(const struct tpg_data *tpg,
+					 unsigned buffer, unsigned height)
 {
-	unsigned w = 0;
+	unsigned size = 0;
 	unsigned p;
 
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
