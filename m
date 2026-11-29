Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975683;
	b=IWmj7JdapcBpbeSX1BOPnF9S+/HKzJPEEDUc7pBEodMIxNgm9DjolB+mKivfccQrJwM9
	 nti0xZzRTykzxzuNe2OJZdAnmQcuidkTGoSELW7K+Lheu9FFDENZphuLrOCQk6HlVUTuM
	 xbLWXXbwm1RFThAOF1m329cIw1GJYLGHEhQ9jdTBfqCle+UWzE/Hb63K1Ds6ciTCX/3ae
	 05E8e230k6+pIpXUFeNai2FxIjUrumDl6SVXgxlccSA5H8Z6JFuw1u3JgdtZWYljY/ekL
	 mXeaIGo3NOX6hhELbPIWk8jtACPAMoXtdFlgcXcktL3clps13AXxkh8xqLpaYvzWV8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KUi2SNKuY9YIwqmz7RGtATyJsC+E63Mn6sbHjMJHH0Y=;
	b=gCNDJTu7mY5H0kLfjmavmA7O0RbFboUUnys6SEvBzMc0bhY0INKdv+kYtWD2irPPzqJ8
	 98PS5h8SYwu1JByKO7RGzKOezXROr5ZFeMfEvIahbuWI5NYVOmuI9if/i2a2DCq10jkuV
	 KkxHcMIWdsCqUBCECo26BqzSWPyjPYbrDqueq8vDmPL40a1NgECBwsri/vTPQDjvFr/+4
	 rNJlLcvnT7Kbnv6mUyBm9OvEGFNsnb8t6w6CeXTFVaF4wsT+aNuVV1nsjaq9emZfGX4DT
	 RbxzilQoDIO7PORE6TMZCv3A6hJwtL/GWjFnbXPtXHam5mORfgMAIyUEjUQd2fDe5wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mlXPfu0V;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18802606A333
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 18:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18802606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mlXPfu0V
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c50aaad19fbso1034474666b.0
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 10:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975681; x=1796580481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KUi2SNKuY9YIwqmz7RGtATyJsC+E63Mn6sbHjMJHH0Y=;
        b=mlXPfu0VJ90rH4tXSfsfeMW+qQV6RnWO658UANB8+kZlBX4myuBwetEkhqSHQmQUMk
         8EGhYHVOb8kAFTKw+hX84gSoI27jtfUVDXUHkAX7/NC0zyS6bP2NPAEgYHSlgitlq/rf
         yU1Ro0X1UF3DilsXnLDr3dwP0p8G0z/plCEt1H6YBa0dxFvUKKcv+7lYqLpGGwlavMBo
         jH0CW8UgW+JmDgwJURiyJv8rajIEHk5rrWjAe+dpi5e4fGp01Nu0GuN+bXIk+vU6quiR
         dJrJaFvbN3Ux8sULf+yi6u4ZGfC8o5a5mudYIwne6F7rcWLP5fz+R+PwR2emJ2Lri5MQ
         k8Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975681; x=1796580481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KUi2SNKuY9YIwqmz7RGtATyJsC+E63Mn6sbHjMJHH0Y=;
        b=izOgBj8+y0UEsGW8hUWRj2R/j05iFc+NM/zVA7oONL9OXeITHm6gy3pUWEngyFut26
         79KNvUn/VQTgYrO3ol7LnKwyOPE1nC9cvn+DrYbNaa9VZxJzYjQu/R+nxa88sLnPWYIK
         FJQAn+pUAELo4MOoLEiRNe9SekbhzTHmQeJTa9pTBKhrfrWQQ1ZZ+HeCWnwdbIfSGrxl
         R8ADGPrm6Ww5e4HQVBczF5M9W5NfpbnzJvt7PCtxZcEabZWQdM/wVb/w12TMLjLB/UZB
         vsf4DxgiD1BXmr2xt75wwct9bgaoYaRbwKoBPQ5P86jVkOirEJ1nQiSVQ0U/9MPIb7/7
         zROA==
X-Forwarded-Encrypted: i=1; AL+hErGlGZue6l9qHOOr5jG0Fu3sau/zYCdMg/BiThNcPFiCc88HrA/6dlXJ7ct9HNsj8lRu8jyWTp3kh4YUFQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Po3qvockvVf/fRJCnQii/FGx9Ej3n0TApUmRsTea3PZ9MuoS5
	2gSIf8AcDrlccEo80AZetEVbaV8W/qCED8hBFhSTd2ey2y3gzJ7YhQ9g
X-Gm-Gg: AZFdTZc2fF9Wt5De4oL4BuIlSVKHkrBjUaCfECEHByejjrBJoqlShX0o4jEcwpLmmDS
	7izKHzhOtulLJaLNEvdhbjKFukK5UnoyeE2QgG5l7Q3JDOPBc565sqZlONm5z33QrlWly5ZcPVi
	cFA7sM4htgrrpnMigjLEEEjCnXyicnwvNrdthiv+U2T/Pw9LNOL2TgT0U003OgytavF+XASnJmT
	RKzyRS54oKDcKdQpXGdf+nwvRifZD4kpFh1ho5YLsVDPd+SrYJCtNOuOSI+62hocQxOy0E3aF1C
	u3ZuofBkk8iDMI14vYorXu3Y164P+vE4beZbuOdeuZZs3c9Z44r2kuLi1bmyR68duECqZ11qWFG
	hGjHW/UlJnttZ08CLsoF0HJ1piOO2Nk9tO0a0fLPfsKIYMBeqp6AX6cO6KEERTAqfQZT5NYBAPK
	2aVwlEcT2EtSv3CmYZtzJuJTg68gURpDv6m4WmeUOdMM+2gvkvEuu+eXHNS7t0Ah/TSkpwfBQO8
	qGTlnukt6TQd8WCBSUaxP2UI/2BkmmyrbfVOXJsfVOtydC7gIgLC2eT14d+8GkkhdWyljQDc83A
	vdzVxwhHLxddTJ5G9ONhPj+udHIeH0ssduS+pDQ588r2R+fcHKOjkdYkX8MSHkZbinyqOR8qZlO
	h2DAW9jwTxg==
X-Received: by 2002:a17:907:da0c:b0:c50:5545:b66f with SMTP id a640c23a62f3a-c513a803353mr2292773566b.23.1795975681418;
        Sun, 29 Nov 2026 10:08:01 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.08.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:08:00 -0800 (PST)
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
Subject: [PATCH v2 13/15] media: tegra-video: csi: Scope pad and state ops to TPG mode
Date: Sun, 29 Nov 2026 20:07:20 +0200
Message-ID: <20261129180722.142186-14-clamor95@gmail.com>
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

Rename the CSI pad, state, and frame-interval callbacks to
tegra_csi_tpg_*(), remove per-function CONFIG_VIDEO_TEGRA_TPG checks, and
only attach pad ops, internal ops, and TPG blank-interval setup when
CONFIG_VIDEO_TEGRA_TPG is enabled.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/csi.c   | 122 ++++++++----------
 1 file changed, 56 insertions(+), 66 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index 30c547d57c479..81fb1e3ce5396 100644
--- a/drivers/media/platform/nvidia/tegra-video/csi.c
+++ b/drivers/media/platform/nvidia/tegra-video/csi.c
@@ -21,6 +21,10 @@
 
 #define MHZ			1000000
 
+/*
+ * Test pattern generator configuration
+ */
+
 /*
  * CSI is a separate subdevice which has 6 source pads to generate
  * test pattern. CSI subdevice pad ops are used only for TPG and
@@ -52,13 +56,10 @@ static const struct v4l2_frmsize_discrete tegra_csi_tpg_sizes[] = {
 /*
  * V4L2 Subdevice Pad Operations
  */
-static int csi_enum_bus_code(struct v4l2_subdev *subdev,
-			     struct v4l2_subdev_state *sd_state,
-			     struct v4l2_subdev_mbus_code_enum *code)
+static int tegra_csi_tpg_enum_bus_code(struct v4l2_subdev *subdev,
+				       struct v4l2_subdev_state *sd_state,
+				       struct v4l2_subdev_mbus_code_enum *code)
 {
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	if (code->index >= ARRAY_SIZE(tegra_csi_tpg_fmts))
 		return -EINVAL;
 
@@ -67,15 +68,12 @@ static int csi_enum_bus_code(struct v4l2_subdev *subdev,
 	return 0;
 }
 
-static int csi_get_format(struct v4l2_subdev *subdev,
-			  struct v4l2_subdev_state *sd_state,
-			  struct v4l2_subdev_format *fmt)
+static int tegra_csi_tpg_get_format(struct v4l2_subdev *subdev,
+				    struct v4l2_subdev_state *sd_state,
+				    struct v4l2_subdev_format *fmt)
 {
 	struct tegra_csi_channel *csi_chan = to_csi_chan(subdev);
 
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	fmt->format = csi_chan->format;
 
 	return 0;
@@ -114,15 +112,12 @@ static void csi_chan_update_blank_intervals(struct tegra_csi_channel *csi_chan,
 	}
 }
 
-static int csi_enum_framesizes(struct v4l2_subdev *subdev,
-			       struct v4l2_subdev_state *sd_state,
-			       struct v4l2_subdev_frame_size_enum *fse)
+static int tegra_csi_tpg_enum_framesizes(struct v4l2_subdev *subdev,
+					 struct v4l2_subdev_state *sd_state,
+					 struct v4l2_subdev_frame_size_enum *fse)
 {
 	unsigned int i;
 
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	if (fse->index >= ARRAY_SIZE(tegra_csi_tpg_sizes))
 		return -EINVAL;
 
@@ -141,18 +136,15 @@ static int csi_enum_framesizes(struct v4l2_subdev *subdev,
 	return 0;
 }
 
-static int csi_enum_frameintervals(struct v4l2_subdev *subdev,
-				   struct v4l2_subdev_state *sd_state,
-				   struct v4l2_subdev_frame_interval_enum *fie)
+static int tegra_csi_tpg_enum_frameintervals(struct v4l2_subdev *subdev,
+					     struct v4l2_subdev_state *sd_state,
+					     struct v4l2_subdev_frame_interval_enum *fie)
 {
 	struct tegra_csi_channel *csi_chan = to_csi_chan(subdev);
 	struct tegra_csi *csi = csi_chan->csi;
 	const struct tpg_framerate *frmrate = csi->soc->tpg_frmrate_table;
 	int index;
 
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	/* one framerate per format and resolution */
 	if (fie->index > 0)
 		return -EINVAL;
@@ -168,10 +160,10 @@ static int csi_enum_frameintervals(struct v4l2_subdev *subdev,
 	return 0;
 }
 
-static int csi_set_format(struct v4l2_subdev *subdev,
-			  const struct v4l2_subdev_client_info *ci,
-			  struct v4l2_subdev_state *sd_state,
-			  struct v4l2_subdev_format *fmt)
+static int tegra_csi_tpg_set_format(struct v4l2_subdev *subdev,
+				    const struct v4l2_subdev_client_info *ci,
+				    struct v4l2_subdev_state *sd_state,
+				    struct v4l2_subdev_format *fmt)
 {
 	struct tegra_csi_channel *csi_chan = to_csi_chan(subdev);
 	struct v4l2_mbus_framefmt *format = &fmt->format;
@@ -181,9 +173,6 @@ static int csi_set_format(struct v4l2_subdev *subdev,
 	struct v4l2_fract *interval;
 	int index;
 
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	sizes = v4l2_find_nearest_size(tegra_csi_tpg_sizes,
 				       ARRAY_SIZE(tegra_csi_tpg_sizes),
 				       width, height,
@@ -225,13 +214,10 @@ static int csi_set_format(struct v4l2_subdev *subdev,
 /*
  * V4L2 Subdevice Video Operations
  */
-static int tegra_csi_get_frame_interval(struct v4l2_subdev *subdev,
-					struct v4l2_subdev_state *sd_state,
-					struct v4l2_subdev_frame_interval *vfi)
+static int tegra_csi_tpg_get_frame_interval(struct v4l2_subdev *subdev,
+					    struct v4l2_subdev_state *sd_state,
+					    struct v4l2_subdev_frame_interval *vfi)
 {
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	if (vfi->pad >= subdev->entity.num_pads)
 		return -EINVAL;
 
@@ -240,13 +226,10 @@ static int tegra_csi_get_frame_interval(struct v4l2_subdev *subdev,
 	return 0;
 }
 
-static int tegra_csi_set_frame_interval(struct v4l2_subdev *subdev,
-					struct v4l2_subdev_state *sd_state,
-					struct v4l2_subdev_frame_interval *vfi)
+static int tegra_csi_tpg_set_frame_interval(struct v4l2_subdev *subdev,
+					    struct v4l2_subdev_state *sd_state,
+					    struct v4l2_subdev_frame_interval *vfi)
 {
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	if (vfi->pad >= subdev->entity.num_pads)
 		return -EINVAL;
 
@@ -255,8 +238,8 @@ static int tegra_csi_set_frame_interval(struct v4l2_subdev *subdev,
 	return 0;
 }
 
-static int csi_init_state(struct v4l2_subdev *sd,
-			  struct v4l2_subdev_state *state)
+static int tegra_csi_tpg_init_state(struct v4l2_subdev *sd,
+				    struct v4l2_subdev_state *state)
 {
 	struct tegra_csi_channel *csi_chan = to_csi_chan(sd);
 	const struct tpg_framerate *frmrate;
@@ -491,23 +474,27 @@ static const struct v4l2_subdev_video_ops tegra_csi_video_ops = {
 	.s_stream = tegra_csi_s_stream,
 };
 
-static const struct v4l2_subdev_pad_ops tegra_csi_pad_ops = {
-	.enum_mbus_code		= csi_enum_bus_code,
-	.enum_frame_size	= csi_enum_framesizes,
-	.enum_frame_interval	= csi_enum_frameintervals,
-	.get_fmt		= csi_get_format,
-	.set_fmt		= csi_set_format,
-	.get_frame_interval	= tegra_csi_get_frame_interval,
-	.set_frame_interval	= tegra_csi_set_frame_interval,
+static const struct v4l2_subdev_pad_ops tegra_csi_tpg_pad_ops = {
+	.enum_mbus_code = tegra_csi_tpg_enum_bus_code,
+	.enum_frame_size = tegra_csi_tpg_enum_framesizes,
+	.enum_frame_interval = tegra_csi_tpg_enum_frameintervals,
+	.get_fmt = tegra_csi_tpg_get_format,
+	.set_fmt = tegra_csi_tpg_set_format,
+	.get_frame_interval = tegra_csi_tpg_get_frame_interval,
+	.set_frame_interval = tegra_csi_tpg_set_frame_interval,
+};
+
+static const struct v4l2_subdev_ops tegra_csi_tpg_ops = {
+	.video = &tegra_csi_video_ops,
+	.pad = &tegra_csi_tpg_pad_ops,
 };
 
 static const struct v4l2_subdev_ops tegra_csi_ops = {
-	.video  = &tegra_csi_video_ops,
-	.pad    = &tegra_csi_pad_ops,
+	.video = &tegra_csi_video_ops,
 };
 
-static const struct v4l2_subdev_internal_ops tegra_csi_internal_ops = {
-	.init_state = csi_init_state,
+static const struct v4l2_subdev_internal_ops tegra_csi_tpg_internal_ops = {
+	.init_state = tegra_csi_tpg_init_state,
 };
 
 struct v4l2_subdev *tegra_channel_get_remote_csi_subdev(struct tegra_vi_channel *chan)
@@ -523,7 +510,8 @@ struct v4l2_subdev *tegra_channel_get_remote_csi_subdev(struct tegra_vi_channel
 	if (!subdev)
 		return NULL;
 
-	return subdev->ops == &tegra_csi_ops ? subdev : NULL;
+	return (subdev->ops == &tegra_csi_ops ||
+		subdev->ops == &tegra_csi_tpg_ops) ? subdev : NULL;
 }
 
 static int tegra_csi_channel_alloc(struct tegra_csi *csi,
@@ -678,20 +666,23 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 	chan->format.colorspace = V4L2_COLORSPACE_SRGB;
 	chan->format.width = TEGRA_DEF_WIDTH;
 	chan->format.height = TEGRA_DEF_HEIGHT;
-	csi_chan_update_blank_intervals(chan, chan->format.code,
-					chan->format.width,
-					chan->format.height);
+
 	/* initialize V4L2 subdevice and media entity */
 	subdev = &chan->subdev;
-	v4l2_subdev_init(subdev, &tegra_csi_ops);
-	subdev->dev = csi->dev;
-	if (IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
+	if (IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))	{
+		v4l2_subdev_init(subdev, &tegra_csi_tpg_ops);
+		csi_chan_update_blank_intervals(chan, chan->format.code,
+						chan->format.width,
+						chan->format.height);
+		subdev->internal_ops = &tegra_csi_tpg_internal_ops;
 		snprintf(subdev->name, sizeof(subdev->name), "%s-%d", "tpg",
 			 chan->csi_port_nums[0]);
-	else
+	} else {
 		snprintf(subdev->name, sizeof(subdev->name), "%s",
 			 kbasename(chan->of_node->full_name));
+	}
 
+	subdev->dev = csi->dev;
 	v4l2_set_subdevdata(subdev, chan);
 	subdev->fwnode = of_fwnode_handle(chan->of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
@@ -707,7 +698,6 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 		return ret;
 	}
 
-	subdev->internal_ops = &tegra_csi_internal_ops;
 	ret = v4l2_subdev_init_finalize(subdev);
 	if (ret < 0) {
 		dev_err(csi->dev,
-- 
2.53.0

