Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975677;
	b=4k5Iomhslo7LM6Nh1y5zM0rEy70OrY6ekbRYyw3MjrFIjZ+BdvgTtOzsz1dNW5Qf4FUT
	 juBRInaEjcPEjrE66ILzKZR/q4Qxo8nCAoKiV1XZcob0KoOoPnahkkrXCqfTs43xGFTl7
	 EZGekkIkiV4qWjt4MXlZb1Sgv4sPSf4nDWRhlChMMyA4VUlScdyT9Nqe0fAqcAheDYpyN
	 WCwUOYVXc+3XjHqfphhkG1Quol4RzDg8PCxGevb1bk1RoehUbX2nX8k6NGlO6DwFf78xC
	 ZlcgVIzQNxNNY9h/CEGvFPGc0YfOec3RmQLA1KbczcYOl7JU3gkeZDYjmxq8r/qhK1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=txCjmf6KPTrzybEyhKjLG9n7MGDXW9R0q2MKKveDzqU=;
	b=q0HgS7/oLKHGdDF0FgIDaTsYc09fPdouAL7sxQcSsAc4SXfcvi7qEdTzQ4h0WXxNrrem
	 58f3TKHTkY5JORLYyup2EhbARnpD1rExhxSEproMxGRVqVyHMwJE+k8ccQSpPT1horZ9L
	 de6rwP6GJg9IrlDOKhYFK6exbnqf69ObsOE39+GBEb3g+5x6x0bK+GXVXlFTlB76YyrJS
	 N7V0uiKvmyALRCZCuzs6lVDf0pZxgfKF5QGcB1gdX33M499V+ldjeyO3hj/kuPN273Qak
	 CIFQID9pOk92hyAbBRDfTYsS2kRZjr6umPbFMmPmqXUAltyv+ElDrIOIHCmTXDlrPUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TneUYTjO;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E55A606A6A0
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 18:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E55A606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TneUYTjO
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1476154766b.3
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 10:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975675; x=1796580475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=txCjmf6KPTrzybEyhKjLG9n7MGDXW9R0q2MKKveDzqU=;
        b=TneUYTjOTzcbYKC4lDQCXijP5dUlxf3qOj+XuF+jVIlt6GQdh6nDOSujxrgMk7nE/c
         P/bUPRzrhb4O76RHNdQSUVHRLCLokySO2KsIsnhYA3QK30REjqwiuS2ICZ19gLZWYz0G
         2SsV+PQ4eb2eNGhw+9l/YhY9nDokeUIAPRfbkHEctj8o3rRno7GZFU+vAujNCYWUHq5A
         TKrA16KR/cstqcvFefm1IM5QrvNXTGIH6XBbsDw/XNmMQFWXAfXMpy1NptiQm1NZOmHC
         etbw0o/ud4d7vCPVO1MLy3Oy7GJx/nBUvebb34qGq7lshX+57snstISheF+vvFtjM+kV
         h6Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975675; x=1796580475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=txCjmf6KPTrzybEyhKjLG9n7MGDXW9R0q2MKKveDzqU=;
        b=I+rdZ59wcY5fOwywrxrtXsG8CPaZGhihNj90Ek58EAEt4uN/Dfv28sv75ndhIod4Mw
         jT2Z/f5P+iYJWfBH0Rz1SCsbI6CNXJP88GQJY5bSLSqCVmcyTgSeLfdFr6cZ3naAeEsf
         7f8/H4Vrm6LWAas83BOt/qn3xpzAA1jZnTbmh42Rri5P3zlDZKyEoan+cQOwXZyp5yTE
         HnqGhK6KFo3ZRePK9g++DOW0KRD+BkSNY4AwvcpWuFbs0q9wQs6g9zxqeBKE1AIENpw2
         5ACbIJlevVQr9BtdN6iIMuDJuLGQLXGTsKn2SxqHi0q2hMEECCD0PAdtlnwmFoMw8Bt7
         K3bw==
X-Forwarded-Encrypted: i=1; AL+hErHBoDkylZRQPlRryXQTu+GSzb4WlAoqDYuykDbrnLrOfXrn7aoS3fpmJwMOIS4cLJfetPfkpxivflTbuw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+z3iaziRfK+2BThg6AnP49vrgdMBtyNv8vLoye90KmfzZztksQ
	H+B2dBKCuxJBAZbnuTb6ptgjvuDvnhdLeJ1O2k3E9UwP8qf5+lhVTYnf
X-Gm-Gg: AZFdTZcQFqOVqvbETP/FFqiqH+Py7LauNFciXs5ePozOKjJEkLjEhfA/mdfvstLoa3P
	LyUnf/6iL8DH5hV2tW9tb2xSEk7I6O2cZ0n0FPGcJf6BxnaTbGUIdXw/2cDpUu3OFpr2F3fUy9D
	VnJTaOgih/07Vk6xj7X6o3jdJpL4Og39YNZQveZUQYPzvX3jNnYvBxj8MQnzInlzuM2R47TM8tM
	d6SEHTKqIIAezr7EdLcC52qRh/HiKBsxI5NMu4tXaONQ+cekyOtpwBeDETlpZbW2GzKq51eHpL0
	iIieAIjI6E5nNMTSobWGOCN0ztooFqgTyXs8344B+mpwYX2+TlrcTuRAald+w7U13nBAWBoRf3o
	srn6rK5prHhahLG5pCZNF9EubGtwvziWNzJeJdSC8NAN1Jg7cCGrBxz0VvUx6Co1/JtO92IRicL
	R0xtZw8Izw5lj2hm+PCcsv+4EjbkjGQfS4i2WcEsaXjvGP+KtCeJKGTepfxeb2Ec881bp9fWquv
	eQx3gXqpkfdKtcjl4A3OZ2llDL2b9sAEmN3e4VLALK22XCJZ5MrOTBIwFpKg1ESncwEw7ozmzDz
	86QEiSvQX3tJNm+2Qp7ZNtyotQF3p/gIAySPyM7udQuoNBuAwdC0ShrR/nNelV62e34Sqh9yi8x
	uL1e1NyE4Ow==
X-Received: by 2002:a17:907:ea94:b0:c29:f5d8:9c73 with SMTP id a640c23a62f3a-c513a9aa815mr2549125366b.34.1795975675026;
        Sun, 29 Nov 2026 10:07:55 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:54 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v2 09/15] media: tegra-video: vi: Configure capture format locally without subdev calls
Date: Sun, 29 Nov 2026 20:07:16 +0200
Message-ID: <20261129180722.142186-10-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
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

Simplify __tegra_channel_try_format() and tegra_channel_set_format() to
validate, align, and store the capture pixel format locally on the video
channel instead of querying or setting formats on the remote subdevice
and allocating temporary subdev state.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 90 +++----------------
 1 file changed, 12 insertions(+), 78 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index b41158760f007..c292443783b14 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -366,37 +366,11 @@ static int tegra_channel_get_format(struct file *file, void *fh,
 }
 
 static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
-				      struct v4l2_pix_format *pix)
+				      struct v4l2_pix_format *pix,
+				      const struct tegra_video_format **tfmtinfo)
 {
 	const struct tegra_video_format *fmtinfo;
-	static struct lock_class_key key;
-	struct v4l2_subdev *subdev;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_TRY,
-	};
-	struct v4l2_subdev_state *sd_state;
-	struct v4l2_subdev_frame_size_enum fse = {
-		.which = V4L2_SUBDEV_FORMAT_TRY,
-	};
-	struct v4l2_subdev_selection sdsel = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-		.target = V4L2_SEL_TGT_CROP_BOUNDS,
-	};
-	struct v4l2_rect *try_crop;
-	int ret = 0;
-
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	if (!subdev)
-		return -ENODEV;
 
-	/*
-	 * FIXME: Drop this call, drivers are not supposed to use
-	 * __v4l2_subdev_state_alloc().
-	 */
-	sd_state = __v4l2_subdev_state_alloc(subdev, "tegra:state->lock",
-					     &key);
-	if (IS_ERR(sd_state))
-		return PTR_ERR(sd_state);
 	/*
 	 * Retrieve the format information and if requested format isn't
 	 * supported, keep the current format.
@@ -408,42 +382,18 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 		fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	}
 
-	pix->field = V4L2_FIELD_NONE;
-	fmt.pad = 0;
-	v4l2_fill_mbus_format(&fmt.format, pix, fmtinfo->code);
+	if (tfmtinfo)
+		*tfmtinfo = fmtinfo;
 
-	/*
-	 * Attempt to obtain the format size from subdev.
-	 * If not available, try to get crop boundary from subdev.
-	 */
-	try_crop = v4l2_subdev_state_get_crop(sd_state, 0);
-	fse.code = fmtinfo->code;
-	ret = v4l2_subdev_call(subdev, pad, enum_frame_size, sd_state, &fse);
-	if (ret) {
-		if (!v4l2_subdev_has_op(subdev, pad, get_selection) ||
-		    v4l2_subdev_call(subdev, pad, get_selection, NULL, NULL, &sdsel)) {
-			try_crop->width = 0;
-			try_crop->height = 0;
-		} else {
-			try_crop->width = sdsel.r.width;
-			try_crop->height = sdsel.r.height;
-		}
-	} else {
-		try_crop->width = fse.max_width;
-		try_crop->height = fse.max_height;
-	}
-
-	ret = v4l2_subdev_call(subdev, pad, set_fmt, NULL, sd_state, &fmt);
-	if (ret < 0)
-		goto out_free;
+	pix->field = V4L2_FIELD_NONE;
+	pix->colorspace = chan->format.colorspace;
+	pix->xfer_func = V4L2_XFER_FUNC_DEFAULT;
+	pix->ycbcr_enc = V4L2_YCBCR_ENC_DEFAULT;
+	pix->quantization = V4L2_QUANTIZATION_DEFAULT;
 
-	v4l2_fill_pix_format(pix, &fmt.format);
 	chan->vi->ops->vi_fmt_align(pix, fmtinfo->bpp);
 
-out_free:
-	__v4l2_subdev_state_free(sd_state);
-
-	return ret;
+	return 0;
 }
 
 static int tegra_channel_try_format(struct file *file, void *fh,
@@ -451,7 +401,7 @@ static int tegra_channel_try_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 
-	return __tegra_channel_try_format(chan, &format->fmt.pix);
+	return __tegra_channel_try_format(chan, &format->fmt.pix, NULL);
 }
 
 static void tegra_channel_update_gangports(struct tegra_vi_channel *chan)
@@ -467,10 +417,6 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
-	struct v4l2_subdev *subdev;
 	struct v4l2_pix_format *pix = &format->fmt.pix;
 	int ret;
 
@@ -478,22 +424,10 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 		return -EBUSY;
 
 	/* get supported format by try_fmt */
-	ret = __tegra_channel_try_format(chan, pix);
+	ret = __tegra_channel_try_format(chan, pix, &fmtinfo);
 	if (ret)
 		return ret;
 
-	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
-
-	fmt.pad = 0;
-	v4l2_fill_mbus_format(&fmt.format, pix, fmtinfo->code);
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, set_fmt, NULL, NULL, &fmt);
-	if (ret < 0)
-		return ret;
-
-	v4l2_fill_pix_format(pix, &fmt.format);
-	chan->vi->ops->vi_fmt_align(pix, fmtinfo->bpp);
-
 	chan->format = *pix;
 	chan->fmtinfo = fmtinfo;
 	tegra_channel_update_gangports(chan);
-- 
2.53.0

