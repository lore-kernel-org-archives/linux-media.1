Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975686;
	b=te0k81helxNf2WQhT/L/bwF9oRxpLGPBvu0fNU0urO+xamfAYgclmRM+4urgv2ClI9RS
	 jVtZoCSpwYRGA292329It6tPK1/D20KD370ejN5E16ivXgMbfsBuzNl+4i+lzGCztDoyX
	 ZI4vkrFjouyskULElVHPQnZCYLAvLd3NlMTWF1Xw/fQW+EseOL4A6Z/fLG5VWR1RMiMba
	 pKfJCVo6GtGjusu5elFiWxYMta+H+Zflru4O71t3Xm0u0IApI+xG1RHH0RhGxX6HA9ILM
	 VtqIwfvtys7db+OqZrBt5oPmx4FzhAslG8CZyH7taMWkXlWMyg74JG1dhonOA/i3JQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=21RloQyJvK9knoy5dXiGtJ949zeYqMsI7IegdogFVhI=;
	b=qHK9+8sKIwFauwzslhgsclNWISIrX4mUmcfHHBpHgi67R1bHZOgcrQsiIpKhsqcJM+J/
	 XoIC2I/66kYdDugrsa2fsPf6+PzYwDOQF2AgLxA5scF8yHF9LNTKsyWaqsBMKSLcZmVHX
	 FXEjboxxg+/dRL3d08ESmcWqWs3IRAOLobtutLspiYjXLDXokh1AQPM0Wk5YqZ/RKlNsO
	 2f9VHInOtBAunYJnWNXcV9fk7WKf2qoOKOQ/mB8QR0w9Jnf2NSSJHAgd46fm1O8WSX3gZ
	 QUrlBQVhdvtwAyG/qnHerfL+uWgWEaw4LXfuA5gKeXwXXPpvWv7+z3XAaWH8t51v6eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U58UMwBE;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A80606A334
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 18:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A80606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U58UMwBE
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5126505cb3so1278387766b.0
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 10:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975684; x=1796580484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21RloQyJvK9knoy5dXiGtJ949zeYqMsI7IegdogFVhI=;
        b=U58UMwBEevRkTu4fHedt/tLG0oMZxQjQ8lFbu5rvKqexbhjXS2EwAHaCxeTqrsr09+
         s6cxQYmlts5v5b3YZBpzEjNIrcqrCh6GnvsEzEj4wxJsJSJpiHbgSF8iW+7YDM4S0/AV
         02r4+aY5cgLhz0aAgK0SLe6dE+nniegHYDXAC3hvKIWS/CfPdbhioNpEN76VbdRMAD43
         YuQDUjuKfPixzmN8GlyTWbYQbPg+Kc7JjAaM9fVQqG+ZzEcxaLwxKxYf6OmHyGdoX7wv
         2ChO6GXJmFHClFeE3wBmPhUG+BJTT9oHuRoQjlIeFXiwpXD2jzFxKwDMFfsAfYkxZloi
         H0Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975684; x=1796580484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=21RloQyJvK9knoy5dXiGtJ949zeYqMsI7IegdogFVhI=;
        b=VfGuefE5WG7/uvFFNRv31WYOOZBWJ+IZeveHuqvJPHjmgsNPPdVsEC282xIZkm+QaG
         F2Q2/IEwbJOYv4fWxNrkI7SNDCxZ1EyV51H9SdON+b9ZPCTIRvymKaJBcicV6SppoL6N
         +vDsuhRzeXtvIW5Nz+SN2NQS7OiYmw4qUHjmf6JxdOyn485R8wSpfcU31CY5ABLdo0RY
         8SnD+CJx7Kr2QHNRgRrJe4p/6TGdMykWgc+FDkWc9iK5o8ur6kxzSSwsWy0U9J2cIjQ0
         HNAcECMFNTUVpGV54lczLWwCLPyoESWkfFOCtH0HMgDX82W4TZEiaNqTeeRN+gUV0np8
         368w==
X-Forwarded-Encrypted: i=1; AL+hErHKFnVorCy0duGxX/PUtijMho+2Qef/Gr66NnFLW4F/VTjJvzDl2vBORC1tIH5D1lCRWOnmOIFSHrZpFg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+xV03OnbCqSBt1UTwj4Pol79jbUTg7UVVRtbC3g54ZG+RiM777
	+CHMaJ5xzTvohVmnf7joa6vB9XgJq1IxDSiU52XjtWqc21Z9PjnO4xWG
X-Gm-Gg: AZFdTZfW63h5bci87cd7MwODTWlKyM+iyuwSylEz04xvrPkqcTr279OOljyddp8sqOQ
	9sgaYqFWL1X/qNRWZXLHBjIUvtskCrDQdLPDbtrP371PYBfW5GwXF6v6VlSFe8X2jShrwUkWbB2
	636HnbUE8PoqSj5hrdfXZQBGq/L7GFDDNFOSRPk+xrjoswjdhrv7j8rEMMmefrt7DfZq/kt2s69
	a2JWWjlH+u5VTCybD5xRnoA1zVCal40LKc2ubLQzKEF3VGTXi+oG2N7TV4cka+RzipVs+++pkB7
	g1SZqFqX1ZuF6jl30Eba5q9zqmQMCbfcI8zkZ/T47in1ZAIieBy/GxJdU0s5/BhkgI6++IYVBDA
	K+2j4RZELWED7m0N9XGCqwmODCTLJLy8cyRyngprSUlKXakHHpbbQ1RvSk8joOyGBAxBNXnUnra
	YwUpgLHAUCTKWTkvyZNJlAcEq/fQtSytdeO1pRTrr+cfGg4d3YehXixeWRLDOZ5cAoX6nv3Ed/M
	AQ8svNS4fL+HdQ3pymhszTZKuihLtwh/TjFceqRjSqXWdOiNoKnyFKTAzn3yCmNWBblysYSHSQj
	753r+cn9T32Z2agXNRwRDQ4lHCuUkY0yh/mBH1hwLA1dS+/X1UM9+xVmgZ4vDI8u6dt1MpazjVk
	NuABxwBQijP5FzRXe4cZ+1N/2weIDwp8=
X-Received: by 2002:a17:906:7ad7:b0:c51:3b2f:ff13 with SMTP id a640c23a62f3a-c513b30058dmr1720967966b.6.1795975683935;
        Sun, 29 Nov 2026 10:08:03 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:08:03 -0800 (PST)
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
Subject: [PATCH v2 14/15] media: tegra-video: csi: Add pad and media operations for own CSI channels
Date: Sun, 29 Nov 2026 20:07:21 +0200
Message-ID: <20261129180722.142186-15-clamor95@gmail.com>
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

Implement pad format enumeration, format negotiation clamped to SoC
limits via vi_fmt_align(), subdevice state initialization across sink and
source pads, and v4l2_subdev_link_validate() for CSI bridge channels
when TPG mode is disabled.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/csi.c   | 149 +++++++++++++++++-
 1 file changed, 147 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index 81fb1e3ce5396..f15a956c48201 100644
--- a/drivers/media/platform/nvidia/tegra-video/csi.c
+++ b/drivers/media/platform/nvidia/tegra-video/csi.c
@@ -323,6 +323,133 @@ void tegra_csi_calc_settle_time(struct tegra_csi_channel *csi_chan,
 				   / (2 * pix_clk_mhz) - 5000) / 1000;
 }
 
+/*
+ * Proper CSI configuration
+ */
+
+enum tegra_csi_bridge_pad {
+	TEGRA_CSI_PAD_SINK = 0,
+	TEGRA_CSI_PAD_SOURCE = 1,
+	TEGRA_CSI_NUM_PADS,
+};
+
+static const u32 tegra_csi_mbus_formats[] = {
+	/* RAW 8 */
+	MEDIA_BUS_FMT_SGBRG8_1X8,
+	MEDIA_BUS_FMT_SBGGR8_1X8,
+	MEDIA_BUS_FMT_SRGGB8_1X8,
+	MEDIA_BUS_FMT_SGRBG8_1X8,
+	/* RAW 10 */
+	MEDIA_BUS_FMT_SGBRG10_1X10,
+	MEDIA_BUS_FMT_SBGGR10_1X10,
+	MEDIA_BUS_FMT_SRGGB10_1X10,
+	MEDIA_BUS_FMT_SGRBG10_1X10,
+	/* RAW 12 */
+	MEDIA_BUS_FMT_SGBRG12_1X12,
+	MEDIA_BUS_FMT_SBGGR12_1X12,
+	MEDIA_BUS_FMT_SRGGB12_1X12,
+	MEDIA_BUS_FMT_SGRBG12_1X12,
+	/* RGB888 */
+	MEDIA_BUS_FMT_RGB888_1X24,
+	MEDIA_BUS_FMT_RGB888_1X32_PADHI,
+	/* YUV422 */
+	MEDIA_BUS_FMT_UYVY8_1X16,
+	MEDIA_BUS_FMT_VYUY8_1X16,
+	MEDIA_BUS_FMT_YUYV8_1X16,
+	MEDIA_BUS_FMT_YVYU8_1X16,
+};
+
+static u32 tegra_csi_get_format_code(u32 code)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(tegra_csi_mbus_formats); i++)
+		if (tegra_csi_mbus_formats[i] == code)
+			break;
+
+	if (i >= ARRAY_SIZE(tegra_csi_mbus_formats))
+		return MEDIA_BUS_FMT_SRGGB10_1X10;
+
+	return tegra_csi_mbus_formats[i];
+}
+
+/*
+ * V4L2 Subdevice Operations
+ */
+static int tegra_csi_enum_bus_code(struct v4l2_subdev *subdev,
+				   struct v4l2_subdev_state *state,
+				   struct v4l2_subdev_mbus_code_enum *code)
+{
+	const struct v4l2_mbus_framefmt *sink_fmt;
+
+	if (code->pad == TEGRA_CSI_PAD_SINK) {
+		if (code->index >= ARRAY_SIZE(tegra_csi_mbus_formats))
+			return -EINVAL;
+
+		code->code = tegra_csi_mbus_formats[code->index];
+	} else {
+		if (code->index > 0)
+			return -EINVAL;
+
+		sink_fmt = v4l2_subdev_state_get_format(state,
+							TEGRA_CSI_PAD_SINK);
+		code->code = sink_fmt->code;
+	}
+
+	return 0;
+}
+
+static int tegra_csi_set_format(struct v4l2_subdev *subdev,
+				const struct v4l2_subdev_client_info *ci,
+				struct v4l2_subdev_state *state,
+				struct v4l2_subdev_format *format)
+{
+	struct tegra_vi_channel *chan = v4l2_get_subdev_hostdata(subdev);
+	struct v4l2_mbus_framefmt *mbus_fmt = &format->format;
+	struct v4l2_mbus_framefmt *sink_fmt, *src_fmt;
+	struct tegra_vi *vi = chan->vi;
+	const struct v4l2_frmsize_stepwise *stepwise = vi->soc->framesize;
+
+	/* The format on the source pad always matches the sink pad */
+	if (format->pad == TEGRA_CSI_PAD_SOURCE)
+		return v4l2_subdev_get_fmt(subdev, state, format);
+
+	sink_fmt = v4l2_subdev_state_get_format(state, TEGRA_CSI_PAD_SINK);
+	src_fmt = v4l2_subdev_state_get_format(state, TEGRA_CSI_PAD_SOURCE);
+	if (!sink_fmt || !src_fmt)
+		return -EINVAL;
+
+	mbus_fmt->code = tegra_csi_get_format_code(mbus_fmt->code);
+	mbus_fmt->field = V4L2_FIELD_NONE;
+
+	mbus_fmt->width = clamp_t(u32, mbus_fmt->width, stepwise->min_width,
+				  stepwise->max_width);
+	mbus_fmt->height = clamp_t(u32, mbus_fmt->height, stepwise->min_height,
+				   stepwise->max_height);
+
+	*sink_fmt = *mbus_fmt;
+	*src_fmt = *mbus_fmt;
+
+	return 0;
+}
+
+static int tegra_csi_init_state(struct v4l2_subdev *subdev,
+				struct v4l2_subdev_state *state)
+{
+	struct tegra_csi_channel *chan = to_csi_chan(subdev);
+	struct v4l2_mbus_framefmt *fmt[TEGRA_CSI_NUM_PADS];
+
+	for (int i = 0; i < chan->numpads; i++) {
+		fmt[i] = v4l2_subdev_state_get_format(state, i);
+		if (!fmt[i])
+			continue;
+
+		*fmt[i] = chan->format;
+	}
+
+	return 0;
+}
+
 static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 {
 	struct tegra_vi_channel *chan = v4l2_get_subdev_hostdata(subdev);
@@ -484,6 +611,12 @@ static const struct v4l2_subdev_pad_ops tegra_csi_tpg_pad_ops = {
 	.set_frame_interval = tegra_csi_tpg_set_frame_interval,
 };
 
+static const struct v4l2_subdev_pad_ops tegra_csi_pad_ops = {
+	.enum_mbus_code = tegra_csi_enum_bus_code,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = tegra_csi_set_format,
+};
+
 static const struct v4l2_subdev_ops tegra_csi_tpg_ops = {
 	.video = &tegra_csi_video_ops,
 	.pad = &tegra_csi_tpg_pad_ops,
@@ -491,12 +624,21 @@ static const struct v4l2_subdev_ops tegra_csi_tpg_ops = {
 
 static const struct v4l2_subdev_ops tegra_csi_ops = {
 	.video = &tegra_csi_video_ops,
+	.pad = &tegra_csi_pad_ops,
 };
 
 static const struct v4l2_subdev_internal_ops tegra_csi_tpg_internal_ops = {
 	.init_state = tegra_csi_tpg_init_state,
 };
 
+static const struct v4l2_subdev_internal_ops tegra_csi_internal_ops = {
+	.init_state = tegra_csi_init_state,
+};
+
+static const struct media_entity_operations tegra_csi_media_ops = {
+	.link_validate = v4l2_subdev_link_validate,
+};
+
 struct v4l2_subdev *tegra_channel_get_remote_csi_subdev(struct tegra_vi_channel *chan)
 {
 	struct media_pad *pad;
@@ -546,8 +688,8 @@ static int tegra_csi_channel_alloc(struct tegra_csi *csi,
 	chan->of_node = of_node_get(node);
 	chan->numpads = num_pads;
 	if (num_pads & 0x2) {
-		chan->pads[0].flags = MEDIA_PAD_FL_SINK;
-		chan->pads[1].flags = MEDIA_PAD_FL_SOURCE;
+		chan->pads[TEGRA_CSI_PAD_SINK].flags = MEDIA_PAD_FL_SINK;
+		chan->pads[TEGRA_CSI_PAD_SOURCE].flags = MEDIA_PAD_FL_SOURCE;
 	} else {
 		chan->pads[0].flags = MEDIA_PAD_FL_SOURCE;
 	}
@@ -678,6 +820,8 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 		snprintf(subdev->name, sizeof(subdev->name), "%s-%d", "tpg",
 			 chan->csi_port_nums[0]);
 	} else {
+		v4l2_subdev_init(subdev, &tegra_csi_ops);
+		subdev->internal_ops = &tegra_csi_internal_ops;
 		snprintf(subdev->name, sizeof(subdev->name), "%s",
 			 kbasename(chan->of_node->full_name));
 	}
@@ -686,6 +830,7 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 	v4l2_set_subdevdata(subdev, chan);
 	subdev->fwnode = of_fwnode_handle(chan->of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->entity.ops = &tegra_csi_media_ops;
 	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	/* initialize media entity pads */
-- 
2.53.0

