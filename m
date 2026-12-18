Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589283;
	b=JgOZOCvnZF+16R861U2EqxMRNaMJeltZ3yQtBEkNEiBOcVd4JrYtfrNDkXYwN4fxRnh9
	 xYnBzOhPEWSRTuPcbSWOciPaWWgwJYvLzkKLsprBPqotg8JNenU4rBqJsDDfUQMQeYmDC
	 MBmdOclJRi/HSn5B8ymMAtPEPwsIdLGCqd/nneyseVDf0PLW3LSQEtyHCoPaM46ciyzK3
	 z6Yw1Jm/ZSfHEdUDbIEO2zYmsPLmONfURzTFGYmTCCDma6d7K3icGtWQ4B0rBFB3ZZeYE
	 JKuV4qPjr/fh8p4FvH9Phc+b+1vsbYfC0MaMYGDr/7Ux4exBmRjYc+1hVP2glJjh2ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589283;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:X-Mailer:Content-Type:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hjlmv6xocXsIxvR7GCax8he8Di1sBB8hfwOGZs1JQX0=;
	b=5mMQt9S0WNCKTFJMLvbRmvcs4qpwrpAg1UyY78rOUk279jsNlmqeK/n1qjnngmG/520A
	 bHniPTdpCDzsAquWeOia7Inf3CF8b911G3ydB9sVq8mUb21/lMXQkJq2cDSWS4jPYGYl8
	 pPIoopKKyQmCah76KOIWkqWgGJqFfG5FfFIhc0EyuajMcklawDTgu6DCMJg2P7NushvM9
	 vL0RNy8PZZvVWUm8nMoVX3ufXB1SRgJtLRFayemCy5vif23ePRjwucwiL5VpWZlk20LTR
	 3+pmAkdJtSMQWm6wwa1LQL0w5kU5q91+1zilranrMIBygz1ZORlWpxcxqghE6NUWDBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYt+UcPB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC53606A6BD;
	Fri, 18 Dec 2026 10:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYt+UcPB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797589282;
	b=QQd2SUIiYqaFFUbKafhTU+MbdDx/JNq3G2n4jhnm9WK+Hhq9MYi+kqBeiczusR4nI/+o
	 B/BkCItFtNAMgZVM9offZj244AccLVu5dHPUXlMLAclEH/z2iQSnOgwELCnpYjwl9Rt89
	 dZ7NEVN1IZslWpEqC12lfBqKQDbzWZEqrDGi/yJyyGGnXj9NbMq4Tecg3umPIWX6mBOBj
	 Bjji8Mx9hnnZf0GQu3tFW22rmdcLE3GLVFhs7zyacs+YDYz0onxLIr233b7kMSqtbnWDM
	 Qa5A7rTb4OL2QvsjqiLLvBxyI6byxMu7LScXtMO0oXBu+r00Vd3rMS56F0xXA5XZwmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589282;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:X-Mailer:Content-Type:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hjlmv6xocXsIxvR7GCax8he8Di1sBB8hfwOGZs1JQX0=;
	b=HSu7/mBHakIkCaQqX4U2GfeQH8ZTrsW/F/GNkHEVFO6UbkhbDDMQQB3n7XmY6Yo4uJW0
	 RFIWlDzCoJ5LFto0Pyg7gDK0aB+VxdRagbZTXD8II0IyEzdQh/PxPDyG6oWuHpI6kM4H0
	 wClaxHGol5iY8tqEGCGWWqfN5iTvX3YrdzgbquW19pTyUlfiBTJQ52BhEUQePWRpqj/sg
	 k4irWLOXFh2Bd0i75h+AehdtLS2QDpsJjcFcR53O7squX3vnY65RoPKUzfLXBuHzTOFdK
	 3upqOs6JFlmlPYcSt24a9SECk1ToSv63N3YWMXJC3BPX1RusorRj5beNfTX/gM/DUXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 244941F00AC4;
	Fri, 18 Dec 2026 10:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589282;
	bh=Hjlmv6xocXsIxvR7GCax8he8Di1sBB8hfwOGZs1JQX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=eYt+UcPBLVMh1m+YxSDlaRKcyMefCjsAq0luluCC3TAMqXaRzVgu9uUV8uuIT9VX7
	 8KgF32z7voN/X3X8xNpSqeMWHZI4hMjb631EmiySZopubsyfX5gjzSFpYfk2oSDNsl
	 IjK65AU2f+A/UmKKygPJs+fnSWNhMYw1nbU5f2QErBiWQn2s/jbpwiKOGzbrVIgwgB
	 VJ53oQqoFukRb3Lq3BZfXCgPsnGv5pOlBlHWE8hQaQIKtahz14+vS8TwXQyTo99Hkd
	 l/Skmgb+PkNmVaZ9SBumOKtyE8NcFeoH/BS4bS2KzRvU5LHNB5BYOj29V55mcef2Lx
	 L2eBgw5v6V/ow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A90E955231;
	Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Arec Kao <arec.kao@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Jialin Yang <zeshimengxin71453@gmail.com>
Subject: [PATCH v2 2/2] media: i2c: ov8856: implement get_selection pad op
Date: Fri, 18 Dec 2026 18:21:22 +0800
Message-Id: <20261218-ov13b10-ov8856-get-selection-v2-2-c137ffb247a5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797589280; l=6811;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=tmNovOdG+wnkXXIL5I3F6ox8TAPYp/JlKXICojiBNCY=;
 b=P+NQhEhCS8pJ6lVh5QnpSoSHYMULgH5kqI2WaJh4BSuoHAkFNaRIgYDNuoGzZ14Y2t9YZjSmy
 4Q6bA8rZ/GlAVauRCu+6AySKMciXQlI5xu4ocrglZZjwyjQvNe3VWQw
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
Changes in v2:
- Rebased onto media-committers.git next at
  <fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa> as requested by the media CI
  robot.
- Resent as clean plain-text patches without mail-client line wrapping;
  no functional changes from v1.
- v1: https://lore.kernel.org/r/CAJ5MVFJB=-uNBm2gErKXbzoZgoEpFV14bJtzFVdc+F=o8RUSAA@mail.gmail.com/

 drivers/media/i2c/ov8856.c | 88 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 87 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov8856.c b/drivers/media/i2c/ov8856.c
index 8e5fe1a..37d89be 100644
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
@@ -2190,6 +2238,40 @@ static int ov8856_get_format(struct v4l2_subdev *sd,
 	return 0;
 }
 
+static int ov8856_get_selection(struct v4l2_subdev *sd,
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
@@ -2229,10 +2311,13 @@ static int ov8856_enum_frame_size(struct v4l2_subdev *sd,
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
@@ -2245,6 +2330,7 @@ static const struct v4l2_subdev_video_ops ov8856_video_ops = {
 static const struct v4l2_subdev_pad_ops ov8856_pad_ops = {
 	.set_fmt = ov8856_set_format,
 	.get_fmt = ov8856_get_format,
+	.get_selection = ov8856_get_selection,
 	.enum_mbus_code = ov8856_enum_mbus_code,
 	.enum_frame_size = ov8856_enum_frame_size,
 };
-- 
2.56.1



