Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629613;
	b=QZiKMWnBxzlymN7/on6nkumXufCszBYw9ktq0UT2rEJD4VcrGsAb0Z8Z1QF3Alh55jws
	 Rl4u+F/leLLfKUX7erXklOnXzF11VPeI1F3IOrbhTa+egKYjPf459g83JaulKIzvGCrPu
	 SukWeaxAtvW3jqgu/f2OqwKW0fU35ta0+PqcGbvAnc8QEXtWsfJD1Zm6kOCHmFFnjReHj
	 nsqfn369NXS3sbGV9L0gAAYkxZwDIYbnxYqQeJBwWg2DDjY9R+745K4vE9RHFNliuggo3
	 kLhPp2EXg5F3gtlwXel4eQZ3lGhQFXRquEbm0mG6j1Hgll795Ugb3ZG/TgntXRIFqAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629613;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0SImuaBZuq+0aJTYjB7stm1d8f3rvQ8vwHtiGj83Zmk=;
	b=R28LPTAWDwC3k9joNAH+pZNoqLvtC5XIEc3x4gkVlMsq0g+6n7VkVpKIUpNOor9PG0rN
	 UNnfLdL127NJp5vSepesWIIt1lVOU+V7QDqAxikmkWAGrHg7W+JJkHfWx6AyGQLeOMD/L
	 xnENcZpDwbSLWPpz3+Ph1YRDZ1YUmhow9J+GT1NYE0Ohv0heLi0zqkbqYUd0ya7ArEBRn
	 8M0wNq4L9CO019f0XMOby6i0Uji9tSR8zjTfDpEkRd0Nwiugd0IX6J6VlqFGKPShWb+W9
	 KBk9HGk/2+C8t4LpOuv2obTBY8G+FGAWrS573ZULb9tpjKKsrVtHjaxE3Pt1mz/lHew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W28eA8Eb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36797606A324;
	Mon,  7 Dec 2026 07:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W28eA8Eb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796629612;
	b=tGTT8bMsBQVnW3HB3lcZEr/RvR9mwGgcrEC/miPRVrmXnk2r6nyVr66VQ2pyHdF4Q/de
	 mxGVJzserBlpPs8ya+1ufDqMH+FY4GPEy8m64idCO6b1HXbwet3zODyg9cSuo1HAePD3L
	 s0qEJ5SI1jCg2OsoJtYwFHX2pSNv4F8ohIWlDuDBqf5Ql/TGWE4kdM1BT08rpNkWZb9Y1
	 u4/r+gppZ5tFMc954PvjblowHcLLdaucf5bmbP28qAMcNjXRbxrlrVgFUo3KyDpsM3RMu
	 I/uqLYnlWvrGV+FmqP84ZxvBiFcTEC5mPtd4+ClHYH84OBScxYUMq2g6Pems3xR1IyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796629612;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0SImuaBZuq+0aJTYjB7stm1d8f3rvQ8vwHtiGj83Zmk=;
	b=e+ihlSxz/t3gcbY6yWRciAkqqU0jhnSgrKr+YzARii9WbXLKW/VLGvUlFsIRNzwQWU2f
	 uh2eaCtpDHOic64hegsYWGgMvi3U28tzKKB2XMKPF0ZPbUZBdankiHnF/cUaWbYtSqzHh
	 9qkf264df+N7uwDQlWcIA035W/etPBAGn5r9ALZu92KCph91D7bhvuBa4sxtnzshZLo55
	 We/Sc8RT5Mkn7n3PAkUKnRgcV5dB00A09iJmTJn1648ehoFMglNs/PZbrPMqdG2pTGZ6G
	 Yo1PRV5O7S/AiTpEmOYSi7fT1ofTnqeCx9DwYpAuIbWQjJS3DSfgcfYxpF/b9r+FF0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32AAF1F0093B;
	Mon,  7 Dec 2026 07:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629612;
	bh=0SImuaBZuq+0aJTYjB7stm1d8f3rvQ8vwHtiGj83Zmk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W28eA8EbjFd2EW15oNpZUVUGHiMzxP+CFtplaSxhiQMVKwOr3PD04arJ1edY9p2oy
	 gQvzMnJCp+T2eKO0R1/N6jp05HYCtthFfrHukKatv7hFn8dcKv60KmZo+FwTeSCqr6
	 AShyN/5I9fTxHEgeZnwTD4m0SsD9JdaUtXDYtoLSz7Pk5emvhrdMmApGBPriAqM6Dj
	 qbF1xBclskMorH0nd+Y+H3tc/bH8PqcSDWpadJ6sQhun0iP3kG9jFBMe+f3McAN7+W
	 uau13ms+3e1M9mp5UgEgDAVEEri2j+414hNS8Zqyn525CRs859cXcT6X96J06iOnNG
	 /rrN/GA1Nq3og==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B0E8A50B72;
	Mon,  7 Dec 2026 07:46:51 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 08:46:50 +0100
Subject: [PATCH v5 1/3] media: i2c: ov7251: wait for software reset before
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
Message-Id: <20261207-ov7251-strobe-ncont-v5-1-74e17dbc55d9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796629610; l=2636;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=gja4gmUK/P6m/C+30QwKsLqtTC0I74LPaF3f8WsYKVM=;
 b=moCdq8ktntAceCV4TpZ7v7hV84R0dYCgZ/IWn9bkzpZRmyiV6j2+j5Wa2IcnMEBzx1IFlQ678
 gy1BFbrMCY3AKK/E1XNnEqqP5wSqatR8X3LzXA79FGe+r5YLM95Mbux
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


