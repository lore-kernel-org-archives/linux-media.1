Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545767;
	b=XyB/YAXv8KcE3J42tWRL4OExZ4tsM15vzYYgObGiMpql7CMkC+xQnAs3Wq15nSktOALP
	 +vshq7pZWJ8xfj7q71EvWf1+uNCsPeSJrzb0KczZ/7EzqVgnJzdOCj2yad8nK6GUw6VHO
	 j/Oq+Oa8XCr0MPrLTjHbhoFPdFFMyBHa/LjdDXMiXI6LEAlaECohhp3np5gKn2FjgziwR
	 7vUT7K58xE8HwTXItweieUuxeNUcsjewqBZGM8qXtsJrpz4qW+gl+YNP4ljzXEeq1xOFJ
	 XtOPFUMY/Q6FvnBI1Fz8g94I4FV1auDH9fnmg0qeb0oynxY3NJnvmQn8kwRxNJeAThA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=XZf0DxVMGd4n7pS81RJpAeEPWO2wYu3nxoUunrqPkRM=;
	b=U8A5EGndgomFOPPKAVgtFPifIfPSTS1vSpUUzxKvKBRDWWVegwUKMSQKYvFZe/wMoVpD
	 kE4IQjb8dpc6UzZ1LWevd3O6Oz5K87mLDFhBEFJbBKrOcQMeoOz/fJjUtXFZJMI0ojuF7
	 6Jec0KC10AYt3atGz0qIC4OoRuNW776HdC9+Xn6mwDKCIBacAqz4JVa0nUgOrcOmgHGd9
	 0mFizZ8pmlK8VSQDZ1dwkJ0C40dErrZYeDQpZBYaaIaux/Zkeqj1vuAi0PFbvCOoh9bKW
	 y6cGMIgh5jLTId6ck4kv+uL2ANxtYBXgPdmaUg9/hHq4S8sO2MRE90moO7Diq7aj42Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8Slysq6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C42C606A333
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 22:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C42C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8Slysq6
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03f3631b2so6784725ad.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 14:16:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545766; cv=none;
        d=google.com; s=arc-20260327;
        b=kT7BmSOeGiS5e7NPCm5B3J+ZHR8NjM+Puz9z5ukxcplDzlBU2cGVHK8GodX8W2CsZ+
         bkrG0V+11hJf6Pabt6DeRcdmNp9D/sbCJTMsEHhEOjiU9JcbdWz1exO7ZVJhs5c0PXZn
         5SSxYKe+B4kIeMjYXkhAaQYX9PMMSceslMPiDfV9eg+JCg7KVOIfgp7G2F7HgyraxzJB
         jFvnQTBOsfyQ9ik090k6wP2FZ+TsAOUxn78x69V10yx/vWpeAGysWXqsICdiO0zlkDgU
         WoncKq2eQjUdwnLf1y5PGImUcky48+w8XdpmLVlkL1JFMG+iI6Y8npG9zbzQka3YZ9qy
         O6qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=XZf0DxVMGd4n7pS81RJpAeEPWO2wYu3nxoUunrqPkRM=;
        fh=693JlTC6auIia4T96wPGvi1lj9rQl+/09sqejAXYcLM=;
        b=eQJLM29YmV4qi3bjEm8L0rDHBGOn0kXVCm7uUnyeOO78TxhdsePDokROML7Zh41JTN
         E/Na83T8MEzJ/KOMZpGVPYmue5Ot+FtSTK+IERtljSuS8YPC0B9PJEuMMZZ+0r7SjFiL
         Tv68K6PyqAb0zvy/R2r7izxKaxiOv+kCbRqQvVg6TQMFBzRtMlkKR4Ju5YFKEMzMmisX
         nWevAGtgEwOmQSsPPp081fCDoSseF4mUM7zjEelcXi/TGXrIOlKQoH3/16DtKFHHGV8p
         gVw2UKnE2l3PyEPzh8G7N7doYm401A5yJRA5VTkgukPX/rsoD+K9apex3cX8mC1Djadh
         +gKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545766; x=1798150566; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZf0DxVMGd4n7pS81RJpAeEPWO2wYu3nxoUunrqPkRM=;
        b=C8Slysq6/ywyTbtOkbSrrJON+1guoranyi74Y2TkWHauNrEsBuwpXqxEYROq2zGm2M
         z5reyl8PtdEP7io7p2XOadifqvg5E8DOp7JvXdT0XUw9azDketpx4WpVMGzuuyCE45U8
         9OjnJpih1t0IcsuEMgyknixG8L0uBTl4g/B3YSf7t4Gk9x8Q/6j6gISbixybe8I9XeW2
         gZOT2OzTKnXBjBGb54qR5+Tv5j7C5nKbxNzUtloXiT0vuAPRQq73O83dtiB7bx2hWQEz
         RafgMRDJqy1K7gze04Wh0XVCJVr2HXU1iFr0+lwJIYTwulBq9khnvE3rAIVatTQKs98m
         Z93A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545766; x=1798150566;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZf0DxVMGd4n7pS81RJpAeEPWO2wYu3nxoUunrqPkRM=;
        b=ALK2fUIFE5209YUghuQeTHt2fn1nqSG/9ozxswM12GSVusS8jimBA+tduhyy2gRasr
         F1KHKD9sQoxkiLOZkql3EycJkOrwMN5E6taI9OjGQT+yF5agElNVuhIBXWRY39rNkYq0
         vLo/GNcparckVkou/kxJw5HwqobutShBx0zSjoRzinmMxtGFOErGN5uhpcZDbaxjemsx
         RWnzMp40qdg5IdSyY1Xb3lqdMJp1RloWPjQDLGCS5a1Lz5PVndcbO4yqgEWp1tTNTMWw
         2BvQj9S2kzj8ZmXvPLHEsqJk+u9AuZ7ovds3fzIez0z1GwJljSKYaAGNQ3zcSqU1BFA9
         Z3Ag==
X-Forwarded-Encrypted: i=1; AL+hErHlLhaSapkqoeH2A5l+9NntBVfycY0o+ocOYjeYrKuXEH4ZQWEqJLwi+DeCS1fpC8UkvVEAyrOR5hX4PA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4deY91nVslAtESaw3B82sBPTwo3BTzYLx6759nHd7XckRdZVv
	uRjUyU2p2iRCajcMXcevF17YuXEEn0ybcANHBlRHaE02oCJ+ctavu6ZqMGq0FjDiuX9ZUwHuMvB
	DGbNBeO34NINXDZao+jqQLQueOgc+UC8=
X-Gm-Gg: AZFdTZds76E3nuExg9s03EV6v51U7pEtYRZ2MiE6auB4BQ7gaF+Vr9dWdzYFTBIfoKz
	yOvNbsRSFzxb190GkeD0UZV1jeSW2I0vfoedo7S+HClmpmx7y1AvmI+gQk3okazpyPuv5VbkMI+
	C9l1m8G5TeWqohM1nkhTSakKuiI45qBQN5PUgX6kqmRml9nuItM8+q2aTO6vAb+Bsfhr4A5IWXd
	fglfaCl9YE6n9G9f3QBHiYjC7oPgWajn13NFwKwItwo9hcdzUhz+SWxi0B4RMSG/OFAoZXWMXzM
	+nStQ5a4fXGbq9BRCB0z1QlWKcFVdCiQ51YaBSkPorGTl3WI08zF7u3P6+MpSh8ldd2N1Av9QOM
	J7/lXSGQw8j2wibghFn4XcGZOdJ+CCAmgyTMjOFVSazZq5p43g5JF9nidnXlsJ2fvww==
X-Received: by 2002:a17:902:db03:b0:2ef:fb1d:f6ba with SMTP id
 d9443c01a7336-2f56b540a45mr1752905ad.14.1797545766418; Thu, 17 Dec 2026
 14:16:06 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:16:05 -0800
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
Date: Thu, 17 Dec 2026 14:16:05 -0800
X-Gm-Features: Aa3M54rkiNXOM2eNqtllM8kff3NW91NoDyEwa_1yZajnlul1CwugizTxJWfycEA
Message-ID: <CAJ5MVFJ2MhUEP7dhrjHkz8swHOZwQ8NNNhYXQqR9iNq1Q4rxWg@mail.gmail.com>
Subject: [PATCH 2/2] media: i2c: ov8856: implement get_selection pad op
To: Sakari Ailus <sakari.ailus@linux.intel.com>, Arec Kao <arec.kao@intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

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
 drivers/media/i2c/ov8856.c | 88 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 87 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov8856.c b/drivers/media/i2c/ov8856.c
index 1c879e4..69c2063 100644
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
@@ -2229,10 +2311,13 @@ static int ov8856_enum_frame_size(struct
v4l2_subdev *sd,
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
@@ -2245,6 +2330,7 @@ static const struct v4l2_subdev_video_ops
ov8856_video_ops = {
 static const struct v4l2_subdev_pad_ops ov8856_pad_ops = {
 	.set_fmt = ov8856_set_format,
 	.get_fmt = ov8856_get_format,
+	.get_selection = ov8856_get_selection,
 	.enum_mbus_code = ov8856_enum_mbus_code,
 	.enum_frame_size = ov8856_enum_frame_size,
 };
-- 
2.56.1
