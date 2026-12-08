Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756838;
	b=c6hY2MK51fpv9LRhtzi7wh0i4/qrX8Ki9Qv5eoSgogFMigZxwwogfrhwumI8SdeqoiZx
	 EwbS92MgTIOX9VXXPAH6tIYeOvu7/mfrIRke75al+GpFxP2Ye8ECofLZT1tSiFBj+kXRe
	 fRYnX+ccASIo33yHCmskWFlElOg6YyaKk+BWRrq7lu342s1+6QWhZf9mTnXp6xIJrIZ88
	 nBVssfhyL0C1nUpiFLFxJ9riEQgeZOnmSfEeMnzAf5ry0oyCp6xkRaIVFUwvrpwdDFS1y
	 JSU+RwwVLN3HcdBURyfJMjTC2bXFsOl0s304VFwxJAEr4XHwUrPYMbuxQaCEqd1FDVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
	b=pZ0QIPBIyHT1mlFnuWA8qTaq4GLsNG0dr/Lp2nvrhdIt/LG+9pjpeLWnrYs5AGp+M3OG
	 +FIxpT19Cq2mssZydDjmNc7MmCC98FtGSfkHIH+9E2Vt2kq4317Xd47KMwpRL85FGDP2R
	 8NnG1q1IG5e+9CxRy1km3fxmQfaWOIOW7YSISOjs5kxgzlIJzXmx5kU7rFDTlDK5nc+UD
	 1W63ada+Y8B7WfJud3uD2kkjwAUgASKCVMS+JpMgO9tlpUSj5RG5WpYt0ldbDNkyNByAe
	 N+QGBRNPqREqgvkdkHoeJWsRHXT8nufyvyt54/CBMOEu2FAxfUoJeS4vTse2ZxGCytg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXLDVbaT;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE92606B4EB
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE92606B4EB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXLDVbaT
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a574bffso7561266b.3
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756837; x=1797361637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=nXLDVbaT9/MzrUoypHJUnf4cqKNvc4dqh6iaaiB2a7d611/YnNZWe+ls58PUxAv6cM
         LG/DpgdUL9clX/TJ3WqghEcfbomy/N/GLsnOHEuPSQwCEDhtJjHMIWDBQKaiRBwDe+SG
         3Okt8SSqG9j6m639MjwUPsjhTu9UAqsszQoAZGTp3kS2akz37iJQLdGxs4wYoIMppw0g
         WHZY1x1l4N9szXOhp5d+HDDqCSjUpZIc2OZTmUi/SK0dQjYpQOpeouMi+xCrdYrcmEJV
         L6L4eGM+IGboCesRq68nraTd1MeSXuh9O1Mu/Kv7I+6xGa/kHETSCfaJ3xDb7F/p6Csv
         ggZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756837; x=1797361637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=efztjDJMY9h0k7oC3VWhvuZZWQU7MEciKQkbHUDkQrwSeEHGBIPR532XJe9ne/Hhl2
         pJAIPW4tlG7rixOdxhOCfFqmD/0jOh53r/3zaMOsaHGyEVx7FcpBTLJH1vkVpzjtetv2
         Z/hlp6FXU/NXeVT4j9oz3sGwjuP4+bsPibME9LBW7PWoJxn0eTOAvg4EV72sxd0AT2To
         NxV/wuNIg62C1tb7qTzYau6DhAGM3yh5srZvYM/709Hq9E1iyn2uR+5r2F6M/YvY/WdO
         /K6tcsY/aVFQfjcpjxQc6F8JNrwXjmXXGNuxwCMJLDDqJ9WhWjtcNnv6rIsoymAEDj++
         mbgw==
X-Forwarded-Encrypted: i=1; AL+hErFoYs/fp24lrSqE2pUMYjRZxEOl3cR8vxqrNe4ZJFcvmO0PLxv6NQGaUZ3SPYNGbB4QtYAV+3m2yL90zg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+3t6kA/hAETrDn67WHZ0hib/JdtSAsSWDm5bme9ASPVflKx3yn
	CLjWEIofxDaNaKtGYtR0qocR9+uuUguxQ0OHC/cvNZX4/oYYZ7qtjF8R
X-Gm-Gg: AZFdTZePdujo+t4Hpgu9K2gJxaBlaV7eE82Pe//i7WVZ/6bv2U0dy68rVM/noqaptTb
	5EKGiDxCNmu9HKQCARjEvqYC/j7C7uufShqugPHx7wle0aO0neMOzHQbc7mWfg0++G/GW1LOXSa
	+LqmFeZ/vsgYsfSh8ndRhyg2FpH8Qs1nXwjYxmCubjjv0pktGnntDskRJgRQa39aRuwkLjLOxpg
	/rocPXtCogjAVDzQ03/Jxlz80OutvNnnw1AeGokwrrzdcOo03p1lMOluUtl53R8SlfbhWL8IiQy
	lY6vrT/hIs1vpyzKy86Gc7GW+1fcLKr5g9XczW5f38W2L4LKPRN/uU1J3pxpvIuiLAYcJlrTyJl
	JwWRvwWED1TiuKFeWj+ojicl7jHCmj4dx8eb6Z8C9BHW+BDUd0qxwSZHbDZxOqelB/0u4cp1vJk
	Me268AB3m1G61IFLqwSmcjzx1zPZfQeqn58YhhF/XohWXt5i5m3woY49wP2LEbLRQ6jzCLsFZs9
	N8kRrBZoGmIpiK5OLdAtHk3EnTi7pXQ7QF4WHSu8BAJ8HBw28K+io1s5ej04wVNc0Gfa6l4N+Qp
	A3a9kcvrwJ1olGK5O+epebTkMG2et/8V7KO9FauPlaoyK3NsD41cdbIv/4vOGW6eZ0+zZ+OLc+v
	WfGBFjztRQA==
X-Received: by 2002:a17:907:96a1:b0:c55:8c17:3784 with SMTP id a640c23a62f3a-c55961d3cb5mr37957166b.4.1796756836949;
        Tue, 08 Dec 2026 11:07:16 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:16 -0800 (PST)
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
Subject: [PATCH v3 06/16] media: tegra-video: Expose SoC stepwise frame size limits
Date: Tue,  8 Dec 2026 21:06:35 +0200
Message-ID: <20261208190645.69219-7-clamor95@gmail.com>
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

