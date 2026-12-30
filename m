Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621340;
	b=5TtFV7UoPV2jwvqSVgLUF0wyWQllXMCHQMTksUUcCsmvnwAy+tg4N6Yr2Mn0TY1hfwPx
	 NXxl7Pt+jm0pgnAzbM1OrQUpNGb2MwJY7ajiM45ldK8BJBNoU2nKoVDgvKl1OyeWEaslG
	 g7od5QzMoMryBm1XJTYPeFCa3Xwrb+ozEIeVKfY+JRw+/Yn2kcAmBw+781bi9tIq/GI+P
	 rajbS9UuiCPJvfKLYBvdmKJp/xrd3x3B/KBIoElf2ZX9TRiPa6btSB224vEvVuT55vfuH
	 /pIo+LrYU89XQsS171jKDFaDEIGGeqS16jvxr3bgoDpP9YvlZ+eTZsvKgYbXSkQa5kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621340;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7xBdVPG3w83pMpcvoKw3Z4boOtPLGuxGBG+EHi1M4cw=;
	b=L2zva13EI9HOqEQxAKriCwT4BPLr1lgDT+T4wY8Swfuo690uqZaMbU16TtuN+EjPuPIq
	 kO6SfTnBut7LI38ePVZAmhQ7EWQC8I6+04YVBWg9nEm3KusaZ+Jgr8Sl5YllgmiV+yxkY
	 6lz55VtKi4a/aaX+Eha9IewSk/wK/OUUR47BIfr56xMvNgU+dwOEPzBllqBXSAkwDFzpa
	 FXOgJraS8KPAp33RL+C7/hzi6PDAOMZjgHDLm6xn9Bvj1GAhkRxGFT71Adf1hwNFJxBVH
	 vpnqtKWsY/wSlloiRx4Vi8k73MQVLq9sxyWEVL7p/+iXG9kggGjkIQJQ9OFr9hDo6dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R+rkkQTo;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CE4606A682;
	Wed, 30 Dec 2026 09:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0CE4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R+rkkQTo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=7xBdVPG3w83pMpcvoKw3Z4boOtPLGuxGBG+EHi1M4cw=;
	b=R+rkkQToGJbfKoofc8jVp0glvt+QQtiqH0SSJZEVIG9K3hxVzWYul5leF621Jk
	L3BT/rJnmCum4YB3hv/YCZxunUmAuMJTdtGx3zsSwyA13iTJ/95pFly88ttaG+Pj
	wvtxqzxBH6UTCwHRYfBx0VrX3UiM0GyA2vcQGKES5CEP0=
Received: from NUCI9.lan (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBXN3t+yDRr7MkLNQ--.62633S3;
	Wed, 30 Dec 2026 17:01:51 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: mchehab@kernel.org
Cc: sakari.ailus@linux.intel.com, hverkuil+cisco@kernel.org,
 linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com
Subject:
 [RFC PATCH v4 1/3] media: i2c: add Y700 S5K4H7 and OV13B10 sensor driver
Date: Wed, 30 Dec 2026 17:01:51 +0800
Message-ID: <179862131139.2440.625485353130738725@163.com>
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
X-CM-TRANSID:PCgvCgBXN3t+yDRr7MkLNQ--.62633S3
X-Coremail-Antispam: 1Uf129KBjvAXoWfWw47KFyxJF4fuF48Ar1rCrg_yoW5Aw4Uto
	Z7Jw45Ja18WF1xuryxtr18Jw4293ykG345Aws5GrsxZFykAayftF47Kw45Xa429F1Ykr1f
	Cw4Iqw1xAFW8ta97n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUcXo7DUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7B85PWs0yH8IlgAA3B

The Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) has an S5K4H7 front
sensor and an OV13B10 rear sensor on the Qualcomm CCI bus. The existing
ov13b10 driver is ACPI-only, expects a 19.2 MHz external clock, and does
not support this board's 24 MHz MCLK, DT power/reset description, or its
528 MHz link frequency.

Add a DT-based V4L2 sensor driver for the two Y700 camera modules, using
register tables extracted from the device's stock sensor modules. It
supports the 24 MHz MCLK, the board power and reset GPIOs, the 356 MHz
S5K4H7 and 528 MHz OV13B10 links, exposure and gain controls, and the
3264x2448 front / 4208x3120 rear modes. The control handler shares the
sensor mutex, and removal powers off an active sensor before disabling
runtime PM.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support: both sensors probe with the
expected chip IDs, capture frames through CAMSS, and save JPEG images.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 MAINTAINERS                          |   7 +
 drivers/media/i2c/Kconfig            |   9 +
 drivers/media/i2c/Makefile           |   1 +
 drivers/media/i2c/y700-camera-regs.h | 289 ++++++++++
 drivers/media/i2c/y700-camera.c      | 831 +++++++++++++++++++++++++++
 5 files changed, 1137 insertions(+)
 create mode 100644 drivers/media/i2c/y700-camera-regs.h
 create mode 100644 drivers/media/i2c/y700-camera.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0b3feca..0b8591c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15504,6 +15504,13 @@ F:	drivers/hid/hid-lenovo-go-s.c
 F:	drivers/hid/hid-lenovo-go.c
 F:	drivers/hid/hid-lenovo.c
=20
+LENOVO LEGION Y700 CAMERA DRIVER
+M:	River Zhou <riverzhou2000@163.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+F:	drivers/media/i2c/y700-camera-regs.h
+F:	drivers/media/i2c/y700-camera.c
+
 LENOVO YOGA BOOK 9 KEYBOARD DOCK DRIVER
 M:	Dave Carey <carvsdriver@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
index 25fca08..c9729c4 100644
--- a/drivers/media/i2c/Kconfig
+++ b/drivers/media/i2c/Kconfig
@@ -891,6 +891,15 @@ config VIDEO_S5K6A3
 	  This is a V4L2 sensor driver for Samsung S5K6A3 raw
 	  camera sensor.
=20
+config VIDEO_Y700_CAMERA
+	tristate "Lenovo Legion Y700 (TB-9707F) S5K4H7 and OV13B10 sensors"
+	depends on I2C && OF
+	help
+	  V4L2 sensor driver for the front S5K4H7 and rear OV13B10 cameras
+	  on the Lenovo Legion Y700 Gen1 (TB-9707F).  The register tables are
+	  generated from the stock vendor sensor modules and the
+	  power/MCLK/reset wiring is described by the board DT.
+
 config VIDEO_S5KJN1
 	tristate "Samsung S5KJN1 sensor support"
 	select V4L2_CCI_I2C
diff --git a/drivers/media/i2c/Makefile b/drivers/media/i2c/Makefile
index 338b67f..62fb368 100644
--- a/drivers/media/i2c/Makefile
+++ b/drivers/media/i2c/Makefile
@@ -140,6 +140,7 @@ obj-$(CONFIG_VIDEO_S5K3M5) +=3D s5k3m5.o
 obj-$(CONFIG_VIDEO_S5K5BAF) +=3D s5k5baf.o
 obj-$(CONFIG_VIDEO_S5K6A3) +=3D s5k6a3.o
 obj-$(CONFIG_VIDEO_S5KJN1) +=3D s5kjn1.o
+obj-$(CONFIG_VIDEO_Y700_CAMERA) +=3D y700-camera.o
 obj-$(CONFIG_VIDEO_S5KJN5) +=3D s5kjn5.o
 obj-$(CONFIG_VIDEO_SAA6588) +=3D saa6588.o
 obj-$(CONFIG_VIDEO_SAA6752HS) +=3D saa6752hs.o
diff --git a/drivers/media/i2c/y700-camera-regs.h b/drivers/media/i2c/y700-ca=
mera-regs.h
new file mode 100644
index 0000000..f7ae6c6
--- /dev/null
+++ b/drivers/media/i2c/y700-camera-regs.h
@@ -0,0 +1,289 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Register tables generated from the stock TB-9707F camera modules:
+ *   qtech_s5k4h7.bin and TXD_ov13b10.bin (ZUI 15.0.418, vendor.img).
+ * Only verified register writes (16-bit address, 8-bit data) are kept.
+ * The two address-zero entries in the S5K4H7 template are not emitted.
+ * Do not edit by hand; regenerate with scripts/gen-y700-camera-tables.py.
+ */
+#ifndef __Y700_CAMERA_REGS_H
+#define __Y700_CAMERA_REGS_H
+
+struct y700_reg {
+	u16 addr;
+	u8 val;
+};
+
+static const struct y700_reg s5k4h7_init[] =3D {
+	{ 0x0100, 0x00 },
+	{ 0x0a02, 0x15 },
+	{ 0x0100, 0x00 },
+	{ 0x0b05, 0x01 },
+	{ 0x3074, 0x06 },
+	{ 0x3075, 0x2f },
+	{ 0x308b, 0x08 },
+	{ 0x308c, 0x0b },
+	{ 0x3081, 0x07 },
+	{ 0x307b, 0x85 },
+	{ 0x307a, 0x0a },
+	{ 0x3079, 0x0a },
+	{ 0x306e, 0x71 },
+	{ 0x306f, 0x28 },
+	{ 0x301f, 0x20 },
+	{ 0x306b, 0x9a },
+	{ 0x3091, 0x1f },
+	{ 0x30c4, 0x06 },
+	{ 0x3200, 0x09 },
+	{ 0x306a, 0x79 },
+	{ 0x30b0, 0xff },
+	{ 0x306d, 0x08 },
+	{ 0x3080, 0x00 },
+	{ 0x3929, 0x3f },
+	{ 0x3084, 0x16 },
+	{ 0x3070, 0x0f },
+	{ 0x3b45, 0x01 },
+	{ 0x30c2, 0x05 },
+	{ 0x3069, 0x87 },
+	{ 0x3924, 0x7f },
+	{ 0x3925, 0xfd },
+	{ 0x3c08, 0xff },
+	{ 0x3c09, 0xff },
+	{ 0x3c31, 0xff },
+	{ 0x3c32, 0xff },
+};
+
+static const struct y700_reg s5k4h7_mode0[] =3D {
+	{ 0x0100, 0x00 },
+	{ 0x0136, 0x18 },
+	{ 0x0137, 0x00 },
+	{ 0x0305, 0x06 },
+	{ 0x0306, 0x00 },
+	{ 0x0307, 0x8c },
+	{ 0x030d, 0x06 },
+	{ 0x030e, 0x00 },
+	{ 0x030f, 0xb2 },
+	{ 0x3c1f, 0x00 },
+	{ 0x3c17, 0x00 },
+	{ 0x3c1c, 0x05 },
+	{ 0x3c1d, 0x15 },
+	{ 0x0301, 0x04 },
+	{ 0x0820, 0x02 },
+	{ 0x0821, 0xc8 },
+	{ 0x0822, 0x00 },
+	{ 0x0823, 0x00 },
+	{ 0x0112, 0x0a },
+	{ 0x0113, 0x0a },
+	{ 0x0114, 0x03 },
+	{ 0x3906, 0x04 },
+	{ 0x0344, 0x00 },
+	{ 0x0345, 0x08 },
+	{ 0x0346, 0x00 },
+	{ 0x0347, 0x08 },
+	{ 0x0348, 0x0c },
+	{ 0x0349, 0xc7 },
+	{ 0x034a, 0x09 },
+	{ 0x034b, 0x97 },
+	{ 0x034c, 0x0c },
+	{ 0x034d, 0xc0 },
+	{ 0x034e, 0x09 },
+	{ 0x034f, 0x90 },
+	{ 0x0900, 0x00 },
+	{ 0x0901, 0x00 },
+	{ 0x0381, 0x01 },
+	{ 0x0383, 0x01 },
+	{ 0x0385, 0x01 },
+	{ 0x0387, 0x01 },
+	{ 0x0101, 0x00 },
+	{ 0x0340, 0x09 },
+	{ 0x0341, 0xe2 },
+	{ 0x0342, 0x0e },
+	{ 0x0343, 0x68 },
+	{ 0x0200, 0x0d },
+	{ 0x0201, 0xd8 },
+	{ 0x0202, 0x00 },
+	{ 0x0203, 0x02 },
+	{ 0x3400, 0x01 },
+};
+
+static const struct y700_reg ov13b10_init[] =3D {
+	{ 0x0103, 0x01 },
+	{ 0x0303, 0x01 },
+	{ 0x0305, 0x46 },
+	{ 0x0321, 0x00 },
+	{ 0x0323, 0x04 },
+	{ 0x0324, 0x01 },
+	{ 0x0325, 0x50 },
+	{ 0x0326, 0x81 },
+	{ 0x0327, 0x04 },
+	{ 0x3011, 0x7c },
+	{ 0x3012, 0x07 },
+	{ 0x3013, 0x32 },
+	{ 0x3107, 0x23 },
+	{ 0x3501, 0x0c },
+	{ 0x3502, 0x10 },
+	{ 0x3504, 0x08 },
+	{ 0x3508, 0x07 },
+	{ 0x3509, 0xc0 },
+	{ 0x3600, 0x16 },
+	{ 0x3601, 0x54 },
+	{ 0x3612, 0x4e },
+	{ 0x3620, 0x00 },
+	{ 0x3621, 0x68 },
+	{ 0x3622, 0x66 },
+	{ 0x3623, 0x03 },
+	{ 0x3662, 0x92 },
+	{ 0x3666, 0xbb },
+	{ 0x3667, 0x44 },
+	{ 0x366e, 0xff },
+	{ 0x366f, 0xf3 },
+	{ 0x3675, 0x44 },
+	{ 0x3676, 0x00 },
+	{ 0x367f, 0xe9 },
+	{ 0x3681, 0x32 },
+	{ 0x3682, 0x1f },
+	{ 0x3683, 0x0b },
+	{ 0x3684, 0x0b },
+	{ 0x3704, 0x0f },
+	{ 0x3706, 0x40 },
+	{ 0x3708, 0x3b },
+	{ 0x3709, 0x72 },
+	{ 0x370b, 0xa2 },
+	{ 0x3714, 0x24 },
+	{ 0x371a, 0x3e },
+	{ 0x3725, 0x42 },
+	{ 0x3739, 0x12 },
+	{ 0x3767, 0x00 },
+	{ 0x377a, 0x0d },
+	{ 0x3789, 0x18 },
+	{ 0x3790, 0x40 },
+	{ 0x3791, 0xa2 },
+	{ 0x37c2, 0x04 },
+	{ 0x37c3, 0xf1 },
+	{ 0x37d9, 0x0c },
+	{ 0x37da, 0x02 },
+	{ 0x37dc, 0x02 },
+	{ 0x37e1, 0x04 },
+	{ 0x37e2, 0x0a },
+	{ 0x3800, 0x00 },
+	{ 0x3801, 0x00 },
+	{ 0x3802, 0x00 },
+	{ 0x3803, 0x08 },
+	{ 0x3804, 0x10 },
+	{ 0x3805, 0x8f },
+	{ 0x3806, 0x0c },
+	{ 0x3807, 0x47 },
+	{ 0x3808, 0x10 },
+	{ 0x3809, 0x70 },
+	{ 0x380a, 0x0c },
+	{ 0x380b, 0x30 },
+	{ 0x380c, 0x04 },
+	{ 0x380d, 0x98 },
+	{ 0x380e, 0x0c },
+	{ 0x380f, 0x7c },
+	{ 0x3811, 0x0f },
+	{ 0x3813, 0x08 },
+	{ 0x3814, 0x01 },
+	{ 0x3815, 0x01 },
+	{ 0x3816, 0x01 },
+	{ 0x3817, 0x01 },
+	{ 0x381f, 0x08 },
+	{ 0x3820, 0x88 },
+	{ 0x3821, 0x00 },
+	{ 0x3822, 0x14 },
+	{ 0x3823, 0x18 },
+	{ 0x3827, 0x01 },
+	{ 0x382e, 0xe6 },
+	{ 0x3c80, 0x00 },
+	{ 0x3c87, 0x01 },
+	{ 0x3c8c, 0x19 },
+	{ 0x3c8d, 0x1c },
+	{ 0x3ca0, 0x00 },
+	{ 0x3ca1, 0x00 },
+	{ 0x3ca2, 0x00 },
+	{ 0x3ca3, 0x00 },
+	{ 0x3ca4, 0x50 },
+	{ 0x3ca5, 0x11 },
+	{ 0x3ca6, 0x01 },
+	{ 0x3ca7, 0x00 },
+	{ 0x3ca8, 0x00 },
+	{ 0x4008, 0x02 },
+	{ 0x4009, 0x0f },
+	{ 0x400a, 0x01 },
+	{ 0x400b, 0x19 },
+	{ 0x4011, 0x21 },
+	{ 0x4017, 0x08 },
+	{ 0x4019, 0x04 },
+	{ 0x401a, 0x58 },
+	{ 0x4032, 0x1e },
+	{ 0x4050, 0x02 },
+	{ 0x4051, 0x09 },
+	{ 0x405e, 0x00 },
+	{ 0x4066, 0x02 },
+	{ 0x4501, 0x00 },
+	{ 0x4502, 0x10 },
+	{ 0x4505, 0x00 },
+	{ 0x4800, 0x64 },
+	{ 0x481b, 0x3e },
+	{ 0x481f, 0x30 },
+	{ 0x4825, 0x34 },
+	{ 0x4837, 0x0e },
+	{ 0x484b, 0x01 },
+	{ 0x4883, 0x02 },
+	{ 0x5000, 0xff },
+	{ 0x5001, 0x0f },
+	{ 0x5045, 0x20 },
+	{ 0x5046, 0x20 },
+	{ 0x5047, 0xa4 },
+	{ 0x5048, 0x20 },
+	{ 0x5049, 0xa4 },
+};
+
+static const struct y700_reg ov13b10_mode0[] =3D {
+	{ 0x0305, 0x42 },
+	{ 0x0325, 0x50 },
+	{ 0x3501, 0x0c },
+	{ 0x3502, 0x10 },
+	{ 0x3662, 0x92 },
+	{ 0x3714, 0x24 },
+	{ 0x371a, 0x3e },
+	{ 0x3739, 0x12 },
+	{ 0x37c2, 0x04 },
+	{ 0x37d9, 0x0c },
+	{ 0x37e2, 0x0a },
+	{ 0x37e4, 0x04 },
+	{ 0x3800, 0x00 },
+	{ 0x3801, 0x00 },
+	{ 0x3802, 0x00 },
+	{ 0x3803, 0x08 },
+	{ 0x3804, 0x10 },
+	{ 0x3805, 0x8f },
+	{ 0x3806, 0x0c },
+	{ 0x3807, 0x47 },
+	{ 0x3808, 0x10 },
+	{ 0x3809, 0x70 },
+	{ 0x380a, 0x0c },
+	{ 0x380b, 0x30 },
+	{ 0x380c, 0x04 },
+	{ 0x380d, 0x98 },
+	{ 0x380e, 0x0c },
+	{ 0x380f, 0x7c },
+	{ 0x3811, 0x0f },
+	{ 0x3813, 0x08 },
+	{ 0x3814, 0x01 },
+	{ 0x3815, 0x01 },
+	{ 0x3816, 0x01 },
+	{ 0x3817, 0x01 },
+	{ 0x3820, 0x88 },
+	{ 0x3c8c, 0x19 },
+	{ 0x4008, 0x02 },
+	{ 0x4009, 0x0f },
+	{ 0x4050, 0x02 },
+	{ 0x4051, 0x09 },
+	{ 0x4501, 0x00 },
+	{ 0x4505, 0x00 },
+	{ 0x4837, 0x0f },
+	{ 0x5000, 0xff },
+	{ 0x5001, 0x0f },
+};
+
+#endif /* __Y700_CAMERA_REGS_H */
diff --git a/drivers/media/i2c/y700-camera.c b/drivers/media/i2c/y700-camera.c
new file mode 100644
index 0000000..b2f74ec
--- /dev/null
+++ b/drivers/media/i2c/y700-camera.c
@@ -0,0 +1,831 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Minimal mainline driver for the Lenovo Legion Y700 (TB-9707F) cameras.
+ *
+ * Register tables come from the stock vendor sensor-module binaries; the
+ * hardware wiring (GSBI/CCI bus, CSIPHY, MCLK, reset and rails) is document=
ed
+ * in docs/camera-bringup.md and comes from the local TB-9707F DTBO.
+ */
+
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/pm_runtime.h>
+#include <linux/regulator/consumer.h>
+#include <media/v4l2-ctrls.h>
+#include <media/v4l2-device.h>
+#include <media/v4l2-fwnode.h>
+
+#include "y700-camera-regs.h"
+
+#define Y700_MCLK_HZ		24000000
+#define Y700_DATA_LANES		4
+#define Y700_SENSOR_WIDTH	0
+#define Y700_REG_MODE_SELECT	0x0100
+#define Y700_MODE_STANDBY	0x00
+#define Y700_MODE_STREAMING	0x01
+
+enum y700_variant_id {
+	Y700_S5K4H7,
+	Y700_OV13B10,
+};
+
+struct y700_mode {
+	u32 width;
+	u32 height;
+	u64 link_freq;
+	u32 pixel_rate;
+	const struct y700_reg *regs;
+	unsigned int num_regs;
+};
+
+struct y700_variant {
+	enum y700_variant_id id;
+	const char *name;
+	const struct y700_reg *init;
+	unsigned int init_num;
+	const struct y700_mode *mode;
+	bool check_chip_id;
+	u32 chip_id_reg;
+	u32 chip_id;
+	u8 chip_id_len;
+	u32 mbus_code;
+};
+
+static const struct y700_mode s5k4h7_mode =3D {
+	.width =3D 3264,
+	.height =3D 2448,
+	.link_freq =3D 356000000ULL,
+	.pixel_rate =3D 284800000U,
+	.regs =3D s5k4h7_mode0,
+	.num_regs =3D ARRAY_SIZE(s5k4h7_mode0),
+};
+
+static const struct y700_mode ov13b10_mode =3D {
+	.width =3D 4208,
+	.height =3D 3120,
+	.link_freq =3D 528000000ULL,
+	.pixel_rate =3D 422400000U,
+	.regs =3D ov13b10_mode0,
+	.num_regs =3D ARRAY_SIZE(ov13b10_mode0),
+};
+
+static const struct y700_variant y700_variants[] =3D {
+	{
+		.id =3D Y700_S5K4H7,
+		.name =3D "S5K4H7",
+		.init =3D s5k4h7_init,
+		.init_num =3D ARRAY_SIZE(s5k4h7_init),
+		.mode =3D &s5k4h7_mode,
+		.check_chip_id =3D false,
+		.chip_id_reg =3D 0x0000,
+		.chip_id_len =3D 2,
+		.mbus_code =3D MEDIA_BUS_FMT_SGRBG10_1X10,
+	},
+	{
+		.id =3D Y700_OV13B10,
+		.name =3D "OV13B10",
+		.init =3D ov13b10_init,
+		.init_num =3D ARRAY_SIZE(ov13b10_init),
+		.mode =3D &ov13b10_mode,
+		.check_chip_id =3D true,
+		.chip_id_reg =3D 0x300a,
+		.chip_id =3D 0x560d42,
+		.chip_id_len =3D 3,
+		.mbus_code =3D MEDIA_BUS_FMT_SGRBG10_1X10,
+	},
+};
+
+struct y700_sensor {
+	struct device *dev;
+	struct i2c_client *client;
+	const struct y700_variant *variant;
+	const struct y700_mode *mode;
+
+	struct clk *mclk;
+	struct gpio_desc *reset;
+	struct regulator_bulk_data supplies[3];
+
+	struct v4l2_subdev sd;
+	struct media_pad pad;
+	struct v4l2_ctrl_handler ctrl_handler;
+	struct v4l2_ctrl *link_freq;
+	struct v4l2_ctrl *pixel_rate;
+	struct v4l2_ctrl *exposure;
+	struct v4l2_ctrl *analog_gain;
+	s64 link_freq_menu[1];
+	/* Protects the sensor state and V4L2 control handler. */
+	struct mutex lock;
+};
+
+static inline struct y700_sensor *to_y700(struct v4l2_subdev *sd)
+{
+	return container_of(sd, struct y700_sensor, sd);
+}
+
+static int y700_read(struct y700_sensor *s, u32 reg, u8 *buf, u8 len)
+{
+	struct i2c_client *client =3D s->client;
+	struct i2c_msg msgs[2] =3D {
+		{
+			.addr =3D client->addr,
+			.flags =3D 0,
+			.len =3D 2,
+			.buf =3D (u8[]) { reg >> 8, reg & 0xff },
+		}, {
+			.addr =3D client->addr,
+			.flags =3D I2C_M_RD,
+			.len =3D len,
+			.buf =3D buf,
+		},
+	};
+	int ret;
+
+	ret =3D i2c_transfer(client->adapter, msgs, ARRAY_SIZE(msgs));
+	if (ret < 0)
+		return ret;
+	if (ret !=3D ARRAY_SIZE(msgs))
+		return -EIO;
+
+	return 0;
+}
+
+static int y700_write(struct y700_sensor *s, u16 reg, u8 value)
+{
+	struct i2c_client *client =3D s->client;
+	u8 buf[3] =3D { reg >> 8, reg & 0xff, value };
+	struct i2c_msg msg =3D {
+		.addr =3D client->addr,
+		.flags =3D 0,
+		.len =3D sizeof(buf),
+		.buf =3D buf,
+	};
+	int ret;
+
+	ret =3D i2c_transfer(client->adapter, &msg, 1);
+	if (ret < 0)
+		return ret;
+	if (ret !=3D 1)
+		return -EIO;
+
+	return 0;
+}
+
+static int y700_write_table(struct y700_sensor *s, const struct y700_reg *re=
gs,
+			    unsigned int num)
+{
+	unsigned int i;
+	int ret;
+
+	for (i =3D 0; i < num; i++) {
+		ret =3D y700_write(s, regs[i].addr, regs[i].val);
+		if (ret) {
+			dev_err(s->dev, "write 0x%04x failed: %d\n",
+				regs[i].addr, ret);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int y700_power_on(struct device *dev)
+{
+	struct v4l2_subdev *sd =3D dev_get_drvdata(dev);
+	struct y700_sensor *s =3D to_y700(sd);
+	int ret;
+
+	/* S5K4H7: VIO, VANA, VDIG, assert reset, wait 5 ms, release
+	 * reset, wait 10 ms, then MCLK.  OV13B10: assert reset, VANA,
+	 * VDIG, VIO, MCLK, then release reset.  All values come from the
+	 * stock powerSetting arrays and the local DTBO regulators.
+	 */
+	if (s->variant->id =3D=3D Y700_OV13B10) {
+		gpiod_set_value_cansleep(s->reset, 1);
+		usleep_range(2000, 2500);
+
+		ret =3D regulator_enable(s->supplies[0].consumer);
+		if (ret)
+			return ret;
+		ret =3D regulator_enable(s->supplies[1].consumer);
+		if (ret)
+			goto ov_err_vana;
+		ret =3D regulator_enable(s->supplies[2].consumer);
+		if (ret)
+			goto ov_err_vdig;
+		ret =3D clk_prepare_enable(s->mclk);
+		if (ret)
+			goto ov_err_vio;
+
+		usleep_range(10000, 10500);
+		gpiod_set_value_cansleep(s->reset, 0);
+		usleep_range(2000, 2500);
+		return 0;
+
+ov_err_vio:
+		regulator_disable(s->supplies[2].consumer);
+ov_err_vdig:
+		regulator_disable(s->supplies[1].consumer);
+ov_err_vana:
+		regulator_disable(s->supplies[0].consumer);
+		return ret;
+	}
+
+	ret =3D regulator_enable(s->supplies[2].consumer); /* VIO */
+	if (ret)
+		return ret;
+	ret =3D regulator_enable(s->supplies[0].consumer); /* VANA */
+	if (ret)
+		goto sk_err_vio;
+	ret =3D regulator_enable(s->supplies[1].consumer); /* VDIG */
+	if (ret)
+		goto sk_err_vana;
+
+	gpiod_set_value_cansleep(s->reset, 1);
+	usleep_range(5000, 5500);
+	gpiod_set_value_cansleep(s->reset, 0);
+	usleep_range(10000, 10500);
+
+	ret =3D clk_prepare_enable(s->mclk);
+	if (ret)
+		goto sk_err_vdig;
+	usleep_range(10000, 10500);
+
+	return 0;
+
+sk_err_vdig:
+	regulator_disable(s->supplies[1].consumer);
+sk_err_vana:
+	regulator_disable(s->supplies[0].consumer);
+sk_err_vio:
+	regulator_disable(s->supplies[2].consumer);
+	return ret;
+}
+
+static int y700_power_off(struct device *dev)
+{
+	struct v4l2_subdev *sd =3D dev_get_drvdata(dev);
+	struct y700_sensor *s =3D to_y700(sd);
+
+	if (s->variant->id =3D=3D Y700_OV13B10) {
+		gpiod_set_value_cansleep(s->reset, 1);
+		usleep_range(2000, 2500);
+		clk_disable_unprepare(s->mclk);
+		regulator_disable(s->supplies[2].consumer);
+		regulator_disable(s->supplies[1].consumer);
+		regulator_disable(s->supplies[0].consumer);
+	} else {
+		clk_disable_unprepare(s->mclk);
+		gpiod_set_value_cansleep(s->reset, 1);
+		usleep_range(1000, 1500);
+		regulator_disable(s->supplies[1].consumer);
+		regulator_disable(s->supplies[0].consumer);
+		regulator_disable(s->supplies[2].consumer);
+	}
+
+	return 0;
+}
+
+static int y700_read_chip_id(struct y700_sensor *s, u32 *id)
+{
+	u8 buf[4] =3D { 0 };
+	int ret;
+
+	ret =3D y700_read(s, s->variant->chip_id_reg, buf,
+			s->variant->chip_id_len);
+	if (ret)
+		return ret;
+
+	switch (s->variant->chip_id_len) {
+	case 2:
+		*id =3D (buf[0] << 8) | buf[1];
+		break;
+	case 3:
+		*id =3D (buf[0] << 16) | (buf[1] << 8) | buf[2];
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int y700_apply_controls(struct y700_sensor *s)
+{
+	int ret;
+
+	if (s->variant->id =3D=3D Y700_S5K4H7) {
+		u32 exposure;
+
+		if (!s->exposure)
+			return 0;
+		exposure =3D clamp_t(u32, s->exposure->val, 2, 2520);
+		/* Stock mode 0 writes 0x0202/0x0203 =3D 0x0002. */
+		if (s->analog_gain) {
+			u32 gain =3D clamp_t(u32, s->analog_gain->val, 0x40, 0x200);
+
+			ret =3D y700_write(s, 0x0204, gain >> 8);
+			if (ret)
+				return ret;
+			ret =3D y700_write(s, 0x0205, gain & 0xff);
+			if (ret)
+				return ret;
+		}
+		ret =3D y700_write(s, 0x0202, exposure >> 8);
+		if (ret)
+			return ret;
+		return y700_write(s, 0x0203, exposure & 0xff);
+	}
+
+	if (s->exposure) {
+		u32 exposure =3D clamp_t(u32, s->exposure->val, 4, 3180);
+		u8 bytes[3] =3D { exposure >> 16, exposure >> 8, exposure };
+		u8 i;
+
+		for (i =3D 0; i < ARRAY_SIZE(bytes); i++) {
+			ret =3D y700_write(s, 0x3500 + i, bytes[i]);
+			if (ret)
+				return ret;
+		}
+	}
+
+	if (s->analog_gain) {
+		u32 gain =3D (u32)s->analog_gain->val << 1;
+
+		ret =3D y700_write(s, 0x3508, gain >> 8);
+		if (ret)
+			return ret;
+		ret =3D y700_write(s, 0x3509, gain & 0xff);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int y700_start_streaming(struct y700_sensor *s)
+{
+	int ret;
+
+	ret =3D y700_write_table(s, s->variant->init, s->variant->init_num);
+	if (ret)
+		return ret;
+	usleep_range(10000, 10500);
+
+	ret =3D y700_write_table(s, s->mode->regs, s->mode->num_regs);
+	if (ret)
+		return ret;
+	usleep_range(10000, 10500);
+
+	ret =3D y700_apply_controls(s);
+	if (ret)
+		return ret;
+
+	return y700_write(s, Y700_REG_MODE_SELECT, Y700_MODE_STREAMING);
+}
+
+static int y700_stop_streaming(struct y700_sensor *s)
+{
+	return y700_write(s, Y700_REG_MODE_SELECT, Y700_MODE_STANDBY);
+}
+
+static int y700_set_stream(struct v4l2_subdev *sd, int enable)
+{
+	struct y700_sensor *s =3D to_y700(sd);
+	int ret =3D 0;
+
+	mutex_lock(&s->lock);
+	if (enable) {
+		ret =3D pm_runtime_resume_and_get(s->dev);
+		if (ret < 0)
+			goto out;
+		ret =3D y700_start_streaming(s);
+		if (ret)
+			pm_runtime_put(s->dev);
+	} else {
+		y700_stop_streaming(s);
+		pm_runtime_put(s->dev);
+	}
+out:
+	mutex_unlock(&s->lock);
+	return ret;
+}
+
+static int y700_enum_mbus_code(struct v4l2_subdev *sd,
+			       struct v4l2_subdev_state *state,
+			       struct v4l2_subdev_mbus_code_enum *code)
+{
+	struct y700_sensor *s =3D to_y700(sd);
+
+	if (code->index > 0)
+		return -EINVAL;
+	code->code =3D s->variant->mbus_code;
+	return 0;
+}
+
+static int y700_enum_frame_size(struct v4l2_subdev *sd,
+				struct v4l2_subdev_state *state,
+				struct v4l2_subdev_frame_size_enum *fse)
+{
+	struct y700_sensor *s =3D to_y700(sd);
+
+	if (fse->index > 0 || fse->code !=3D s->variant->mbus_code)
+		return -EINVAL;
+	fse->min_width =3D s->mode->width;
+	fse->max_width =3D s->mode->width;
+	fse->min_height =3D s->mode->height;
+	fse->max_height =3D s->mode->height;
+	return 0;
+}
+
+static void y700_fill_format(struct y700_sensor *s, struct v4l2_mbus_framefm=
t *fmt)
+{
+	memset(fmt, 0, sizeof(*fmt));
+	fmt->width =3D s->mode->width;
+	fmt->height =3D s->mode->height;
+	fmt->code =3D s->variant->mbus_code;
+	fmt->field =3D V4L2_FIELD_NONE;
+	fmt->colorspace =3D V4L2_COLORSPACE_RAW;
+	fmt->ycbcr_enc =3D V4L2_YCBCR_ENC_DEFAULT;
+	fmt->quantization =3D V4L2_QUANTIZATION_DEFAULT;
+	fmt->xfer_func =3D V4L2_XFER_FUNC_DEFAULT;
+}
+
+static int y700_get_fmt(struct v4l2_subdev *sd,
+			struct v4l2_subdev_state *state,
+			struct v4l2_subdev_format *fmt)
+{
+	struct y700_sensor *s =3D to_y700(sd);
+	struct v4l2_mbus_framefmt *mf;
+
+	mutex_lock(&s->lock);
+	if (fmt->which =3D=3D V4L2_SUBDEV_FORMAT_TRY) {
+		mf =3D v4l2_subdev_state_get_format(state, fmt->pad);
+		if (mf && mf->width)
+			fmt->format =3D *mf;
+		else
+			y700_fill_format(s, &fmt->format);
+	} else {
+		y700_fill_format(s, &fmt->format);
+	}
+	mutex_unlock(&s->lock);
+	return 0;
+}
+
+static int y700_set_fmt(struct v4l2_subdev *sd,
+			const struct v4l2_subdev_client_info *ci,
+			struct v4l2_subdev_state *state,
+			struct v4l2_subdev_format *fmt)
+{
+	struct y700_sensor *s =3D to_y700(sd);
+	struct v4l2_mbus_framefmt *mf;
+
+	mutex_lock(&s->lock);
+	y700_fill_format(s, &fmt->format);
+	if (fmt->which =3D=3D V4L2_SUBDEV_FORMAT_TRY) {
+		mf =3D v4l2_subdev_state_get_format(state, fmt->pad);
+		if (mf)
+			*mf =3D fmt->format;
+	}
+	mutex_unlock(&s->lock);
+	return 0;
+}
+
+static int y700_open(struct v4l2_subdev *sd, struct v4l2_subdev_fh *fh)
+{
+	struct y700_sensor *s =3D to_y700(sd);
+	struct v4l2_mbus_framefmt *try_fmt;
+
+	mutex_lock(&s->lock);
+	try_fmt =3D v4l2_subdev_state_get_format(fh->state, 0);
+	if (try_fmt)
+		y700_fill_format(s, try_fmt);
+	mutex_unlock(&s->lock);
+	return 0;
+}
+
+static const struct v4l2_subdev_video_ops y700_video_ops =3D {
+	.s_stream =3D y700_set_stream,
+};
+
+static const struct v4l2_subdev_pad_ops y700_pad_ops =3D {
+	.enum_mbus_code =3D y700_enum_mbus_code,
+	.enum_frame_size =3D y700_enum_frame_size,
+	.get_fmt =3D y700_get_fmt,
+	.set_fmt =3D y700_set_fmt,
+};
+
+static const struct v4l2_subdev_ops y700_subdev_ops =3D {
+	.video =3D &y700_video_ops,
+	.pad =3D &y700_pad_ops,
+};
+
+static const struct v4l2_subdev_internal_ops y700_internal_ops =3D {
+	.open =3D y700_open,
+};
+
+static int y700_s_ctrl(struct v4l2_ctrl *ctrl)
+{
+	struct y700_sensor *s =3D container_of(ctrl->handler, struct y700_sensor,
+					     ctrl_handler);
+	int ret;
+
+	if (pm_runtime_get_if_in_use(s->dev) <=3D 0)
+		return 0;
+	ret =3D y700_apply_controls(s);
+	pm_runtime_put(s->dev);
+	return ret;
+}
+
+static const struct v4l2_ctrl_ops y700_ctrl_ops =3D {
+	.s_ctrl =3D y700_s_ctrl,
+};
+
+static int y700_init_controls(struct y700_sensor *s)
+{
+	struct v4l2_ctrl_handler *hdl =3D &s->ctrl_handler;
+	int ret;
+
+	s->link_freq_menu[0] =3D s->mode->link_freq;
+
+	v4l2_ctrl_handler_init(hdl, 4);
+	hdl->lock =3D &s->lock;
+	s->link_freq =3D v4l2_ctrl_new_int_menu(hdl, &y700_ctrl_ops,
+					      V4L2_CID_LINK_FREQ, 0, 0,
+					      s->link_freq_menu);
+	if (s->link_freq)
+		s->link_freq->flags |=3D V4L2_CTRL_FLAG_READ_ONLY;
+	s->pixel_rate =3D v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
+					  V4L2_CID_PIXEL_RATE,
+					  0, INT_MAX, 1, s->mode->pixel_rate);
+	if (s->pixel_rate)
+		s->pixel_rate->flags |=3D V4L2_CTRL_FLAG_READ_ONLY;
+	if (s->variant->id =3D=3D Y700_S5K4H7) {
+		s->analog_gain =3D v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
+						   V4L2_CID_ANALOGUE_GAIN,
+						   0x40, 0x200, 1, 0x100);
+		s->exposure =3D v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
+						V4L2_CID_EXPOSURE,
+						2, 2520, 1, 2);
+	} else {
+		s->exposure =3D v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
+						V4L2_CID_EXPOSURE,
+						4, 3180, 1, 3088);
+		s->analog_gain =3D v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
+						   V4L2_CID_ANALOGUE_GAIN,
+						   0x80, 0x7c0, 1, 0x3e0);
+	}
+
+	ret =3D hdl->error;
+	if (ret)
+		v4l2_ctrl_handler_free(hdl);
+	return ret;
+}
+
+static int y700_check_hwcfg(struct y700_sensor *s)
+{
+	struct v4l2_fwnode_endpoint bus_cfg =3D {
+		.bus_type =3D V4L2_MBUS_CSI2_DPHY,
+	};
+	struct fwnode_handle *ep;
+	unsigned int i;
+	int ret =3D 0;
+
+	ep =3D fwnode_graph_get_next_endpoint(dev_fwnode(s->dev), NULL);
+	if (!ep)
+		return -EPROBE_DEFER;
+
+	ret =3D v4l2_fwnode_endpoint_alloc_parse(ep, &bus_cfg);
+	fwnode_handle_put(ep);
+	if (ret)
+		return ret;
+
+	if (bus_cfg.bus.mipi_csi2.num_data_lanes !=3D Y700_DATA_LANES) {
+		dev_err(s->dev, "expected %u CSI lanes, got %u\n",
+			Y700_DATA_LANES, bus_cfg.bus.mipi_csi2.num_data_lanes);
+		ret =3D -EINVAL;
+		goto out_free;
+	}
+
+	for (i =3D 0; i < bus_cfg.nr_of_link_frequencies; i++) {
+		if (bus_cfg.link_frequencies[i] =3D=3D s->mode->link_freq)
+			break;
+	}
+	if (!bus_cfg.nr_of_link_frequencies ||
+	    i =3D=3D bus_cfg.nr_of_link_frequencies) {
+		dev_err(s->dev, "link frequency %llu is not described\n",
+			s->mode->link_freq);
+		ret =3D -EINVAL;
+	}
+
+out_free:
+	v4l2_fwnode_endpoint_free(&bus_cfg);
+	return ret;
+}
+
+static int y700_get_resources(struct y700_sensor *s)
+{
+	static const char * const supply_names[] =3D {
+		"avdd", "dvdd", "dovdd",
+	};
+	unsigned int i;
+	unsigned long rate;
+	int ret;
+
+	s->mclk =3D devm_v4l2_sensor_clk_get(s->dev, NULL);
+	if (IS_ERR(s->mclk))
+		return dev_err_probe(s->dev, PTR_ERR(s->mclk),
+				     "failed to get MCLK\n");
+
+	rate =3D clk_get_rate(s->mclk);
+	if (rate !=3D Y700_MCLK_HZ)
+		return dev_err_probe(s->dev, -EINVAL,
+				     "MCLK is %lu Hz, expected %u Hz\n",
+				     rate, Y700_MCLK_HZ);
+
+	s->reset =3D devm_gpiod_get_optional(s->dev, "reset", GPIOD_OUT_LOW);
+	if (IS_ERR(s->reset))
+		return dev_err_probe(s->dev, PTR_ERR(s->reset),
+				     "failed to get reset GPIO\n");
+	if (!s->reset)
+		return dev_err_probe(s->dev, -EINVAL, "missing reset GPIO\n");
+
+	for (i =3D 0; i < ARRAY_SIZE(s->supplies); i++)
+		s->supplies[i].supply =3D supply_names[i];
+	ret =3D devm_regulator_bulk_get(s->dev, ARRAY_SIZE(s->supplies),
+				      s->supplies);
+	if (ret)
+		return dev_err_probe(s->dev, ret, "failed to get regulators\n");
+
+	return 0;
+}
+
+static int y700_identify(struct y700_sensor *s, bool at_probe)
+{
+	u32 id =3D 0;
+	int ret;
+
+	ret =3D y700_read_chip_id(s, &id);
+	if (ret) {
+		dev_err(s->dev, "%s: chip ID read failed: %d\n",
+			s->variant->name, ret);
+		return ret;
+	}
+
+	dev_info(s->dev, "%s chip ID 0x%06x\n", s->variant->name, id);
+	if (s->variant->check_chip_id && id !=3D s->variant->chip_id) {
+		dev_err(s->dev, "%s: unexpected chip ID 0x%06x (expected 0x%06x)\n",
+			s->variant->name, id, s->variant->chip_id);
+		return -ENODEV;
+	}
+
+	/* The S5K4H7 module carries two stock values at register 0x0000
+	 * (0x12 and 0x48) which are not treated as a validated ID yet.
+	 */
+	if (at_probe && !s->variant->check_chip_id)
+		dev_info(s->dev, "%s: probe ID recorded for bring-up\n",
+			 s->variant->name);
+	return 0;
+}
+
+static int y700_probe(struct i2c_client *client)
+{
+	struct device *dev =3D &client->dev;
+	struct y700_sensor *s;
+	struct v4l2_ctrl_handler *hdl;
+	bool powered =3D false;
+	bool ctrl_ready =3D false;
+	bool pads_ready =3D false;
+	int ret;
+
+	s =3D devm_kzalloc(dev, sizeof(*s), GFP_KERNEL);
+	if (!s)
+		return -ENOMEM;
+
+	s->dev =3D dev;
+	s->client =3D client;
+	s->variant =3D device_get_match_data(dev);
+	if (!s->variant)
+		return -EINVAL;
+	s->mode =3D s->variant->mode;
+	mutex_init(&s->lock);
+
+	ret =3D y700_check_hwcfg(s);
+	if (ret) {
+		dev_err(dev, "hardware configuration check failed: %d\n", ret);
+		return ret;
+	}
+
+	v4l2_i2c_subdev_init(&s->sd, client, &y700_subdev_ops);
+	hdl =3D &s->ctrl_handler;
+	s->sd.ctrl_handler =3D hdl;
+
+	ret =3D y700_get_resources(s);
+	if (ret)
+		goto err_handler;
+
+	/* No power is applied on OF systems before a stream is requested,
+	 * except for the bounded identity check below.
+	 */
+	ret =3D y700_power_on(dev);
+	if (ret) {
+		dev_err(dev, "failed to power on: %d\n", ret);
+		goto err_handler;
+	}
+	powered =3D true;
+	ret =3D y700_identify(s, true);
+	y700_power_off(dev);
+	powered =3D false;
+	if (ret)
+		goto err_handler;
+
+	ret =3D y700_init_controls(s);
+	if (ret)
+		goto err_handler;
+	ctrl_ready =3D true;
+	s->sd.ctrl_handler =3D hdl;
+
+	s->sd.internal_ops =3D &y700_internal_ops;
+	s->sd.flags |=3D V4L2_SUBDEV_FL_HAS_DEVNODE;
+	s->sd.entity.function =3D MEDIA_ENT_F_CAM_SENSOR;
+	s->pad.flags =3D MEDIA_PAD_FL_SOURCE;
+	ret =3D media_entity_pads_init(&s->sd.entity, 1, &s->pad);
+	if (ret)
+		goto err_controls;
+	pads_ready =3D true;
+
+	pm_runtime_set_suspended(dev);
+	pm_runtime_enable(dev);
+
+	ret =3D v4l2_async_register_subdev(&s->sd);
+	if (ret)
+		goto err_runtime;
+
+	dev_info(dev, "registered %s (%ux%u@%llu link)", s->variant->name,
+		 s->mode->width, s->mode->height, s->mode->link_freq);
+	return 0;
+
+err_runtime:
+	pm_runtime_disable(dev);
+err_controls:
+	if (ctrl_ready)
+		v4l2_ctrl_handler_free(&s->ctrl_handler);
+err_handler:
+	if (pads_ready)
+		media_entity_cleanup(&s->sd.entity);
+	if (powered)
+		y700_power_off(dev);
+	return ret;
+}
+
+static void y700_remove(struct i2c_client *client)
+{
+	struct v4l2_subdev *sd =3D i2c_get_clientdata(client);
+	struct y700_sensor *s =3D to_y700(sd);
+
+	v4l2_async_unregister_subdev(sd);
+	pm_runtime_disable(s->dev);
+	if (!pm_runtime_status_suspended(s->dev)) {
+		y700_power_off(s->dev);
+		pm_runtime_set_suspended(s->dev);
+	}
+	media_entity_cleanup(&sd->entity);
+	v4l2_ctrl_handler_free(&s->ctrl_handler);
+}
+
+static int y700_suspend(struct device *dev)
+{
+	return y700_power_off(dev);
+}
+
+static int y700_resume(struct device *dev)
+{
+	return y700_power_on(dev);
+}
+
+static DEFINE_RUNTIME_DEV_PM_OPS(y700_pm_ops, y700_suspend, y700_resume, NUL=
L);
+
+static const struct of_device_id y700_of_match[] =3D {
+	{ .compatible =3D "samsung,s5k4h7", .data =3D &y700_variants[Y700_S5K4H7] },
+	{ .compatible =3D "ovti,ov13b10", .data =3D &y700_variants[Y700_OV13B10] },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, y700_of_match);
+
+static struct i2c_driver y700_camera_driver =3D {
+	.driver =3D {
+		.name =3D "y700-camera",
+		.pm =3D pm_ptr(&y700_pm_ops),
+		.of_match_table =3D y700_of_match,
+	},
+	.probe =3D y700_probe,
+	.remove =3D y700_remove,
+};
+
+module_i2c_driver(y700_camera_driver);
+
+MODULE_AUTHOR("Y700 mainline port");
+MODULE_DESCRIPTION("Lenovo Y700 (TB-9707F) S5K4H7 and OV13B10 camera sensors=
");
+MODULE_LICENSE("GPL");
--=20
2.43.0

