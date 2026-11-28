Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795898471;
	b=lV7hjg8hDFLSOGOXPrFW1PuU8PH2r2xcGXcHJ7xMIgqOxgrF93F6UYw2jNAPC4eGP3gu
	 f+8LUphzOZEEPnil0nOhifaX78RU3Rt/FfM4O2b2TR3DjngStS8VPdu1D3fSfOGKFjyzh
	 hFWpOeIy3EYPALErcpAwh0rIPOoUnkN4dePfd2KyOItsbaNEcf/FRXopd32+Ql+bW08JC
	 eOJTYkclxIytPdGeC8nHNcqZVhzyDkI7/CIUvgvKulO/uVQ8NbxQRtAwsnvlS2fzZZ1AS
	 W5BKh9yMsbM4PxLtuNOH9GNhiFzXfhQe7801tTlVqCMurPFyQHwJBUea3SzY3LFelqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898471;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HF0DXjECFlnQxyjOjm0ixtO4Nbn0PzTgyPHmb5Gvx3U=;
	b=U9EjP3qrwXilvJ2Va8hYH8dyKiipXx0T+SYF9mJlUtZ+1aoSe3jZbE7QNtIddZGrvdPp
	 CCUINkwJwAgpSIS3tDfwc2y6lobiHJ6rqRq2JyZ4S8ggL6bgQmZH26E5zd54KIsFnG71c
	 cmpesMncEW+LVjiYC0epNUpxfeea2XoEQKgqvoM8re46qlVqOHlor9OrhzGb9RbSosxdl
	 j2M7TV9GsSc27AyOjfC5JN12dmejYcXwGHnS6h4F4xOR6KMnl07SY+95TB0tR7v7vzpJB
	 WHuZBgZ14yaFyGSwdURWHe3bOY/hs7ChcNPRDxntPs96zOEnixboxEb8GTjyEfMF+tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIolChMh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7EB606A33D;
	Sat, 28 Nov 2026 20:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIolChMh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795898471;
	b=HCaP9+zBVDW3sQLv6w4zpuUsDLaa8rGRthCy51JB78f/k10QhlAL+DuSAekKpjDJRzCD
	 7JRVqeLAzQyWpzpeUZ9J8wqD+l9Z399gsZ0+In63rWqKvBZZHYQmqc1pbqfII4H8UWC8C
	 KfNFrUvDut/viHdd5zfNXbsL5zdG5d/UoLAXBItXP7EEJVYszRUkwdgiKZiPii7S/PgLm
	 HaT+WWWlmSytD8wbbuL4VhU7chB0A+OhZJ+Yip401mlRANvSxpwbV97srrdVFbV4o45lC
	 jA1A/3CTGSDYpm7jmYToOwnAhWCmR4O83dwATXmu7rzt7EC/cFu32d9JWD9PaDT9RAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795898471;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HF0DXjECFlnQxyjOjm0ixtO4Nbn0PzTgyPHmb5Gvx3U=;
	b=1xsYkiSlYpiiBppXzRSbWF1b4j91W/J+clIcMXJF8lKtsacQPn2TgBPpr2h+vL14thsV
	 hVyy8CHc1xJuc7ZJEKMiDBSJF4dIGRucwFJh5OE0u1HYuMetSU9Z+pxGeq3KFqxUE+Cdj
	 MEOAR+j5z511kYO7q5QOmIfX6PxcIDUyCH3Ffh5EXpKiB+yBnE4k60xTzA2JQq09CyidU
	 l5mylag/4Vzb+QgxY6XlKVmcWhdyf90MgXm2F7lJgALj+OVvt/UNh3PxzZXFf0FnvU/0D
	 CTr53aXtrnTb+guS1R1m6QXYnGHZ3Wi0ViPMJAT3E6ln8NuTCoBVDPfmz+N4q6BnHcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BBC081F00899;
	Sat, 28 Nov 2026 20:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795898471;
	bh=HF0DXjECFlnQxyjOjm0ixtO4Nbn0PzTgyPHmb5Gvx3U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JIolChMhklo/qJN3uuAgljF3kh77VmlSSZ4rzJ2UD+7GSWtI4Qaiiut0OaVvgkRM+
	 BjLAsREg4hKUjyr2y8Tak1lV2jWcjJgMj2iYMj9Lnb2WMdAIjl56QGaK/3Lo69R77X
	 WY7HXY4atIqR8nP2+5wKONVE3aAye/jYZ9K0jyMV13CL+QG88pShf/f9DSea8F6ho6
	 Ca9BG7kW5RqrE6hbVxhD56i9ncOAPkFh/uoS6xrJmnwPXNWYT/SQKLerl7NSQmCjxH
	 uYp7uJ9836ulx3rst+JU+w6PNbjwmpFlCCYD4Mp8V4Ob4SXbSCTDC6f0bXFznIc2RJ
	 bjs/WonIgtEOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A6444E238;
	Sat, 28 Nov 2026 20:41:09 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 21:41:09 +0100
Subject: [PATCH v2 3/3] media: i2c: ov7251: support non-continuous MIPI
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
Message-Id: <20261128-ov7251-strobe-ncont-v2-3-9428bbb6347e@gmail.com>
References: <20261128-ov7251-strobe-ncont-v2-0-9428bbb6347e@gmail.com>
In-Reply-To: <20261128-ov7251-strobe-ncont-v2-0-9428bbb6347e@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>
Cc: Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795898468; l=1840;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=iYMD7W8d2+XvLhklCu7QmGnta3lKpQRyUp4O5aryU5g=;
 b=N0ZHVAQ3vAg6B20XNwDYE40m6NRf02BF5CnT6goTJqdMqWYt4Q6uhRYthermGI3EglJl3yt7g
 NOcsVY+2t4eBnSGZQcKUbAWRMoiFxpQSvb42ArPDUFrHMXYL5/hEYc6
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

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/media/i2c/ov7251.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/media/i2c/ov7251.c b/drivers/media/i2c/ov7251.c
index 8c6e610586cd..f4ba9e000a66 100644
--- a/drivers/media/i2c/ov7251.c
+++ b/drivers/media/i2c/ov7251.c
@@ -81,6 +81,8 @@
 #define OV7251_TIMING_VTS_REG		0x380e
 #define OV7251_TIMING_MIN_VTS		1
 #define OV7251_TIMING_MAX_VTS		0xffff
+#define OV7251_MIPI_CTRL00		0x4800
+#define OV7251_MIPI_CTRL00_CLOCK_LANE_GATE	BIT(5)
 #define OV7251_INTEGRATION_MARGIN	20
 
 struct reg_value {
@@ -171,6 +173,7 @@ struct ov7251 {
 	u8 timing_format2;
 
 	bool power_on;
+	bool clock_ncont;
 
 	struct gpio_desc *enable_gpio;
 };
@@ -714,6 +717,19 @@ static int ov7251_set_power_on(struct device *dev)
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
@@ -1309,6 +1325,8 @@ static int ov7251_check_hwcfg(struct ov7251 *ov7251)
 	}
 
 	ov7251->link_freq_idx = j;
+	ov7251->clock_ncont = bus_cfg.bus.mipi_csi2.flags &
+			      V4L2_MBUS_CSI2_NONCONTINUOUS_CLOCK;
 
 out_free_bus_cfg:
 	v4l2_fwnode_endpoint_free(&bus_cfg);

-- 
2.56.0


