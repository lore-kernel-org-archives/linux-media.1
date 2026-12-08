Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756851;
	b=U8Xh93jHTLLBw2LoQ4wqEI/ssrQO0ask/ZQDi9xsahoJ1tM2gzQU7/jbpzPuX9mgET2/
	 SlPNZd4PcgkSiUf7kelgb2/Q8iX0LjXO76Rvk7ncwumDvga6git9gxCPACyNIYOotS1si
	 HI55AXOVg4CxpK+DeaEUXbwfXMDbodoRWPGaFcomChBMGtrG4g+A8rZT5XOPdkrtjMex6
	 ceG2KGiyLZqeGJ85ZLtG1Pi+tFzygBjhcfhXNOkiU/A0lCBLT9tLvutVFfdyncWwJehS2
	 WsDoL2akylB3pwgvfeLhnhQBlR7GFUKnPHF4pP9FzARRJNipTXAWv48FZWdTrDkwP0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gihwffPJErCUX4ajd9RzBx6/4bejYewvzmwEfdCtzew=;
	b=MdHnCIg0hlMQ+JMxhvJSR8JRWyGgT7K5wBGq8mF1FvLdqu1Zmb0XDf9ZMxfCoZHSlvdy
	 pLd8/sjPLRs+98MDjj7Wz4tfSX0oyCzWW1moOJcIiaeP/MqAT294Zg4US8nv0rWwUAZwW
	 7CSuAtY7mCQU9JMVjuLBgicqDPuJE/i2gkqO8ztR9jLTYds1TG+R6Ilnfl4B+YjcTxo8d
	 GvWKCT88nBhCFwvyWFHtUVGXkjVlKWFvtl4xkB3HR1Khj8bQk6z/cFEMJjjg4EjUHxGr7
	 54dtvhEEEY3zsDKg6VROL2OQ82OIXqed7nMEY/FrWeFmfR7PW0NyJvV5xMI+LzObNaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrJa7X2r;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A792F606B4D5
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A792F606B4D5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrJa7X2r
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so131209a12.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756849; x=1797361649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gihwffPJErCUX4ajd9RzBx6/4bejYewvzmwEfdCtzew=;
        b=WrJa7X2ru+9yE14ZPC59kHvkZM5yB6TYj6+lTpAU+KF3Ol1L7hRXjO4+V5hvG+OJBp
         uBe4W7w5NAivs8GB6tCmrn+DDa04tCPO1qusxTQJBhBIsnNQ9W0eK4uzxQKLHUHLrRIm
         SCjwaydwuJVjZzQVrBM06RXiZ+fMPlMWu27R7qwtu5TkhcWVk8nq+0mwEthbBFlNQKsQ
         leleeZp4WTyluhbhnoZSbzosuWfOEk1vwimqkeJhRAA0KoJDzSaK/Nf/1pIpbjYzfaD5
         I8cBXbrjy+TCsuGVdesLT5OH66fH9VC2geekNVJQ/iDoobV8AbNiARrmKARsnUgfyj0m
         kv9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756849; x=1797361649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gihwffPJErCUX4ajd9RzBx6/4bejYewvzmwEfdCtzew=;
        b=2IYNZrFSjOqCbksUkoAq4GqbNUk813IFH5WagXuqmrkKpV3F5SMBilIqFhP1FXlRG0
         m3mYJnqAiso7OW5Mt7sXuSJnwbR0a3ysvQ3mJ5LhKcZ1dxJlYO+ml6MMvNm0HrEDAnPv
         DbqE7i/HPF9YwjwjIywBcOod1RTyvECnPp2qhu46c6I0ZKMKQceywEO8ddWbRwES7wrR
         UdvGCtTkcSuW7SxH8g66QjpUqZGHG9AvHE1dqwgXzkB3pcU9ul2gd3riG8ehMUI2OOhK
         OiTdBIT8o3DoKjTteg8Le8dCQnv7WJxFka3CRn5paLSW9f7XAecCtvofwRNhGFqvPSNb
         lchw==
X-Forwarded-Encrypted: i=1; AL+hErH8tw4Qhhsf8ke4hwhiuH+utT5pMh6Cr6Nr/e8O52FPEEuRGlQ3exHqq47Z6UD/ZmeKu8FEOLZLcQvdaQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/iPnWtt0HGLO4YMMLw+FiPnSsrSBa3TjwQ5opTlPmw8ygscL7S
	L3MhcuoTc76mAgFtd0oYi5FBrr+VxsA9PtVAcjF2LIOmHdpjq362xr4Lk4EbvA==
X-Gm-Gg: AZFdTZcRQuEfGaMafeTaVGVmoWZh+LOhnU1qDmqe2kc+z0n0dc3ho1sOi/pSWLk/PqJ
	u/DUf9lOTiw560JL1RSWqQ0BKeknoWlo9YJKNVpl1NMpclGvB/swXYoIdzLodHp90VaPB7cwcf6
	riDRro6kHirk7PUyl2kYQzP7149LKFdeb2Ax6DijAg45dZLl5kuVFkf3vUkKjuSgROOlQnregK4
	d69RvTyiNPUCuKdilqvnUsmk1fDPr91tRK3kHa4GeK0WTJJ4+rHB/oV+xiI/fkVx1s9frvhv+2p
	g/6Kh8jnMxn5JWNAMdt6BAGWUnBJ0cOcjVxNGpbtRDhRPcIpfieKDyItRAEMaYMVbv6/kUJA06m
	Bs6kYPc2cqsAzUG81H4Gaq7YZvVNUfVFfYapC0L2ScKmLMvm9uhVZVAF2jbBpIOxFKS1or5VAIt
	XxQMd2FBS0lIFlBgGwXSLPpqjehLpQTLcwJ1X7R/dOdJxYyzDQ0Gbf9LdGTtZOztrq4GfTEPbAJ
	jkMVXPJKdGRJXbPawIu2XL/6emN80oCaz58GBuPweZ+jGEgOjsZKS/KI0b8PW0ITMHbfBA0ywcs
	EgImTxYKjo23wP0qecwXZ8nrO1v/vyai2yW6y9ib8QxzCmZA/8GlYvFc3EjKyqLvzPCwvqMa+YJ
	Nu+ZUlh57sg==
X-Received: by 2002:a17:907:e888:b0:c55:5775:26fa with SMTP id a640c23a62f3a-c5596236b9fmr37316666b.9.1796756849028;
        Tue, 08 Dec 2026 11:07:29 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:28 -0800 (PST)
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
Subject: [PATCH v3 15/16] media: tegra-video: csi: Add pad and media operations for own CSI channels
Date: Tue,  8 Dec 2026 21:06:44 +0200
Message-ID: <20261208190645.69219-16-clamor95@gmail.com>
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

Implement pad format enumeration, format negotiation clamped to SoC
limits via vi_fmt_align(), subdevice state initialization across sink and
source pads, and v4l2_subdev_link_validate() for CSI bridge channels
when TPG mode is disabled.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/csi.c   | 152 +++++++++++++++++-
 1 file changed, 150 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index f6cf1481fc9ba..3211d96cd1120 100644
--- a/drivers/media/platform/nvidia/tegra-video/csi.c
+++ b/drivers/media/platform/nvidia/tegra-video/csi.c
@@ -323,6 +323,136 @@ void tegra_csi_calc_settle_time(struct tegra_csi_channel *csi_chan,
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
+	const struct v4l2_frmsize_stepwise *stepwise;
+
+	if (!chan)
+		return -EINVAL;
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
+	stepwise = chan->vi->soc->framesize;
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
@@ -485,6 +615,12 @@ static const struct v4l2_subdev_pad_ops tegra_csi_tpg_pad_ops = {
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
@@ -492,12 +628,21 @@ static const struct v4l2_subdev_ops tegra_csi_tpg_ops = {
 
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
@@ -547,8 +692,8 @@ static int tegra_csi_channel_alloc(struct tegra_csi *csi,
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
@@ -679,6 +824,8 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 		snprintf(subdev->name, sizeof(subdev->name), "%s-%d", "tpg",
 			 chan->csi_port_nums[0]);
 	} else {
+		v4l2_subdev_init(subdev, &tegra_csi_ops);
+		subdev->internal_ops = &tegra_csi_internal_ops;
 		snprintf(subdev->name, sizeof(subdev->name), "%s",
 			 kbasename(chan->of_node->full_name));
 	}
@@ -687,6 +834,7 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 	v4l2_set_subdevdata(subdev, chan);
 	subdev->fwnode = of_fwnode_handle(chan->of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->entity.ops = &tegra_csi_media_ops;
 	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	/* initialize media entity pads */
-- 
2.53.0

