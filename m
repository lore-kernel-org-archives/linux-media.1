Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733691;
	b=MqFPdzYAxLJ+OXo16nA9XU8/A7z3tQX2B0xDDbHM1GTgTCjstW1/2f/+EyeZfO7DEPiD
	 KjrvhmsKXwGZvFZ4xbw1mepA1wSsQq0cGqcH8qetG7KQNzCAtSwpV+kDTzLEcexxZOxD4
	 uQspnf8qwFPdCEmrGx6zX4VBOsCc4GaIHW89CZMwrZpsu8ZW0DgoomUEyzGfUg/UJw4SE
	 SVUvIeR+vzKjQ5EFP6quEl+hcgcP0LbmqLa6nxlNBQl5yiWRBvqIZn7V/tmspXvK9l7yv
	 oa2apKGchiaOXgD12hNYgeAWd/SeyED+jyq7ZwejS4fGAZXm28EU5mgZ7mhtF5reJ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:To:Cc:X-Mailer;
	bh=YhOh8uwTeIvmhnwb/txhDmRglELTGdUkqtgcq+kj/NQ=;
	b=LglOOVXn4OZrnk5NVAwgyF4zWU1u2WjmwPeit16+TqJaC+8/ykgp3nFQqTM2ELdPIB/x
	 fxxEYa22X1g77DljHWq2/+fsdBrsEn2rZX7scCsbDIag5IVCe+GS4p2/EiZWmPTW2Db+6
	 bX6UdEA8VrVtJdr3dd/pefPirGu53xb/l7dRge5DA8xABzHK/MgmVVLNoHmEEOVTaE2ES
	 hZMNY2XHjDQ8ib9iam+D276E5RotKyqPG7L5z3R84efhQC6H2OiW8ZVwgjvEadIrlIb3z
	 IQp4qb30wGh6HgsTxvJeHl9vx17EAqzw78Q6/RoO2xOeF4WQ2BWIYrRozxrwfJZ5PEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOsv4hzP;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A61606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 12:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOsv4hzP
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7311981c88.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 04:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733690; x=1797338490; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YhOh8uwTeIvmhnwb/txhDmRglELTGdUkqtgcq+kj/NQ=;
        b=xOsv4hzPXnrmOYvZUUvL4S3IblVIV38cWsCWLtsMSULF0E/T+8idcWwcp+Kqfpbowq
         Ev7YRalrs1du0BfGtwKVchSSnWqSv/PXuvnjoP9LYn9qoDXVFN67OQwIMqCbj4aXapBL
         DnR4Awhe9jLiAgIuQ1M2fvnPVuNDyvxsmkboOLjVY0438qO+uGhJRxNEwcoBj4sQk6WR
         de8k4LncD8KLiQOGUoQU6UnmTjncCJftX6joImC/O/dQyVuVFLvJ8M+/k62F+JrH/nMR
         T1QjrQbl7twmvB3bVyDFqvJXf82qNQCneYMvvJyL6qPnLTn3JQOPWpUvnB2HR4rmuNiR
         r/GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733690; x=1797338490;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YhOh8uwTeIvmhnwb/txhDmRglELTGdUkqtgcq+kj/NQ=;
        b=kPv4h+Ptc3g0/Kyf5KTQSbi+NDkTkXX92OJSWsh22NrxjACVlW0ywT1Rmzr1vhmyqU
         kJ3pCdrBN2vvbZJ2XpR4AeK+9czibV0udshCZI603rI7EOsOHzwmO1AKTFH+g+wbNnc3
         P4I2TzjxRpKpW3naw8DyAujvHnsylg/20FthNvmjG/NwTkXpzHlynGqydxmTszXW42oR
         fu8yjROajRHHSyDC7fB+dIZQ62kjlEPFynaxSNZeUUTc8QWMOEelGyUFAh/IR8pZauwf
         dbfZdhxJmPEJ7hgcYgFnYyau5hPEamQZNgFc1k5mbKWNetMePBssOYDdlTT+L9mZ8xS/
         s/Tg==
X-Gm-Message-State: AB4q+uE9Gso00pK/RUtUZYYzMOl9CWtN3zMYAm5Mwlpaz3Jaiyq6KyMt
	buv2wGDHQubjR6ge0lHOr1ch14ZCElzJUWRcbRI+FrU667JDhilIYsKH
X-Gm-Gg: AZFdTZfRRsEZXlj6Jym+0RAa0O9woQwfRTI1yKVyRUBlgZ6KJT1wvb0ed23DX/cEZit
	1o4wzNJNdAb5+uBS3diOoKGsCF/ZtO61RKV+HGPnxNllX1H9+txd4Wbe1e/az+XCJEsygnmvSkA
	swYEgDfpro8RKfLtqc5G1mZfTPLU3dWQZu+/Vts27D/ydVTQMoFGws2Pq0NxD54a7FjQSrWxh5f
	iu4r96ym7/u3L97Lf7fv0veVylamaKLnKwGpyToVLuezIgBbMR1ppFRRKDc68QWwfDsRSlKaEyD
	Ka0VEzO3tDqcGerVafTzRcOjgPbHh1Upm0NmgiFuCCZvpJ78gTwmUYvB+ZRFoKFcxMQyQQ4GxjM
	nNGMGA5SlAMDpWf6PKNlBdIvKf0CDwAWmQBxCv9D/VLoKy6wie0YAjdip/0p41GqOf9wxzk+xqj
	ieSLFItA9l6Fi/QlYivZsNvGf1HYgTT4oKx0PYBHR10PCQz1wn9BBmuEflGD0Q5NBwIbxRKc/Cm
	oZfpfYb8Vyn+oNlOrYFBOnLtlcC9uhRGAuT48VsUHsM8Ne8RPfGVap6J2HK+L66D5EXE3sUmfxp
	zpJEj3vjmIED5igpLlsEthLdrzHyMc9ZjBKy
X-Received: by 2002:a05:693c:2183:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38752186620mr14620817eec.22.1796733690197;
        Tue, 08 Dec 2026 04:41:30 -0800 (PST)
Received: from [127.0.1.1] ([191.22.30.112])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm56595582eec.11.2026.12.08.04.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:41:29 -0800 (PST)
From: Charles Dias <charles.embedded@gmail.com>
Date: Tue, 08 Dec 2026 09:41:05 -0300
Subject: [PATCH] media: stm32: dcmipp: decimate Bayer frames too wide to
 demosaic
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-dcmipp-isp-demosaic-width-v1-1-180b959ff6a2@outlook.com>
X-B4-Tracking: v=1; b=H4sIAOD6F2sC/x3MMQ6DMAxG4asgz7VEAi1tr1IxQOzCPwBRXAES4
 u5EHb/hvYNME9ToXRyUdIVhmTPcraAwdvOgDMkmX/qH82XDEibEyLDIotNiHQJvkN/I4l3f3+v
 X01U15T4m/WL/vz/teV4G1UXaawAAAA==
To: Hugues Fruchet <hugues.fruchet@foss.st.com>, 
 Alain Volmat <alain.volmat@foss.st.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-media@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, 
 Charles Dias <charlesdias.cd@outlook.com>
X-Mailer: b4 0.13.0

From: Charles Dias <charlesdias.cd@outlook.com>

The demosaicing line buffers are 2688 pixels wide (RM0457): the pixels
of a wider raw Bayer line are lost, without any error reported.

Limit the compose rectangle of the ISP sink pad wherever it is set, so
that such a frame is decimated on both axes by at least the smallest
power of 2 that makes it fit, and give the source pads the compose
size. A 3840x2160 frame is then composed to 1920x1080.

Signed-off-by: Charles Dias <charlesdias.cd@outlook.com>
---
I found this problem while working on the Zephyr project, with an
STM32N6570-DK board and an IMX219 camera: at 3280x2464 the right part
of the image was corrupted. The fix is merged in the Zephyr driver:
https://github.com/zephyrproject-rtos/zephyr/pull/126033

The DCMIPP of the STM32MP25 has the same 2688-pixel limit (RM0457,
"Sensors over target resolution"). I reproduced the problem on an
STM32MP257F-DK board with an IMX219 camera using the OpenSTLinux
kernel 6.18.37.

An explicit compose request is limited on both axes too: for a
3840x2160 Bayer frame, a request for 1920x2160 gives 1920x1080. I can
keep the requested height instead if you prefer.

Testing:

- STM32MP257F-DK, IMX219 at 3280x2464, OpenSTLinux kernel 6.18.37 with
  the same change in its copy of the driver: the ISP gives 1640x1232
  and the image is correct over its whole width. A 1920x1080 Bayer
  input and a 3280x2464 RGB565 input keep their size.
- Mainline v7.4-rc6: build-tested only (arm64, arm, W=1).

I used an LLM coding assistant to analyse the driver, to write the
first version of the change on the vendor kernel, and to draft the
changelog and these notes. I reviewed them and ran the tests above.
---
 .../platform/st/stm32/stm32-dcmipp/dcmipp-isp.c    | 44 +++++++++++++++++++---
 1 file changed, 39 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
index 088301c20547..31553d0b3f84 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
@@ -37,6 +37,11 @@
 #define DCMIPP_P1DMCR_TYPE_GBRG		0x2
 #define DCMIPP_P1DMCR_TYPE_BGGR		0x3
 
+/*
+ * The demosaicing line buffers are 2688 pixels wide (RM0457).
+ */
+#define DCMIPP_ISP_DEMOSAIC_MAX_WIDTH	2688
+
 #define ISP_MEDIA_BUS_SINK_FMT_DEFAULT MEDIA_BUS_FMT_RGB565_1X16
 #define ISP_MEDIA_BUS_SRC_FMT_DEFAULT MEDIA_BUS_FMT_RGB888_1X24
 
@@ -73,6 +78,28 @@ static inline unsigned int dcmipp_isp_set_compose(__u32 size, __u32 req)
 	return size;
 }
 
+/*
+ * Limit the compose of a raw Bayer frame so that its lines fit in the
+ * demosaicing line buffers. Both axes are decimated by at least the smallest
+ * power of 2 that makes the width fit, so that the frame keeps its aspect
+ * ratio.
+ */
+static void dcmipp_isp_limit_compose(struct v4l2_rect *compose,
+				     const struct v4l2_rect *crop, u32 code)
+{
+	unsigned int dec = 1;
+
+	if (code < MEDIA_BUS_FMT_SBGGR8_1X8 || code >= MEDIA_BUS_FMT_JPEG_1X8)
+		return;
+
+	/* Maximum decimation factor is 8 */
+	while (crop->width / dec > DCMIPP_ISP_DEMOSAIC_MAX_WIDTH && dec < 8)
+		dec *= 2;
+
+	compose->width = min(compose->width, crop->width / dec);
+	compose->height = min(compose->height, crop->height / dec);
+}
+
 static void dcmipp_isp_adjust_fmt(struct v4l2_mbus_framefmt *fmt, u32 pad)
 {
 	/* Only accept code in the pix map table */
@@ -146,6 +173,8 @@ static int dcmipp_isp_set_fmt(struct v4l2_subdev *sd,
 	if (IS_SINK(fmt->pad)) {
 		struct v4l2_mbus_framefmt *src_fmt =
 			v4l2_subdev_state_get_format(state, 1);
+		struct v4l2_rect *compose =
+			v4l2_subdev_state_get_compose(state, 0);
 		struct v4l2_rect r = {
 			.top = 0,
 			.left = 0,
@@ -155,10 +184,13 @@ static int dcmipp_isp_set_fmt(struct v4l2_subdev *sd,
 
 		/* Adjust SINK pad crop/compose */
 		*v4l2_subdev_state_get_crop(state, 0) = r;
-		*v4l2_subdev_state_get_compose(state, 0) = r;
+		*compose = r;
+		dcmipp_isp_limit_compose(compose, &r, fmt->format.code);
 
-		/* Forward format to SRC pads */
+		/* Forward format to SRC pads, with the compose size */
 		*src_fmt = fmt->format;
+		src_fmt->width = compose->width;
+		src_fmt->height = compose->height;
 		src_fmt->code = dcmipp_pixelpipe_src_format(fmt->format.code);
 		*v4l2_subdev_state_get_format(state, 2) = *src_fmt;
 	} else {
@@ -222,16 +254,17 @@ static int dcmipp_isp_set_selection(struct v4l2_subdev *sd,
 	    v4l2_subdev_is_streaming(sd))
 		return -EBUSY;
 
+	sink_fmt = v4l2_subdev_state_get_format(state, s->pad);
 	crop = v4l2_subdev_state_get_crop(state, s->pad);
 	compose = v4l2_subdev_state_get_compose(state, s->pad);
 
 	switch (s->target) {
 	case V4L2_SEL_TGT_CROP:
-		sink_fmt = v4l2_subdev_state_get_format(state, s->pad);
 		dcmipp_isp_adjust_crop(&s->r, sink_fmt);
 
 		*crop = s->r;
 		*compose = s->r;
+		dcmipp_isp_limit_compose(compose, crop, sink_fmt->code);
 
 		dev_dbg(isp->dev, "s_selection: crop (%d,%d)/%ux%u\n",
 			crop->left, crop->top, crop->width, crop->height);
@@ -245,6 +278,7 @@ static int dcmipp_isp_set_selection(struct v4l2_subdev *sd,
 		if (s->r.height < DCMIPP_FRAME_MIN_HEIGHT)
 			s->r.height = DCMIPP_FRAME_MIN_HEIGHT;
 		s->r.height = dcmipp_isp_set_compose(crop->height, s->r.height);
+		dcmipp_isp_limit_compose(&s->r, crop, sink_fmt->code);
 		*compose = s->r;
 
 		dev_dbg(isp->dev, "s_selection: compose (%d,%d)/%ux%u\n",
@@ -258,8 +292,8 @@ static int dcmipp_isp_set_selection(struct v4l2_subdev *sd,
 	/* Update the source pad size */
 	for (pad = 1; pad < sd->entity.num_pads; pad++) {
 		src_fmt = v4l2_subdev_state_get_format(state, pad);
-		src_fmt->width = s->r.width;
-		src_fmt->height = s->r.height;
+		src_fmt->width = compose->width;
+		src_fmt->height = compose->height;
 	}
 
 	return 0;

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-dcmipp-isp-demosaic-width-d21bb5498134

Best regards,
-- 
Charles Dias <charlesdias.cd@outlook.com>

