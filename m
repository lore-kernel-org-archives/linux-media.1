Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589282;
	b=Rv/c56HYAojrXPmWug4wIv0xWPYswjzoU7C+Nd4kUi+sIzfx8c5un3jQfTZdXOWKfd8s
	 8EDvQPhVTE6zu3CS1HRj7v7Fz0RqPgbbcA9mu5GFs+unoLFi9fs31HdT4e13OY3XGlZM2
	 uRHV8+K31TEQoPpddwie22e8yzbdedWgaxf8ujHYcJUlihIWT+XsZBYujz0NV4D3wKgiY
	 N3yekmPWT264On8eOvhzD3J1KpICy/vgeVtPT8RGkaNSXWotoDM6Bf8V1P0bmpMJyvHUG
	 TCSwk6Vh/V77yUVFH7J70H+tFyeomVZYTc3SB+4+Bl8+yTkqpS+lxTgIBhs4uu8ONdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589282;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:X-Mailer:Content-Type:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gifC9FSKSDBdfMj0P7SteXqdzw9qZZXzzPf6zi/ir0M=;
	b=NznnzSQTPHdt/8Sp26TRtfTHuOfOnZt97LOJruY7VF0pXfko5ZFNazFxrXs4LHIUm/zA
	 GcchFZ0utOAagnB7WFDdW9x8rU8srASradIa0WwvfdMvnlhived505Gh3M0gdKK9/R1Pp
	 rUAEaX00aMyFODAd4zvIlqSTFFkFtKAIvVg6FG11t2vzuuIf//iKw+US2tMLsFd73tKn7
	 6HSO77KsSNh0D61aKkhx4aYz9qpIMQzvmOIIy9uUM20btTsey+lgu4dckZTUFn8mRzNe1
	 VUS537Po5Y7V0Or7EGrF0pXkpam0F98zw4gp7YsxuxGLXcV7EHxfHfDZ2is7i93eeYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrmToCfG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F72606A6A8;
	Fri, 18 Dec 2026 10:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrmToCfG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797589282;
	b=S+xXGRZQlQJAlx29uEBKIhzCZs1wO1Tzef6n74SYj6F+AWdsAQSY3C2NEivMKurVCOdx
	 4BFlhfD3KzFYgbx5yaUwOceCwD2ig57mqY3hAVnD+i9heuMKD4ZaDmx6Ukep98y40ZGbm
	 uOVFA5BCO7Zu5y9rTEy8oqHd1U/0xoJYwTO5F6Dw2RRh/iw5fuEAxEroWrg9NDTgqcg1l
	 DCfto25agaQeMIaNhzuWbTKthI6aMdG9+MoWTuEJf7DGYEDXmZrxHMSd7eagUiMPH4Rdc
	 B3sbAdYU5AC8iZZh5Ut51vw371wKICudLOjwsZQ7A0d4yl/mX9eiO1Zj311IHMxaDrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589282;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:X-Mailer:Content-Type:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gifC9FSKSDBdfMj0P7SteXqdzw9qZZXzzPf6zi/ir0M=;
	b=kk6MBXqtUn0LrF9dl57BEZ+VzhbPIaPNwGMeu5H07Ivi/zkEXNRN3vyvw9lHndATqQdQ
	 WpxZB07n28qPEzUiC2+1EecYBZi29XAzCYdnN83GlzzbOPLPqsd52NR7vq8WdLrfJ+9kM
	 EtIabIYA19ypQzOSSxOGiPmt6yHgLbvrIVOGnNGoYmKqIE62xYEGwSvAA6Mi0gFC2+Qm+
	 ZwB56JWu8E7tv0cKQqfXN9av20dsjrVv85S321Xe4sfcVkal6MVZMuWXq/dYAfmYprloa
	 fwvxJHlUcf6OW+EpVxXGItXfTyXTtEf1JS9bZobA2UI8jU7vX8yWIUaK6xyx8bpNiMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF6C41F000D9;
	Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589282;
	bh=gifC9FSKSDBdfMj0P7SteXqdzw9qZZXzzPf6zi/ir0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=ZrmToCfGvLzBcD7tyyhIYFvSyYAMi18Kn4kL9TB/qAEgco5WrdxZRzKhrhOF94HlL
	 3zlNVg9bZi4bgGtuS0FSLKDWar26kyl4TGaH9ik9moa3zlzkBOUYdc4yl3LEkWyNHw
	 TfZR8N4enHDX3DBXC8JZnESFWC0es7B2MHLWsxbdALEAavyX+kn8J75al6NFdw5BFn
	 vj1UpHiRUjwFM5JpG2UREEV4gngKswwDUerQSzrwPV8Q8gsHtoDqHeR0wwia+pJWlx
	 0a2d0PZzfruQsV63UCUm9M0VBucT/k2rZvR+gL4wuvL+xOFbcFBKexTJTu0BcYdJik
	 W+MIcYDWiOspA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FB655522F;
	Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Arec Kao <arec.kao@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Jialin Yang <zeshimengxin71453@gmail.com>
Subject: [PATCH v2 1/2] media: i2c: ov13b10: implement get_selection pad op
Date: Fri, 18 Dec 2026 18:21:21 +0800
Message-Id: <20261218-ov13b10-ov8856-get-selection-v2-1-c137ffb247a5@gmail.com>
In-Reply-To: <20261218-ov13b10-ov8856-get-selection-v2-0-c137ffb247a5@gmail.com>
References: <20261218-ov13b10-ov8856-get-selection-v2-0-c137ffb247a5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797589280; l=6989;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=e360uCadiU81/AbVOJjRSoygaANskeduUplJpVBdhS0=;
 b=K3m8cJDrI0SYJ2CNuKFPV3rnp+T/u8MlyllIIiCUAEVi2cA7aLCp18+AXd/W0esAa2iZX/Hoc
 doc0CIyp1SYCRl1krbi3Xk2FT5o6LKkMWaAjZsbhpuERWYnY7x5JFX9
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
Reply-To: zeshimengxin71453@gmail.com
Content-Transfer-Encoding: 7bit

From: Jialin Yang <zeshimengxin71453@gmail.com>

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
Changes in v2:
- Rebased onto media-committers.git next at
  <fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa> as requested by the media CI
  robot.
- Resent as clean plain-text patches without mail-client line wrapping;
  no functional changes from v1.
- v1: https://lore.kernel.org/r/CAJ5MVFJB=-uNBm2gErKXbzoZgoEpFV14bJtzFVdc+F=o8RUSAA@mail.gmail.com/

 drivers/media/i2c/ov13b10.c | 91 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 90 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov13b10.c b/drivers/media/i2c/ov13b10.c
index 59e94b2..639d76f 100644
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
@@ -615,6 +626,12 @@ static const struct ov13b10_mode supported_4_lanes_modes[] = {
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
@@ -627,6 +644,12 @@ static const struct ov13b10_mode supported_4_lanes_modes[] = {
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
@@ -639,6 +662,12 @@ static const struct ov13b10_mode supported_4_lanes_modes[] = {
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
@@ -651,6 +680,12 @@ static const struct ov13b10_mode supported_4_lanes_modes[] = {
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
@@ -663,6 +698,12 @@ static const struct ov13b10_mode supported_4_lanes_modes[] = {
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
@@ -676,6 +717,12 @@ static const struct ov13b10_mode supported_4_lanes_modes[] = {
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
@@ -692,6 +739,12 @@ static const struct ov13b10_mode supported_2_lanes_modes[] = {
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
@@ -854,7 +907,7 @@ static int ov13b10_open(struct v4l2_subdev *sd, struct v4l2_subdev_fh *fh)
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
@@ -1343,6 +1431,7 @@ static const struct v4l2_subdev_pad_ops ov13b10_pad_ops = {
 	.enum_mbus_code = ov13b10_enum_mbus_code,
 	.get_fmt = ov13b10_get_pad_format,
 	.set_fmt = ov13b10_set_pad_format,
+	.get_selection = ov13b10_get_selection,
 	.enum_frame_size = ov13b10_enum_frame_size,
 };
 
-- 
2.56.1



