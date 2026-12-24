Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082950;
	b=H1tXRF70FGN0C183w5jNxMcmAbVdsCLGCs2i69rIJbFoplBQsWKxU1zE/f6QGVQQ+Ouv
	 2/B54jsi2n3qrB+D2q8HZo3js0FlAgv6Grmx0G4hBuJ4JUbgJac2+f0KBv/mN4R0dJLFW
	 XSzlT9JqHvW/D/kUJ76YhZ23oz6W96nlzCnjDfi7o63O60X2kBUmzdj9liuW44lq4nYq2
	 3lxGW40kQnRQR59eyw2M8eaxpKOrWQsL+pCKmvSy/zv+QMHgyK7QN8AGTARVR/oCz/OUY
	 F9bB3g2BGVw4rIWez5sZJB743SeDJ2Q3tavA+CdIGjvPP3EsT9NU+3nfAWlOZ7TFKUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082950;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oNhRfmV4PMsw53nIVds3GseWufR+b8pCsDsTrqJn5J0=;
	b=qb7FlXvVfSyzrX34WD0nwdCzkYdIdIXazSzQ237mh8fVwzLHwVl4Abg9eNcRiIj3KkJb
	 AlB4w7hHO8dCpah1xuSh8bM70H4wiXdlKIEH1Tz7tFBwnImE/StS8V4QRBamaRr5hROAa
	 2+AnZ76TklCq28ok6uSlJFz3C1YraFcGy24qUY5mPSmOS4bmJbxE3su3HaSON7s+8e8sa
	 wVW0Aa4JpNfDXOTp1oBx0kkeA/3nHB7LYlvYOslLbV+fUb904YZZk3LsCjphwCXAo3uz8
	 6kMBf+G6+r27XyfzUeqyVj2mf7dYJK17aML1XreFEWhPC9YHIaPdAZM9sxFoRPTV+dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tslihvme;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379F0606A68D;
	Thu, 24 Dec 2026 03:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tslihvme
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082949;
	b=G+77JBck5KImMGURdGtmJ6g2HjDKlA7U/7Z7IWXdLZj49SCCgTn56YTj3LYIlSh+Sr+p
	 wR3vjFVHocJGEo6+0T9NJu9mz0hEoenjfAdNqORTduO8Iq9Ra6HPqSJ8L6ecj5fF2WVfX
	 v0r+ZC7LBusIFGJ7m54e24DcYpB/PiYot8BsJ0J3S4MO3Yg0A5B0PeFlBR9A+gIeZZrBW
	 OcbjlZTQnsXBIk3k+796rtUJlksG8c8ICBNAnEzrdSsUhL2Kuzcl1XkK9EWG4n//Kpkom
	 wRE881qbth8uhPHzOxmn/E9iwAYXcsCQC1U1S2e2KfKwJqZZrB729cTEdttss9SDv8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082949;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oNhRfmV4PMsw53nIVds3GseWufR+b8pCsDsTrqJn5J0=;
	b=xqps9C4kl/KzfAdZS9Nav1UtaHdDi0Xf3emB4CNePRiAn1xwJuyNol0+qPGWsqNWPTyJ
	 rq8AbGaAn8uW/SgQOV7AG8GRV7NimGBc863NYFUYOTEC/cbTyqe/R56hi6dA7y5qYw++I
	 NMTqSHSUf4hxocuSuV2GHdgs4MJPgTofVfWF4Ud24WIVeFLSdpcSVgrUJ38B/h8GFrkvb
	 LEjFNpAPy4U1rHdg5IO2tcGyJpuWoG5LDE/sT/Ug5RPGMrBsS/BG5DbiII67byXs2PsY7
	 RSBPYpK3lp/4vLN4UIzlHoWI2Fbs4QDeUQdUEYqdYmzwZbn8DdbIWrotWM5N77bTGkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 34EDC1F000DC;
	Thu, 24 Dec 2026 03:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082949;
	bh=oNhRfmV4PMsw53nIVds3GseWufR+b8pCsDsTrqJn5J0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TslihvmeIk3QP6B8jAnJctd0iAlyiH9pCDdA5riUmpsI3XctUU+n6PKyV+rAJacSb
	 hapeq+p3noUjASOhmwPfLJlK1Oe11k5CdwKyqcGSbRA2mpPltxv6i1tridVFB6sXRB
	 Z+dhDMGxs6Y/MUSbqRGaUrzGS6UvECDJt790c3lfbDk1xK/28YcIJ0WW5sRKhCUNHV
	 cKocbZz3BG6OVZYwUXVV8GdexcomcsdcBt6CaCZIoq9LWPMuhrkx5kiBmBSbUZLXVx
	 u9Uxtpfov6aYEosAjiTqOFcsq0MGCTDupKhiHO5pUC2y5Isn1aN39HJcTounlgxjE5
	 2u7oZBMntzhrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7E2E5731C;
	Thu, 24 Dec 2026 03:29:08 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:29:07 +0000
Subject: [PATCH v2 3/4] media: i2c: dw9807-vcm: Add power supplies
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
Message-Id: <20261224-b4-dw9808-v2-3-bd526d8a1176@enser.io>
References: <20261224-b4-dw9808-v2-0-bd526d8a1176@enser.io>
In-Reply-To: <20261224-b4-dw9808-v2-0-bd526d8a1176@enser.io>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, linux-media@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082947; l=4281;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=Qi8HLK8PjDoo3pRWEC76qxKxhxTM+5RWOn/vOeAQbq0=;
 b=rtUv4hbsjhWUii51sR1lE6ZrBsH6uuRyHSJx9rCnpg/u+PPkND1Px+Fvi+z1ase5tbCf5smw9
 lyRyb1vbD8BCfGp1Rj3RIZRsA5HAhCi1tfLudigUnSxaSPzWhLu+Lsg
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

On boards where the actuator's supplies are switched, the driver must
turn them on before it can talk to the part, and today it never does.
On the Samsung Galaxy Tab S6 and Tab S7+ the supplies are shared with the
rear camera sensor and stay off while the sensor is powered down, so the
first write after an open timed out and the runtime resume failed.

Get the "vdd" and "vio" supplies. Without them in the firmware these are
dummy regulators, and nothing changes for existing users except a 5 ms
wait at power-up. Resume enables vdd, then vio, and waits before the
first transfer; on a failed transfer it turns them off again. Suspend
turns them off in reverse order. A failed power-down write in suspend is
no longer an error, since the supplies are cut anyway, and an error
there would leave the device marked active for good.

On the Galaxy Tab S7+ (SM8250) the lens binds with no bus traffic at
probe, opening its subdev powers it, and focus_absolute 0 to 768 is
written and read back before it suspends again.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/media/i2c/dw9807-vcm.c | 46 +++++++++++++++++++++++++++++++++++++-----
 1 file changed, 41 insertions(+), 5 deletions(-)

diff --git a/drivers/media/i2c/dw9807-vcm.c b/drivers/media/i2c/dw9807-vcm.c
index 840f08d698d2..f4448288b210 100644
--- a/drivers/media/i2c/dw9807-vcm.c
+++ b/drivers/media/i2c/dw9807-vcm.c
@@ -7,6 +7,7 @@
 #include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/pm_runtime.h>
+#include <linux/regulator/consumer.h>
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-device.h>
 
@@ -24,6 +25,8 @@
  */
 #define DW9807_CTRL_STEPS	16
 #define DW9807_CTRL_DELAY_US	1000
+/* Supplies on to the first I2C transfer */
+#define DW9807_POWER_SETTLE_US	5000
 
 #define DW9807_CTL_ADDR		0x02
 /*
@@ -42,6 +45,8 @@ struct dw9807_device {
 	struct v4l2_ctrl_handler ctrls_vcm;
 	struct v4l2_subdev sd;
 	u16 current_val;
+	struct regulator *vdd;
+	struct regulator *vio;
 };
 
 static inline struct dw9807_device *sd_to_dw9807_vcm(
@@ -208,12 +213,16 @@ static int dw9807_vcm_suspend(struct device *dev)
 		usleep_range(DW9807_CTRL_DELAY_US, DW9807_CTRL_DELAY_US + 10);
 	}
 
-	/* Power down */
+	/*
+	 * Power down. A failure is not fatal: the supplies are cut below, and
+	 * an error here would leave the device marked active for good.
+	 */
 	ret = i2c_master_send(client, tx_data, sizeof(tx_data));
-	if (ret < 0) {
+	if (ret < 0)
 		dev_err(&client->dev, "I2C write CTL fail ret = %d\n", ret);
-		return ret;
-	}
+
+	regulator_disable(dw9807_dev->vio);
+	regulator_disable(dw9807_dev->vdd);
 
 	return 0;
 }
@@ -232,11 +241,21 @@ static int dw9807_vcm_resume(struct device *dev)
 	const char tx_data[2] = { DW9807_CTL_ADDR, 0x00 };
 	int ret, val;
 
+	ret = regulator_enable(dw9807_dev->vdd);
+	if (ret)
+		return ret;
+
+	ret = regulator_enable(dw9807_dev->vio);
+	if (ret)
+		goto err_vdd_off;
+
+	usleep_range(DW9807_POWER_SETTLE_US, DW9807_POWER_SETTLE_US + 1000);
+
 	/* Power on */
 	ret = i2c_master_send(client, tx_data, sizeof(tx_data));
 	if (ret < 0) {
 		dev_err(&client->dev, "I2C write CTL fail ret = %d\n", ret);
-		return ret;
+		goto err_vio_off;
 	}
 
 	for (val = dw9807_dev->current_val % DW9807_CTRL_STEPS;
@@ -250,6 +269,13 @@ static int dw9807_vcm_resume(struct device *dev)
 	}
 
 	return 0;
+
+err_vio_off:
+	regulator_disable(dw9807_dev->vio);
+err_vdd_off:
+	regulator_disable(dw9807_dev->vdd);
+
+	return ret;
 }
 
 /*
@@ -274,6 +300,16 @@ static int dw9807_probe(struct i2c_client *client)
 	if (!dw9807_dev)
 		return -ENOMEM;
 
+	dw9807_dev->vdd = devm_regulator_get(&client->dev, "vdd");
+	if (IS_ERR(dw9807_dev->vdd))
+		return dev_err_probe(&client->dev, PTR_ERR(dw9807_dev->vdd),
+				     "failed to get vdd regulator\n");
+
+	dw9807_dev->vio = devm_regulator_get(&client->dev, "vio");
+	if (IS_ERR(dw9807_dev->vio))
+		return dev_err_probe(&client->dev, PTR_ERR(dw9807_dev->vio),
+				     "failed to get vio regulator\n");
+
 	v4l2_i2c_subdev_init(&dw9807_dev->sd, client, &dw9807_ops);
 	dw9807_dev->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 	dw9807_dev->sd.internal_ops = &dw9807_int_ops;

-- 
2.56.1


