Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621339;
	b=bReY/3XfO51SgpE0JkSdGV0JTYN7hYljdX+H7wBG2SSOw596AUZbgVRT+opdevKGZ9r7
	 +Pd3/dtzj0kyTc7TVWYslzcciwg+P7/GVpEyvp6qQha9yYPT3W0BZCaRuJ0z9qo1mn0XF
	 fyZniWj9tjbNOpHUGJfoJCPPNLuOaPoWqfxXPFsFtRbaILJeKyIY+yjFuVGExgsvj+2Gv
	 /glkfMvyH5NWDU9OXOEI96zSw56cABfObWO63vnriEdmt7wiy11ebZUFlrrXEMx6+ehmV
	 EI8oWFvMwS/uwHiZeQdksaxSgSkNw3rjp5z1PwIV+kSoGKZnYX7kCorsSPAxkWEZJzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621339;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=r7hwug8iGl86rnjTRmsd/oNfWp+rzf59SeuVibuV8og=;
	b=gnzWiR5O2nhaGyiNxXg2wiOPj4AWmbtgVzMHk7+BG75bjw1MIXFNESU7M/Xi2NMP13kF
	 XXHQiLcSHe/tHW3yn0x1gGBYDmk6qYLJ15eb1VVsDkzgT5abGcAVkk5Yy4lWTb/AN68jT
	 Vb626sahW8D6UvgVUHX6o51V0t97XN3F+bgu9wxqy8uY11AB+O9KzNCwxbYAlJACM+0th
	 rtFBMNIwncTvMOfNoAae5Ou3WQorWlA3kwEU7mZs+aRSU8yK+IhRU3tnIeHnmyoq8JfER
	 R/nTmykeq7zNNuXZ39Ervonl1yTxqaZ7qnHGl5135z5VIY6uMUSV2I1tbVfVC7B9hww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mcgNU2e5;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857D8606A683;
	Wed, 30 Dec 2026 09:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857D8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mcgNU2e5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=r7hwug8iGl86rnjTRmsd/oNfWp+rzf59SeuVibuV8og=;
	b=mcgNU2e5Sug0vQNieZMaqery6DBp6ARfV/i/HQJtqZzHAby6VI6OqfWgRx1TyZ
	vG8w581gEnXUaeRz7s1ISIxoNcWP0LQ8mcHVTEzVpv9fkMJOWY7ZxrJ0cXvbUdEh
	IE5uszELh82Io5Ous3TwB/r4TjFY0zRPKu8+XUZOytu8Y=
Received: from NUCI9.lan (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBXN3t+yDRr7MkLNQ--.62633S4;
	Wed, 30 Dec 2026 17:01:54 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: mchehab@kernel.org
Cc: sakari.ailus@linux.intel.com, hverkuil+cisco@kernel.org,
 linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com
Subject: [RFC PATCH v4 2/3] media: i2c: y700-camera: add GT9768 VCM power and
 focus control
Date: Wed, 30 Dec 2026 17:01:54 +0800
Message-ID: <179862131401.2440.2201445859287109298@163.com>
In-Reply-To: <179862131087.2440.5250241404471846995@163.com>
References: <179862131087.2440.5250241404471846995@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PCgvCgBXN3t+yDRr7MkLNQ--.62633S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxuw1DWFW8tFW5Ar4rKFyfWFg_yoW7ury3pa
	1UJryYkr10qrZ3WFs7AF4qkF1fWw4Iqay7t3yIg3ZxZw13Gr1UGFyxtFyFvFs5Cr97GF42
	yrs0yF4xuF4j9r7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-EfOUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wI6Pms0yIIH9wAA3I

The rear OV13B10 module includes a GT9768 voice-coil motor on the same
CCI bus at 7-bit address 0x0c. The module's VAF rail is supplied by
PM8150A L7 and must be enabled after MCLK and before releasing reset,
but the driver did not initialize the motor or expose focus control.

Add the GT9768 init sequence, enable the VAF rail in the power-up
sequence, and expose a V4L2_CID_FOCUS_ABSOLUTE control (0..1023, default
512). The DAC is updated when streaming starts and when the control
changes, allowing userspace to run an autofocus sweep.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support: the GT9768 responds at
0x0c, DAC writes move the lens, and the autofocus sweep produces a
sharp rear-camera image.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 drivers/media/i2c/y700-camera.c | 99 ++++++++++++++++++++++++++++++++-
 1 file changed, 98 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/y700-camera.c b/drivers/media/i2c/y700-camera.c
index b2f74ec..869f3a4 100644
--- a/drivers/media/i2c/y700-camera.c
+++ b/drivers/media/i2c/y700-camera.c
@@ -107,6 +107,7 @@ struct y700_sensor {
 	struct clk *mclk;
 	struct gpio_desc *reset;
 	struct regulator_bulk_data supplies[3];
+	struct regulator *vaf;		/* GT9768 VCM supply */
=20
 	struct v4l2_subdev sd;
 	struct media_pad pad;
@@ -115,6 +116,7 @@ struct y700_sensor {
 	struct v4l2_ctrl *pixel_rate;
 	struct v4l2_ctrl *exposure;
 	struct v4l2_ctrl *analog_gain;
+	struct v4l2_ctrl *focus;
 	s64 link_freq_menu[1];
 	/* Protects the sensor state and V4L2 control handler. */
 	struct mutex lock;
@@ -173,6 +175,59 @@ static int y700_write(struct y700_sensor *s, u16 reg, u8=
 value)
 	return 0;
 }
=20
+/* 1-byte register address devices on the same CCI bus (GT9768 VCM). */
+static int y700_write_addr(struct y700_sensor *s, u16 addr, u8 reg, u8 value)
+{
+	struct i2c_client *client =3D s->client;
+	u8 buf[2] =3D { reg, value };
+	struct i2c_msg msg =3D {
+		.addr =3D addr,
+		.flags =3D 0,
+		.len =3D sizeof(buf),
+		.buf =3D buf,
+	};
+	int ret;
+
+	ret =3D i2c_transfer(client->adapter, &msg, 1);
+	if (ret < 0)
+		return ret;
+	return ret =3D=3D 1 ? 0 : -EIO;
+}
+
+/* GT9768 initSetting from TXD_ov13b10.bin (actuatorDriver regSetting). */
+static const struct y700_reg gt9768_init[] =3D {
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
+	for (i =3D 0; i < ARRAY_SIZE(gt9768_init); i++) {
+		ret =3D y700_write_addr(s, GT9768_I2C_ADDR, gt9768_init[i].addr,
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
 static int y700_write_table(struct y700_sensor *s, const struct y700_reg *re=
gs,
 			    unsigned int num)
 {
@@ -219,11 +274,22 @@ static int y700_power_on(struct device *dev)
 		if (ret)
 			goto ov_err_vio;
=20
+		/*
+		 * The GT9768 VCM shares the I2C bus with the OV13B10.
+		 * Enable VAF after MCLK and before releasing reset.
+		 */
+		if (s->vaf) {
+			ret =3D regulator_enable(s->vaf);
+			if (ret)
+				goto ov_err_clk;
+		}
 		usleep_range(10000, 10500);
 		gpiod_set_value_cansleep(s->reset, 0);
 		usleep_range(2000, 2500);
 		return 0;
=20
+ov_err_clk:
+		clk_disable_unprepare(s->mclk);
 ov_err_vio:
 		regulator_disable(s->supplies[2].consumer);
 ov_err_vdig:
@@ -273,6 +339,8 @@ static int y700_power_off(struct device *dev)
 		gpiod_set_value_cansleep(s->reset, 1);
 		usleep_range(2000, 2500);
 		clk_disable_unprepare(s->mclk);
+		if (s->vaf)
+			regulator_disable(s->vaf);
 		regulator_disable(s->supplies[2].consumer);
 		regulator_disable(s->supplies[1].consumer);
 		regulator_disable(s->supplies[0].consumer);
@@ -362,6 +430,19 @@ static int y700_apply_controls(struct y700_sensor *s)
 			return ret;
 	}
=20
+	if (s->variant->id =3D=3D Y700_OV13B10 && s->focus) {
+		u16 dac =3D clamp_t(u16, s->focus->val, 0, 1023);
+
+		ret =3D y700_write_addr(s, GT9768_I2C_ADDR, 0x03, dac >> 8);
+		if (ret)
+			return ret;
+		usleep_range(100, 150);
+		ret =3D y700_write_addr(s, GT9768_I2C_ADDR, 0x04, dac & 0xff);
+		if (ret)
+			return ret;
+		usleep_range(100, 150);
+	}
+
 	return 0;
 }
=20
@@ -379,6 +460,12 @@ static int y700_start_streaming(struct y700_sensor *s)
 		return ret;
 	usleep_range(10000, 10500);
=20
+	if (s->variant->id =3D=3D Y700_OV13B10) {
+		ret =3D y700_vcm_init(s);
+		if (ret)
+			return ret;
+	}
+
 	ret =3D y700_apply_controls(s);
 	if (ret)
 		return ret;
@@ -550,7 +637,7 @@ static int y700_init_controls(struct y700_sensor *s)
=20
 	s->link_freq_menu[0] =3D s->mode->link_freq;
=20
-	v4l2_ctrl_handler_init(hdl, 4);
+	v4l2_ctrl_handler_init(hdl, 5);
 	hdl->lock =3D &s->lock;
 	s->link_freq =3D v4l2_ctrl_new_int_menu(hdl, &y700_ctrl_ops,
 					      V4L2_CID_LINK_FREQ, 0, 0,
@@ -576,6 +663,9 @@ static int y700_init_controls(struct y700_sensor *s)
 		s->analog_gain =3D v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
 						   V4L2_CID_ANALOGUE_GAIN,
 						   0x80, 0x7c0, 1, 0x3e0);
+		s->focus =3D v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
+					     V4L2_CID_FOCUS_ABSOLUTE,
+					     0, 1023, 1, 0x200);
 	}
=20
 	ret =3D hdl->error;
@@ -659,6 +749,13 @@ static int y700_get_resources(struct y700_sensor *s)
 	if (ret)
 		return dev_err_probe(s->dev, ret, "failed to get regulators\n");
=20
+	if (s->variant->id =3D=3D Y700_OV13B10) {
+		s->vaf =3D devm_regulator_get(s->dev, "vaf");
+		if (IS_ERR(s->vaf))
+			return dev_err_probe(s->dev, PTR_ERR(s->vaf),
+					     "failed to get VAF regulator\n");
+	}
+
 	return 0;
 }
=20
--=20
2.43.0

