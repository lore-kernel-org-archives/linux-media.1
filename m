Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796069444;
	b=OV8flsu1e5mISwJX9k2gzDyBzkz0NF4p68pUZRMsbaxFFsmKtSGkt89jYqXdsY6GzTcT
	 4XbOoO7PbgfC0q2tFXWGyDr7BPsbGFsr4pePWkfXmYgrWMjn+XF5QeRwAWMKfygKngN5H
	 Oo65rn30nSVSAu6GiASxtCn2D3xGzkj2i8Gt6GByXjmfht00VQjVspvJzd81hSWh1I9R5
	 h02VhZsuiO/u2EyWr/5+kJduh5D1JuT2g6tjlMm9qMMCCVmA6LA41TDSCCJy+ZUXaT+Za
	 FHUHFW2/2pGikeHahGF+K4dZyqP8zLhQ9b36TKWym6xlVzqcKtJNHOzjMGDsFr1YHFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069444;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KIwL1bXZJkktq3D1a/Us1PayPZPdgzGoadnLN7sYDos=;
	b=oU4Kmso3byNZGU9wwJbch33HAZWvGK7DBzfsR9tVsl1r0uWhe3IUAOAyE5m8csISturO
	 dIVwFNN2gAUvJBiO4cIFOZ5c4WtSKRIw39zAGFnTPHo2+lOks65renZeLHYGKm0DPNGuO
	 9a92+TrShhqbfFidQZB2lfPNDMuBOOEmGt86L18CkGCY/SeEk2JyaShgCR46y6r1XAw6/
	 zfroOPBhqqEqyioDoYWRlI2Ri/5TowtS6YovUo1YVy0LeN4bI2XhWe8IQdBCQq7nlXoV/
	 ZwmFHAm+SXV8N/UTztK9McjOim4r9otYPynPW7HnRwIiVlNU9/eX3ahmEzSFWC0yo6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKsJyMun;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF08606A31A;
	Mon, 30 Nov 2026 20:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKsJyMun
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796069443;
	b=F7UkghG1ozLvndy/mrGmpkod45fANvedSYqjl/by0XY5NVCdCnzJbq0c6nJZLPgTafV7
	 QoPE5JpN/6iaOmTm3IdfwB3ReST/xTs+Wb0Izh+M3bBUJxh3DFlgVCovcy+vhVG9JOHdq
	 41qpTFVmA0spN+qBXdIWTHiLNW2h4a4+FrZ3TEw2e9KuJKP9QhnZtYnohvn7L3soiP6y/
	 g8kSTZW6vTCMU38pTRyH9O39hVTTZRpp+exX5dPFyOpRAmJUStT7f5TREel+ha236Hmtm
	 dEh4xWgSTIJksIistN5zTlltHcuP0M657qGOVJVxB8j9tJ5QwhmeHm3vHXBeWn1Y2DQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796069443;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KIwL1bXZJkktq3D1a/Us1PayPZPdgzGoadnLN7sYDos=;
	b=1qFPVTaYIA6EjS16gS1E6ii1FPrsHLlGLYb1/u/R3CiMG4wu81EZiatNav2DcI9bXHAJ
	 Fey+a8udZd2wZ04pXGxnlZ/54zfPNdpca4Jf28+J5JWnxtL7k1wT1E2BgKU27I6/eDKr4
	 0yc1MwDvF5gerHyyQH0LRMnzxVQ4pq+CnGJ4ufketT0+Kh5pYBGHKsPKybj8NX+5Xpzbp
	 +sViy9qCHOrdyGNGHLFkSvj7oyf2Jepdtas9rUnzmXqA6dqzxH+ZpCINaTWXV+1EmCCMY
	 ftbdz0C9XwnV1yOtMyDq2Kc/qmmItdlcxg9VNJht7XdhJBB1myb6ng3c7PUohWe9YaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E753A1F00926;
	Mon, 30 Nov 2026 20:10:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069443;
	bh=KIwL1bXZJkktq3D1a/Us1PayPZPdgzGoadnLN7sYDos=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GKsJyMunmsOBQQZ8Elvg/tMfUrSdtV2IxdD/mgdNT8dNJOIfyy/VbAL0Z3KUaCe2z
	 eum8Ar+VdHlf+u6A6gU+J8TIryfxJUmOkJ51O/zZT7fRs5rG1MwHWZ7Br17l75BzUw
	 Eg1gIvgqh4mpSJp0aHc1yVG16KeqTCLYVukFgYorbqFXxo8c8l7ycaJmAbECrOSGSs
	 DXEIWRNlQYr3iJGmAaGie4VweQlCG9Jx/ya3M8v65zaF6Ag2pGW0F57gOpHJy6Hr/2
	 KnPWUbl6vDszagH71T00fYzIj5TnffIENS7AO+O0ObnTUy9dXuiy618H1zJNj4Req5
	 mzbmcBqeTWUZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70E534E99F;
	Mon, 30 Nov 2026 20:10:36 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:10:33 +0100
Subject: [PATCH v3 1/4] media: i2c: ov7251: wait for software reset before
 global init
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
Message-Id: <20261130-ov7251-strobe-ncont-v3-1-cc706dd0e716@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796069435; l=2318;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=EHC/aveA6Auo7eKFp/aG412O4BPmyi+3DLt/cZMOFPw=;
 b=9I8Gr2OhnsMiMP67F4+rSmXO5R2eFa9osdAI3/IGwzWWICaq5ZUvWTgaoP3wg2bo3cU1EkFLS
 3XuisdsqlTCB5AJabaneoW0XIyGAKnV22oG2Ot/sfmWcjkSeiktVBx2
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

ov7251_set_power_on() writes software reset (0x0103 = 0x01) as the first
entry of ov7251_global_init_setting[] and immediately follows it with
the remaining common initialization registers.

Issue OV7251_SC_SOFTWARE_RESET explicitly and wait 5-10 ms for the
sensor to finish resetting before writing ov7251_global_init_setting[]
so subsequent I2C writes are not NACKed or lost during reset.

Fixes: d30bb512da3d ("media: Add a driver for the ov7251 camera sensor")
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/media/i2c/ov7251.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/media/i2c/ov7251.c b/drivers/media/i2c/ov7251.c
index 9e9bbee998ad..393260929f29 100644
--- a/drivers/media/i2c/ov7251.c
+++ b/drivers/media/i2c/ov7251.c
@@ -30,6 +30,8 @@
 #define OV7251_SC_MODE_SELECT		0x0100
 #define OV7251_SC_MODE_SELECT_SW_STANDBY	0x0
 #define OV7251_SC_MODE_SELECT_STREAMING		0x1
+#define OV7251_SC_SOFTWARE_RESET	0x0103
+#define OV7251_SC_SOFTWARE_RESET_ASSERT	0x01
 
 #define OV7251_CHIP_ID_HIGH		0x300a
 #define OV7251_CHIP_ID_HIGH_BYTE	0x77
@@ -248,7 +250,6 @@ static const struct ov7251_pll_cfgs *ov7251_pll_cfgs[] = {
 };
 
 static const struct reg_value ov7251_global_init_setting[] = {
-	{ 0x0103, 0x01 },
 	{ 0x303b, 0x02 },
 	{ 0x3005, 0x00 },
 	{ 0x3012, 0xc0 },
@@ -698,17 +699,27 @@ static int ov7251_set_power_on(struct device *dev)
 			       DIV_ROUND_UP(ov7251->xclk_freq, 1000));
 	usleep_range(wait_us, wait_us + 1000);
 
+	ret = ov7251_write_reg(ov7251, OV7251_SC_SOFTWARE_RESET,
+			       OV7251_SC_SOFTWARE_RESET_ASSERT);
+	if (ret < 0)
+		goto err_power_off;
+
+	usleep_range(5000, 10000);
+
 	ret = ov7251_set_register_array(ov7251,
 					ov7251_global_init_setting,
 					ARRAY_SIZE(ov7251_global_init_setting));
 	if (ret < 0) {
 		dev_err(ov7251->dev, "error during global init\n");
-		gpiod_set_value_cansleep(ov7251->enable_gpio, 0);
-		clk_disable_unprepare(ov7251->xclk);
-		ov7251_regulators_disable(ov7251);
-		return ret;
+		goto err_power_off;
 	}
 
+	return 0;
+
+err_power_off:
+	gpiod_set_value_cansleep(ov7251->enable_gpio, 0);
+	clk_disable_unprepare(ov7251->xclk);
+	ov7251_regulators_disable(ov7251);
 	return ret;
 }
 

-- 
2.56.0


