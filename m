Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629614;
	b=EzYeLcmER1QpDlN3y2ohQSYog10do9hg9uK4gSvKO9ymZr4k53e9d5Rqad6eiamTmAwd
	 8usGI2wGeCi71KAE62TX3XpD9u5mqyiN/Jh1syhqUcEMAigKr7tv8k86RX8lHRSrFUjB9
	 aKcjfhd+gJ0wvf08cy//HoRVu1dXc+AQSyDIHO4nCA6LaDl2wAheQfMf6gufBLpAN6+s1
	 G1LVyKv613HfzIZBfxDklmox4OpTIOvmUVycCRlxAIiQtm5ZVIDuXVBs5ZZL5i4rk6+2S
	 /J5KtoQLcndDTEEPYhjnDTzdfs4pYxh+SsJU+TIFUo06HFCLQP27YShEJas/UUD+1BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629614;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Pv/yDVZwgKkFKnN5Bmsk4vbavP3QKJl6f2XFw+bAztY=;
	b=XiPTeqICNYEDq0snNmqN3idgbSt+ka/1qkkjEk7EjNueuw800wV1cGUSlzdf3u9wmcU/
	 LpuxbhrVCEGNvy5SkfQtWnuZ0TXzIuD/QFbqxXw+APRov+1ptqhg9eCZSVWLTNFCOjBWT
	 PTJzacTj5uy9xpY4xwZHm6a5BTCNWQ4hLc/6LsAjAjDDYDWDa5yl/vth/ZP8xyqA4aYuV
	 TKbLFxSj5J4dCYCsUQqp+mPVoq7eHpdwOWJERLl6OqJ2H1PjvA+fczv1MoTWLZSFEAlcL
	 jSk0kHFTDfUXmvlar03ypUUilBeaUtm4Dp6SxmcYwEZPdCFKlqYYD9i2JgWKe3EgciQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcWWrcI8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0C4606A682;
	Mon,  7 Dec 2026 07:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcWWrcI8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796629613;
	b=Z1md5Vh1ilNRf9hKiIPR24fCW7R3YymEvfC5TIlfNooANY61RrZH1Dj2CTbPWnFyLlqP
	 5hXGc2UlULqEiUsqg9J5bX/MEpy7CbUsmJLyniT/VY+ukA/PyEf+H03y5JE1Oyol12R7I
	 FTgOTPVvzlWFsmzrVWnVdAF26NFa91N65BZA9apBggGjyYBaHNsAXrNleZ59MZGUH6Rze
	 kS/jpPBNl/YXflUcJQUoHt0o5IlurXa/bcbR5+MV9mM9JkNqBDQ7xNPxNke6BODrdFMjB
	 d+OSxvMNhaY6NZffzNE1VBUa14dBOU9yYjuLLRyPQ3ilNi/Jcc0Y1UsaporT3VFtqIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796629613;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Pv/yDVZwgKkFKnN5Bmsk4vbavP3QKJl6f2XFw+bAztY=;
	b=mvvO8eRmPmLK+WklnPw937x5lYtaD/o9qGj4WLc/LGxg4Sb2mp1nrXkJPtJxIwagkNT3
	 jrH/cSq3ZTkm9gEANK0lIGFT1yMLsmVA1/q4JpOeSnaBovQwiUWYPY0g56kg4xdZ1ibQ2
	 YRtOk8yz7Suwf+/N1n7uSXeV1ubbQfpP7mtFo1Ub8LRSvKGqo29eltVV0h6djhE3QRIV/
	 LP7nq7/GR5b9J2grE3pM/SMIGFaiV3xfmfJ93flgvvka+zCxuir/jga/3Dqi9fvnzwTS7
	 VbUcI+SaW1So8t1sX24Y+VJiXxTHZ4lBKmujeGgwKm0bO56Rr26+11p+eVdMkGv1ezg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FB661F00A11;
	Mon,  7 Dec 2026 07:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629613;
	bh=Pv/yDVZwgKkFKnN5Bmsk4vbavP3QKJl6f2XFw+bAztY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PcWWrcI831MR5IvOHuJjM+D9JT5m0/MapbAM1qc8QpP+z4QJWwd8p02qyQgr2fTpg
	 CyBRa57ViGI9+tV+QvHeT5Rh/u5KX1cZO5N+v1Z988AACQZ/NbLGNeJzSsRTGt8B0O
	 8EgxnOF6579SK4O6CQUaVoEavynO4FMUgQ1tE/S9E87pHLGjvo+wT00XYCID/Ta28f
	 gsu4q6e/1tV3dk7eEqSkfMjG8txtRk7ozXYBiBJgMf6vmdE8iCI+XkrR0MWu7gbC+Y
	 634NobLkzZrfhopxbfwV56yy5/zCYVWuD863VvxbkZpY/JW5DA//RSywgd1xDt/f+a
	 PsCFz9rbmQzCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 16AC350B7A;
	Mon,  7 Dec 2026 07:46:52 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 08:46:52 +0100
Subject: [PATCH v5 3/3] media: i2c: ov7251: support non-continuous MIPI
 clock mode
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
Message-Id: <20261207-ov7251-strobe-ncont-v5-3-74e17dbc55d9@gmail.com>
References: <20261207-ov7251-strobe-ncont-v5-0-74e17dbc55d9@gmail.com>
In-Reply-To: <20261207-ov7251-strobe-ncont-v5-0-74e17dbc55d9@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>, 
 Daniel Scally <djrscally@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796629610; l=1906;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=V7dzKtUYg7jc1kWazkf9jvpDE2p1yVALgbO0MPV2ACY=;
 b=NE8rK0dOECPuTCptdM+68v0L5wZTyVhq0MAqiXODdNirxZdco3exJuC1kFROIp25N+GN+wCtl
 Ox0za+6IlLMABxU1CfCB1e4qQ8eBh1v2iLPF1a8InkBp4j06kG75Flr
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Check V4L2_MBUS_CSI2_NONCONTINUOUS_CLOCK from the parsed CSI-2 endpoint
in ov7251_check_hwcfg() and set BIT(5) (CLOCK_LANE_GATE) in
OV7251_MIPI_CTRL00 (0x4800) during power-on when non-continuous clock
mode is configured, allowing the sensor to gate the MIPI clock lane in
LP-11 idle periods (required by Qualcomm SC8180X CSIPHY).

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/media/i2c/ov7251.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/media/i2c/ov7251.c b/drivers/media/i2c/ov7251.c
index fbb056274ad2..07f444403ced 100644
--- a/drivers/media/i2c/ov7251.c
+++ b/drivers/media/i2c/ov7251.c
@@ -82,6 +82,8 @@
 #define OV7251_TIMING_VTS_REG		0x380e
 #define OV7251_TIMING_MIN_VTS		1
 #define OV7251_TIMING_MAX_VTS		0xffff
+#define OV7251_MIPI_CTRL00		0x4800
+#define OV7251_MIPI_CTRL00_CLOCK_LANE_GATE	BIT(5)
 #define OV7251_INTEGRATION_MARGIN	20
 
 struct reg_value {
@@ -172,6 +174,7 @@ struct ov7251 {
 	u8 timing_format2;
 
 	bool power_on;
+	bool clock_ncont;
 
 	struct gpio_desc *enable_gpio;
 };
@@ -715,6 +718,19 @@ static int ov7251_set_power_on(struct device *dev)
 		goto err_power_off;
 	}
 
+	if (ov7251->clock_ncont) {
+		u8 val;
+
+		ret = ov7251_read_reg(ov7251, OV7251_MIPI_CTRL00, &val);
+		if (ret < 0)
+			goto err_power_off;
+
+		ret = ov7251_write_reg(ov7251, OV7251_MIPI_CTRL00,
+				       val | OV7251_MIPI_CTRL00_CLOCK_LANE_GATE);
+		if (ret < 0)
+			goto err_power_off;
+	}
+
 	return 0;
 
 err_power_off:
@@ -1310,6 +1326,8 @@ static int ov7251_check_hwcfg(struct ov7251 *ov7251)
 	}
 
 	ov7251->link_freq_idx = j;
+	ov7251->clock_ncont = bus_cfg.bus.mipi_csi2.flags &
+			      V4L2_MBUS_CSI2_NONCONTINUOUS_CLOCK;
 
 out_free_bus_cfg:
 	v4l2_fwnode_endpoint_free(&bus_cfg);

-- 
2.56.1


