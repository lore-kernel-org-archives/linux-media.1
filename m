Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545766;
	b=Oefeom5vbXm18f5Jw455yVZ2TSIoAgUfr4yCar1omWujEopCToiEJIIHp1ZXq8xZoNze
	 uCh4HYvfeWAJzcdVRF0V4xzgn0P7Kov1gSgBmHmtXzJnlnMD2pS+3dKLY3kIDtUQMk8Jb
	 bEZlPshxsGJiHPyYoihGB200rhiHLIf1C/oK//anZ9uE9Wn8BfW8LzjRDecB11SYC/csd
	 FvqTGhXS0oeLV79CJaANJb5A6t8Wenx9EL3SgPzidAHgx9YJu8Ue7jNJy50dXH2pKvcbg
	 PhV99sMRojJdaZbtH/c3l1ZJuAI5s9ERzNQhQLVo0BzSdT1bODkLfHCdqpPt/TvX57A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=80JNTQ9y4YK65o8VOvRojyhkRZn9w2MUpfFXBKS5TF0=;
	b=5QDLr3FWsnY8dXNh3b2hn5AIsfem8KZcRJz8r9lbiGAgq/VzfTtGAmoBmKi9TYMOXg4N
	 DQcFm2YN/IPJOJnvwWPIPPSVSct3L8rjYdrkeCyzn7Tke42bFmS9WkVbgiHE1PfOvxGuq
	 issPibnuRyZt15KSbrp98J/riSTeHMgIWtA2IMerMkmKLRK4wWhyMQuJLabQ9JIA7yzRa
	 Fys33aWhBbEw2EHs+Nk+juXAufn5qfnXqFlQKHOx+NBK4Rtef8I6/+Nk+l2lCTnkcNwY9
	 OZsdzPYdEjtP1EDoG6SMKo6fxQ5ujJVwi622d9HKLldZxx/zAzsFMpizyakpKI5kYLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cs6b4Q5h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEBB606A329
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 22:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DEBB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cs6b4Q5h
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso683413a12.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 14:16:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545766; cv=none;
        d=google.com; s=arc-20260327;
        b=nDif6CsvHlrg5ABhUXdju6D30GzAwEDKp56kSi2lu4062dkCg4sXGeg1Sub17/ct7O
         j5YJGCyGPUFcck79nANWfkTyP4vY0U+r07nIuAuLocsCUhERVO/prPZ0h+AovJ/WYdVr
         IlOlUeQZaCNghzWf5+pVdYZA0O6RPKblmG6BLGKN6jSIyvcSMpA6PayMYkQGJP5XBUvZ
         X5hGyYY00IfvnmJr43u6vld8ZamKqYHcVAqhGMEu+V/zsjDNQzITwLo0Jqb5izAPY876
         YZ3fSzI5AQVTAmmsWk8jHdHjSPRSrrKNUM9VDoViyX8+MZF6nWXzuwdsJz1peS8oxzqa
         JwXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=80JNTQ9y4YK65o8VOvRojyhkRZn9w2MUpfFXBKS5TF0=;
        fh=vsudzUEKhCnufhnIr/0xiJdBeSar0I0y6T5CEEGsQKg=;
        b=NJ4q7zkn2alm9douQ1O8UtyEj4waIsyjXXkGXaKDnvruA5+Md4Xh7kcLFxuHq0iNHQ
         Bz2dmlSeAGc5UxaUoJVn9UoOrtW2ysEwmxseVC+MrNmwDPkcCoNlHqvcO3YJSHodA83G
         KNmkbCoHVv0IoS3ymeYPY+MHDZo1wPUZS8ejNg0jCD1tHjDGoFv0wR5u6LI0Bk/cGIic
         GHDUhGdIZCXs6Xi0QgDNmna6/jeYhDC+698C7JGiZbtjqYGNo3NoI1i7TpD/QbyuQYGy
         tsTfbG9Gepdnx/3Z61xBO174P3owavRkT2wI9Hqaq9JcSsn24uj09Srycl4zjcovNCkS
         Scng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545766; x=1798150566; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80JNTQ9y4YK65o8VOvRojyhkRZn9w2MUpfFXBKS5TF0=;
        b=Cs6b4Q5heE3qdqURwDHafreu8U9TFBzAR3I1Z0xJcB11yn1VeLpRATN1vqNzrS+f5e
         aP9AII8e4Hwt37WSjJO2niMW6Y6JCu8dWs5wyDuJYS4ixv8Yz6ca1xTwHrlcQloe9Qo5
         7MeZkDkyC9DqwgOvW8m9VNN9/l/dS9IpxNsd3aKXN7L12V2IfiRhrgVokOCAbubjkZyH
         OpyVqR4xju9Pf4JeUDR8S7Q8mYWxnyCYn2Q99SxkQAF9RH1bA+kwlwp5NEQut/Kr/7AM
         GZiBDQWXdWmhGzdkQxk4yu0Z8tnMScbv3mjMSvoVKVJkRYd970qtGTQ8i6e4HwtekHku
         MaaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545766; x=1798150566;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80JNTQ9y4YK65o8VOvRojyhkRZn9w2MUpfFXBKS5TF0=;
        b=Kc67qjS0gUSETzEPqbSlifTMPIdFiY2X7uGPGvUd/7f87Ik27gPZ5xVjTL+Xh3Wg92
         1O0HCZA5PsIQbq1E+1QHFt6wKoXycGs0/9ECMTXPTYMNQDbIIm/GbuxKKLP1T7VHbW3P
         GJTvcNoWrVBbqAvbOfIuRD4Tv3g1fCQDCUcJ0bmNf3BQHuWePNKeadRBQq3Q84hvffVz
         iAi4sSvR7BpZkEUlUlAUUVSQ9Klduwgv78dWOv51Ov8P19bh4u25mms42JSI+X/rPi7u
         z883NkxNYf3+ODgZCr0X/incaXlaYnKzkirT2sR8yYlqTAY5sQ0nC5IRUP5PnL2nIga9
         yMQA==
X-Forwarded-Encrypted: i=1; AL+hErE1OeISLGuuyPdEeMUjJcsz1JjsoNhxZBtDVNRmOYEMmNwMtqw5xWfXjCBzauHF59WaB8lDHbmFPdITsQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHSoWylR8Xmq9k79Dn+cNZtjquWxHk94yaHCYLjPen0JFWJXR7w
	lKdZAQB3P7cr0+pRyyNl36iJ66MFoZaYgeR0P2Faf52YynyC0FMst0JvhGXkmpb6kk/o1m+5lit
	TLXSSh2Dnk4hd9ovTUssxhBTfbclDBa8=
X-Gm-Gg: AZFdTZfnlr+OG0AGW7Lb6gRauCTr0b+ur2zu0tx6DhY5hZUZagUw9lSkI9sQxYEUkVg
	SoXr4v9Q0v4vJhaQuoECmNw2bG4OxntfgrXEjit2eHWt/8KJL9DtJGAPWOn29GurJCnX72Vooxo
	9VfSyGSzYkd7eSV9VSypr+mGnmunAD2HIfu1gdgsh8Yp/BBcqilt55CpubLRt2HyHARLzoFYzNx
	55TIICn9c43J4bDH+KPK7qalb6y542F33pcv5EOGTIYedwqqkEQg3iCYaVi9gDv9JXTownal0GQ
	M736Tb9Msz0PN12Y6inY87hEvnFshdF4l6EtgYTGYDMZi+0smMfJOWXhevri/B6IGDK9+XcCG06
	pxkakzlvO6i64jv5jEcDA1B3GMqXmHVzSdvIYQdIjFxDEwhxCIYeGCHWVKxE=
X-Received: by 2002:a05:6a20:244e:b0:424:6c15:5418 with SMTP id
 adf61e73a8af0-429e97aa38fmr3100700637.24.1797545765813; Thu, 17 Dec 2026
 14:16:05 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:16:04 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJ5MVFJB=-uNBm2gErKXbzoZgoEpFV14bJtzFVdc+F=o8RUSAA@mail.gmail.com>
References: <CAJ5MVFJB=-uNBm2gErKXbzoZgoEpFV14bJtzFVdc+F=o8RUSAA@mail.gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:16:04 -0800
X-Gm-Features: Aa3M54q8xIa0i2GSSzDUvf9eyjjAC2njpp0TlkY-CUwHhqu4xKbgm4T8rF6yEIA
Message-ID: <CAJ5MVFJr776oHC_-qqDEhuNnEZr+f3fytMG8_xTHQ2aj+Sf+Ag@mail.gmail.com>
Subject: [PATCH 1/2] media: i2c: ov13b10: implement get_selection pad op
To: Sakari Ailus <sakari.ailus@linux.intel.com>, Arec Kao <arec.kao@intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Implement the V4L2 subdev get_selection pad operation for the OV13B10
sensor, reporting V4L2_SEL_TGT_NATIVE_SIZE, V4L2_SEL_TGT_CROP_BOUNDS,
V4L2_SEL_TGT_CROP_DEFAULT and per-mode V4L2_SEL_TGT_CROP for both active
and try states.

The native size is the full 4240x3152 pixel array and the default crop
bounds are the 4208x3120 active area starting at (16, 16).  Each mode's
crop rectangle is derived from that mode's sensor window registers
(0x3800..0x3814) in native array coordinates.  Initialize the try crop
in ov13b10_open() and update it on V4L2_SUBDEV_FORMAT_TRY in
ov13b10_set_pad_format().

Without get_selection, libcamera logs ENOTTY for targets 2/1/0
(CROP_BOUNDS, CROP_DEFAULT, CROP) and falls back to guessed pixel array
dimensions.

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/media/i2c/ov13b10.c | 91 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 90 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov13b10.c b/drivers/media/i2c/ov13b10.c
index f639a70..0bb7642 100644
--- a/drivers/media/i2c/ov13b10.c
+++ b/drivers/media/i2c/ov13b10.c
@@ -81,6 +81,14 @@
 /* Vertical Window Offset */
 #define OV13B10_REG_V_WIN_OFFSET	0x3813

+/* Pixel array geometry (full 4240x3152 array, 4208x3120 active area) */
+#define OV13B10_NATIVE_WIDTH		4240
+#define OV13B10_NATIVE_HEIGHT		3152
+#define OV13B10_PIXEL_ARRAY_LEFT	16
+#define OV13B10_PIXEL_ARRAY_TOP		16
+#define OV13B10_PIXEL_ARRAY_WIDTH	4208
+#define OV13B10_PIXEL_ARRAY_HEIGHT	3120
+
 struct ov13b10_reg {
 	u16 address;
 	u8 val;
@@ -116,6 +124,9 @@ struct ov13b10_mode {
 	/* Pixels per line in current mode */
 	u32 ppl;

+	/* Analog crop rectangle in native array coordinates */
+	struct v4l2_rect crop;
+
 	/* Default register values */
 	struct ov13b10_reg_list reg_list;
 };
@@ -615,6 +626,12 @@ static const struct ov13b10_mode
supported_4_lanes_modes[] = {
 		.vts_def = OV13B10_VTS_30FPS,
 		.vts_min = OV13B10_VTS_30FPS,
 		.ppl = 4704,
+		.crop = {
+			.left = 16,
+			.top = 16,
+			.width = 4208,
+			.height = 3120,
+		},
 		.reg_list = {
 			.num_of_regs = ARRAY_SIZE(mode_4208x3120_regs),
 			.regs = mode_4208x3120_regs,
@@ -627,6 +644,12 @@ static const struct ov13b10_mode
supported_4_lanes_modes[] = {
 		.vts_def = OV13B10_VTS_30FPS,
 		.vts_min = OV13B10_VTS_30FPS,
 		.ppl = 4704,
+		.crop = {
+			.left = 40,
+			.top = 16,
+			.width = 4160,
+			.height = 3120,
+		},
 		.reg_list = {
 			.num_of_regs = ARRAY_SIZE(mode_4160x3120_regs),
 			.regs = mode_4160x3120_regs,
@@ -639,6 +662,12 @@ static const struct ov13b10_mode
supported_4_lanes_modes[] = {
 		.vts_def = OV13B10_VTS_30FPS,
 		.vts_min = OV13B10_VTS_30FPS,
 		.ppl = 4704,
+		.crop = {
+			.left = 40,
+			.top = 406,
+			.width = 4160,
+			.height = 2340,
+		},
 		.reg_list = {
 			.num_of_regs = ARRAY_SIZE(mode_4160x2340_regs),
 			.regs = mode_4160x2340_regs,
@@ -651,6 +680,12 @@ static const struct ov13b10_mode
supported_4_lanes_modes[] = {
 		.vts_def = OV13B10_VTS_60FPS,
 		.vts_min = OV13B10_VTS_60FPS,
 		.ppl = 4704,
+		.crop = {
+			.left = 16,
+			.top = 16,
+			.width = 4208,
+			.height = 3120,
+		},
 		.reg_list = {
 			.num_of_regs = ARRAY_SIZE(mode_2104x1560_regs),
 			.regs = mode_2104x1560_regs,
@@ -663,6 +698,12 @@ static const struct ov13b10_mode
supported_4_lanes_modes[] = {
 		.vts_def = OV13B10_VTS_60FPS,
 		.vts_min = OV13B10_VTS_60FPS,
 		.ppl = 4704,
+		.crop = {
+			.left = 40,
+			.top = 406,
+			.width = 4160,
+			.height = 2340,
+		},
 		.reg_list = {
 			.num_of_regs = ARRAY_SIZE(mode_2080x1170_regs),
 			.regs = mode_2080x1170_regs,
@@ -676,6 +717,12 @@ static const struct ov13b10_mode
supported_4_lanes_modes[] = {
 		.vts_min = OV13B10_VTS_120FPS,
 		.link_freq_index = OV13B10_LINK_FREQ_INDEX_0,
 		.ppl = 4664,
+		.crop = {
+			.left = 754,
+			.top = 854,
+			.width = 2728,
+			.height = 1536,
+		},
 		.reg_list = {
 			.num_of_regs = ARRAY_SIZE(mode_1364x768_120fps_regs),
 			.regs = mode_1364x768_120fps_regs,
@@ -692,6 +739,12 @@ static const struct ov13b10_mode
supported_2_lanes_modes[] = {
 		.vts_min = OV13B10_VTS_60FPS,
 		.link_freq_index = OV13B10_LINK_FREQ_INDEX_0,
 		.ppl = 2352,
+		.crop = {
+			.left = 16,
+			.top = 16,
+			.width = 4208,
+			.height = 3120,
+		},
 		.reg_list = {
 			.num_of_regs =
 				ARRAY_SIZE(mode_2lanes_2104x1560_60fps_regs),
@@ -854,7 +907,7 @@ static int ov13b10_open(struct v4l2_subdev *sd,
struct v4l2_subdev_fh *fh)
 	try_fmt->code = MEDIA_BUS_FMT_SGRBG10_1X10;
 	try_fmt->field = V4L2_FIELD_NONE;

-	/* No crop or compose */
+	*v4l2_subdev_state_get_crop(fh->state, 0) = default_mode->crop;
 	mutex_unlock(&ov13b->mutex);

 	return 0;
@@ -1146,6 +1199,7 @@ ov13b10_set_pad_format(struct v4l2_subdev *sd,
 	if (fmt->which == V4L2_SUBDEV_FORMAT_TRY) {
 		framefmt = v4l2_subdev_state_get_format(sd_state, fmt->pad);
 		*framefmt = fmt->format;
+		*v4l2_subdev_state_get_crop(sd_state, fmt->pad) = mode->crop;
 	} else {
 		ov13b->cur_mode = mode;
 		__v4l2_ctrl_s_ctrl(ov13b->link_freq, mode->link_freq_index);
@@ -1171,6 +1225,40 @@ ov13b10_set_pad_format(struct v4l2_subdev *sd,
 	return 0;
 }

+static int ov13b10_get_selection(struct v4l2_subdev *sd,
+				 struct v4l2_subdev_state *sd_state,
+				 struct v4l2_subdev_selection *sel)
+{
+	struct ov13b10 *ov13b = to_ov13b10(sd);
+
+	switch (sel->target) {
+	case V4L2_SEL_TGT_CROP:
+		mutex_lock(&ov13b->mutex);
+		if (sel->which == V4L2_SUBDEV_FORMAT_TRY)
+			sel->r = *v4l2_subdev_state_get_crop(sd_state,
+							     sel->pad);
+		else
+			sel->r = ov13b->cur_mode->crop;
+		mutex_unlock(&ov13b->mutex);
+		return 0;
+	case V4L2_SEL_TGT_NATIVE_SIZE:
+		sel->r.left = 0;
+		sel->r.top = 0;
+		sel->r.width = OV13B10_NATIVE_WIDTH;
+		sel->r.height = OV13B10_NATIVE_HEIGHT;
+		return 0;
+	case V4L2_SEL_TGT_CROP_DEFAULT:
+	case V4L2_SEL_TGT_CROP_BOUNDS:
+		sel->r.left = OV13B10_PIXEL_ARRAY_LEFT;
+		sel->r.top = OV13B10_PIXEL_ARRAY_TOP;
+		sel->r.width = OV13B10_PIXEL_ARRAY_WIDTH;
+		sel->r.height = OV13B10_PIXEL_ARRAY_HEIGHT;
+		return 0;
+	}
+
+	return -EINVAL;
+}
+
 /* Verify chip ID */
 static int ov13b10_identify_module(struct ov13b10 *ov13b)
 {
@@ -1343,6 +1431,7 @@ static const struct v4l2_subdev_pad_ops
ov13b10_pad_ops = {
 	.enum_mbus_code = ov13b10_enum_mbus_code,
 	.get_fmt = ov13b10_get_pad_format,
 	.set_fmt = ov13b10_set_pad_format,
+	.get_selection = ov13b10_get_selection,
 	.enum_frame_size = ov13b10_enum_frame_size,
 };

-- 
2.56.1
