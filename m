Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952095;
	b=pQPq6VdnOqY/6x8Fg4GvNEnZb75t+/XIG8Zf61ji+/k+m3rIIgzfW7opOXIEU+s+UxZ5
	 H8IQHM+8eNncbxXTN2e/84swLoW2E/L+0HJMbrF/6GotJrGooTrg1IsiZqmvhv3J6O2Hx
	 BzCJr8A1oaK1Xts80OcImwpzUqpFv7WgclSKypmE47bAX4cimKamBPMA9bTCI30g5pTmS
	 JZS1qwCQeJ5vlIibEUwiFtgHqY4UUZqX6wPlxmqJWlOSOvMcgiPethG7cXxcgcZs/RjY2
	 AoBHbz3lZVujTI32a826l34NPRWD/PLVAAlfq7qvI1xxI7SDNSvBi06GOa3ixKGdC2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XyMflN/M3hML/v1bt2MRlK3wRy9R4610oyW/VOB4PQI=;
	b=PpIJ9oFDNkt6Q+BsvYbxAohJijMVb8L7tnAtOHIM6W7LwBFPT0IR0NrOuFWO+ndt8i9z
	 d6JxqkLFEMguyJNMKaBAlzA0qx5W65MjyNe1RmydOonMVBSlhWYyrjWS5yBZ3NuILiDF+
	 crfOWByf6RL9FMgPAeaBtXajzDlJlFyX3cNfaabFlEO327WV+NwiRlBhkZI3jGcLOb/Ip
	 t5BIkstSY5yJ9GVno1Z+U/p491C4x6i2BY+/7la8ZzyIJ/ZOByCOfWOESKUpdmD1FTUw+
	 mgrOaaIdIOz0vDaVAYY4q3UPM6JGPdfv1536EWpWgtRi/bF3vm5Qi4mi1bHuMrHq2UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YESR181M;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291AE606A323
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 11:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291AE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YESR181M
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so121009515e9.1
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 03:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795952093; x=1796556893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyMflN/M3hML/v1bt2MRlK3wRy9R4610oyW/VOB4PQI=;
        b=YESR181MDEWr9jEnDVX62JJpQTR1x1PqNSAR6RKLAVjY7Xkcqud/BHlekgsNVbx72o
         K0qqFX0v55HN3ks5ytDZlL+60mHcdK8zXCwp3eBYeomJU8AxVk+28lOC5Y6n4OSAj6xP
         5asRXpveJcqdLQohO1aagMIjupsj3soxcv8PdDmtY8WP7o6EEXvD6HABtLMH9f/XnNke
         KIEQtiopTHpeyZLP9P5gk6f2D21kKQYfeW1yFlLBnuAhRQofLR6tuaMjoxpNnBpqobhM
         o5xyJ00kyQS7cnmQ0WXAkYfssEn8ONeUZUwAmPiiSSqc87U74LNvuvduJyug08uippf/
         66SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952093; x=1796556893;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XyMflN/M3hML/v1bt2MRlK3wRy9R4610oyW/VOB4PQI=;
        b=cDY8cZmQAUfz7M4s2n5qylnun+hY0X1BrnXm28bHa6lWhxZ7cJr1vzcSy5+h4yBjK5
         dfGFZBiOda/M9XdKRCTtczkpZh7VX1JKE21Kk0m2vS4oXioJ0hDHfs9hINH4tbqUQqh2
         uUi/731Z6ClltCktGHSoiKeIpRzdJcLWsMJ3TrkHwN7ieEvHjypd3bL+Vme9fvb1gwf8
         JkVoUHnJHMseAran5HcqJQN8ImMr86dknM4eXe/yLLHM++6pkZkPP9jNofNI13VX6yKp
         dTOw7nWvxKtQ/Bnkv6+mU8FF0Z9lCjgLk45OYK1OWM25yZAqPtR+Y6idWAnYoBCMdX69
         nsCg==
X-Gm-Message-State: APuU4Z+42lBGGRoK9WNTSFZrb+1BqKBgTJUvFT6P4Q0HbV78AJAO8iAy
	AeDFYAF/ha5NxQ6pR5hDX+8LEPvhw0h6TAXs7A80x/gFO/2vWuOpyP8SxVJ2eIVQ85A=
X-Gm-Gg: AZFdTZehssbhPE5GPCnRtN3U8hGu9H7VqLpD6VZc2z9t2KiSTRIRq3ipbHe6xUp6+qZ
	9N6CweZciwv8U+AfPfun2aJHOP+INpd6MsSvj4NyBu84kz0EjdQY4YMSsn/vpbksJGGa1bDt6g1
	QBVFpwSjvIkbSTVxkSsqSvYxsUHNsXJVa8go4JzeKImKcqM1UibFku7aeEoApUeid02lD6r6yMu
	R/7D6xdFfvUxOBmpAR1S8IH7KXObzHaG8pxyLjlCDcqO8tYfVNdFSdwBLUtpi7DJaw3V42zZXlN
	QPfi59C00B7pJhCmTVIQqpBX0hWtusM9wvmfgdD+l2RMfQk6yr/4tz71xvp/b/PS+Jq/F0uRDtK
	gz44Y0n9CiRh+5LCGSHil/ZeF8ZglQY1Xm8nQAFLw7EuQKKS9FP9c1Ne7JFcZN+/Pv5RUfPqq2o
	mpmf2aWqWr4NdE3/9hCl6bln0InZwkBh1ESQ3PlvKPuc9GLXiOpnJsc0saPK/zvxVyzH7vOCTdj
	moD3ivUbX0kLy9R7Ne8/NQMJMQhlu4wzOxk2jbOYGG4PpBSJFboiYiUMvQERFbLmOAk0W6ayy3x
	pgUxNvEugRfE3EArXHuZr1pomUQtL30DTbB1g3Y=
X-Received: by 2002:a05:600c:154c:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bb887c3428mr602303165e9.1.1795952093302;
        Sun, 29 Nov 2026 03:34:53 -0800 (PST)
Received: from mint ([46.232.156.224])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm529858705e9.2.2026.11.29.03.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:34:52 -0800 (PST)
From: Ivaylo Ilchev <iltchevi@gmail.com>
To: linux-media@vger.kernel.org,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>,
	linux-kernel@vger.kernel.org,
	Ivaylo Ilchev <ivaylo@iltchev.com>
Subject: [PATCH] media: hi556: Add support for powerdown GPIO
Date: Sun, 29 Nov 2026 11:34:33 +0000
Message-ID: <20261129113433.15279-1-iltchevi@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Ivaylo Ilchev <ivaylo@iltchev.com>

On the Lenovo IdeaPad Duet 3 11IAN8 the INT3472 discrete power
controller for the Hi-556 sensor describes a powerdown GPIO (type 0x01)
in addition to the reset GPIO. The int3472 driver maps it to the
"powerdown" con_id, but the hi556 driver never requests it, so the line
stays asserted. The sensor then does not respond on I2C and probe fails:

  hi556 i2c-INT3537:00: failed to find sensor: -5

Request the optional powerdown GPIO, deassert it on power-up before
releasing reset and assert it again on power-down.

Tested on a Lenovo IdeaPad Duet 3 11IAN8 (82XK): with this change the
sensor is detected (chip ID 0x0556) and streams through libcamera.

Signed-off-by: Ivaylo Ilchev <ivaylo@iltchev.com>
---
 drivers/media/i2c/hi556.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/media/i2c/hi556.c b/drivers/media/i2c/hi556.c
index 8750786..e4353ab 100644
--- a/drivers/media/i2c/hi556.c
+++ b/drivers/media/i2c/hi556.c
@@ -647,6 +647,7 @@ struct hi556 {
 
 	/* GPIOs, clocks, etc. */
 	struct gpio_desc *reset_gpio;
+	struct gpio_desc *powerdown_gpio;
 	struct clk *clk;
 	struct regulator_bulk_data supplies[ARRAY_SIZE(hi556_supply_names)];
 
@@ -1284,6 +1285,7 @@ static int hi556_suspend(struct device *dev)
 	struct hi556 *hi556 = to_hi556(sd);
 
 	gpiod_set_value_cansleep(hi556->reset_gpio, 1);
+	gpiod_set_value_cansleep(hi556->powerdown_gpio, 1);
 	regulator_bulk_disable(ARRAY_SIZE(hi556_supply_names),
 			       hi556->supplies);
 	clk_disable_unprepare(hi556->clk);
@@ -1308,6 +1310,11 @@ static int hi556_resume(struct device *dev)
 		return ret;
 	}
 
+	if (hi556->powerdown_gpio) {
+		gpiod_set_value_cansleep(hi556->powerdown_gpio, 0);
+		usleep_range(2000, 2200);
+	}
+
 	if (hi556->reset_gpio) {
 		/* Assert reset for at least 2ms on back to back off-on */
 		usleep_range(2000, 2200);
@@ -1343,6 +1350,12 @@ static int hi556_probe(struct i2c_client *client)
 		return dev_err_probe(hi556->dev, PTR_ERR(hi556->reset_gpio),
 				     "failed to get reset GPIO\n");
 
+	hi556->powerdown_gpio = devm_gpiod_get_optional(hi556->dev, "powerdown",
+							GPIOD_OUT_HIGH);
+	if (IS_ERR(hi556->powerdown_gpio))
+		return dev_err_probe(hi556->dev, PTR_ERR(hi556->powerdown_gpio),
+				     "failed to get powerdown GPIO\n");
+
 	hi556->clk = devm_v4l2_sensor_clk_get(hi556->dev, "clk");
 	if (IS_ERR(hi556->clk))
 		return dev_err_probe(hi556->dev, PTR_ERR(hi556->clk),
-- 
2.53.0

