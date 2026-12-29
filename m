Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798568992;
	b=eYJP/sry0EbJczA/LD4ktihq6JiS56StZ9a2aw8n/75I+vYxutMPvdr1x03NxWwh27/c
	 ztEMYEnJa+lCatLDTtg+VgUiXxTUc/jT3YiAK4HVNxO7Zbt044y+SRMEagm1gXB91VFLi
	 ATY+s51wN4xxb+VPnOI63jPryX9aJcN3Do21RvIFj07xnyOvSPb4BZNgq3/eCNyEXYOOV
	 nMCEMtbYlVgy1fUXqsFdjf97OsGnyc38R5zBTZmd4WBYUym/UJevjOVvlHvcJ0r3t4G5B
	 dTJwcnqQwxMW/cr+NNTQoh3MCzvWfCb0pNhSHXO8qm5x+zegrqWu9P+kceKhfctjiSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568992;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p/QFDQ9kbLrZtEk0mPxnQuGmuhNdS5E56yFDbBSGw1g=;
	b=c5VJIowfZkd5OYaZCd5ZZRgKXsZNSDw7VXM/K/MA5p1tWMKZz6Cj2wQJIQaqwQzTZzxj
	 9qQDFPwoP5jB0ortSref50atMIm7jTnuTxwQNX/wrrbjwiKVg5Qtp17Rj5LzO4+/nigLm
	 cR5cQI5754NoxLZgKqMkQSbUrZeBTT+Uk9EbsASWc/JqXjapfCcEd+HRWWGrFztiN1q9n
	 9J2IOToKrY9IuJ25BIB/MVIbDNAnH4hfeOLFOADVajufKeicqer8ZqCibGvGxLETjegDg
	 vd+pDoLu9eZZZWrjfluqMULhrrLIJ8+s7VTbrZdGba8SGoO+gG//3ll14MMOBcSVUSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU67r+Xk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E61606A6AD;
	Tue, 29 Dec 2026 18:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU67r+Xk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798568991;
	b=mTSPrknyANKnyyP4nbvP7sLyVgWmawCxJY8lFXZFbOimbvqGmTNHShYmvzSJM+A1aWm6
	 YnJ82tTc/9oFm+cLkVybburU3A6owZOQJ/6PG41RKBKiAll1nJ2HNl3RWDVLeOKoW6mR+
	 xV6AbksWbPrYoNjBhQTU9rQzZ7Lvz2o8Jp/1snt19qObGscb8kLgggMyaXga5vrw9NF3N
	 O5//kFttQkmNxkYtSED6Odz/+X1aqwj1xdQTSHCEwwPe0nC1JvXHWk2YVIdqI7o2+GXCW
	 GaOT00pGY8ZyNKpN/8tokWkkaVguZTPXL8h+4ncu5iDUNdMi9T/4yvuBvUPOiePZciw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798568991;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p/QFDQ9kbLrZtEk0mPxnQuGmuhNdS5E56yFDbBSGw1g=;
	b=fFWLrc/U/pq1ozWb6QxeLHunamcuU/40/PsNyH3cTmZKEvcdnXfpRYnLmz23ZC/PFygA
	 AqU8VV606nDJ7ycq+XuwuflkjnBhyzJ4s7vAmQMzZ99rmpQnvrCFdeNz0aQubYWLg2hie
	 p6BA8l30pct3EtLCZjlC7FFWKRq6+ocKp+ZfbTNu0mzaEjkv07eZ+BW7QRBcoP7P1cYKd
	 GKkSmD2Sx7OiazX40NEPcFS7hwjBGBhavWkFxB1V/K+v3/t0PcWH6yFteulOeyCrJQ3rR
	 R/K5tyNVy/N8+aFZyHQSw3sUDZ7syV151vb+WV/m6EOuC4rO2BIvtkX3SPZzFvW295w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 646E11F000DC;
	Tue, 29 Dec 2026 18:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798568991;
	bh=p/QFDQ9kbLrZtEk0mPxnQuGmuhNdS5E56yFDbBSGw1g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CU67r+XkN3xad5pcPGM7FdMGFQPJ0CH/8g2ygr7dHo79oIG5d99uZhV6cpjI4kOS5
	 QD6+dVfhwC7uUxnZDtPUFzfDy9oq6AKdtbMUz9kd9MYS6C4l3zB/bWVqvDEzb4dyxq
	 01w117itP/QasHdXDMXHDv363w7gJcOA37BzfgezZc7rHU0mBRNg/sGl73mK1z7CPu
	 eA3LpXrU8OIiAZZW4utN5MWggc3E4foNQzKGpYNCyIap83N9xnQYv1y/kOHkgasNk+
	 Hkx1WM//9dEqQNt8V3VN+YCoL1iFsJXeDv6s8Y4hcAI2380HH2KW2M0VBJtwzCff0b
	 8vUNqO6/56Cew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E3D5058857;
	Tue, 29 Dec 2026 18:29:49 +0000 (UTC)
From: dingdang66686 via B4 Relay <devnull+dingdang66686.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 02:29:31 +0800
Subject: [PATCH RFC 2/3] media: i2c: ov5675: Support the OV5678 RGB-IR
 variant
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
Message-Id: <20261230-ov5678-v1-2-91feaab34ca3@gmail.com>
References: <20261230-ov5678-v1-0-91feaab34ca3@gmail.com>
In-Reply-To: <20261230-ov5678-v1-0-91feaab34ca3@gmail.com>
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org, Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Quentin Schulz <quentin.schulz@theobroma-systems.com>, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798568987; l=7235;
 i=dingdang66686@gmail.com; s=ov5678; h=from:subject:message-id;
 bh=cBYQ/1QhsvgNUkQowvipBLGOF7tPyar4UnrQYhGRpVU=;
 b=Z1SmgUvZpUFf8sL2Q++W9hkKAb+Y6rGzXSegSHxZ3MD7MORNQqcp+3bTgIY9ENLBkLo9azZUG
 HcjZW8wbrgMDYaEVuR7kzC6OSIoY/Ggydb1TCm0wl3Ga/qIwGMPWCQL
X-Developer-Key: i=dingdang66686@gmail.com; a=ed25519;
 pk=EQpZiCg1Nea/9BNwQR6rqssB9v/HaQ7bP4C+vk4NhBQ=
X-Endpoint-Received: by B4 Relay for dingdang66686@gmail.com/ov5678 with
 auth_id=2041
X-Original-From: dingdang66686 <dingdang66686@gmail.com>
Reply-To: dingdang66686@gmail.com
Content-Transfer-Encoding: 7bit

From: dingdang66686 <dingdang66686@gmail.com>

The OV5678 reports chip ID 0x5675. Select the PLL and frame
lengths using firmware match data for both ACPI and Device Tree.
Keep the original mode tables immutable and substitute the two
VTS bytes in their original positions for OV5678 only.

Use the variant name for the media entity. Allow the ACPI bridge
to supply a missing endpoint later, but reject a missing endpoint
on Device Tree.

The current RAW10 bus code reflects the transport used on the
Yoga Duet 7. The 4x4 RGB-IR mosaic needs separate processing.

Signed-off-by: dingdang66686 <dingdang66686@gmail.com>
---
 drivers/media/i2c/Kconfig  |  4 +--
 drivers/media/i2c/ov5675.c | 80 ++++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 75 insertions(+), 9 deletions(-)

diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
index 25fca08..b8845e7 100644
--- a/drivers/media/i2c/Kconfig
+++ b/drivers/media/i2c/Kconfig
@@ -681,10 +681,10 @@ config VIDEO_OV5670
 	  module will be called ov5670.
 
 config VIDEO_OV5675
-	tristate "OmniVision OV5675 sensor support"
+	tristate "OmniVision OV5675 and OV5678 sensor support"
 	help
 	  This is a Video4Linux2 sensor driver for the OmniVision
-	  OV5675 camera.
+	  OV5675 and OV5678 cameras.
 
 	  To compile this driver as a module, choose M here: the
 	  module will be called ov5675.
diff --git a/drivers/media/i2c/ov5675.c b/drivers/media/i2c/ov5675.c
index 47837d1..88baf38 100644
--- a/drivers/media/i2c/ov5675.c
+++ b/drivers/media/i2c/ov5675.c
@@ -8,6 +8,7 @@
 #include <linux/i2c.h>
 #include <linux/module.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/regulator/consumer.h>
 #include <linux/unaligned.h>
 
@@ -138,6 +139,17 @@ static const struct ov5675_reg mipi_data_rate_900mbps[] = {
 	{0x030d, 0x26},
 };
 
+static const struct ov5675_reg ov5678_900mbps[] = {
+	{0x0103, 0x01},
+	{0x0100, 0x00},
+	{0x0300, 0x07},
+	{0x0301, 0x01},
+	{0x0302, 0x77},
+	{0x0303, 0x00},
+	{0x030b, 0x02},
+	{0x030d, 0x4b},
+};
+
 static const struct ov5675_reg mode_2592x1944_regs[] = {
 	{0x3002, 0x21},
 	{0x3107, 0x23},
@@ -492,7 +504,25 @@ static const struct ov5675_mode supported_modes[] = {
 	}
 };
 
+/* OV5678 reports the same chip ID, but requires different PLL and VTS. */
+struct ov5675_variant {
+	const char *name;
+	struct ov5675_reg_list pll;
+	u16 vts[ARRAY_SIZE(supported_modes)];
+};
+
+static const struct ov5675_variant ov5678_variant = {
+	.name = "ov5678",
+	.pll = {
+		.regs = ov5678_900mbps,
+		.num_of_regs = ARRAY_SIZE(ov5678_900mbps),
+	},
+	.vts = { 2000, 1014 },
+};
+
 struct ov5675 {
+	const struct ov5675_variant *variant;
+	const struct ov5675_mode *modes;
 	struct device *dev;
 
 	struct v4l2_subdev sd;
@@ -590,8 +620,17 @@ static int ov5675_write_reg_list(struct ov5675 *ov5675,
 	int ret;
 
 	for (i = 0; i < r_list->num_of_regs; i++) {
-		ret = ov5675_write_reg(ov5675, r_list->regs[i].address, 1,
-				       r_list->regs[i].val);
+		u16 addr = r_list->regs[i].address;
+		u8 value = r_list->regs[i].val;
+
+		/* Preserve the order of the two VTS writes in the mode table. */
+		if (ov5675->variant && r_list == &ov5675->cur_mode->reg_list) {
+			if (addr == OV5675_REG_VTS)
+				value = ov5675->cur_mode->vts_def >> 8;
+			else if (addr == OV5675_REG_VTS + 1)
+				value = ov5675->cur_mode->vts_def & 0xff;
+		}
+		ret = ov5675_write_reg(ov5675, addr, 1, value);
 		if (ret) {
 			dev_err_ratelimited(ov5675->dev,
 				    "failed to write reg 0x%4.4x. error = %d",
@@ -900,7 +939,10 @@ static int ov5675_start_streaming(struct ov5675 *ov5675)
 		return ret;
 
 	link_freq_index = ov5675->cur_mode->link_freq_index;
-	reg_list = &link_freq_configs[link_freq_index].reg_list;
+	if (ov5675->variant)
+		reg_list = &ov5675->variant->pll;
+	else
+		reg_list = &link_freq_configs[link_freq_index].reg_list;
 	ret = ov5675_write_reg_list(ov5675, reg_list);
 	if (ret) {
 		dev_err(ov5675->dev, "failed to set plls");
@@ -1023,7 +1065,7 @@ static int ov5675_set_format(struct v4l2_subdev *sd,
 	const struct ov5675_mode *mode;
 	s32 vblank_def, h_blank;
 
-	mode = v4l2_find_nearest_size(supported_modes,
+	mode = v4l2_find_nearest_size(ov5675->modes,
 				      ARRAY_SIZE(supported_modes), width,
 				      height, fmt->format.width,
 				      fmt->format.height);
@@ -1135,7 +1177,7 @@ static int ov5675_open(struct v4l2_subdev *sd, struct v4l2_subdev_fh *fh)
 	struct ov5675 *ov5675 = to_ov5675(sd);
 
 	mutex_lock(&ov5675->mutex);
-	ov5675_update_pad_format(&supported_modes[0],
+	ov5675_update_pad_format(&ov5675->modes[0],
 				 v4l2_subdev_state_get_format(fh->state, 0));
 	mutex_unlock(&ov5675->mutex);
 
@@ -1184,6 +1226,9 @@ static int ov5675_get_hwcfg(struct ov5675 *ov5675)
 
 	ep = fwnode_graph_get_endpoint_by_id(fwnode, 0, 0,
 					     FWNODE_GRAPH_ENDPOINT_NEXT);
+	if (!ep && ov5675->variant)
+		return is_acpi_device_node(fwnode) ? -EPROBE_DEFER : -EINVAL;
+
 	ret = v4l2_fwnode_endpoint_alloc_parse(ep, &bus_cfg);
 	fwnode_handle_put(ep);
 	if (ret)
@@ -1281,12 +1326,31 @@ static int ov5675_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	ov5675->dev = &client->dev;
+	ov5675->variant = device_get_match_data(ov5675->dev);
+	ov5675->modes = supported_modes;
+	if (ov5675->variant) {
+		struct ov5675_mode *modes;
+		unsigned int i;
+
+		modes = devm_kmemdup(ov5675->dev, supported_modes,
+				     sizeof(supported_modes), GFP_KERNEL);
+		if (!modes)
+			return -ENOMEM;
+		for (i = 0; i < ARRAY_SIZE(supported_modes); i++) {
+			modes[i].vts_def = ov5675->variant->vts[i];
+			modes[i].vts_min = modes[i].vts_def;
+		}
+		ov5675->modes = modes;
+	}
 
 	ret = ov5675_get_hwcfg(ov5675);
 	if (ret)
 		return ret;
 
 	v4l2_i2c_subdev_init(&ov5675->sd, client, &ov5675_subdev_ops);
+	if (ov5675->variant)
+		v4l2_i2c_subdev_set_name(&ov5675->sd, client,
+					 ov5675->variant->name, NULL);
 
 	ret = ov5675_power_on(ov5675->dev);
 	if (ret) {
@@ -1304,7 +1368,7 @@ static int ov5675_probe(struct i2c_client *client)
 	}
 
 	mutex_init(&ov5675->mutex);
-	ov5675->cur_mode = &supported_modes[0];
+	ov5675->cur_mode = &ov5675->modes[0];
 	ret = ov5675_init_controls(ov5675);
 	if (ret) {
 		dev_err(ov5675->dev, "failed to init controls: %d", ret);
@@ -1356,6 +1420,7 @@ static const struct dev_pm_ops ov5675_pm_ops = {
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id ov5675_acpi_ids[] = {
 	{ .id = "OVTI5675" },
+	{ .id = "OVTI5678", .driver_data = (kernel_ulong_t)&ov5678_variant },
 	{ }
 };
 
@@ -1364,6 +1429,7 @@ MODULE_DEVICE_TABLE(acpi, ov5675_acpi_ids);
 
 static const struct of_device_id ov5675_of_match[] = {
 	{ .compatible = "ovti,ov5675", },
+	{ .compatible = "ovti,ov5678", .data = &ov5678_variant },
 	{ /* sentinel */ },
 };
 MODULE_DEVICE_TABLE(of, ov5675_of_match);
@@ -1383,5 +1449,5 @@ static struct i2c_driver ov5675_i2c_driver = {
 module_i2c_driver(ov5675_i2c_driver);
 
 MODULE_AUTHOR("Shawn Tu");
-MODULE_DESCRIPTION("OmniVision OV5675 sensor driver");
+MODULE_DESCRIPTION("OmniVision OV5675/OV5678 sensor driver");
 MODULE_LICENSE("GPL v2");

-- 
2.98.0


