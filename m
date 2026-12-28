Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462873;
	b=q0OmPuWkOOafiRbPYN5sAgNyBE71EWzbpY6CKdvKyiBhaPbRgTVLO3P+4WDeN3twGSC7
	 C2iqwYdb5RMZQE3DsxxLkyt2rvUvyZMTPe0jbxQsPnFjoSlr2KsSVtq4vThgnn2z+j8Xs
	 MGIOVK/Yb7ziIOCMaTzcwrJSe6TmqLYn/COIprhsgPIDzSRXaYSVsTnRQhMsKBq+QApLP
	 fgN0n/6m0+ITHEX4oZTp/Fho8+ZdMubUx6a+lTgsepsSEgRbDXYNomeTkoae1qq3qWHDs
	 6KSm0vzN2L+EjJMQlhMI7N0GP1qgkyGbjmUS4Kac86/2vSkOvEvEuT23Jv3WdhThVgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462873;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=mi3oYML6xaz+2NOsIIBoxN9xITOgdd3INeD4m89PyuI=;
	b=NPPcrww1kcb0EsQgIf3cfrAS7ifh9tAhzEpidiZl63cvINbVnoOdpGZR/+Jc2FTbkEum
	 2wb6pMMHhHM8u06RLrsiSrjBBqgnVMZmNA6f9HjltMZDlJO3PI4u+P6drX+SoYoEygjPG
	 EgFjGSoLI+q7JAfrVgTfNC8tFeGHoWPAEHpv6mR7Xx5iJWxpeT8gEdQelaQpa81m9Wgfm
	 VAG1JvgkfKab+t6aNfQR2QIF+9CYdUSlad+JZ6lsxLuUJJ3aUN3T9zrNtJt/LJ/SVhr/q
	 TUWFljV+O5Y6F/UiECSmqoPhAUbtsTsfCzCoJ+/Vza8tCumV22zN2ysEru5Ql9SupAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="mAOk/X9e";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92256606A682;
	Mon, 28 Dec 2026 13:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92256606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mAOk/X9e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=mi
	3oYML6xaz+2NOsIIBoxN9xITOgdd3INeD4m89PyuI=; b=mAOk/X9eyMYfsCDho9
	NfbHT3x4S74Cfk/yDvi+V/uM62CAZUZY8ra67ZDWsODTukcDUgxOKVcHZOtwzI73
	q4+Jb1P0lHtUixTWQMbMVs5+XlQ8UpDKa69WwYAESD9kMyV9IbqjokF8iQk5bbbC
	Gu0O5QpKQje2ljxM56vmChV8o=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD33+B_XTJrdcNXRQ--.11203S2;
	Mon, 28 Dec 2026 21:00:48 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: mchehab@kernel.org
Cc: j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	hverkuil+cisco@kernel.org,
	arpith99@gmail.com,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/3] media: i2c: y700-camera: add GT9768 VCM power and focus control
Date: Mon, 28 Dec 2026 21:00:43 +0800
Message-ID: <20261228130043.4211-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-09-media-camera-cover-20261228@163.com>
References: <river-09-media-camera-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD33+B_XTJrdcNXRQ--.11203S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JryUCr13Aw1fXw47JF4kCrg_yoW7Gw47pa
	1UAryYkr40qFWfWFsrAr4qyF1fWws2qa4xt3yxW3Zavr13Kr1UGFyxKFyFkFn3Cr97GFW2
	vrs0yF4xuF1jkr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jajgcUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7ADe4msyXYAryQAA32

---
 drivers/media/i2c/y700-camera.c | 103 +++++++++++++++++++++++++++++++-
 1 file changed, 102 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/y700-camera.c b/drivers/media/i2c/y700-camera.c
index cb7df6f02..95c9b3221 100644
--- a/drivers/media/i2c/y700-camera.c
+++ b/drivers/media/i2c/y700-camera.c
@@ -107,6 +107,7 @@ struct y700_sensor {
 	struct clk *mclk;
 	struct gpio_desc *reset;
 	struct regulator_bulk_data supplies[3];
+	struct regulator *vaf;		/* rear GT9768 VCM, PM8150A L7 */
 
 	struct v4l2_subdev sd;
 	struct media_pad pad;
@@ -115,6 +116,7 @@ struct y700_sensor {
 	struct v4l2_ctrl *pixel_rate;
 	struct v4l2_ctrl *exposure;
 	struct v4l2_ctrl *analog_gain;
+	struct v4l2_ctrl *focus;
 	s64 link_freq_menu[1];
 	struct mutex lock;
 };
@@ -172,6 +174,59 @@ static int y700_write(struct y700_sensor *s, u16 reg, u8 value)
 	return 0;
 }
 
+/* 1-byte register address devices on the same CCI bus (GT9768 VCM). */
+static int y700_write_addr(struct y700_sensor *s, u16 addr, u8 reg, u8 value)
+{
+	struct i2c_client *client = s->client;
+	u8 buf[2] = { reg, value };
+	struct i2c_msg msg = {
+		.addr = addr,
+		.flags = 0,
+		.len = sizeof(buf),
+		.buf = buf,
+	};
+	int ret;
+
+	ret = i2c_transfer(client->adapter, &msg, 1);
+	if (ret < 0)
+		return ret;
+	return ret == 1 ? 0 : -EIO;
+}
+
+/* GT9768 initSetting from TXD_ov13b10.bin (actuatorDriver regSetting). */
+static const struct y700_reg gt9768_init[] = {
+	{ 0x02, 0x00 },
+	{ 0x03, 0x00 },
+	{ 0x04, 0x00 },
+	{ 0x06, 0x00 },
+	{ 0x07, 0x01 },
+	{ 0x08, 0x20 },
+	{ 0x09, 0x00 },
+	{ 0x0a, 0x00 },
+};
+
+#define GT9768_I2C_ADDR	0x0c
+
+static int y700_vcm_init(struct y700_sensor *s)
+{
+	unsigned int i;
+	int ret;
+
+	/* VAF is already enabled by the OV13B10 power sequence. */
+	for (i = 0; i < ARRAY_SIZE(gt9768_init); i++) {
+		ret = y700_write_addr(s, GT9768_I2C_ADDR, gt9768_init[i].addr,
+				      gt9768_init[i].val);
+		if (ret) {
+			dev_err(s->dev, "GT9768 init write %02x failed: %d\n",
+				gt9768_init[i].addr, ret);
+			return ret;
+		}
+		usleep_range(100, 150);
+	}
+
+	return 0;
+}
+
 static int y700_write_table(struct y700_sensor *s, const struct y700_reg *regs,
 			    unsigned int num)
 {
@@ -218,11 +273,24 @@ static int y700_power_on(struct device *dev)
 		if (ret)
 			goto ov_err_vio;
 
+		/*
+		 * OV13B10 stock power-up sequence enables VAF after MCLK and
+		 * before releasing reset (the VCM and sensor share the I2C
+		 * bus).  The rail range comes from DTBO qcom,actuator0:
+		 * 2,856,000..3,104,000 uV, matching vreg_l7c_2p85.
+		 */
+		if (s->vaf) {
+			ret = regulator_enable(s->vaf);
+			if (ret)
+				goto ov_err_clk;
+		}
 		usleep_range(10000, 10500);
 		gpiod_set_value_cansleep(s->reset, 0);
 		usleep_range(2000, 2500);
 		return 0;
 
+ov_err_clk:
+		clk_disable_unprepare(s->mclk);
 ov_err_vio:
 		regulator_disable(s->supplies[2].consumer);
 ov_err_vdig:
@@ -272,6 +340,8 @@ static int y700_power_off(struct device *dev)
 		gpiod_set_value_cansleep(s->reset, 1);
 		usleep_range(2000, 2500);
 		clk_disable_unprepare(s->mclk);
+		if (s->vaf)
+			regulator_disable(s->vaf);
 		regulator_disable(s->supplies[2].consumer);
 		regulator_disable(s->supplies[1].consumer);
 		regulator_disable(s->supplies[0].consumer);
@@ -361,6 +431,19 @@ static int y700_apply_controls(struct y700_sensor *s)
 			return ret;
 	}
 
+	if (s->variant->id == Y700_OV13B10 && s->focus) {
+		u16 dac = clamp_t(u16, s->focus->val, 0, 1023);
+
+		ret = y700_write_addr(s, GT9768_I2C_ADDR, 0x03, dac >> 8);
+		if (ret)
+			return ret;
+		usleep_range(100, 150);
+		ret = y700_write_addr(s, GT9768_I2C_ADDR, 0x04, dac & 0xff);
+		if (ret)
+			return ret;
+		usleep_range(100, 150);
+	}
+
 	return 0;
 }
 
@@ -378,6 +461,12 @@ static int y700_start_streaming(struct y700_sensor *s)
 		return ret;
 	usleep_range(10000, 10500);
 
+	if (s->variant->id == Y700_OV13B10) {
+		ret = y700_vcm_init(s);
+		if (ret)
+			return ret;
+	}
+
 	ret = y700_apply_controls(s);
 	if (ret)
 		return ret;
@@ -548,7 +637,7 @@ static int y700_init_controls(struct y700_sensor *s)
 
 	s->link_freq_menu[0] = s->mode->link_freq;
 
-	v4l2_ctrl_handler_init(hdl, 4);
+	v4l2_ctrl_handler_init(hdl, 5);
 	s->link_freq = v4l2_ctrl_new_int_menu(hdl, &y700_ctrl_ops,
 					      V4L2_CID_LINK_FREQ, 0, 0,
 					      s->link_freq_menu);
@@ -573,6 +662,9 @@ static int y700_init_controls(struct y700_sensor *s)
 		s->analog_gain = v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
 						   V4L2_CID_ANALOGUE_GAIN,
 						   0x80, 0x7c0, 1, 0x3e0);
+		s->focus = v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
+					     V4L2_CID_FOCUS_ABSOLUTE,
+					     0, 1023, 1, 0x200);
 	}
 
 	ret = hdl->error;
@@ -656,6 +748,15 @@ static int y700_get_resources(struct y700_sensor *s)
 	if (ret)
 		return dev_err_probe(s->dev, ret, "failed to get regulators\n");
 
+	if (s->variant->id == Y700_OV13B10) {
+		s->vaf = devm_regulator_get(s->dev, "vaf");
+		if (IS_ERR(s->vaf))
+			return dev_err_probe(s->dev, PTR_ERR(s->vaf),
+					     "failed to get VAF regulator\n");
+		dev_info(s->dev, "VAF supply ready (boot voltage %d uV)\n",
+			 regulator_get_voltage(s->vaf));
+	}
+
 	return 0;
 }
 
-- 
2.43.0

