Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252615;
	b=SYzjtoMNPKWyLPNOUGSUtny9av4VnWJtu3BZso0WAB3kXNJfmZLMDEFz+BRV4Vixshyt
	 /s15G0uzTYQtN5SdeCn1ldfO36KJ/C10sNOPLh0cVEA+p8aERsiSSE1UXQ1nR8geIHS3a
	 +rNuxFRENg0Mq6Om53DDXLUutIRbHASI8RxIiVUpA/d8sb+sls/RVDlfuw5eE2YeBu2AG
	 tKHdP+eq/Uwy5TqEVyVGe0ltYc2SAd4LvEnGnf+stIkVwFCbK1s+4YEQrVx4A0o+5NY7K
	 kNs/RWuSQQIxHlSPcSNcseKdraTl/76+QCZ/Epgd0ybSXzsNZh/Jkq5IDKMMgc1YXVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OAV/cajHwcCM34gsjLtoevJ9IzPm5WQZ83GjL8TDOnE=;
	b=AI2PMsgvukuScz7EoRKTrMiA4C4TvjtJMkMK07IDq0v46+R5pYYX6GeX5ONy9rN2o1cU
	 ZM3IbCHSRU9lfj8w2Pbft3xZr/L6Qilfo+j9c9RPYMAS09LbTBn4FUgaDgE9wpLMUKkh/
	 3fQAsCjmhWQt0s0zir3OF+nFuxP4nNIdf6xAQOcUCcuVrACRADjVvn0nPMZ+kNs9EGcHx
	 2r2pC4Qq+rkRBF9ftBAHx2uUs6+MNswgpsMbPrlnIpQQe7ygWRAdfXCRncrRZdT+c/eZ5
	 BrjVXRAiswALuCxAaERC2WgZ+UuDBP1siK9SXsaCLSqXCyjUKleBmSofqkbD7d66X/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3pDFqyL;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7C3606A322
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 23:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3pDFqyL
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso65829f8f.2
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 15:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252613; x=1796857413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OAV/cajHwcCM34gsjLtoevJ9IzPm5WQZ83GjL8TDOnE=;
        b=y3pDFqyLWFjHVrK6mcthXGXBC5WpIgVZxLVlF/fSKtPhzLi5IUriNpGQuBip6wbNca
         cUjVG1WMOK9qbX2udGLzNyAoY9lIWIzHfLhrRS87xaDUDNnzu0wlYDngNjzNpwdMfCSm
         dxpqOZwA5wDEtjz/cT8bYXV3kifnb6IEwvAXTlQO0JpXfi2h05bhuA8qpN1xxASTTzku
         jFF5lKMpFrTplZKWjFG31joB/xRxLDgStXfO7gCNlL4Mkw6DjIQfe2IWIUm1D/F2o/XZ
         t2YQ6KpJfrnHBur11XzzIvQ5q7WJ9IAeRGE6Ot7XU5gngoXXkcSDiaHy29x6NlyXm6I3
         yT2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252613; x=1796857413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OAV/cajHwcCM34gsjLtoevJ9IzPm5WQZ83GjL8TDOnE=;
        b=LYVfA+AWhNhwJMhc+YiriUYTFuD2lh3MMnZdTIozQudLhk2jcRmuMvzdX8ye+5Fr8E
         u122odkN/bbA6fPHDKzBfzPMx9kD8rdtbtCTsX+ttytgOzMcbzq4mq0DlsFGVGoNyrN7
         aihBo+5NamtOG7DtxgPeihuhytOSGM2J8uYMzhZol7dRhLpLo8WUO5STGHrq1HEyl36G
         IYsiJ0W8xYj0npS2A9mSkeqY6dTZe0X1mJmj4kEWusapM/bRFJ5/H/GLCShjDYppPpkv
         GGwrcWYm0tbeT80L/e/8VuWppHRL9Yq7J5/5QptBof3WcpUGDLAjsoZFsD9nR9OpL5M8
         lwRw==
X-Gm-Message-State: APuU4Z8FjpiUvQOhVkwNIDqVAY8TOlvNHhKBwp7D54r/yWjxkmc8Zc9Y
	FolBdI51z3gZTvEIJvA0JDrfy3sRB+6VGmwCp9cL1dx7PG4KC14CONbp/C89FLYV
X-Gm-Gg: AZFdTZfmPtx5ZhfnJfSj+6htmAQ7XKIUzD6Q93vJSmHwdBrQGG6ohry88OzC/Y/9PWL
	lBUzi4PtBEpsJTLaUwHKFF9rK9P1beQB3tlx/nTHK2L9xTkMbHT6T0aS5TCYp9vXcviS3XBHYw0
	iE+UjZHjoVlZQG8KO3cBOFXQHSHRrrhO/DyJUYFoH1q0dv8Gun2YH9rZlZCNI+L9m41nV0IU9vE
	L0BN6YXUJWr1kqrygrVMzliYg03vsjCLAhL4HbdoNQpo8ZAXPWXjQ9QK4b7XSrovbsax6oetEHr
	muOsbkn6wWHDBjRUZebwipl1pggbQBpRpa0OSY5QBWijKke/Jvm8ObSPK4CIlhxdnyD+I07IiTy
	vt35JNA7q5ddGPHXJlzAz8niscjUpdOIxiNaq35LAb0TlbBVtODtP3wEruamiBXq827zx6JhuI/
	bEfPz7r9yrRZHh1XlhemwraXKdO1pQ1bjUR14rQXuxcTJIiYvuvtKAexwW3644N1edj7HJzmp5H
	y6wmP4izX9TjAoq0E30E5/8+t3DM+8faFvx0R5YB+7cUADmyuYP2rs6oRaw966g9aiuA3eTlaJL
	E99KSB/NvZc9O+Dsc9HREJIscmPuoq+2Ahwz3Ule
X-Received: by 2002:a5d:64c9:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4aec8ff24c1mr71678840f8f.49.1796252613418;
        Wed, 02 Dec 2026 15:03:33 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:32 -0800 (PST)
From: Gianluca Boiano <morf3089@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	stable@vger.kernel.org,
	Gianluca Boiano <morf3089@gmail.com>
Subject: [PATCH v2 4/5] media: ccs: Make the source pad format follow the crop rectangle
Date: Thu,  3 Dec 2026 00:03:01 +0100
Message-ID: <0f9570f5b67395eb24bac5cb8958a21ed4ceb482.1796251498.git.morf3089@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796251498.git.morf3089@gmail.com>
References: <cover.1796251498.git.morf3089@gmail.com>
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

The size of the format on the source pad of the pixel array, and on the
source pad of the sub-device that is the source of the CSI-2 bus, is that
of the crop rectangle on the same pad: the analogue crop of the pixel
array and the digital crop at the end of the pipeline, respectively. The
format was only initialised from the pixel array size or the compose
rectangle and never updated when the crop was set, so after setting such a
crop the format did not match what the sensor outputs.

As the format of a source pad can not be set from user space, and the
format of the sink pad it is linked to has to match it, link validation
fails with -EPIPE for any crop other than the full area.

Update the size of the format when the crop is set. As the size of the
pixel array format is then no longer its native size, use the native size
as the bounds for its crop.

Fixes: d8bca3ed1d70 ("media: ccs: Use sub-device active state")
Cc: stable@vger.kernel.org
Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/i2c/ccs/ccs-core.c | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/media/i2c/ccs/ccs-core.c b/drivers/media/i2c/ccs/ccs-core.c
index a4af27de5..acea07d90 100644
--- a/drivers/media/i2c/ccs/ccs-core.c
+++ b/drivers/media/i2c/ccs/ccs-core.c
@@ -2541,6 +2541,14 @@ static int ccs_sel_supported(struct v4l2_subdev *subdev,
 	}
 }
 
+static void ccs_get_native_size(struct ccs_subdev *ssd, struct v4l2_rect *r)
+{
+	r->top = 0;
+	r->left = 0;
+	r->width = CCS_LIM(ssd->sensor, X_ADDR_MAX) + 1;
+	r->height = CCS_LIM(ssd->sensor, Y_ADDR_MAX) + 1;
+}
+
 static int ccs_set_crop(struct v4l2_subdev *subdev,
 			const struct v4l2_subdev_client_info *ci,
 			struct v4l2_subdev_state *sd_state,
@@ -2556,7 +2564,9 @@ static int ccs_set_crop(struct v4l2_subdev *subdev,
 	comp = v4l2_subdev_state_get_compose(sd_state, ssd->sink_pad,
 					     CCS_STREAM_PIXEL);
 
-	if (sel->pad == ssd->sink_pad) {
+	if (ssd == sensor->pixel_array) {
+		ccs_get_native_size(ssd, &src_size);
+	} else if (sel->pad == ssd->sink_pad) {
 		struct v4l2_mbus_framefmt *mfmt =
 			v4l2_subdev_state_get_format(sd_state, sel->pad);
 
@@ -2579,20 +2589,21 @@ static int ccs_set_crop(struct v4l2_subdev *subdev,
 
 	*crop = sel->r;
 
-	if (ssd != sensor->pixel_array && sel->pad == CCS_PAD_SINK)
+	if (sel->pad == ssd->source_pad) {
+		struct v4l2_mbus_framefmt *fmt =
+			v4l2_subdev_state_get_format(sd_state, sel->pad,
+						     CCS_STREAM_PIXEL);
+
+		/* The size of the source pad format is that of the crop. */
+		fmt->width = crop->width;
+		fmt->height = crop->height;
+	} else {
 		ccs_propagate(subdev, sd_state, V4L2_SEL_TGT_CROP);
+	}
 
 	return 0;
 }
 
-static void ccs_get_native_size(struct ccs_subdev *ssd, struct v4l2_rect *r)
-{
-	r->top = 0;
-	r->left = 0;
-	r->width = CCS_LIM(ssd->sensor, X_ADDR_MAX) + 1;
-	r->height = CCS_LIM(ssd->sensor, Y_ADDR_MAX) + 1;
-}
-
 static int ccs_get_selection(struct v4l2_subdev *subdev,
 			     const struct v4l2_subdev_client_info *ci,
 			     struct v4l2_subdev_state *sd_state,
-- 
2.56.1

