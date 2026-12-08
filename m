Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756844;
	b=MB7SDD5SuuiPN+gvyHlPkj5MNJdwF96u/QgzmiU2DwsekUGKJnHOSWmuHQ+uj5pXuo6t
	 SI+xx75U4+oI7UhSnlvUj8j+p4wZEhPN2M816ETvecKtaCmbog43YTEsdxA0BGepvbPt4
	 OA2c6Wrm/QlTHVs3SGq5ljHDtKbju1bwUyUY3Ctd7jqve/Dw7ol2hZeUClpxkfrHomQ4r
	 zRLhau9j5kIhPbTUmgiZ9PyKqb+IdltrxUw/mLkaOFpAptNKPP33LsNoiDY4tMjBXxKiX
	 1gA+s5CwWqQ8Hbkn5997A8dRT9PAebw1sEnsBIgC7OBUGB7hNWHog99ho6qEtFc4G7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bm5s2Qh0azZOduwkclsgDpRsuANA9PNBm7jI0Yrh7/E=;
	b=Q4VmBqfhYyTn0QeZoTO9i1ndxgnDywExi9YixyDwu373eFLI3KhzY8Pvf1JJThBbN9bv
	 Oa1irrbjnOF27n0y3MkFaMpdPbilItpVfJkhkiluN2sg8OV4d1tqI0kvN4G2etsdNvfc/
	 /9+6CiIlsPVUR1zvBqy7QBtvvBlMgxLA7rN/+Pb+Uc7V/K6UCkV2DuKHgHaxDVf4Y0KBf
	 qO2HT5FGuq31tlcT7VMUpQK0l7CxQCC9UsD0WPjo7eM/9KtTnlTzUWXUFjUekeDc7Itt3
	 HuDqtxJOQ7rvbeUyob18mK2dTnPBb0MdAa7oaQcmZQperSCGspVkobSIlFzm7W3nEaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHHX1BT9;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAB160A2621
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CAB160A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHHX1BT9
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c52640e8b95so11234466b.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756842; x=1797361642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bm5s2Qh0azZOduwkclsgDpRsuANA9PNBm7jI0Yrh7/E=;
        b=ZHHX1BT93jOCfdMstTrTuQo4KZEt0uhTDQ3jhaWjlY8oerCTVuBCkU2po/H+S4ZspP
         OvP7bgvQmWHBIwCLrMNqmRv2hO5WP5JFLfHyNFf9xOVuE6zrQ3VEW0kIsGTV8R5IwWie
         CyM3/nUzo61HIM7iyfK1MptWSlKwDes5QwaX9/B6+OA3RulQJk9oFEBaqd5jf4y7yF/U
         fmj4qBYr95lQV0o8ZV2vkbbo9zgJVDRir7hPoeazmC9yCsDsNOd0yCYeggrNakpMxRtl
         3sK8aSI9HwFnzmFnfWz9DFrRnQnAVrlHTXyqD2+WoyIUba82eqfnGIu7cEMLC4ClZ7k/
         JD9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756842; x=1797361642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bm5s2Qh0azZOduwkclsgDpRsuANA9PNBm7jI0Yrh7/E=;
        b=MEK6g0Om66UWk6oiz7CHiX5KnrMIhda4NyXPZz61rFPS+8+t9B24lAPN7jncc/hr+u
         cewaUpwZVn93gwGn4h3JS+FjadgXJa/nt1LbyqtbdRiI5j2hCMYHWG+k0DMgcQyas3KX
         c3+EShRoYufx8Mjicgg1cqptzLd95Q958sgmNOkFXw9UGU3ikbKSoYanEdPQT/ub/Zkr
         No1WxfPw2SawiBtuD/9vu+D7gXiGNZezz9hvYpc3p0GG8ZnP7tazw4cAWIJJ8nQMvcR6
         SwIiDxMwlgoQn2cBZ5EbDs/+n87gmGL4KjmXHbyUSg+9xeNNXJGRfejjHXt7Zje8Slij
         VXrw==
X-Forwarded-Encrypted: i=1; AL+hErFhGc5HzUhX5813YoApmIRgjM2ng50eO8NOdZJBGmEqyb9vFYCmshV0ey/vIysO8URUKYrJnGJqhUCeHw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+1sS3X0LpNELmDeUzwzAesGRCzNoReU+cMKbRJLMdgFUWT0SHS
	xyENPI/sWxGKQHLJ+hg2YY45yZXEMHB/SqfJVYsf3xKxSbJ+CDDCZrl2
X-Gm-Gg: AZFdTZfd5A6M2lYKPtTOqfmo2DUUDBVtELZBbzifvt5LylSc8t9+VZm8zDaVd6biaqO
	zvwaIz4iznlROswlP94vqCl/MKen+MjvnIzi7vv+63V2LXvLDt9tZz6obJM9hW1eJJQTRZLipJZ
	h/I58YyJMEpwIfsHQ37jWZObA81iV/sSk4Lk+xHPrQK/yCe4jzHYLnDdMy+XCuRi9aTBtWuF5En
	e0+K14+ZT/3SHUXT+rJs/sgr8Lzlt1DDHsLLp+DRa0p3efKYb0V05iJG9Dwef7WB4jl4CnpiTZ8
	AfAgE4VOWZaj20beTvvRP7iM0bMvcN0bde5XH5Uhuj4g9YGAszLvpveEaQf1it4C6/JAXPDvkIS
	YStIvS0sNkYP9+WfVbLCf8DaDWVQGq6+Kqu9Gch4pukmHLNbZfIyEB8xgLLqbA1WM1y9w1ykWDn
	YCoqGsBHFL35pU8BBtnbbN78tk8f6BeS6bX3tIMumtB/eU0cC6vkNgiC4IElWy54Dx32o5F2dwd
	S5AbYe70cdjFZOUnSdLZtILNassoQnYmhIMNRoiOHDzSaRPKAkhET91L8aO5sy8en8Z/48l52Bx
	4Xq0528jORAYYCo9zU6RSPasVw2QxvpZW+wkhYp7AZUO65lF5uKma6sFvMVcZyAj/utnnBbJ5+A
	6IOkkWSmwmg==
X-Received: by 2002:a17:906:9d0e:b0:c51:2064:1958 with SMTP id a640c23a62f3a-c5595cf1597mr38903066b.2.1796756842279;
        Tue, 08 Dec 2026 11:07:22 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:21 -0800 (PST)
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
Subject: [PATCH v3 10/16] media: tegra-video: vi: Configure capture format locally without subdev calls
Date: Tue,  8 Dec 2026 21:06:39 +0200
Message-ID: <20261208190645.69219-11-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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
index cc5904a577caa..f9bc328ff79ac 100644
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
 	 * supported, keep the current format. If current format is not
@@ -423,42 +397,18 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 		}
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
@@ -466,7 +416,7 @@ static int tegra_channel_try_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 
-	return __tegra_channel_try_format(chan, &format->fmt.pix);
+	return __tegra_channel_try_format(chan, &format->fmt.pix, NULL);
 }
 
 static void tegra_channel_update_gangports(struct tegra_vi_channel *chan)
@@ -482,10 +432,6 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
-	struct v4l2_subdev *subdev;
 	struct v4l2_pix_format *pix = &format->fmt.pix;
 	int ret;
 
@@ -493,22 +439,10 @@ static int tegra_channel_set_format(struct file *file, void *fh,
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

