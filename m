Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630621;
	b=JDfAfXC7DE/7U9T3ns1Lbu6RThEbwUGtocxTNyR38lMheh2DcQ+Vph3ZWVLSDg0dp6Ky
	 SFrFzbk3uUKI9vYmWI+pUAL7a+/bVlX03nlET560FhCXSe15tMfXOOfG3fzmlindHrYYK
	 M6dQwf3BT4vZ2pejt4xYfwU5HeSJ7AYrJ1Hm6FFWt+/d6SvEvZynNXeJCbXG7ZvrJO2te
	 dcKjJdNJgJW7+AP46J8vo87Ex9su6tozupOYCgbAsiwmTTyi57B3xi7x96jzL2a9byDej
	 k2OfDakrhoatwfc/j7attAl+aC4Z9fPAd0xXkkxmt2EPvq3kXDC3N0lcTrsiG9FJCnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O6tWmOOrN0nYN1P2g041gm63hq/IoHzxzRlmyhmsfio=;
	b=pJbyPquvvmtPubuuhNykdVzln0aro+r/crMJ5JKnLKcix/csuboUYxws1wRedYu4/Hu1
	 l8Iu5ak8cXJMkA2qys40kPv5WqCFTdT9hjJupZ5fwqfkoD5lvs+JQ7rvx65+0GTwWgWmv
	 aRQxbczE2UKT/eLfzeeD9YUjGPyKOXAe5j4WNu/rG3z/N43wAaN+dQW7igSZQumrpLXzq
	 Gy5mPSe8bnXz1EacL5CtGZdvW2a19Mu6qJr7WQSJEuiVIzNRIAIt8umiS5xma5OShum7N
	 B57YgaXCECpOsqvuKSDsrQuoFnmDK/ML+1y7r6AaGk0Jz7TRc5gTousHJ0r4WmWW+CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZfBl0K2;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2DA606A6A8
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A2DA606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZfBl0K2
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f157907a7dso2462258f8f.2
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630619; x=1799235419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O6tWmOOrN0nYN1P2g041gm63hq/IoHzxzRlmyhmsfio=;
        b=fZfBl0K2GC31Fm1SxLZjZEE7ihaQOn2G8yPd7W7URYG9wzfnAfaNiuOpZWxoU7k17f
         zoOpd3mrv3t1FN/udkEJ775XD7liYq9iPBDvcglV0NBcDTuWDMTGFoGdEdaU+nVvgq+y
         NmSE40xt+YEL5bgNX7t9fLlU6Xb3Rb9DL1Cfcq/jSRRyhChfgn99Fc+wOss33v7N4jRC
         WoZgdL1Jfvb0eckkf3bv22YTuyY6c15ysGbsOuqBgErW0BhpDYqgNVAxSThK+YEJcGo4
         MtDzvX/7rjZ0pBumFX/YgaEjVefxk1OzC0i8vwl5NEYeWbYrs4SUzWHgHjFTH5dJikLu
         yWbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630619; x=1799235419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O6tWmOOrN0nYN1P2g041gm63hq/IoHzxzRlmyhmsfio=;
        b=U3UUMnbL0sXqlfvpqS1UN+6ylP+1NrU7dZY6pfMwP6OVUxuyCHRiLaU1UPJHZuRykc
         ULgXmxWLgJBjPYf3WJxvPDjTB82pdyZCpIZ3yp550I0anPRZc+5r2tr80rujZF3qGCjH
         fLN5TbmZIyD0J/jPYVh08a8cx4+6uEZc78R2BtUHJxWv5Uj9a58yV3QE9ME/kso1S4lk
         1WFyTmV4CPLZgx8rKmj6w6Kj+e6UW+2YIhdln9ucf4uXQ78rb3AliUSgRl+zdLlaK6QY
         JsHgxKRpBB2kaSUsHLTNgDI48epcfy4H8P3w6g+BzvLpiUoTbNF4NvykxbiC4g7KITNq
         TTqw==
X-Gm-Message-State: AB4q+uFo5qbR2qsxJTsfWj2esTtELrxpjF6IyW/ZjalA8rrk6RIp8Isn
	Eb2IZxeF/wDYoVuLEi9Auv5cm0Qe5gk9unIubtQDYoBFLzPnyBai9DF0
X-Gm-Gg: AZFdTZfw+t3Jzn/LY2mO8eq6dfGmQoAD3UMRcfpFElvxNBxCjyMpXcDoJN6M/o1QNhV
	5//c9fPRH/KsCfzeI0Yb3KV2yZI/Qg50IkaNP2HwZov1zaJX6S5esNNwSNSqqtp26H2osMc/5F/
	i5xasbG9K0YJ5Rss9yWF0a+ZvWCs7bmxXYpXUh269d9LjNmpu5KW0po8vSl1bnDO1binS0dyc0G
	thXpL8bVLv+p08L3QSL1Mmwkta90Bchdpdkrah306/QNb5c/PrzdwiHSR/WbMUtugpc20MNAOSA
	J0iM8aP/ypKbFWdE3D8SoXUMFNtPqks33yp04SoroNUIVT0n8Z7z43tyigF3xdmcnKL2TAXBI+X
	ubOd9TVvkSIk4ViUNwrdp3KoWnR3s/lIfhhyy4bou6f32dVARa+Dk/9VGZKevVOdH/myf1gOITE
	A6pdHzvS/X8Ydtfa0YqB7x+GbCaL0fCZYuLROngKSxOGC8p4CpfooDTHCTkIHBRgCwiX1t9nhQ0
	Lx4mtfUq07QaVmssWYlqSEkFYyC6K3+lss1wbyYPFlZskk5ioyvIDKvP6OMy1kt+/p9yK3uJVcP
	xj6f7sRGJOLza7MUq1Kba+bHmPpvnPkx/ydzI15+QblWoAGoIQPET77pqLzjBJRe9D7h1UeFNGf
	LADI5NLxsvfZphGa9hctelCU1LCdMXlVSM5UZFaykMWiqF2swoew=
X-Received: by 2002:a5d:5345:0:b0:4ef:8e1d:4cda with SMTP id ffacd0b85a97d-4f00e1e65efmr28198256f8f.51.1798630618775;
        Wed, 30 Dec 2026 03:36:58 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm43038996f8f.43.2026.12.30.03.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:36:57 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michael Riesch <michael.riesch@collabora.com>,
	"Bryan O'Donoghue" <bod@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	imx@lists.linux.dev
Subject: [PATCH 2/3] media: synopsys: dw-mipi-csi2rx: Use the active number of data lanes
Date: Wed, 30 Dec 2026 12:36:53 +0100
Message-ID: <20261230113654.1816893-3-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113654.1816893-1-b2rancourt@gmail.com>
References: <20261230113654.1816893-1-b2rancourt@gmail.com>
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

The driver configures the receiver and the PHY for all the data lanes
described in the device tree. A source may use fewer of them: the
TC358743 HDMI bridge picks the number of lanes from the video timings, and
reports it through the .get_mbus_config() pad operation. When the numbers
differ, no frame is received.

Get the number of lanes in use with v4l2_get_active_data_lanes(). It
returns the number of wired lanes for the sources that do not report it,
so nothing changes for them.

On i.MX93 and i.MX95, wait for the stop state of the lanes in use only, as
a source may leave the other ones unpowered.

Tested on an RK3566 with a TC358743 wired with two lanes. At 1280x720p60,
the bridge uses a single lane: no frame was received, and capture now
works. 1920x1080p50, which uses both lanes, works as well. The i.MX part
is only compile-tested.

Fixes: 355a11004066 ("media: synopsys: add driver for the designware mipi csi-2 receiver")
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 drivers/media/platform/synopsys/dw-mipi-csi2rx.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
index 745a180a1..6f877e1a6 100644
--- a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
+++ b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
@@ -118,6 +118,7 @@ struct dw_mipi_csi2rx_device {
 
 	enum v4l2_mbus_type bus_type;
 	u32 lanes_num;
+	u32 active_lanes;
 	u64 enabled_streams;
 
 	const struct dw_mipi_csi2rx_drvdata *drvdata;
@@ -372,12 +373,12 @@ static int dw_mipi_csi2rx_start(struct dw_mipi_csi2rx_device *csi2)
 {
 	struct media_pad *source_pad;
 	union phy_configure_opts opts;
-	u32 lanes = csi2->lanes_num;
 	u32 control = 0;
 	s64 link_freq;
+	int lanes;
 	int ret;
 
-	if (lanes < 1 || lanes > 4)
+	if (csi2->lanes_num < 1 || csi2->lanes_num > 4)
 		return -EINVAL;
 
 	source_pad = media_pad_remote_pad_unique(
@@ -385,6 +386,13 @@ static int dw_mipi_csi2rx_start(struct dw_mipi_csi2rx_device *csi2)
 	if (IS_ERR(source_pad))
 		return PTR_ERR(source_pad);
 
+	/* The source may use fewer lanes than are wired. */
+	lanes = v4l2_get_active_data_lanes(source_pad, csi2->lanes_num);
+	if (lanes < 0)
+		return lanes;
+
+	csi2->active_lanes = lanes;
+
 	/* set mult and div to 0, thus completely rely on V4L2_CID_LINK_FREQ */
 	link_freq = v4l2_get_link_freq(source_pad, 0, 0);
 	if (link_freq < 0)
@@ -919,7 +927,8 @@ static int imx93_csi2rx_wait_for_phy_stopstate(struct dw_mipi_csi2rx_device *csi
 	u32 val;
 	int ret;
 
-	stopstate_mask = DPHY_STOPSTATE_CLK_LANE | GENMASK(csi2->lanes_num - 1, 0);
+	stopstate_mask = DPHY_STOPSTATE_CLK_LANE |
+			 GENMASK(csi2->active_lanes - 1, 0);
 
 	ret = read_poll_timeout(dw_mipi_csi2rx_read, val,
 				(val & stopstate_mask) == stopstate_mask,
-- 
2.98.0

