Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975671;
	b=DhFt4UssJe5KS4uTob03a/A+VXk264qmOg5390MLZ0YrdALeKeoC6g3PP4lhVfUe3VRP
	 bVLCV4vco7hx9S+KBr34EAFcELWv8735shOYCg+uzdbB/PPC2vmVJy/MT09OLbAE9jbiR
	 XExmIZXxwkBci7pyWIej22501OUko0/lwdpSevu+ASad9Bk9JEixLPQdOfMCHjamTxfbv
	 3dsuaOxfbM+gNBMbi9ZZejODPWk+1ohtw1UL/CZCtHFdUCfFP2CxAnNdugeh6D893MNmi
	 Z8UAt5udCdXPHMYqwxA7ECSnvAwpc3qE9IK+IwO+b1pr7tV2ilHrw5tA/N2v9nAFG5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
	b=vjV2scGyB1CGLte/b/k3AZuetSPEwxvUskTC2yCBMDMYlrYetnLIZRs6qoiuZehJm2sa
	 ljTKy6wj1AL8Ub7A6L1PjIFoufFWjBZII0cE0YF1b3Yo9MLrAbrGZh/nkK3lkuEwrNaiu
	 qH7g/BZk/DFN8LMD+PjQ9rDUlTwWtikwEHq+yP75y6vhXtjtwZTMMiu47G+MXcnXplwfA
	 S09cUo+MMxkT6KNPcwecL3K2tvK75FGf7wFg4++DS31WQ1Gv6h7WfjkRnRuiZ5P7mBIru
	 c92NtjCvIDSCokpjkcSM45UAu46AeAa4cE/P+DGn/+IzkQByx/tWPzFip7MqH6Mkn6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZnnVyFg;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8DF606A68D
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 18:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F8DF606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZnnVyFg
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d5b2db4bbso1714198566b.0
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 10:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975670; x=1796580470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=vZnnVyFgptpu+Q4QIlYLWMU3I5IbjjRXzJoPCTwvBXnNhjvcg8i/eoe2qvTWsH41px
         is6Ec43tcVE2XbeXeeXC6caHxZSMvOOOm0zNn13UOSrj9s8eSAHYtypYhum9NLMqa6Ij
         1BhOhO9rl94ZhI87/wCxPmswR2o69Ek5YhppA6QzyVDJOgdVegn32ux4SopXEOgMaQmP
         5vrBA/ZyfwNkoXQwPQsfLy7KaD9pki6Tkhayly2sFkN+r02FJc4cON5gVhtAj7eIEzb0
         klNylFaxYHhed4mmBIlYJv1lTrbytC4P/zHfV42kW20BiNMNn071gd4YxbXD1J0MGQjQ
         m/mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975670; x=1796580470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=iDKbzt3X8zDoseWT8h7cl+Fpymg1VQ2ffhMSCpD/ENPWuKjZCmgRXpqgX4O4mJZTGJ
         W6fwifj8p3tb5mDvCCVQsJ8nliSEd9uy1lqpZrjmOQQ/hwQGsyPyZKx4dVznDpfsp0MN
         Lp0My5AFV4OydD2DYtA7hJPSx3PIPcncb1KW1eeKfp0DmYEZfxD9yMxybJu4oEQZaEEL
         JcfP29eja5bHwingCJ9TjkDPpDIRgmCc0Wcd+r82Om1s1LvsnagR1R4XZ/+v7ZluWcgJ
         ouGvSM5q/BW7XPOiApuFRAhIov/vrYZPa4n1EDSWbjafUFyYnScb5sUO96RmRxCPIvXp
         VAIw==
X-Forwarded-Encrypted: i=1; AL+hErEXZ+cZ6q5jLBAgoohtDo8KntIQGYhUGZ9I6mw4Yc2DklnUy6aRlFuPZmDZi0UrOHvybJ9MoLT+U67xTg==@vger.kernel.org
X-Gm-Message-State: APuU4Z86vzGvBdu2IYRFLRRHrFNX9uJwL/WWTdvmD9OG/wa6qm93Y/Tc
	UtEuJi5WISBypeHPG8nDZrGc5coB147r8mhkjZxiF6Msc1dhop/0DTAp
X-Gm-Gg: AZFdTZfbXncz72sbDJbXGDzvAYsWv1oM+5NQ4XGDnKojdmk/d5lfA/OPBnc2M8xl7rG
	mDRnZVkRXgynzUyJ9WWQFuikAgs7BXZRdaBW33k163ymq4Z/SJb8psGg2yf4cWbFLrWeqd9Av9G
	IXYMHmU4XnUChhdRo9UyXiklAoPiNvy5uxBMQvlsB2nRMqVwhShbu7PESlspbafdoLtsI8wIVc9
	T/iVSIeeLYgh+tFOGiKtJnymsWlHQzZGiBCNOJiopXBjud6PA0Xx2AoBw7/2hzhveRJEiCEPSKf
	5mGk9EAbF+KsQ/8t1NfgQg9d2hgBDa+rn5sGZkWdGy+tKx+ht61UEkxioYpSvYF4KzzrwUFOaJS
	Bi/Qymn21TrG86tuuDPLbmiPNgE/xemTOd+mbhcFdAPKvvcS/fGSr/ZH6jOjw5H7kVzRCTbS1oE
	tKHDJjQzn4Ig3SXngzTJeemDDLpDmsxhME/Gr6Ot1+KiS2voqRQrb44k1HEoe/vzK8kJk8/jBvu
	PJonUy3rID+H8MsRpYks82OVd1jLebCLoAgQa3TddwRgpxzbNdmaJBqRKIGbl3xVjR9kHZcppbu
	VKKguZTdHTtL+hRCism61cHQiROhhe8FrBDpa9SSSQutpEjDEx6bUYR+MvAlRjEnqY76It/0WaQ
	d9UgOqyjDE5k=
X-Received: by 2002:a17:907:1c93:b0:c51:9d9c:c720 with SMTP id a640c23a62f3a-c519d9cc960mr1356112266b.13.1795975669734;
        Sun, 29 Nov 2026 10:07:49 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:49 -0800 (PST)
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
Subject: [PATCH v2 06/15] media: tegra-video: Expose SoC stepwise frame size limits
Date: Sun, 29 Nov 2026 20:07:13 +0200
Message-ID: <20261129180722.142186-7-clamor95@gmail.com>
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

Add a const struct v4l2_frmsize_stepwise *framesize field to
struct tegra_vi_soc to define Tegra20 and Tegra210 frame size limits. This
will be needed for CSI/VIP and VI frame-related operations.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/media/platform/nvidia/tegra-video/tegra20.c  | 10 ++++++++++
 drivers/media/platform/nvidia/tegra-video/tegra210.c | 10 ++++++++++
 drivers/media/platform/nvidia/tegra-video/vi.h       |  2 ++
 3 files changed, 22 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/tegra20.c b/drivers/media/platform/nvidia/tegra-video/tegra20.c
index cdadff98eae75..e2f808a0e51b2 100644
--- a/drivers/media/platform/nvidia/tegra-video/tegra20.c
+++ b/drivers/media/platform/nvidia/tegra-video/tegra20.c
@@ -809,6 +809,15 @@ static const struct tegra_vi_ops tegra20_vi_ops = {
 	.vi_stop_streaming = tegra20_vi_stop_streaming,
 };
 
+static const struct v4l2_frmsize_stepwise tegra20_video_framesize = {
+	.min_width = TEGRA20_MIN_WIDTH,
+	.max_width = TEGRA20_MAX_WIDTH,
+	.step_width = 2,
+	.min_height = TEGRA20_MIN_HEIGHT,
+	.max_height = TEGRA20_MAX_HEIGHT,
+	.step_height = 2,
+};
+
 #define TEGRA20_VIDEO_FMT(DATA_TYPE, BIT_WIDTH, MBUS_CODE, BPP, FOURCC)	\
 {									\
 	.img_dt		= TEGRA_IMAGE_DT_##DATA_TYPE,			\
@@ -850,6 +859,7 @@ const struct tegra_vi_soc tegra20_vi_soc = {
 	.nformats = ARRAY_SIZE(tegra20_video_formats),
 	.default_video_format = &tegra20_video_formats[0],
 	.ops = &tegra20_vi_ops,
+	.framesize = &tegra20_video_framesize,
 	.hw_revision = 1,
 	.vi_max_channels = 2, /* TEGRA_VI_OUT_1 and TEGRA_VI_OUT_2 */
 	.vi_max_clk_hz = 450000000,
diff --git a/drivers/media/platform/nvidia/tegra-video/tegra210.c b/drivers/media/platform/nvidia/tegra-video/tegra210.c
index 82d054c9c34c5..6501229bb74bc 100644
--- a/drivers/media/platform/nvidia/tegra-video/tegra210.c
+++ b/drivers/media/platform/nvidia/tegra-video/tegra210.c
@@ -705,6 +705,15 @@ static void tegra210_vi_stop_streaming(struct vb2_queue *vq)
 	video_device_pipeline_stop(&chan->video);
 }
 
+static const struct v4l2_frmsize_stepwise tegra210_video_framesize = {
+	.min_width = TEGRA210_MIN_WIDTH,
+	.max_width = TEGRA210_MAX_WIDTH,
+	.step_width = 2,
+	.min_height = TEGRA210_MIN_HEIGHT,
+	.max_height = TEGRA210_MAX_HEIGHT,
+	.step_height = 2,
+};
+
 /*
  * Tegra210 VI Pixel memory format enum.
  * These format enum value gets programmed into corresponding Tegra VI
@@ -815,6 +824,7 @@ const struct tegra_vi_soc tegra210_vi_soc = {
 	.video_formats = tegra210_video_formats,
 	.nformats = ARRAY_SIZE(tegra210_video_formats),
 	.ops = &tegra210_vi_ops,
+	.framesize = &tegra210_video_framesize,
 	.hw_revision = 3,
 	.vi_max_channels = 6,
 #if IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG)
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.h b/drivers/media/platform/nvidia/tegra-video/vi.h
index 46328e488aa38..8788a88b9528f 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.h
+++ b/drivers/media/platform/nvidia/tegra-video/vi.h
@@ -71,6 +71,7 @@ struct tegra_vi_ops {
  * @nformats: total video formats
  * @default_video_format: default video format (pointer to a @video_formats item)
  * @ops: vi operations
+ * @framesize: frame size limitations
  * @hw_revision: VI hw_revision
  * @vi_max_channels: supported max streaming channels
  * @vi_max_clk_hz: VI clock max frequency
@@ -81,6 +82,7 @@ struct tegra_vi_soc {
 	const unsigned int nformats;
 	const struct tegra_video_format *default_video_format;
 	const struct tegra_vi_ops *ops;
+	const struct v4l2_frmsize_stepwise *framesize;
 	u32 hw_revision;
 	unsigned int vi_max_channels;
 	unsigned int vi_max_clk_hz;
-- 
2.53.0

