Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756852;
	b=M4/XKZWtvOfG8PkEjVs6XRuF8+Gph7UwTGoiLcBXBTOIXTQ/Z061wu8MJdgR9m7HzZWR
	 dcTc7Yn/HV+ZXdjUE2BIlKEN3/SFKbJ9KARnKd/oE0q621K3LuMB08XZ9T9WB/SNDcdbq
	 DJPCV/OReiicD0LAVX8/h3XHsYbPw0CIp+5r+oG4+x4NNnPZXNuG5rSlZgD4fYuMzIpDL
	 VKbs/tK45C22PBgh5LKiXv7y0e0qnWEr1Y2CHpJ1tHNP2nT7fFpQ31wUzwlbkwi/EU+uq
	 jYQ/p08e2vDj/dtnWENhX3AdhctbRK+NqGhaWMhXs5yF2CEML0TjfRjU28L8+rD27rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TD0E6fUOZZ13OjMPNgtpOnqeVrYSrptZUPxVVkZzKFc=;
	b=Msag/ClaEBFRtbso1eE7ws8W3JFahoqqqTFNJhlejN8J7VG4NmLB2CPvlQARPWxHSFg1
	 cfn16mPauCJA6jeKgWgIWcxVWkiLzEaNyETZvAKiyFcunh3lVUCjOPANuO/twIHXWnLMN
	 iJzXbymyFoHTxL02gnDV8XFESvaGh3dyxb4pwICg43dzGKfbrAmB5FP3LPuHnceCt5hbQ
	 yBnVYEvpkA84hsVa3NHHBMm9EY7e3Z3LElEo+5BvpFSxnReU33IK7wdY7PW3RJOwqvR64
	 xlcIQ/SVS2hf9v9fsUXGjH+7gaQGll2ny7wymHSZJ+wiMk2abyTq/MaYTYIkc2qYO+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DZz/M8Ry";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3AC606B4D9
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3AC606B4D9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZz/M8Ry
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5235be7be9so6780266b.2
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756850; x=1797361650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TD0E6fUOZZ13OjMPNgtpOnqeVrYSrptZUPxVVkZzKFc=;
        b=DZz/M8RykY+6vVVm0A9kAsKsMRA2qBp74NGBE2M4Lir32wj7uU47DjUC8CMNd3Lbj3
         +3Tr/FFfEDbaxFx18cGLVE8Fnz8xf+5zepP4gu6ELtuc9gzsx1aTKesX05hb0t958WvV
         s4bcuhPM0hXKCBbXaJzVRpM3rgSdcQIm7m4Xh0MUOPyifMZI3+2lTKvygruRHwkyn7sj
         R+81qVnbbsf5BrtnwKuFNsjd6BEv1ebqhLxqMyy83jY26KoypT/zgT1v/TXAvbCYe3LX
         TnBIGqf0M7nHYUAvJTS28vImZ4kzjt/K5zrPYIeP89Riix/RI0DM+xbIaORmup/D+tii
         Ob3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756850; x=1797361650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TD0E6fUOZZ13OjMPNgtpOnqeVrYSrptZUPxVVkZzKFc=;
        b=uboNUOePkBxOolOW38526ewOwdU/plAUgvZJRJWaj+o2KC09f/qWJI3tA/5iDonMzV
         MK95kD+OaJs0Y7H/eC0VQual+3tiVQSDci0xnFoC+hW7Vgwu7kSQ6yWhSF6vxVnpvfL9
         5w3eOlqoVyVHGK7Egxuw5OPt9QBY7GFjM2bW6LKODWaERnnrjXUv4HiQatS+cADU9dRZ
         BmpsAIy25DZ9TURHydasP7XpkEPBOCpMlMdKomiTPGLYmx7EF7Z1HYltQyaiOAn+AqRz
         QKavhYB7a8ArvCTOCGARlCt1by2EustBqkpGmgC6ZcoJp8p9S9LaOpTtNxWWLEIbETw1
         HM6g==
X-Forwarded-Encrypted: i=1; AL+hErEQCZGMVGYDQPVoftI2tZ/SgATudCsJEB7sQqMioY9qXEsIzeUj9Qa8IVlv6mFPTPNcck6ms+xhP8yKwQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+6zyBgGn9xFIHXSDr/vSjkdBrVl9oMy5zf6kCAnSqxPVjoMFYe
	ip8aNgQi5nWsa2XBmCCHj/t1gzX9rk34NfK9IwrUMuvC/Aj0rXaQzqqf
X-Gm-Gg: AZFdTZfyQnKqGJKnoUDoGBchloNEgC3Oou4+N/uRFBQ8A43M44WJInNVac+Ye3Wg1od
	s2098L9qxjPJPkomgUJOqeIaWzhmem7PZxEfky27gvXCjfKjTYcrN4lEdkWYdxV1tBfs5CHzSn5
	Up88bA0PPQH4HlDIbrcQby4I1k/83buWm9uQYfqBMI+M/AURilTxO9Eteti1Fowu1ys+HfVfkhn
	F+PYh0X5B3faWUcleUnpU8EBm2dJJN/BaZTtOzd8rgU1Na+20jRP1Z4cxEujUC96RdGqNYNS8mi
	XJJK4LnfDoDIvvNcAByheJC0UX5zTsvg7xNg9+bKA4oaE4kjhViyLh93o1aY2jVxlbfk5S1kn/9
	W7wW7XpoyJVUVjhQ7VSakyZ6w1rUmpT5YduftqdbY+KLChYNMkFbGbJsTSmO+eOPgHbtar7Nf9A
	SM4hAtjVBDkBzQFycZPJ8/rzUvrq2EOtemvAJqkta2EuYJ91/rzDfUpPDDb5ZVruXCFwlFgOf+p
	6a7pwWLE3RnyLTnSYhWjiEi3FhjcARo/NSTW0kkaCrFUkX+GVDM/JXcsA6q7f/8ovIiCjkQdDIw
	SNrJymJv+9Y4CKmrgETZKjx25U71fAegzhLZ+a+5C54JmC5HGx3DPJF1h2Z0PSKjQk0xoFgEJft
	7owMsjUitwIq29NwgpTwv75u8APv4TcM=
X-Received: by 2002:a17:907:3d44:b0:c44:9a32:b27 with SMTP id a640c23a62f3a-c55962ce017mr31621466b.25.1796756850418;
        Tue, 08 Dec 2026 11:07:30 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:29 -0800 (PST)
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
Subject: [PATCH v3 16/16] media: tegra-video: vip: Add pad and media operations for VIP
Date: Tue,  8 Dec 2026 21:06:45 +0200
Message-ID: <20261208190645.69219-17-clamor95@gmail.com>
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
limits via vi_fmt_align(), and v4l2_subdev_link_validate() for VIP bridge
channels.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vip.c   | 105 +++++++++++++++++-
 1 file changed, 104 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vip.c b/drivers/media/platform/nvidia/tegra-video/vip.c
index 040776775aacc..27001a8e01ded 100644
--- a/drivers/media/platform/nvidia/tegra-video/vip.c
+++ b/drivers/media/platform/nvidia/tegra-video/vip.c
@@ -21,6 +21,14 @@
 #include "vip.h"
 #include "video.h"
 
+static const u32 tegra_vip_mbus_formats[] = {
+	/* YUV422 */
+	MEDIA_BUS_FMT_UYVY8_2X8,
+	MEDIA_BUS_FMT_VYUY8_2X8,
+	MEDIA_BUS_FMT_YUYV8_2X8,
+	MEDIA_BUS_FMT_YVYU8_2X8,
+};
+
 static inline struct tegra_vip *host1x_client_to_vip(struct host1x_client *client)
 {
 	return container_of(client, struct tegra_vip, client);
@@ -36,6 +44,80 @@ static inline struct tegra_vip *vip_channel_to_vip(struct tegra_vip_channel *cha
 	return container_of(chan, struct tegra_vip, chan);
 }
 
+static u32 tegra_vip_get_format_code(u32 code)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(tegra_vip_mbus_formats); i++)
+		if (tegra_vip_mbus_formats[i] == code)
+			break;
+
+	if (i >= ARRAY_SIZE(tegra_vip_mbus_formats))
+		i = 0;
+
+	return tegra_vip_mbus_formats[i];
+}
+
+static int tegra_vip_enum_bus_code(struct v4l2_subdev *subdev,
+				   struct v4l2_subdev_state *state,
+				   struct v4l2_subdev_mbus_code_enum *code)
+{
+	const struct v4l2_mbus_framefmt *sink_fmt;
+
+	if (code->pad == TEGRA_VIP_PAD_SINK) {
+		if (code->index >= ARRAY_SIZE(tegra_vip_mbus_formats))
+			return -EINVAL;
+
+		code->code = tegra_vip_mbus_formats[code->index];
+	} else {
+		if (code->index > 0)
+			return -EINVAL;
+
+		sink_fmt = v4l2_subdev_state_get_format(state,
+							TEGRA_VIP_PAD_SINK);
+		code->code = sink_fmt->code;
+	}
+
+	return 0;
+}
+
+static int tegra_vip_set_format(struct v4l2_subdev *subdev,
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
+	if (format->pad == TEGRA_VIP_PAD_SOURCE)
+		return v4l2_subdev_get_fmt(subdev, state, format);
+
+	sink_fmt = v4l2_subdev_state_get_format(state, TEGRA_VIP_PAD_SINK);
+	src_fmt = v4l2_subdev_state_get_format(state, TEGRA_VIP_PAD_SOURCE);
+	if (!sink_fmt || !src_fmt)
+		return -EINVAL;
+
+	mbus_fmt->code = tegra_vip_get_format_code(mbus_fmt->code);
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
 /* Find the previous subdev in the pipeline (i.e. the one connected to our sink pad) */
 static struct v4l2_subdev *tegra_vip_channel_get_prev_subdev(struct tegra_vip_channel *chan)
 {
@@ -104,8 +186,19 @@ static const struct v4l2_subdev_video_ops tegra_vip_video_ops = {
 	.s_stream = tegra_vip_s_stream,
 };
 
+static const struct v4l2_subdev_pad_ops tegra_vip_pad_ops = {
+	.enum_mbus_code = tegra_vip_enum_bus_code,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = tegra_vip_set_format,
+};
+
 static const struct v4l2_subdev_ops tegra_vip_ops = {
-	.video  = &tegra_vip_video_ops,
+	.video = &tegra_vip_video_ops,
+	.pad = &tegra_vip_pad_ops,
+};
+
+static const struct media_entity_operations tegra_vip_media_ops = {
+	.link_validate = v4l2_subdev_link_validate,
 };
 
 static int tegra_vip_channel_of_parse(struct tegra_vip *vip)
@@ -165,12 +258,21 @@ static int tegra_vip_channel_init(struct tegra_vip *vip)
 	v4l2_set_subdevdata(subdev, &vip->chan);
 	subdev->fwnode = of_fwnode_handle(vip->chan.of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->entity.ops = &tegra_vip_media_ops;
 	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	err = media_entity_pads_init(&subdev->entity, TEGRA_VIP_PADS_NUM, vip->chan.pads);
 	if (err)
 		return dev_err_probe(vip->dev, err, "failed to initialize media entity\n");
 
+	err = v4l2_subdev_init_finalize(subdev);
+	if (err < 0) {
+		subdev->dev = NULL;
+		media_entity_cleanup(&subdev->entity);
+		return dev_err_probe(vip->dev, err,
+				     "failed to initialize subdev state\n");
+	}
+
 	err = v4l2_async_register_subdev(subdev);
 	if (err) {
 		dev_err_probe(vip->dev, err, "failed to register subdev\n");
@@ -210,6 +312,7 @@ static int tegra_vip_exit(struct host1x_client *client)
 	struct v4l2_subdev *subdev = &vip->chan.subdev;
 
 	v4l2_async_unregister_subdev(subdev);
+	v4l2_subdev_cleanup(subdev);
 	media_entity_cleanup(&subdev->entity);
 	of_node_put(vip->chan.of_node);
 
-- 
2.53.0

