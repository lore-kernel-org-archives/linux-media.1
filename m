Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795898470;
	b=wuKh/iifFYH/Q7Oa8dhPPoxErF5vFCXYZ5pqzIPmIVBYClkwUgDbNxM3wXgCEE2N+pts
	 eU6LXIth9uiy+f5tUYBCd67OWb/7oKrnS4kVWNq99MfGqLTTek8AeEniuM6CAohjPMyRH
	 Isx/t8Dfht1l7XEVdJjzBpuGLuISq+FH3+At3QBWjXgobLYXhdkS0rCX2Fa6NGHsuCztA
	 egpLteusPO0IUw80R2Yq+Sc8yPKIhqiOqLIRi8NZBUxfkEk5MTWdqeqKURAmDVp/ukQWU
	 T66eKZzdcfJNxw7hxBa/8D1fooX7f9L1eOtKpldINhFRpEWGFyDgYQbtQPnzqJHuo3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898470;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KIwL1bXZJkktq3D1a/Us1PayPZPdgzGoadnLN7sYDos=;
	b=cOM3tYhWPQTmk6/OAhtzWaPurLckBjySqRLN7d9YqwcyIXwokNl3kE2lk+7267oZzTYK
	 vnCNXhLz83uHH1cQrOPuexw1b0tBy4NsYEVFrPQxM7WVhVfQVpkRkhiGvyt5SHjS5eSbG
	 mXn9MvgGuGJtaeEUpNAIvg2ozJIIxqUP7ovxjGU6uaVUW114M3Rse6lH40lx1tcCE13QE
	 1yvLwN+L6fd2DUNmhEr8fu5pyOcbi728EIZ8tUWDab/zoWtj72BAShwsEkZw4iIyslhzB
	 ZQObMEKR0zZVICXls4Jo6OFLVGh4i2YTGuhJRhWHmkzGyjTKCjBpWjxsDHRJD2AsSVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmmBY8Aq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87062606A325;
	Sat, 28 Nov 2026 20:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmmBY8Aq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795898470;
	b=3baeT2FXST6o/0rlFcJ3+92I6kI3jN5GtSnZrfnuLONDefl8zDfH3qbKpwT/NQ51gjHa
	 S6OXLDadHLjeTw7XO8RhTuL5Sq/4nhI/G0Kixb59wQmtwV88p6r7ABCEO7LiVZrog1b1N
	 4BbX6nfr6M6jLYS+m853GoKa+V37A7PeqRLmi0lcSZ2ZIeeXQqcP3b5w3aX5SLRHrHl6Y
	 tqccs/Dk4fpJpYp8FInENGNSjl2uVjXW8piI2q4rPX7aimGkMJJUHL9xSL617yySBy1Ku
	 gOaNXZae6Id/bVrZ5U0bqLZVQUn5Z+C5s6x0YAdWnTVEn8mPJZ/pwf6K0C+1ahL2DHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795898470;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KIwL1bXZJkktq3D1a/Us1PayPZPdgzGoadnLN7sYDos=;
	b=2Rjfg2DcpOAzDWmSvu7c4J/JxLx1S34YqtUn0xQgnizYCmy/TlenKAWBu+TqhTO39ZPo
	 cq4VGCRRPROX6SJR9S9sKKdZE+d9qJ3A+x/lXv/gZiVlGu5CqVd2cvaGSm6DoTtj8QAGW
	 o50C6eB8PETOW0tSEPWHz81aKakffRpTZCN5xpSV2wkdh8QpFWR1cIyzIyU7CXaHPA4x9
	 Z3qcC73rr4MMp5filYHjYl0ma8vanqGu1tQLHkxckI1FnbwjgzQQGVAZlCVj34LiMJCu+
	 KXTyZaYv/mcTigsE1Zyhlzc/GJ+TvJO0oAZPLY5YmEiHljh4e3y0Qh74QRwqJLcZbLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 778A31F00893;
	Sat, 28 Nov 2026 20:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795898470;
	bh=KIwL1bXZJkktq3D1a/Us1PayPZPdgzGoadnLN7sYDos=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PmmBY8AqMLqaDs8ymtSsEBRXivL6o7YN8DzjOq+HQgN6p2Ko+j3DmX1QxB1tDBYTX
	 dqojwRbPIemIgjQl6Nvq9b7A2lukwl5stw7bTD9x9osk/k9+4kCMLm72qAB3pKawRN
	 DuyLVrWFclcG72U9OX4f2yrbaOo7plGt+ZlbAIC+0ym7/bQeO5hpvv9+xDXvtha7vb
	 f6DZ6duyexX2wlZAOcnNpwa9ao42WoXJr/92w5s02WfpDcQOBNK1USkFWJO/YWwGLK
	 hceKdPZCOYeP8byLFxDwHMFgzopNIuKBaGCH1fODnQes//Rl2RUnhvCkmcUiydp6FK
	 4xq8cTL8wcbvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B2D94E233;
	Sat, 28 Nov 2026 20:41:09 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 21:41:07 +0100
Subject: [PATCH v2 1/3] media: i2c: ov7251: wait for software reset before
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
Message-Id: <20261128-ov7251-strobe-ncont-v2-1-9428bbb6347e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795898468; l=2318;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=EHC/aveA6Auo7eKFp/aG412O4BPmyi+3DLt/cZMOFPw=;
 b=mGsg+I5eqZD610E9BKujD70Z2HvyW/SxHyVWgocMWgZd51F3u0wcTLeujFdoN02TVEvBTjtVA
 f24Xvh5q5iUDY4NVDbmTIng8VCzot5lEoYQXmY7pqMEKIGMBvGdWGW5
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


