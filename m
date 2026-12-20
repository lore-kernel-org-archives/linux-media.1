Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797789302;
	b=P7W/acGwQGkz8wjTJSLUaOeG/ZB+hwtQwTK+euIStxm6HKldk+sfEryo+eRGCLS4cuW8
	 AKBK3enRpSflRLRx60li5vMocDhdLX63JSAQ24gjNLoIOe2gBeoxoAr8Pt1mlggiIrjAj
	 4WmhD2MqOlsYJ+RfY6tuwfZ9eAVd9agNPDREVkXdpfBiIoHFBhD4p5OIizHdz26bDR7ox
	 dLpzxeoavC7wC2XFw+6CdYxor4bxaJx2/F7VviFPQeg1YdtqiHAQP+oDIa3nh1oAeFic/
	 vkZNRmLsWUHlCkAGiCCJLVJ+Aw1UOO2ToeVAxT0052gsG14Jnk5TG/VIW/96ZM3EUSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789302;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:X-Mailer:Content-Type:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fxyxdolsBtvrkTD4i8n0ABRz1kK5LE8FulfsWFcPu1M=;
	b=pZSyuiFPmuHAtriLlAyVd8LESKffJ7LGcTRdm5RI4x2Dhj55f/HkOAI1gOJMs8LOYbF9
	 +j5rszBaJuMeWjSbEaTya1DORn2UZylysTKsb5nRDbDeswBCrK9rwlUBazh4ZPqu2o9Fl
	 0DkYxqs/A/lZzJwUK0yvY/PfMAX+mLdFXlJpHpzWMqyc1WlwqqfXm0go16mx7rgqdPOke
	 hVhnJq3CGVXHwoImj5OHMcCyGBNLx5/6/5MgRWiCjcCuubmCnC2CFF90LY8h/kylacLRs
	 SYKFE+yvU+l09rlZahQn98PP0W24nxNhuw7yl+hukLBYDONMZ6Q2Iq2XXpqDKHQ0dbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMK3dE0A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761D3606A334;
	Sun, 20 Dec 2026 17:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMK3dE0A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797789302;
	b=BNR+3k4mP8I3gdrH7PoyjBHAOZZWP+hLfsJQ/BbKlTZAouaoPUzeDdac6qAdigcWdXE+
	 4wAzj9JKQRsB/kvmiEiKBTs26OauB4AB39nZ/kqYkH9JOSOKu0IrkS+PtenclB5Q3EjTD
	 D/jvF/xdYnSraF8zB6mGiwqaYpXDG+SAaO8XHj9UbJM8ZV+ax826m2ELr6mxDFY5aCXiT
	 5T4l3wPDMjmfHpkvqn+mxps9OgLrTv5WWW9chp8bYdPwPvDhj+NPO8s+AP6AyQv23snhh
	 fonbbHg3WGJbF2drUbwgbhshX2GGbKgRXHlYHhYT22eI/JHD0959R6DRBLb3lOamsCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797789302;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:X-Mailer:Content-Type:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fxyxdolsBtvrkTD4i8n0ABRz1kK5LE8FulfsWFcPu1M=;
	b=H+m7d77QnAXdN2cNlEtKVu90+wlrmKggs+8+OrYloTzX+/1Hz87MfzrMQLmKrzZ1bwSi
	 LPazfVK6aYJOOGOyJaQE/I1yCmpIlj2Yj0MQRORi1ijBgsOYsCR+z1ISvqU66JIDmr+Iy
	 fQ6Qw5bZVbc4d0S3IURnZqlCgmWXEi3IBK5ApEXtPzw7nNmZ2tQRwJjbQdnb+kztmPNM/
	 iTtMpqwpWjKoUBvpQQ32wyYQNqdhfb+smk3Nq9zZ9Kk5mYXmZMxs//1g6VQfKq3wSVuOy
	 JqHB8XTqp9EYthi08Uco9MhaJ4iONnXnn8TmQG5Igh61TSjyS24oAwyYnxUj9Wewgqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 746771F000DB;
	Sun, 20 Dec 2026 17:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797789302;
	bh=fxyxdolsBtvrkTD4i8n0ABRz1kK5LE8FulfsWFcPu1M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=SMK3dE0AdMDW6ZkmN16oGr5j1QF6Zi4e572B9Jd+IwXl6k3cgqW/Vzgn7xD0myv8D
	 ksku7dI2XwB47BYDiUziZ/HekdzICN71v3lOhF5UZ7GjA8awWKCDB+k3V7N854HVja
	 avQdii2/2HbIrIJf8GgZU0n8tcMGx5QhoX2IDw1kVvJu/9xmW1DvykPjwC04DnKZ+f
	 ta93c29hnuze078I+bkA5Ik+pJs7kyL+PkM5gY+tElvu9bEUTW8x9sPnXxbcCDxOhs
	 U3BG8LLbHg4LzcWjT2O/r23/rWYB5/sYEdvultrFRhgObu9xkpcXPbGOgNfW5TeHBC
	 h0W0rrSGKjgIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F423455D80;
	Sun, 20 Dec 2026 17:55:00 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Arec Kao <arec.kao@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Jialin Yang <zeshimengxin71453@gmail.com>
Subject: [PATCH v3 2/2] media: i2c: ov8856: implement get_selection pad op
Date: Mon, 21 Dec 2026 01:55:01 +0800
Message-Id: <20261220-ov13b10-ov8856-get-selection-v3-2-4ac935296ce1@gmail.com>
In-Reply-To: <20261220-ov13b10-ov8856-get-selection-v3-0-4ac935296ce1@gmail.com>
References: <20261220-ov13b10-ov8856-get-selection-v3-0-4ac935296ce1@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789299; l=7142;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=VRrTFpM6SiMTGBhnNXHLAHMC8Cyh6cTFduqgs33yN2U=;
 b=H65Tv8SFOl9PXu/vz84WcbMTyj3IKrA75iXU6ro296oy5jntHw5ZM/Vgkj9KiHUuBPK1lrxDy
 xXbPZTslbTHAh03o28+/uOtb/eGD+/L90L4FoS4AEA+RCDtLEch4NJH
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
Reply-To: zeshimengxin71453@gmail.com
Content-Transfer-Encoding: 7bit

From: Jialin Yang <zeshimengxin71453@gmail.com>

Implement the V4L2 subdev get_selection pad operation for the OV8856
sensor, reporting V4L2_SEL_TGT_NATIVE_SIZE, V4L2_SEL_TGT_CROP_BOUNDS,
V4L2_SEL_TGT_CROP_DEFAULT and per-mode V4L2_SEL_TGT_CROP for both active
and try states.

The native size is the full 3296x2480 pixel array and the default crop
bounds are the 3280x2464 active area starting at (8, 8).  Each mode's
crop rectangle is derived from that mode's sensor window registers
(0x3800..0x3814) in native array coordinates.  Initialize the try crop
in ov8856_open() and update it on V4L2_SUBDEV_FORMAT_TRY in
ov8856_set_format().

Without get_selection, libcamera logs ENOTTY for targets 2/1/0
(CROP_BOUNDS, CROP_DEFAULT, CROP) and falls back to guessed pixel array
dimensions.

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
Changes in v3:
- Updated ov8856_get_selection() to accept the new
  const struct v4l2_subdev_client_info *ci parameter in
  media-committers.git next, fixing the build error reported by kernel
  test robot.
- v2: https://lore.kernel.org/r/20261218-ov13b10-ov8856-get-selection-v2-0-c137ffb247a5@gmail.com/

Changes in v2:
- Rebased onto media-committers.git next at
  <fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa> as requested by the media CI
  robot.
- Resent without mail-client line wrapping; no functional changes from v1.
- v1: https://lore.kernel.org/r/CAJ5MVFJB=-uNBm2gErKXbzoZgoEpFV14bJtzFVdc+F=o8RUSAA@mail.gmail.com/

 drivers/media/i2c/ov8856.c | 89 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 88 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov8856.c b/drivers/media/i2c/ov8856.c
index 8e5fe1a..aee2454 100644
--- a/drivers/media/i2c/ov8856.c
+++ b/drivers/media/i2c/ov8856.c
@@ -101,6 +101,14 @@
 #define OV8856_REG_MIRROR_OP_1			BIT(1)
 #define OV8856_REG_MIRROR_OP_2			BIT(2)
 
+/* Pixel array geometry (full 3296x2480 array, 3280x2464 active area) */
+#define OV8856_NATIVE_WIDTH			3296
+#define OV8856_NATIVE_HEIGHT			2480
+#define OV8856_PIXEL_ARRAY_LEFT			8
+#define OV8856_PIXEL_ARRAY_TOP			8
+#define OV8856_PIXEL_ARRAY_WIDTH		3280
+#define OV8856_PIXEL_ARRAY_HEIGHT		2464
+
 #define to_ov8856(_sd)			container_of(_sd, struct ov8856, sd)
 
 static const char * const ov8856_supply_names[] = {
@@ -147,6 +155,9 @@ struct ov8856_mode {
 	/* Link frequency needed for this resolution */
 	u32 link_freq_index;
 
+	/* Analog crop rectangle in native array coordinates */
+	struct v4l2_rect crop;
+
 	/* Sensor register settings for this resolution */
 	const struct ov8856_reg_list reg_list;
 
@@ -1482,6 +1493,12 @@ static const struct ov8856_lane_cfg lane_cfg_2 = {
 		.hts = 1928,
 		.vts_def = 2488,
 		.vts_min = 2488,
+		.crop = {
+			.left = 8,
+			.top = 8,
+			.width = 3280,
+			.height = 2464,
+		},
 		.reg_list = {
 			.num_of_regs =
 			ARRAY_SIZE(lane_2_mode_3280x2464),
@@ -1497,6 +1514,12 @@ static const struct ov8856_lane_cfg lane_cfg_2 = {
 		.hts = 3168,
 		.vts_def = 1514,
 		.vts_min = 1514,
+		.crop = {
+			.left = 8,
+			.top = 8,
+			.width = 3280,
+			.height = 2464,
+		},
 		.reg_list = {
 			.num_of_regs =
 			ARRAY_SIZE(lane_2_mode_1640x1232),
@@ -1533,6 +1556,12 @@ static const struct ov8856_lane_cfg lane_cfg_4 = {
 			.hts = 1928,
 			.vts_def = 2488,
 			.vts_min = 2488,
+			.crop = {
+				.left = 8,
+				.top = 8,
+				.width = 3280,
+				.height = 2464,
+			},
 			.reg_list = {
 				.num_of_regs =
 				 ARRAY_SIZE(lane_4_mode_3280x2464),
@@ -1548,6 +1577,12 @@ static const struct ov8856_lane_cfg lane_cfg_4 = {
 			.hts = 3820,
 			.vts_def = 1256,
 			.vts_min = 1256,
+			.crop = {
+				.left = 8,
+				.top = 8,
+				.width = 3280,
+				.height = 2464,
+			},
 			.reg_list = {
 				.num_of_regs =
 				 ARRAY_SIZE(lane_4_mode_1640x1232),
@@ -1563,6 +1598,12 @@ static const struct ov8856_lane_cfg lane_cfg_4 = {
 			.hts = 1932,
 			.vts_def = 2482,
 			.vts_min = 2482,
+			.crop = {
+				.left = 16,
+				.top = 16,
+				.width = 3264,
+				.height = 2448,
+			},
 			.reg_list = {
 				.num_of_regs =
 				 ARRAY_SIZE(lane_4_mode_3264x2448),
@@ -1578,6 +1619,12 @@ static const struct ov8856_lane_cfg lane_cfg_4 = {
 			.hts = 1932,
 			.vts_def = 2482,
 			.vts_min = 2482,
+			.crop = {
+				.left = 16,
+				.top = 16,
+				.width = 3264,
+				.height = 2448,
+			},
 			.reg_list = {
 				.num_of_regs =
 				 ARRAY_SIZE(lane_4_mode_1632x1224),
@@ -2143,6 +2190,7 @@ static int ov8856_set_format(struct v4l2_subdev *sd,
 	ov8856_update_pad_format(ov8856, mode, &fmt->format);
 	if (fmt->which == V4L2_SUBDEV_FORMAT_TRY) {
 		*v4l2_subdev_state_get_format(sd_state, fmt->pad) = fmt->format;
+		*v4l2_subdev_state_get_crop(sd_state, fmt->pad) = mode->crop;
 	} else {
 		ov8856->cur_mode = mode;
 		__v4l2_ctrl_s_ctrl(ov8856->link_freq, mode->link_freq_index);
@@ -2190,6 +2238,41 @@ static int ov8856_get_format(struct v4l2_subdev *sd,
 	return 0;
 }
 
+static int ov8856_get_selection(struct v4l2_subdev *sd,
+				const struct v4l2_subdev_client_info *ci,
+				struct v4l2_subdev_state *sd_state,
+				struct v4l2_subdev_selection *sel)
+{
+	struct ov8856 *ov8856 = to_ov8856(sd);
+
+	switch (sel->target) {
+	case V4L2_SEL_TGT_CROP:
+		mutex_lock(&ov8856->mutex);
+		if (sel->which == V4L2_SUBDEV_FORMAT_TRY)
+			sel->r = *v4l2_subdev_state_get_crop(sd_state,
+							     sel->pad);
+		else
+			sel->r = ov8856->cur_mode->crop;
+		mutex_unlock(&ov8856->mutex);
+		return 0;
+	case V4L2_SEL_TGT_NATIVE_SIZE:
+		sel->r.left = 0;
+		sel->r.top = 0;
+		sel->r.width = OV8856_NATIVE_WIDTH;
+		sel->r.height = OV8856_NATIVE_HEIGHT;
+		return 0;
+	case V4L2_SEL_TGT_CROP_DEFAULT:
+	case V4L2_SEL_TGT_CROP_BOUNDS:
+		sel->r.left = OV8856_PIXEL_ARRAY_LEFT;
+		sel->r.top = OV8856_PIXEL_ARRAY_TOP;
+		sel->r.width = OV8856_PIXEL_ARRAY_WIDTH;
+		sel->r.height = OV8856_PIXEL_ARRAY_HEIGHT;
+		return 0;
+	}
+
+	return -EINVAL;
+}
+
 static int ov8856_enum_mbus_code(struct v4l2_subdev *sd,
 				 struct v4l2_subdev_state *sd_state,
 				 struct v4l2_subdev_mbus_code_enum *code)
@@ -2229,10 +2312,13 @@ static int ov8856_enum_frame_size(struct v4l2_subdev *sd,
 static int ov8856_open(struct v4l2_subdev *sd, struct v4l2_subdev_fh *fh)
 {
 	struct ov8856 *ov8856 = to_ov8856(sd);
+	const struct ov8856_mode *default_mode =
+		&ov8856->priv_lane->supported_modes[0];
 
 	mutex_lock(&ov8856->mutex);
-	ov8856_update_pad_format(ov8856, &ov8856->priv_lane->supported_modes[0],
+	ov8856_update_pad_format(ov8856, default_mode,
 				 v4l2_subdev_state_get_format(fh->state, 0));
+	*v4l2_subdev_state_get_crop(fh->state, 0) = default_mode->crop;
 	mutex_unlock(&ov8856->mutex);
 
 	return 0;
@@ -2245,6 +2331,7 @@ static const struct v4l2_subdev_video_ops ov8856_video_ops = {
 static const struct v4l2_subdev_pad_ops ov8856_pad_ops = {
 	.set_fmt = ov8856_set_format,
 	.get_fmt = ov8856_get_format,
+	.get_selection = ov8856_get_selection,
 	.enum_mbus_code = ov8856_enum_mbus_code,
 	.enum_frame_size = ov8856_enum_frame_size,
 };
-- 
2.56.1



