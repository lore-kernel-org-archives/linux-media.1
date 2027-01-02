Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798910302;
	b=DWzhRPG+HuJP9F34QaqIvrSRNHdqtN866LrplZMRp4dSMN9vzaMPv0zl9cRKAd1Ifngz
	 F5262M8Yh6C6HTELIP00lVdr/eSgloUnOxcAzrr0U6+cP8msQQAxuDBSaKsssO9Y/6oMu
	 JqLwPIntB6/yds5ZruLwTpbNl4OPR0Wuw2YZdzDaL0uMsJTC/j5QZgv15Tjw3h5iSLZju
	 KfdLfKvdz1YXGTiIdZePHgx4QNA3sGFk5KCfFw2SwZIolQ+EauQDxaQyCHn6T1dHvaABD
	 LQe9/VgggDByQIO1KxVf3bI8KHgZ0Mfhdr0hWTF/kmd+ITOVisLJD9x/zJODb+pMZrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798910302;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YwjLmQE8Z0QhIcY/plvHqWGaCzuDu7eyzYzZ0srFXjs=;
	b=0zrz5DlCAXSfFDteqmynQZF92CINEauJrpLYc/KPdLAIGvQjwcRoXbHbfccP9fOxhghW
	 0Jt2cFczYa1wM8lZ91xU3HIr8a36lSa5kwyMGOfSuA8LfpfLsAdEhaAXyq+v5n2Otcha0
	 iWWbmJ9MBzCz8EAER1IPIC0mkrLB0cpPNrOSkeuhcil+Ecsxmk5CMQ+HGCYzWGud8kb7F
	 wc6k8wB0r+sJxs5TzzwuhyntN8iDHcVMaEk3im2M/J1xmGKYL6BmyCAO/9+lrCi7Cvaea
	 Zhoqov2pEiDuJOue3F49ujbytumW40SZwPdnuB2Lpw0Ru9Vo3Bt5BHMsOovlrmY7sbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TaMU0xTa;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C33606A689
	for <linux-media@vger.kernel.org>; Sat,  2 Jan 2027 17:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C33606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TaMU0xTa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Yw
	jLmQE8Z0QhIcY/plvHqWGaCzuDu7eyzYzZ0srFXjs=; b=TaMU0xTaABRUmhacB3
	IdyLTndkR6FDEJqyGoAZ7CQwD1djyTPW+nniq56MHJCfRJzgHTJmjp1oQatj5+kF
	UQQoP+PH9W0lUUED0b81beuK9TMnq8bJYItSKrMSQh4oqHFg/fKs1HPntP9zhWNe
	m6UOhVKFEANj8qmzzyq98GMEo=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDnwyA_MTlr1IDXSw--.36120S2;
	Sun, 03 Jan 2027 01:17:52 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jacopo.mondi@ideasonboard.com
Cc: kernel-list@raspberrypi.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] media: raspberrypi: check PiSP plane size arithmetic
Date: Sat,  2 Jan 2027 17:17:51 +0000
Message-Id: <20270102171751.991862-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDnwyA_MTlr1IDXSw--.36120S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtw1kKF4ktw17AF48Ar1kKrg_yoWxAr4kpr
	4Yy3Z0kF4UJF4Ygr4kta95CFsI9ws3trW2grW7W3yIy3s0kryxAF4kGrySyr95Gr98Wr15
	AFWkKa45Aw1UJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbManUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gCFk2s5MUDzXgAA3q

The PiSP BE config validator multiplies userspace-provided output stride and
height in 32 bits before comparing the result with the negotiated plane size.
A large height can wrap below `sizeimage` and let a config with a larger
output span pass validation. Keep the products in `u64` before comparing
them.

The V4L2 format path can also overflow while computing the required plane
size and then store the truncated result in the 32-bit `sizeimage` field.
Calculate the plane size in `u64` and reject values the V4L2 format cannot
represent.

Fixes: 12187bd5d4f8 ("media: raspberrypi: Add support for PiSP BE")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: `W=1` build of `drivers/media/platform/raspberrypi/pisp_be/pisp_be.o`,
        checked C arithmetic model, `git apply --check`, strict checkpatch.
Reproduction material: https://gist.github.com/shaos26/fac35835f0c385a0378555acdeaf86d2

 drivers/media/platform/raspberrypi/pisp_be/pisp_be.c | 51 ++++++++++++----------
 1 file changed, 29 insertions(+), 22 deletions(-)

diff --git a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
index 8fb723029977..e4ae033941fa 100644
--- a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
+++ b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
@@ -686,7 +686,8 @@ static int pisp_be_validate_config(struct pispbe_dev *pispbe,
 	u32 rgb_enables = config->config.global.rgb_enables;
 	struct device *dev = pispbe->dev;
 	struct v4l2_format *fmt;
-	unsigned int bpl, size;
+	unsigned int bpl;
+	u64 size;
 
 	if (!(bayer_enables & PISP_BE_BAYER_ENABLE_INPUT) ==
 	    !(rgb_enables & PISP_BE_RGB_ENABLE_INPUT)) {
@@ -705,7 +706,7 @@ static int pisp_be_validate_config(struct pispbe_dev *pispbe,
 	fmt = &pispbe->node[TDN_OUTPUT_NODE].format;
 	if (bayer_enables & PISP_BE_BAYER_ENABLE_TDN_OUTPUT) {
 		bpl = config->config.tdn_output_format.stride;
-		size = bpl * config->config.tdn_output_format.height;
+		size = (u64)bpl * config->config.tdn_output_format.height;
 
 		if (fmt->fmt.pix_mp.plane_fmt[0].bytesperline < bpl) {
 			dev_dbg(dev, "%s: bpl mismatch on tdn_output\n",
@@ -723,7 +724,7 @@ static int pisp_be_validate_config(struct pispbe_dev *pispbe,
 	fmt = &pispbe->node[STITCH_OUTPUT_NODE].format;
 	if (bayer_enables & PISP_BE_BAYER_ENABLE_STITCH_OUTPUT) {
 		bpl = config->config.stitch_output_format.stride;
-		size = bpl * config->config.stitch_output_format.height;
+		size = (u64)bpl * config->config.stitch_output_format.height;
 
 		if (fmt->fmt.pix_mp.plane_fmt[0].bytesperline < bpl) {
 			dev_dbg(dev, "%s: bpl mismatch on stitch_output\n",
@@ -750,7 +751,7 @@ static int pisp_be_validate_config(struct pispbe_dev *pispbe,
 		for (unsigned int i = 0; i < fmt->fmt.pix_mp.num_planes; i++) {
 			bpl = !i ? config->config.output_format[j].image.stride
 			    : config->config.output_format[j].image.stride2;
-			size = bpl * config->config.output_format[j].image.height;
+			size = (u64)bpl * config->config.output_format[j].image.height;
 
 			if (config->config.output_format[j].image.format &
 						PISP_IMAGE_FORMAT_SAMPLING_420)
@@ -1059,8 +1060,8 @@ static const struct pisp_be_format *pispbe_find_fmt(unsigned int fourcc)
 	return NULL;
 }
 
-static void pispbe_set_plane_params(struct v4l2_format *f,
-				    const struct pisp_be_format *fmt)
+static int pispbe_set_plane_params(struct v4l2_format *f,
+				   const struct pisp_be_format *fmt)
 {
 	unsigned int nplanes = f->fmt.pix_mp.num_planes;
 	unsigned int total_plane_factor = 0;
@@ -1070,25 +1071,32 @@ static void pispbe_set_plane_params(struct v4l2_format *f,
 
 	for (unsigned int i = 0; i < nplanes; i++) {
 		struct v4l2_plane_pix_format *p = &f->fmt.pix_mp.plane_fmt[i];
-		unsigned int bpl, plane_size;
+		u64 bpl, plane_size;
 
-		bpl = (f->fmt.pix_mp.width * fmt->bit_depth) >> 3;
-		bpl = ALIGN(max(p->bytesperline, bpl), fmt->align);
+		bpl = ((u64)f->fmt.pix_mp.width * fmt->bit_depth) >> 3;
+		bpl = ALIGN(max_t(u64, p->bytesperline, bpl), (u64)fmt->align);
+		if (bpl > UINT_MAX)
+			return -EINVAL;
 
 		plane_size = bpl * f->fmt.pix_mp.height *
-		      (nplanes > 1 ? fmt->plane_factor[i] : total_plane_factor);
+			(nplanes > 1 ? fmt->plane_factor[i] : total_plane_factor);
 		/*
 		 * The shift is to divide out the plane_factor fixed point
 		 * scaling of 8.
 		 */
-		plane_size = max(p->sizeimage, plane_size >> 3);
+		plane_size >>= 3;
+		if (plane_size > UINT_MAX)
+			return -EINVAL;
+		plane_size = max_t(u64, p->sizeimage, plane_size);
 
-		p->bytesperline = bpl;
-		p->sizeimage = plane_size;
+		p->bytesperline = (unsigned int)bpl;
+		p->sizeimage = (unsigned int)plane_size;
 	}
+
+	return 0;
 }
 
-static void pispbe_try_format(struct v4l2_format *f, struct pispbe_node *node)
+static int pispbe_try_format(struct v4l2_format *f, struct pispbe_node *node)
 {
 	struct pispbe_dev *pispbe = node->pispbe;
 	u32 pixfmt = f->fmt.pix_mp.pixelformat;
@@ -1140,7 +1148,8 @@ static void pispbe_try_format(struct v4l2_format *f, struct pispbe_node *node)
 					      f->fmt.pix_mp.ycbcr_enc);
 
 	/* Set plane size and bytes/line for each plane. */
-	pispbe_set_plane_params(f, fmt);
+	if (pispbe_set_plane_params(f, fmt))
+		return -EINVAL;
 
 	for (unsigned int i = 0; i < f->fmt.pix_mp.num_planes; i++) {
 		dev_dbg(pispbe->dev,
@@ -1150,6 +1159,8 @@ static void pispbe_try_format(struct v4l2_format *f, struct pispbe_node *node)
 			f->fmt.pix_mp.plane_fmt[i].bytesperline,
 			f->fmt.pix_mp.plane_fmt[i].sizeimage);
 	}
+
+	return 0;
 }
 
 static int pispbe_node_try_fmt_vid_cap(struct file *file, void *priv,
@@ -1165,9 +1176,7 @@ static int pispbe_node_try_fmt_vid_cap(struct file *file, void *priv,
 		return -EINVAL;
 	}
 
-	pispbe_try_format(f, node);
-
-	return 0;
+	return pispbe_try_format(f, node);
 }
 
 static int pispbe_node_try_fmt_vid_out(struct file *file, void *priv,
@@ -1183,9 +1192,7 @@ static int pispbe_node_try_fmt_vid_out(struct file *file, void *priv,
 		return -EINVAL;
 	}
 
-	pispbe_try_format(f, node);
-
-	return 0;
+	return pispbe_try_format(f, node);
 }
 
 static int pispbe_node_try_fmt_meta_out(struct file *file, void *priv,
@@ -1380,7 +1387,7 @@ static void pispbe_node_def_fmt(struct pispbe_node *node)
 			.fmt.pix_mp.height = 1080,
 			.type = node->buf_type,
 		};
-		pispbe_try_format(&f, node);
+		WARN_ON(pispbe_try_format(&f, node));
 		node->format = f;
 	}
 

