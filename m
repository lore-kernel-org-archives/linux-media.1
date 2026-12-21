Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839331;
	b=f5g1+ooZL2VeSwRO7w+hdhB94/IunNPRfxO7at+SDoRPzGfZYI0UHmKkzvdHC/TIySwj
	 Xreez/uzSzvrCTE82OcXCW1qBDbkXBIhossYjNgRa8Hw4YJI1mPy9SideUN1UTVno3i5F
	 oNJp5UNdElbeZ+RAqJfz8ntrgkt4HNkmfHLS0td97t36txMyA0eVuCv0CBAh2ODPTX9YK
	 ol+6W53J2hsTaS72EXiUXtqqtt3F8wehPwlg1/3XdD3x9W3N4+UEN7z6/X7+GN6ZTc5b8
	 LZwp2HC+EHUC+2WQLEIOY3kbcPNzXt2GBZL9LwVISDSX3DCLT02mw7eFbX+z1sxaTHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839331;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R3qtxIpunm25jgZUccqiIdC+k48dczOHW/07vAoiL4o=;
	b=v7jXmqzBEdsCKdILOCE8qedKPUa7LCTbpG1mlxLDuQ1xf4pNEO2KOOSRvPIB3ncSifYM
	 NTwAHFGEGG6Y6UK7JylR725xaWkmMaub+Y4+p/5UMnERgql30MuoJEzvDnE/sqJP392S9
	 G6LY2mh33t5OAc1YzjJ5ERqXQBTOXUdsCY09SaOqW+v3XM/dJF+EEJWZ2M39tGiQYQ9Zh
	 FLXs2mtzBz+u9qkwDcNEYOPPL3c8pba1M6XUnDIzKe8dPeb7iTjCYIW+fM+btYa4TqNZ7
	 ahDQENLvbQYULcs7/GJmRC8HBFlQ2WXYdp99bVjVoliDuVSdEpPWFuJx100OQACsd5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEDAheNZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF47A606A6B1;
	Mon, 21 Dec 2026 07:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEDAheNZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839330;
	b=QSOSyROFlDP9rqjXwt2ujBAQYggKm2IaUno803VuT7vrPvRJu0Rr4+XdTdRV/TpcdKuK
	 SWCgsod9oUgWThfsldMPpJtKLdAbKSTfFSc8YcngBnAzHx6cOEHDiSPYR787YlCtMdrxI
	 QI8PQAFIrlxnGbnS/JSFGzB7a+dPk55MLIvVMb09ham0VLv/iri+oXp3vCuo1MilvkXBJ
	 nn0Ay9c6vhSmpWYWnwREAUZ2eLJ/SnDiuG3REqCZb08Dhij02crjmrenGez6bovLmriqp
	 AWojclilbUzuhecPz+tgwU/tsBSNm42wu/iI3M+g9mNodk5V9jvFNJefaPPvgPOqtGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839330;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R3qtxIpunm25jgZUccqiIdC+k48dczOHW/07vAoiL4o=;
	b=vgzGKJDnmztsby6qjQb9JoUkDfka2r2K6QOiAVPk68WaBSwKu1C7OuBcpY4sCpowCKgV
	 kq0q0HtSyJFWvBFr30Tfat9okUa57Zq6Uq5WdKQVVT2yyEPMRdgGGcDTfObsy063AUBqZ
	 tY0hLoaWRbKo5pzhAarbYpZq2x0WHfP+kS8yhuICwt1oLpl/GsPBpEH/7LkR42ohr7W9C
	 bsEb9N8KG/FV2oy1sGEbZxwTtE4g9u69pzVJjp5dKZq59jzqrthDObBbeSyc/qWVItfZB
	 K5+Joj6/Oa8ebsJCOI6CqrF8Lov6G5rHnkyHm+T9zQNfAnrgIj3LzXocNjtBkxDrEIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A10EC1F00AEA;
	Mon, 21 Dec 2026 07:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839330;
	bh=R3qtxIpunm25jgZUccqiIdC+k48dczOHW/07vAoiL4o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TEDAheNZuHz8tfn2caX98tMuxRV16SEGucd+QgpdA6hm7YFJCAg6u302Jmspa6AYm
	 ZP1zAt/MbWE+rH9XFxv+FP+Lhzrz83hcZKmuN9TUZfhyZSmWR5XFOTgfIb9QchdvLu
	 5zAeKlXRnJ2PL+tfSMXmN7XIZtvMd8lgtVMJrcwD/dYz0nxniTagoyOa+oW98jY6uH
	 qY8o4V0hYoXwEa3hxSYkqM/j8Td3REpCxrHk4kc/oDp/lSoa/AnpUOvZdkf8CNhuld
	 FbrtsLRBWupdeECJRjQnIkChhVCUuv3vNrU/EHpirq5oHAZIYGR6MRMKkIUIEZtcwk
	 K6cfZkh1P7enQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3622D56049;
	Mon, 21 Dec 2026 07:48:49 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:48:46 +0000
Subject: [PATCH 2/3] media: i2c: dw9807-vcm: Add optional power supplies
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
Message-Id: <20261221-b4-dw9808-v1-2-515c0f1545ce@enser.io>
References: <20261221-b4-dw9808-v1-0-515c0f1545ce@enser.io>
In-Reply-To: <20261221-b4-dw9808-v1-0-515c0f1545ce@enser.io>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, linux-media@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839328; l=8258;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=Bw+pcQNr+oiuX5H938oX2RL3rt78foPV5dhkFMZwC34=;
 b=1CGSX4bNS6SP+ntQR2NApwwxtO2neJM+peLwqmykxztvuhgX99NoqtE1ext1laCL+9C9VEsSg
 SgybyKFjvfABmKMUxQO2rdo6fmsnxN1j0R07+cI6AfnQQQAlqTEbqbQ
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The driver never turns on the actuator's supplies. It writes the part
at probe and resume, and when the rails are switched off those
transfers fail. On the Samsung Galaxy Tab S6, the supplies are shared
with the rear camera sensor and stay off while the sensor is powered
down, so the first write timed out, the runtime resume failed, and every
later open of the subdev failed as well.

Add optional "vdd" and "vio" supplies. If either is described, the
driver manages the part's power:

 - Runtime resume enables vdd, then vio, and waits 5 ms before the first
   transfer. Runtime suspend disables them in reverse order.
 - Probe leaves the part unpowered and runtime-suspended, so there is no
   bus traffic until the subdev is opened.
 - System sleep goes through pm_runtime_force_suspend() and
   pm_runtime_force_resume(), so an already-suspended part is not
   written during system suspend, where a failed transfer would abort
   the suspend.
 - In suspend, a failed power-down write is not an error: cutting the
   rails is the power-down.

When neither supply is present, nothing changes.

Tested on a Samsung Galaxy Tab S7+ (SM8250), which has the same actuator
at the same bus address on the rear sensor's switched rails. The lens
binds with no bus traffic at probe, opening its subdev powers it, and
focus_absolute values from 0 to 768 are written and read back before it
suspends again.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/media/i2c/dw9807-vcm.c | 132 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 129 insertions(+), 3 deletions(-)

diff --git a/drivers/media/i2c/dw9807-vcm.c b/drivers/media/i2c/dw9807-vcm.c
index d119d7100e2e..e39561d68bc3 100644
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
+/* Rails on to first I2C transfer, when the driver owns the supplies */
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
@@ -50,6 +55,52 @@ static inline struct dw9807_device *sd_to_dw9807_vcm(
 	return container_of(subdev, struct dw9807_device, sd);
 }
 
+/*
+ * Both supplies are optional. When either is described, the driver owns the
+ * part's power: it starts unpowered and runtime-suspended, and the rails are
+ * switched in the runtime PM callbacks.
+ */
+static bool dw9807_owns_rails(struct dw9807_device *dw9807_dev)
+{
+	return dw9807_dev->vdd || dw9807_dev->vio;
+}
+
+/* VDD first, then VIO (the I2C I/O rail) */
+static int dw9807_rails_on(struct dw9807_device *dw9807_dev)
+{
+	int ret;
+
+	if (!dw9807_owns_rails(dw9807_dev))
+		return 0;
+
+	if (dw9807_dev->vdd) {
+		ret = regulator_enable(dw9807_dev->vdd);
+		if (ret)
+			return ret;
+	}
+
+	if (dw9807_dev->vio) {
+		ret = regulator_enable(dw9807_dev->vio);
+		if (ret) {
+			if (dw9807_dev->vdd)
+				regulator_disable(dw9807_dev->vdd);
+			return ret;
+		}
+	}
+
+	usleep_range(DW9807_POWER_SETTLE_US, DW9807_POWER_SETTLE_US + 1000);
+
+	return 0;
+}
+
+static void dw9807_rails_off(struct dw9807_device *dw9807_dev)
+{
+	if (dw9807_dev->vio)
+		regulator_disable(dw9807_dev->vio);
+	if (dw9807_dev->vdd)
+		regulator_disable(dw9807_dev->vdd);
+}
+
 static int dw9807_i2c_check(struct i2c_client *client)
 {
 	const char status_addr = DW9807_STATUS_ADDR;
@@ -184,6 +235,24 @@ static int dw9807_probe(struct i2c_client *client)
 	if (dw9807_dev == NULL)
 		return -ENOMEM;
 
+	dw9807_dev->vdd = devm_regulator_get_optional(&client->dev, "vdd");
+	if (IS_ERR(dw9807_dev->vdd)) {
+		if (PTR_ERR(dw9807_dev->vdd) != -ENODEV)
+			return dev_err_probe(&client->dev,
+					     PTR_ERR(dw9807_dev->vdd),
+					     "failed to get vdd regulator\n");
+		dw9807_dev->vdd = NULL;
+	}
+
+	dw9807_dev->vio = devm_regulator_get_optional(&client->dev, "vio");
+	if (IS_ERR(dw9807_dev->vio)) {
+		if (PTR_ERR(dw9807_dev->vio) != -ENODEV)
+			return dev_err_probe(&client->dev,
+					     PTR_ERR(dw9807_dev->vio),
+					     "failed to get vio regulator\n");
+		dw9807_dev->vio = NULL;
+	}
+
 	v4l2_i2c_subdev_init(&dw9807_dev->sd, client, &dw9807_ops);
 	dw9807_dev->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 	dw9807_dev->sd.internal_ops = &dw9807_int_ops;
@@ -202,6 +271,16 @@ static int dw9807_probe(struct i2c_client *client)
 	if (rval < 0)
 		goto err_cleanup;
 
+	if (dw9807_owns_rails(dw9807_dev)) {
+		/*
+		 * The driver owns the rails, so the part starts unpowered and
+		 * runtime-suspended: no bus traffic until the subdev is opened.
+		 */
+		pm_runtime_set_suspended(&client->dev);
+		pm_runtime_enable(&client->dev);
+		return 0;
+	}
+
 	pm_runtime_set_active(&client->dev);
 	pm_runtime_enable(&client->dev);
 	pm_runtime_idle(&client->dev);
@@ -222,6 +301,12 @@ static void dw9807_remove(struct i2c_client *client)
 
 	pm_runtime_disable(&client->dev);
 
+	if (dw9807_owns_rails(dw9807_dev)) {
+		if (!pm_runtime_status_suspended(&client->dev))
+			dw9807_rails_off(dw9807_dev);
+		pm_runtime_set_suspended(&client->dev);
+	}
+
 	dw9807_subdev_cleanup(dw9807_dev);
 }
 
@@ -250,9 +335,16 @@ static int __maybe_unused dw9807_vcm_suspend(struct device *dev)
 	ret = i2c_master_send(client, tx_data, sizeof(tx_data));
 	if (ret < 0) {
 		dev_err(&client->dev, "I2C write CTL fail ret = %d\n", ret);
-		return ret;
+		/*
+		 * With driver-owned rails, cutting them is the power-down.
+		 * Failing here would latch runtime_error with the rails on.
+		 */
+		if (!dw9807_owns_rails(dw9807_dev))
+			return ret;
 	}
 
+	dw9807_rails_off(dw9807_dev);
+
 	return 0;
 }
 
@@ -270,11 +362,15 @@ static int  __maybe_unused dw9807_vcm_resume(struct device *dev)
 	const char tx_data[2] = { DW9807_CTL_ADDR, 0x00 };
 	int ret, val;
 
+	ret = dw9807_rails_on(dw9807_dev);
+	if (ret)
+		return ret;
+
 	/* Power on */
 	ret = i2c_master_send(client, tx_data, sizeof(tx_data));
 	if (ret < 0) {
 		dev_err(&client->dev, "I2C write CTL fail ret = %d\n", ret);
-		return ret;
+		goto err_power_off;
 	}
 
 	for (val = dw9807_dev->current_val % DW9807_CTRL_STEPS;
@@ -288,6 +384,36 @@ static int  __maybe_unused dw9807_vcm_resume(struct device *dev)
 	}
 
 	return 0;
+
+err_power_off:
+	dw9807_rails_off(dw9807_dev);
+
+	return ret;
+}
+
+/*
+ * With a driver-owned rail the part may be runtime-suspended and unpowered at
+ * system sleep, where the plain callbacks would talk to it anyway (and a
+ * failed transfer would abort the suspend). Let runtime PM decide instead.
+ */
+static int __maybe_unused dw9807_system_suspend(struct device *dev)
+{
+	struct v4l2_subdev *sd = i2c_get_clientdata(to_i2c_client(dev));
+
+	if (dw9807_owns_rails(sd_to_dw9807_vcm(sd)))
+		return pm_runtime_force_suspend(dev);
+
+	return dw9807_vcm_suspend(dev);
+}
+
+static int __maybe_unused dw9807_system_resume(struct device *dev)
+{
+	struct v4l2_subdev *sd = i2c_get_clientdata(to_i2c_client(dev));
+
+	if (dw9807_owns_rails(sd_to_dw9807_vcm(sd)))
+		return pm_runtime_force_resume(dev);
+
+	return dw9807_vcm_resume(dev);
 }
 
 static const struct of_device_id dw9807_of_table[] = {
@@ -299,7 +425,7 @@ static const struct of_device_id dw9807_of_table[] = {
 MODULE_DEVICE_TABLE(of, dw9807_of_table);
 
 static const struct dev_pm_ops dw9807_pm_ops = {
-	SET_SYSTEM_SLEEP_PM_OPS(dw9807_vcm_suspend, dw9807_vcm_resume)
+	SET_SYSTEM_SLEEP_PM_OPS(dw9807_system_suspend, dw9807_system_resume)
 	SET_RUNTIME_PM_OPS(dw9807_vcm_suspend, dw9807_vcm_resume, NULL)
 };
 

-- 
2.56.1


