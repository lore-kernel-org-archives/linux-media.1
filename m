Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839331;
	b=fSPQokOO+/MymbgfODoxtxpSXyC1ujyfVbHrwjS+VNPTdGbm42FlrKZIZvii3gal5RYq
	 +BASpTSySR2jmLmImEtf8VZpADtKk3eSC+MisIuCTSi5KD8j9g++453eJ6GY5O5T5cnM8
	 j7I6rcFgUvq+GUq+aHTuTMuyB18sK3iVODimzprtoujfPmjnqOKxrTvlejzdIyf0nzRUG
	 RxqxTpgMs9NAbclnPae1zrSeeCtSBHsayyUnxsuIgAMNL6J3dpyUpDNHLLTcY5ogXPJwp
	 //YY9QnhSZ57QNnXm3+8v6ESzpT79BT6DVfoqwjUcvXztkxJYjY1lx4WWg3cjpC/eRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839331;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6cnug0Vw1M7FL+SAtfXHuj2UhdGOP6ZcPDjdfOJynDA=;
	b=adntC+fvh6Xe0ozQU4GH6Rkzsa3cIckmrzDB2fsiyJuZ4qtstqYSetdLt9rqAqQ6nKK1
	 NSLdTwa79DIrVDVJlH27yNXOCH2fEA2MfZLlXBC42OHKRDGyanDtfZzhOEznorqH70U/L
	 CKW71EDVv0F4a6636j9VJBrSctmBqi37yMJGpBNxrzcKfrqVbFL/rnkTK1/BuA5DPMnWg
	 Zq4EGngiX6D7N0zsIr4O5/uidbYoUYQ7j65Heyyws1YblpIB9U3mm7704aK/jfSA5Ssa+
	 dTYrD+R/w51MrG6rBU/xH0rTGdW/Lo4KAp+ImHo0Irsl8R9eBtdZi3EhEKcrzxqA6yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gx784vMJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8046C606A6BC;
	Mon, 21 Dec 2026 07:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gx784vMJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839331;
	b=PNz6mZ4FVgbaV6gKGkAHmm6rOYeadbl12PtnSKLIIsJbhjQ87lBK51cT1y/oWt+c1Yoz
	 8vhe8Hi6gMG15n9z5KUZe8BVWC35trXVXPhX3Lg4F1RYSaGF/HYACfQt6a821GoG5q97m
	 TBOr/1G8S8UXH2fC+ec9AidVUEH0Z0Zgi4hA86FFxkSx0jpT+iG8CcP8KWsnsYDOGmBcC
	 2RJSTpuNIiwv9D/4KPkZ72aPVpWFyKW4o982kCGiCmqRgG5fGBd5GvpS0sOi3xWL4mPWX
	 8/5gwHSoscHSBXTb8pNgkQI3yWo64kIVLdghlDOjgaastE5Em9sq2fXi4g3wZh9E88A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839331;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6cnug0Vw1M7FL+SAtfXHuj2UhdGOP6ZcPDjdfOJynDA=;
	b=0d6T/Y0pTX90Zq7HlCFVROalsa4pLHb4T/QrKKdEf/uha08Y3mVDdLbEoAhmsvWc6kEk
	 S2YdD3wP2QO048XCrsliBKKoW7Rbqs7PaMBrTnNz1coHK7DwdtAwl9Gcu9wE1hXn4z1x+
	 KiaT2rqruBVQ1g3VyWKY6GFl58DY1IZxpSLCFlU1eACAvYc19c8XQW6NfWjMsVWD2LIFa
	 7fPXs1YxaBWxzptsL4QflhSXqEFBPFmTLkkBmSy5tyvdHcZPmfQCwlc7F3bjAwIyGuUuR
	 kyiylCcjgrgMU8txJVgriy6l8k9bfZWQdyCa+c5gXyXXO6RI2gLGALqcrlzW1PdRmWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB4191F000DA;
	Mon, 21 Dec 2026 07:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839331;
	bh=6cnug0Vw1M7FL+SAtfXHuj2UhdGOP6ZcPDjdfOJynDA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gx784vMJF4LLFM5EzvlfbdHMU98nK2//XXEuA5cm1cXq+6VrHn72MQH3wYCfBSnb/
	 QCtokVRsTRcUb1vYSFTBNdYiIOfiUsCKv/lmTp9SibKcCrIXSfkT1xYSXga3ia2enJ
	 bmdJbOWlCNfvj+kgpSFIlZNZCFClfqKNp/vMTq2jH9ZOQ06zs6OAml7rctFlxqcseq
	 gOH36XQK3OygzUNEMAEJ/0ItTnO5fCDsgRC1sBK3IHSAK2i44RgKGNBjghODNK7iFQ
	 A9QZvXElj3Bg1m415kxCGcWQwywoWOywapQZpQ7wV0G4ZkOcuyB9jQl4FwPhZCd4iM
	 TnKeni8kzMA5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7095C56050;
	Mon, 21 Dec 2026 07:48:49 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:48:47 +0000
Subject: [PATCH 3/3] media: i2c: dw9807-vcm: Add DW9808 support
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
Message-Id: <20261221-b4-dw9808-v1-3-515c0f1545ce@enser.io>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839328; l=4874;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=zuH6+PLu/2DvGI8dX7Q0UabexyHTjeKOLkcNCp3KNyI=;
 b=efaVb3Smn7bU0sGUrHMAe/GysQLHdGQQFXzypslOWIBvGRfWcMR7R1Bor+b9P6a9t2XswFf4y
 rP6VNIa6lKoCoAvZHvpDVtyZnH3JJT/nyg6OH2RM439m2cNEveA3E1W
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The DW9808 shares the DW9807 register map (CTL 0x02, MSB/LSB 0x03/0x04,
STATUS 0x05) but needs its ring (SAC) mode set up after every power-up.
This sequence is taken from Samsung's actuator driver for the Galaxy
Tab S6:

  CTL = 0x01 (power down), CTL = 0x00, wait 5 ms,
  MODE (0x06) = 0x61, RESONANCE (0x07) = 0x1f, wait 1 ms,
  CTL = 0x02 (RING_EN), wait 1 ms

Add a "dongwoon,dw9808" compatible whose match data selects ring mode,
and run the sequence on resume for that part only. The DW9807 path does
not change.

Tested on a Samsung Galaxy Tab S6 (SM8150), on a downstream tree with
the same driver changes: opening the lens subdev powers the actuator,
and sweeping the focus control moves the lens, with a repeatable
contrast peak (2x) near code 337 on a close target. On a Galaxy Tab S7+
(SM8250), whose rear camera has the same actuator, contrast-search
autofocus through focus_absolute brings near and far objects into focus.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/media/i2c/dw9807-vcm.c | 62 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/drivers/media/i2c/dw9807-vcm.c b/drivers/media/i2c/dw9807-vcm.c
index e39561d68bc3..86ba4eb804f9 100644
--- a/drivers/media/i2c/dw9807-vcm.c
+++ b/drivers/media/i2c/dw9807-vcm.c
@@ -39,12 +39,29 @@
 #define DW9807_MODE_ADDR	0x06
 #define DW9807_RESONANCE_ADDR	0x07
 
+/*
+ * DW9808 ring (SAC) mode, programmed after every power-up: MODE and
+ * RESONANCE, then CTL with PD clear and RING_EN set.
+ */
+#define DW9808_MODE_VAL		0x61
+#define DW9808_RESONANCE_VAL	0x1f
+#define DW9808_CTL_RING_EN	0x02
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
@@ -124,6 +141,21 @@ static int dw9807_i2c_check(struct i2c_client *client)
 	return status_result;
 }
 
+static int dw9807_write_reg(struct i2c_client *client, u8 reg, u8 val)
+{
+	const char tx_data[2] = { reg, val };
+	int ret;
+
+	ret = i2c_master_send(client, tx_data, sizeof(tx_data));
+	if (ret < 0) {
+		dev_err(&client->dev, "I2C write 0x%02x fail ret = %d\n",
+			reg, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 static int dw9807_set_dac(struct i2c_client *client, u16 data)
 {
 	const char tx_data[3] = {
@@ -228,6 +260,7 @@ static int dw9807_init_controls(struct dw9807_device *dev_vcm)
 
 static int dw9807_probe(struct i2c_client *client)
 {
+	const struct dw9807_chip_info *info;
 	struct dw9807_device *dw9807_dev;
 	int rval;
 
@@ -235,6 +268,9 @@ static int dw9807_probe(struct i2c_client *client)
 	if (dw9807_dev == NULL)
 		return -ENOMEM;
 
+	info = i2c_get_match_data(client);
+	dw9807_dev->ring_mode = info && info->ring_mode;
+
 	dw9807_dev->vdd = devm_regulator_get_optional(&client->dev, "vdd");
 	if (IS_ERR(dw9807_dev->vdd)) {
 		if (PTR_ERR(dw9807_dev->vdd) != -ENODEV)
@@ -366,6 +402,13 @@ static int  __maybe_unused dw9807_vcm_resume(struct device *dev)
 	if (ret)
 		return ret;
 
+	/* DW9808: pulse power-down first, as the vendor sequence does */
+	if (dw9807_dev->ring_mode) {
+		ret = dw9807_write_reg(client, DW9807_CTL_ADDR, 0x01);
+		if (ret)
+			goto err_power_off;
+	}
+
 	/* Power on */
 	ret = i2c_master_send(client, tx_data, sizeof(tx_data));
 	if (ret < 0) {
@@ -373,6 +416,24 @@ static int  __maybe_unused dw9807_vcm_resume(struct device *dev)
 		goto err_power_off;
 	}
 
+	if (dw9807_dev->ring_mode) {
+		usleep_range(5000, 5500);
+		ret = dw9807_write_reg(client, DW9807_MODE_ADDR,
+				       DW9808_MODE_VAL);
+		if (!ret)
+			ret = dw9807_write_reg(client, DW9807_RESONANCE_ADDR,
+					       DW9808_RESONANCE_VAL);
+		if (ret)
+			goto err_power_off;
+		usleep_range(1000, 1100);
+
+		ret = dw9807_write_reg(client, DW9807_CTL_ADDR,
+				       DW9808_CTL_RING_EN);
+		if (ret)
+			goto err_power_off;
+		usleep_range(1000, 1100);
+	}
+
 	for (val = dw9807_dev->current_val % DW9807_CTRL_STEPS;
 	     val < dw9807_dev->current_val + DW9807_CTRL_STEPS - 1;
 	     val += DW9807_CTRL_STEPS) {
@@ -420,6 +481,7 @@ static const struct of_device_id dw9807_of_table[] = {
 	{ .compatible = "dongwoon,dw9807-vcm" },
 	/* Compatibility for older firmware, NEVER USE THIS IN FIRMWARE! */
 	{ .compatible = "dongwoon,dw9807" },
+	{ .compatible = "dongwoon,dw9808", .data = &dw9808_info },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, dw9807_of_table);

-- 
2.56.1


