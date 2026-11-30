Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796069448;
	b=e+lVEbnosyEn5GovokD8TXJT6KIYhExX3nzv+oh/cNZrbsVYue2GEdyQed/S2GTsEpzD
	 h8weUIeYKTKnUBh+52h4C75ZZ4KaTkUdj/dx1nm+jR3giFMuE8/Anx8u91nrOQXg6Ozih
	 IaOvleqeY5J/J+jV+4cjnTJl7YLm/l6Z5Z7QnN6jEtEX2dZQDdLaZe6PIRO9qMS3vFuS8
	 /gSkO6jvX8SOmfrxAGF87yjPk8SzpYK/xy/ED2AfZ+ZVZggaq8itRaf68LenLqJzfAEwI
	 BNzOZrU/YEsxsWPE7Sw760sHw8Xkvj0bfbyvucjoNB1t431ahMUlNp2FWG9CAUp60JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069448;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HF0DXjECFlnQxyjOjm0ixtO4Nbn0PzTgyPHmb5Gvx3U=;
	b=yIH6tSWXiZgxxK4IIUEf7dm+i0GzkgSs9YpcuVF3wvrx4MZfzgNh6l3I7vDgpyqliuL7
	 jJdefR/RnmxDlBPSglfxmBcMZwhMF2l4nZR5AqU1Yz8K3dHkBxGIdtDgFthOtoHvoe5L5
	 diY+ou50uzt2OG4bE6tw+1BlizDnSsgl6ZDxP5nWUpzbKo8FAzcHEUXxrsohiaD1SYgkN
	 JtZp6YttxugA3kHCMDPzsQTzE/kpJkFXuVNBnvVPSKoJlueCleL7/yGYTyK9vjT9MIaNT
	 zGSaiaxRYevEmAZqoqP5nyFfL+BUeMUeNhN51qiBFsXSN4RtbyrfWypC0337Kw0EKPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgc2Ftd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E53606A335;
	Mon, 30 Nov 2026 20:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgc2Ftd3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796069448;
	b=uxHNGXdPYg/E96mkCEEDbWFxL6RUwV1C4cwjIjN4qrRrCRn/TYBP8wYIQSE7YuUiTqLx
	 U047pzLta3dunp4RjTBlA7rtCJawIA4C5fjtr3CYSJH3bZbxUQFRJx73o3EwwEAlfAAQj
	 mnrgKCsC9r+NBoscnup+OBS9l0VO8hl9HUwjVhrNgYYx8vTFSM6AG1j7PlbnVV1TnapJt
	 v7nG8rXaHl/wk5P8Oo1hjDI4AvSW6BhevzXx4wB7PIPyqslAXnnuKUJASchTtX0XX3J1c
	 r0bn3qlu6Ei5xQYTaYZBu9IbKb9W4/a84WL0lIb9HNcYsF+0nsZv7ojHNaimPzodufQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796069448;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HF0DXjECFlnQxyjOjm0ixtO4Nbn0PzTgyPHmb5Gvx3U=;
	b=fpYGYTfkptygEHuVnfC7t5YSJynEMFIiGiNHkeGvM0iR8cW3oxesSZFbMQcskg9c0RR3
	 HfioPCl2qLSz2dgmSH0p0FJVUghP7Gf3TyTtT25kXpgLRdOOfqVc9MIddP3Brw88kYMKq
	 Xz3Uf4qa3Twj1xbI9P8er8/GH4RcGfnU2qoCSV4VIM9JOIDC2jeO5D/oI3KlwKTKd9uOh
	 mtfIbjVc22t3xI7Tzl2SChLqCvsuafEiL7eiXiWoSs80O2Bm9ehy8IHjC9FK9bg6WQAdt
	 nMJ9Fd5BkaG3r0uA7T3cdL+t+aO0KRYFhHEdi6u/Nw9NiJ8ufyXSOaojvu0fUMQNx8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 51B4A1F00896;
	Mon, 30 Nov 2026 20:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069448;
	bh=HF0DXjECFlnQxyjOjm0ixtO4Nbn0PzTgyPHmb5Gvx3U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kgc2Ftd3gO7FK8FkoWGaXEljg6QJYFDVwqO5lJOal2+ke2YKt2oCl1PRREdAd4C1u
	 woew5V+/YzMf5KarJ4bUX/snYINbIXK4nr1XNHIGiLK6JH0fhTGnHbpFobVYmgfkH/
	 uQ+bYaxNbwEtwmrniKKCqWQOLiKMd+a6uYnJ5ymotoBVSivn3NKduZ1ZFE0mEcewBu
	 tO+j1jlpTw09WN9l7h5/S7ARr6yZAfzZ16z8kM5Y9Cqg6SFDZNVwd/i04MGsy0W3bF
	 fZkuu1Nl/rhWqMU91Fcu9yCzRjd0eNYjnjPSU3hcC1pWaf2PEdrzGrTl6wzRuruwz1
	 5w2d95vJlH4QQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D70114E9B7;
	Mon, 30 Nov 2026 20:10:36 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:10:36 +0100
Subject: [PATCH v3 4/4] media: i2c: ov7251: support non-continuous MIPI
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
Message-Id: <20261130-ov7251-strobe-ncont-v3-4-cc706dd0e716@gmail.com>
References: <20261130-ov7251-strobe-ncont-v3-0-cc706dd0e716@gmail.com>
In-Reply-To: <20261130-ov7251-strobe-ncont-v3-0-cc706dd0e716@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jacopo Mondi <jacopo@jmondi.org>, 
 Todor Tomov <todor.too@gmail.com>, Daniel Scally <djrscally@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>, 
 Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796069435; l=1840;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=iYMD7W8d2+XvLhklCu7QmGnta3lKpQRyUp4O5aryU5g=;
 b=i/dGdtQ3zNZIqoEKYdCGbYVH+s8kdMn9xBSCvqmZDeTuU31NaLOSKT6vcLoHWk4uRgmR1iZ+h
 0OrNCoHb3DDAhOMd/fZWxFP+0conlMCn88+K46YN/S0HQak/mFPPQV6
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


