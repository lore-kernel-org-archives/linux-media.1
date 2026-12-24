Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082950;
	b=mYHIJqhr/NV1mv4wtdVkhu8zkgYbuqNzgPnGPrb/daY4pPz9Syac/2jv91zkfAFQUUKJ
	 qF+9d0nEGgDmSkgST/1EqyKSZPC6D3thMzZH69OmSQKlBXaj2uoy2PkJVkTCxRm6nn9cF
	 532eWe3O3OPa/sWnd+IEZWiTUm/HqToIr4XlRAy78yMe0D/yGvcBMuAMXVFovxRCTwmor
	 0/uB4O+vnPlwVC7+pj23sLTi83ZRBYLNEpWKhh2kiif9sUUWohJicdWqfgUlGK+sCVm84
	 5r7QzHXXGFukj8BjVv9Co+DYn6aqcjaRqVyYbztYumVynQX/p01ku7R2jmYq8nH2v5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082950;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1/Au4tGV+mCXRsHhzExSVxwSwvhhOVShYEwHlZ8sx9Y=;
	b=mfyf9aAMoLlp9YLcvk9uptEJItzNJNSPCE2j3GfVO7/d+lIw5h59aLj8861n+Xew2NCe
	 9xTt1ydX6xxJTNExB6LfQm56xfuAFu41PFFx0JcwtOBUMbQQuOtQRo3UyoNgBFwN9uCZ6
	 ew8czdcuSY+9SDEz2GAf0l7BMbs8/m2WpNq/B48J9pafntV+0yZVze6tdZDx+nrzeeozw
	 WoepHSlv3oMGfA6/+cavAivOX7b013hOZdofhVuXS2Ys9YKrKE7n/yRo3WeB5EucgQvR6
	 uJRQ5dUlsRuc8wP3Vyw6SHhoAMpb+1Ylr5DM2LZwo74J7xOiPzvy7+9wKoufszx1IXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJvLUfzL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E218606A698;
	Thu, 24 Dec 2026 03:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJvLUfzL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082950;
	b=s6PbLfEsob4YqVPdExHH50JiKhkadZFLMu9vHSJtECXjJZ+vNsgOT3GtjhRjLCytF8XI
	 5qTMUTWmMuOLe/69ipx/TH6tsq96Wpq2I+I6OzufuxcxPAv6n12OMHKcHy+QvuuNgdjU3
	 pVtNqDObVuvlKIw/maYWMtYRxpelvav7w2/Kj6XKfBSbwgvq3RosAfKfbkTcVq2c9tew0
	 rGnMnJZFxITWyYEbFhrHKoNXFTj6wYLejCmua7JmscWYjqr5HIjWAHu5SqcPWGHuS8+gp
	 tcEMkPgTkrxnTAS25IaJzPzHrLClrJHlZ2e9vJwKdmurlsZ43xl3Hk8caKSr3gOUbLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082950;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1/Au4tGV+mCXRsHhzExSVxwSwvhhOVShYEwHlZ8sx9Y=;
	b=mR3T5YcZngMqbG4/oKaXxlysccqT2uA5RQ84dHZQfBib05w+N0Rx5j/FXuuSjCVKUVj9
	 vJ+ewgBpOWKeNlfH38v2hKkvCLE94JLD7tW9VpA19kC+a5gX57RcsqzK+yaoH7W39pLZ4
	 XYi8JMUFF6C7nehH1eM7ghuC0TeVPc7Wid+kPn9Zv8Dp8WYrei5WDaXfxaQazqOKzbLJL
	 nELQ7vxsAm12PEaShkAKsgIiaBlBZWLcqEkjbDsXXiSvY4JbPXX8bNlag2iGocTiOxGAN
	 MvLi6IceL00FYXZTICC/SuQsSE/UP8sEJ58LbQ3kB6Bbb0r5/+HLgxCSQEqAIbaAkLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 716BE1F000DD;
	Thu, 24 Dec 2026 03:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082950;
	bh=1/Au4tGV+mCXRsHhzExSVxwSwvhhOVShYEwHlZ8sx9Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RJvLUfzLzDiafacRIJ2MgskdLW7fj9pxK6CgpIta4TBQkQv3Bbxl5BMFJRirjLHKx
	 qmTvf/i325rUuknCun5yfTbhX9gcshoSwc4JP1DXRuyQ33XwSkzUN7hthpAMeEjCWa
	 uAqG57i8BqWP+j7dI5WM2uTR8RqALAro3cZfQHI04BKll27JtmIiF8K31Ku4CBW6Bw
	 q70YElzN8E5yhvicPj35KwumGVpLJ89mA1uYvgFpNymO5mXPLgW7EZL/XU9MvNNOKh
	 S/UWXRzrq+oIgNGC/YiChZ0GVvoO+6gmGWJ4eqiJduhPYStTd/icUITMwhvSbBwYUZ
	 doXWftlH+sfzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02DF957320;
	Thu, 24 Dec 2026 03:29:09 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:29:08 +0000
Subject: [PATCH v2 4/4] media: i2c: dw9807-vcm: Add DW9808 support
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
Message-Id: <20261224-b4-dw9808-v2-4-bd526d8a1176@enser.io>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082947; l=5130;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=Wpv13wZCShsB/+hmpwvH9BmkUTTR37UNdHx2fxEjjSs=;
 b=5LK9nI3oHUUPDfcTDMSd4wTtmXFI2HigcZL/R8hZpcqIyWYCrmO7rJy5ABQCibNLyT6BQHfXq
 un5PFBIFMt8DXI9EeEtNXPOND3tE+R8x5XUu9l9HKJDlq0HZGmBxfj9
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The DW9808 is programmed through the DW9807 registers. The driver
writes only CTL and the DAC, and leaves MODE (0x06) and RESONANCE (0x07)
as the part comes out of power-up. Samsung's actuator driver for the
DW9808 on the Galaxy Tab S6 also sets up ringing control after every
power-up:

  CTL = 0x01 (power down), CTL = 0x00, wait 5 ms,
  MODE = 0x61, RESONANCE = 0x1f, wait 1 ms,
  CTL = 0x02 (RING_EN), wait 1 ms

Add a "dongwoon,dw9808" match whose data selects this sequence, and run
it in resume for that part only. If it fails, power the part down again
before turning the supplies off. The DW9807 path is unchanged.

Tested on a Samsung Galaxy Tab S6 (SM8150), on a downstream tree with
the same driver changes: opening the lens subdev powers the actuator and
a sweep of the focus control moves the lens, with a reproducible
contrast peak (2x) near code 337 on a close target. On a Galaxy Tab S7+
(SM8250), whose rear camera has the same actuator, a contrast-search
autofocus driving focus_absolute brings near and far objects into
focus.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/media/i2c/dw9807-vcm.c | 67 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/drivers/media/i2c/dw9807-vcm.c b/drivers/media/i2c/dw9807-vcm.c
index f4448288b210..caaff32a6181 100644
--- a/drivers/media/i2c/dw9807-vcm.c
+++ b/drivers/media/i2c/dw9807-vcm.c
@@ -39,12 +39,30 @@
 #define DW9807_MODE_ADDR	0x06
 #define DW9807_RESONANCE_ADDR	0x07
 
+/*
+ * DW9808 ringing control, set up after every power-up as Samsung's actuator
+ * driver does: MODE and RESONANCE, then CTL with PD clear and RING_EN set.
+ */
+#define DW9807_CTL_PD		0x01
+#define DW9808_CTL_RING_EN	0x02
+#define DW9808_MODE_VAL		0x61
+#define DW9808_RESONANCE_VAL	0x1f
+
 #define MAX_RETRY		10
 
+struct dw9807_chip_info {
+	bool ring_mode;
+};
+
+static const struct dw9807_chip_info dw9808_info = {
+	.ring_mode = true,
+};
+
 struct dw9807_device {
 	struct v4l2_ctrl_handler ctrls_vcm;
 	struct v4l2_subdev sd;
 	u16 current_val;
+	bool ring_mode;
 	struct regulator *vdd;
 	struct regulator *vio;
 };
@@ -78,6 +96,30 @@ static int dw9807_i2c_check(struct i2c_client *client)
 	return status_result;
 }
 
+static int dw9808_setup_ring(struct i2c_client *client)
+{
+	int ret;
+
+	ret = i2c_smbus_write_byte_data(client, DW9807_MODE_ADDR,
+					DW9808_MODE_VAL);
+	if (ret)
+		return ret;
+
+	ret = i2c_smbus_write_byte_data(client, DW9807_RESONANCE_ADDR,
+					DW9808_RESONANCE_VAL);
+	if (ret)
+		return ret;
+	usleep_range(1000, 1100);
+
+	ret = i2c_smbus_write_byte_data(client, DW9807_CTL_ADDR,
+					DW9808_CTL_RING_EN);
+	if (ret)
+		return ret;
+	usleep_range(1000, 1100);
+
+	return 0;
+}
+
 static int dw9807_set_dac(struct i2c_client *client, u16 data)
 {
 	const char tx_data[3] = {
@@ -251,6 +293,14 @@ static int dw9807_vcm_resume(struct device *dev)
 
 	usleep_range(DW9807_POWER_SETTLE_US, DW9807_POWER_SETTLE_US + 1000);
 
+	/* DW9808: a power-down first, as Samsung's sequence does */
+	if (dw9807_dev->ring_mode) {
+		ret = i2c_smbus_write_byte_data(client, DW9807_CTL_ADDR,
+						DW9807_CTL_PD);
+		if (ret)
+			goto err_vio_off;
+	}
+
 	/* Power on */
 	ret = i2c_master_send(client, tx_data, sizeof(tx_data));
 	if (ret < 0) {
@@ -258,6 +308,15 @@ static int dw9807_vcm_resume(struct device *dev)
 		goto err_vio_off;
 	}
 
+	if (dw9807_dev->ring_mode) {
+		usleep_range(5000, 5500);
+		ret = dw9808_setup_ring(client);
+		if (ret) {
+			dev_err(dev, "ring mode setup failed: %d\n", ret);
+			goto err_power_down;
+		}
+	}
+
 	for (val = dw9807_dev->current_val % DW9807_CTRL_STEPS;
 	     val < dw9807_dev->current_val + DW9807_CTRL_STEPS - 1;
 	     val += DW9807_CTRL_STEPS) {
@@ -270,6 +329,9 @@ static int dw9807_vcm_resume(struct device *dev)
 
 	return 0;
 
+err_power_down:
+	/* Best effort: the supplies may be always on */
+	i2c_smbus_write_byte_data(client, DW9807_CTL_ADDR, DW9807_CTL_PD);
 err_vio_off:
 	regulator_disable(dw9807_dev->vio);
 err_vdd_off:
@@ -292,6 +354,7 @@ static bool dw9807_full_power(struct device *dev)
 
 static int dw9807_probe(struct i2c_client *client)
 {
+	const struct dw9807_chip_info *info;
 	struct dw9807_device *dw9807_dev;
 	bool full_power;
 	int rval;
@@ -300,6 +363,9 @@ static int dw9807_probe(struct i2c_client *client)
 	if (!dw9807_dev)
 		return -ENOMEM;
 
+	info = i2c_get_match_data(client);
+	dw9807_dev->ring_mode = info && info->ring_mode;
+
 	dw9807_dev->vdd = devm_regulator_get(&client->dev, "vdd");
 	if (IS_ERR(dw9807_dev->vdd))
 		return dev_err_probe(&client->dev, PTR_ERR(dw9807_dev->vdd),
@@ -378,6 +444,7 @@ static const struct of_device_id dw9807_of_table[] = {
 	{ .compatible = "dongwoon,dw9807-vcm" },
 	/* Compatibility for older firmware, NEVER USE THIS IN FIRMWARE! */
 	{ .compatible = "dongwoon,dw9807" },
+	{ .compatible = "dongwoon,dw9808", .data = &dw9808_info },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, dw9807_of_table);

-- 
2.56.1


