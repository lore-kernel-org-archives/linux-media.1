Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585486;
	b=fD35WOttHJur66luFXnXmK2iTgvZ9BQSX3bfTweQTMtNwSu+83xEhBRIVj2qgAl1D6Wa
	 l2ejX63m6RhdZb5eDt/+z1w8V1BcG4rc7MeLRxv2wXa/RO7a2WzJPTty0mggT9uG7puXq
	 PtO7jmyviMNMqjMQnrzAmwZfEEMMSZ5ehkctwnMHvJURHUcGLGyH6WnrlGv9TDBSQRmQQ
	 bZW7sdSCGmwXPPsiSwkBAZY4acIJ6qTj3cQ3phDgakFw/YfKgYmDwkht9tXDOt6biW5ZP
	 zAqq2FDEWBFY5g8m7CynKCHeDkNdWJlMyG8hHdOXje2lujR54v1n0ZPM+XUiuRV1jbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585486;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0SImuaBZuq+0aJTYjB7stm1d8f3rvQ8vwHtiGj83Zmk=;
	b=3KMMi/mQ9XPsNTk2jNIp65QFuH1m4UusUZnB+bR6aLjXfCaUvFUVsBFTYDJSPkmzMcYk
	 qjCRlHpcJhg5nVqZKRvg10qP/SMwzvX0PFLxk8y7yNheVPknbm9M6/XPwbkE3URXcWEIi
	 GofFSX94d9Xzvh/LIuqb30E36dtGuUVjL4x2U71YMHBEMrVxVgUGWRNUbeXWXA7q4JAZe
	 PGHRRJNAGRAvAb/0mIDoph2VywKf+ts5LZIjvwDP/wxIe6EJTIgqlwlq2lTapp4m3d+h+
	 Ck3KHDIuouzgrk4uc8W4CUghfDUMqdDQw1qcxbRh/m2RNfyLpfjh6Vclu2SeR89nzpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1fkmGZI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E141A606A321;
	Sun,  6 Dec 2026 19:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1fkmGZI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585485;
	b=RovVgzURjSN34Hbv8/sISm5SgvvhQJFK7TwlWhOu105xPv2U+cPpfarRC5brJLfT4TrB
	 BIuAHmFAXqdXu2xrHOW/dDYSYBSt1ZojoEROff5kDeyH5JUetXWgtVMPGG9seZJoMH/5h
	 xZCyCLi0cD55x5IYPnTdXH1didQlavOR2gkcvc714iR+79IItnuQIjldn5aWUvTflwywJ
	 9pVYT6aNfaZ2nYiuohDmPDAbAgyHfoaP6V41uN5MLHPpdqPBc0AuPBFzhpgRSRapIrbUb
	 KQbuSD+f4AbDV7i532nzRQIdgJA6NENyTNWuKwbJfXwvheh7w4N2JbI/hrwl8gOxL1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585485;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0SImuaBZuq+0aJTYjB7stm1d8f3rvQ8vwHtiGj83Zmk=;
	b=Ren0a8lq8u4hse+AjQziZcdYuUQYTDFTE9Mu1ehFOQfj0l/92aAtDxIy7SK8re+kIJzn
	 kQdasnZ7is5NsMzpFSbqWIMqYaaHDPri/zw4OxG+INbAYPs3Utt4w3BMGjRLksD3DvmL5
	 Z23CSJztTSHMXiN5ojwmmUh7/onxzgdV/10jj4lonep9gfuuvMErwiAf4RHo7tYbIKbaR
	 pv5E3Z+EU7cJ9R35njvHo6GHsAESpZUVsoaSY2+PELum1G4E5//V9RRZqYKpvkf6MBmcZ
	 cAwzs8AJ/iu5ZB++W3gpvlSPdvP7ZCYJpGgPLk1Yp3yxoP751VBEWzmdpRYeBE4iA4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D8861F00A12;
	Sun,  6 Dec 2026 19:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585485;
	bh=0SImuaBZuq+0aJTYjB7stm1d8f3rvQ8vwHtiGj83Zmk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J1fkmGZI0sqsjrfTrCL/HTEFks8evtHzJVfZfo9T9aHqqGo2UJiB/10VzAyI7uWB4
	 fjM3Vr/HOtGwCL3c5Pmka604DiUJ2n0/JvO0iUqbUlA6Fn9Im/DClQQye3twrVvX/h
	 NMmAKnCt44v/+J2auPWf+dB05+GUO2y+B8R3aG4S59rJskl9tMvKKUHOYVPWMETnPu
	 7Da0bP9N9uiaYvXAcs3cTkFXu5eur5mo76+7kBU2L7k6zBJFucfJEyP6G/BQ18n8xu
	 62LzCMeRT7EF80j8uhDn+Vyz7B0H/kjQPjse8Aiu1UrVqIiYCR9wspWTUawmCFM6/h
	 l2vDK2AJhb00g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02D24508CA;
	Sun,  6 Dec 2026 19:31:24 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:31:22 +0100
Subject: [PATCH v4 1/4] media: i2c: ov7251: wait for software reset before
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
Message-Id: <20261206-ov7251-strobe-ncont-v4-1-f4562c3cf5b5@gmail.com>
References: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
In-Reply-To: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jacopo Mondi <jacopo@jmondi.org>, 
 Todor Tomov <todor.too@gmail.com>, Daniel Scally <djrscally@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585483; l=2636;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=gja4gmUK/P6m/C+30QwKsLqtTC0I74LPaF3f8WsYKVM=;
 b=UnQp4HUCJjB/7Pne3R5aF0xF8VQl7/O42kXk10Cq7jzzdp3bHazY+5t2ghCCUPFPyZvRQk5P7
 /GB3k+L0F44Bk+N6Mf0/2wc4jOP569085JLsh/q0J9GuoXz0yu3Imlx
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

Issue OV7251_SC_SOFTWARE_RESET explicitly and wait via
fsleep(5 * USEC_PER_MSEC) for the sensor to finish resetting before
writing ov7251_global_init_setting[] so subsequent I2C writes are not
NACKed or lost during reset.

Fixes: d30bb512da3d ("media: Add a driver for the ov7251 camera sensor")
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/media/i2c/ov7251.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/media/i2c/ov7251.c b/drivers/media/i2c/ov7251.c
index 9e9bbee998ad..b3de3f727df3 100644
--- a/drivers/media/i2c/ov7251.c
+++ b/drivers/media/i2c/ov7251.c
@@ -17,6 +17,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
 #include <linux/slab.h>
+#include <linux/time.h>
 #include <linux/types.h>
 #include <linux/unaligned.h>
 #include <linux/units.h>
@@ -30,6 +31,8 @@
 #define OV7251_SC_MODE_SELECT		0x0100
 #define OV7251_SC_MODE_SELECT_SW_STANDBY	0x0
 #define OV7251_SC_MODE_SELECT_STREAMING		0x1
+#define OV7251_SC_SOFTWARE_RESET	0x0103
+#define OV7251_SC_SOFTWARE_RESET_ASSERT	0x01
 
 #define OV7251_CHIP_ID_HIGH		0x300a
 #define OV7251_CHIP_ID_HIGH_BYTE	0x77
@@ -248,7 +251,6 @@ static const struct ov7251_pll_cfgs *ov7251_pll_cfgs[] = {
 };
 
 static const struct reg_value ov7251_global_init_setting[] = {
-	{ 0x0103, 0x01 },
 	{ 0x303b, 0x02 },
 	{ 0x3005, 0x00 },
 	{ 0x3012, 0xc0 },
@@ -698,17 +700,27 @@ static int ov7251_set_power_on(struct device *dev)
 			       DIV_ROUND_UP(ov7251->xclk_freq, 1000));
 	usleep_range(wait_us, wait_us + 1000);
 
+	ret = ov7251_write_reg(ov7251, OV7251_SC_SOFTWARE_RESET,
+			       OV7251_SC_SOFTWARE_RESET_ASSERT);
+	if (ret < 0)
+		goto err_power_off;
+
+	fsleep(5 * USEC_PER_MSEC);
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
2.56.1


