Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485093;
	b=HTIg5s3I9zUtOwWA6erYiTYTdYReQBLuiovl9qIoYQRFkHJWpcFwrrrU03Lujw8hdpsc
	 pZd/0WmzTeZsrkULSCzN2WxGGNHosu7+ZVloAvQWOaqG1vZrhTftodw0JPhOKZuiyNYSP
	 7XthH+WW+Cegb3Nm+UMeRFFk9ewKKkvcw4qHoqsv2GjowuPBQ6qytuLeLpf5eaCBJzGnS
	 o24lbQcDWqCcjamDVWRjajg7SDi8I4E4y1VyLHwa7KWcWep9mqDnGimxMCIgmZC1a1Rqd
	 om66lU0KoYZV+Uu/A8rp+2SgJn/qcWUgJowsOYBnirP7LUxVMFI3oLyLRJ3y1k84pUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JDyIWmJKJauyOcpIOo/BVCuXmUTZ4WDxnqXZHQAwnqw=;
	b=r+bNeYXyrbKvkFOSikMJ4E2XeYzv8baLYbox+FK1gXnJk/1o/TyAnhP5CwrzQQe1SraI
	 3xg8LQjtFdgXVTxoC0bE7TmhebRhrg8TuizU2EBSBCOxFz99DeYd6VeoRrtrEI24BjCwC
	 Wt3mMIpOUdpankJa/GTBpcqYGo41IGDw2FTHS5UQbbm0LnR4/rqrFIne7/VvaZZt+XEGu
	 p+4KVvBLUh5Z7qfazJdn7/LyqeMvUwgrSs/tnWVGzD2NlzKEdmxy241rIV/anhWapy0fi
	 5AHR1Dz3QkVfq2y5uQEOKZ9mf/mZmYQplxEXfMpPafiUk5wf5KXLRU3GBj6BsyjRAbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adZ69Tvd;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED59606A335
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 19:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED59606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adZ69Tvd
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso9861867eec.0
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 11:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485092; x=1799089892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JDyIWmJKJauyOcpIOo/BVCuXmUTZ4WDxnqXZHQAwnqw=;
        b=adZ69Tvd34KcvYat7DxbDubM0KXYigx/377NQICNo4x4cwVPx7d9fFtBLfsM0zZQOK
         hZaAAcmudxduNhYKVJL/Ftl1oVYY9j2IR68j9xI+YX7SMimdhZjGiD/r8+IpBGvPT/ye
         aq1icWaK/jqYn580b3lkgDbuis8JRDiqoS60qA3aH8NWdyAvRubK23tQ1Rmaap6/2ZYE
         u32sDnT5pG2UCPgxG5nSLZS2rVZrQicyJWgyNTSUnQiqqGr8Yl4HwXvYEYL5rbPCQQHM
         OwvFKwkaDg0i/pbqGf9/DHSVD7wJBLEKt2bcc0S1JEwRTNfd4Le6/pGKWPg6wsE3BFhu
         CD2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485092; x=1799089892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JDyIWmJKJauyOcpIOo/BVCuXmUTZ4WDxnqXZHQAwnqw=;
        b=Ybmi83AMiDfINd/D/2W1K0eboh8XxR+BucKNSNZE4kTDEkLAg8bTCOgFHLLCewRhXm
         JMpzLD3R6F0LMg1G4FU+Av1Y6xdcXtUnrXZhhnI339L4XSLifD+38bvnop7PxsExjMHg
         agSup8lgkjuraXF7Bp6OnPRj4Q4O5SYZy3I0SN/6e0SqGqhDilw0gjR2RXsMfvnLa+pN
         wCQ1gT3LdYs97EmYOOSNhzoQvBS0LNXpoc5+OBb0q+lyToo1DfwxIDEyhi+RuIQLRyl/
         6qDNl1J3OFBJVJXmFK4bK7oIhCefR7grEoDjp9Tv5yOXV06zZENL3aGjMIDfYVfaMZg9
         rZQA==
X-Gm-Message-State: AB4q+uFFXN9YxCO6e5uYlnVot4ym6IYThBveMVRpRQPGrvxp4oukgPTU
	RcfFs/CaecVI35b/t13B064TP5c86MH8CQGcIGl/0Sv/f6qTMoAPzTaJJnVU2Wrq
X-Gm-Gg: AZFdTZd8jHfz78ulls5GWFTdYzKQsE4uYqblnlWYjqBtR94VWRxFMBhZwrBQtd0WaIS
	WUHRI5MXJovzZGW5jqg7Awu3IrMAC40d22ZHc8Fm01XzvM2I45Cq5Qi7pv0+n39Q384lh/f6xmg
	weF1P+NGk+BFMUc2UJAlpSra8oSFsJHmztJ0KY6iP76CdZagR/LelFeozcLN2LJZry1DlYt5UUZ
	PawKwZVf4t/TU05z3vtG+DVg5xb1gQ2smJHjd/nhfG482fHTD42CLJygaeiAzwjSmfSp04DoC84
	T7RrMhmgRSc6LXLRi5FZSHzujqoq5t24GC7M3XpCsi5KMX9N1d/Fxl46Phy76DwWDEYEquwn5fq
	K8Ya23xYDT4zwqlH016OpFotsANpJAlYT/oSv3mw8Srd5tXPXPO/riZ4I0zp+WS3kzXJY1xE2au
	89G3A66foOlXriKeyTSQgGfapLbhBFfAhq4/vH9VCh+ty1sTIvRvoG52F574Wuzv9Jo1EnIcOBU
	hO1Y10nK/M+2PmduhWHx7TLUO+Ej8eZOHPNc60SRBDQbarx6zTWhZEsaZEzBzK2sLfZnRVqNnaE
	8QcmpsCLX7MmeiWajUr19fP2KSj2GrsiSpuAqZ5Uvr6RFboSgNicsw5why/1WTBOtASAi4N2KBV
	Pc7FO/FWaAgSt+6JCw6CbXpPd+3zTr+zIF+vUrDjkIUbZWjcKq3lYPxsHyTbElXVTQSoMti4mIR
	ibfYguScdlryCAxi2eoDRW5CJk3r+/BQZfXQFeigBenZe4Cjg=
X-Received: by 2002:a05:693c:8809:20b0:38d:1c2:d943 with SMTP id 5a478bee46e88-38d01c2daf6mr19600778eec.29.1798485091770;
        Mon, 28 Dec 2026 11:11:31 -0800 (PST)
Received: from suraj-HP-Laptop-15s-fq2xxx.tailee6f87.ts.net ([2402:a00:163:3509:9372:5047:63db:fde8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm109020719eec.24.2026.12.28.11.11.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:11:31 -0800 (PST)
From: Suraj Sonawane <surajsonawane0215@gmail.com>
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	surajsonawane0215@gmail.com
Subject: [PATCH 3/3] media: i2c: Add SmartSens SC2336 image sensor driver
Date: Tue, 29 Dec 2026 00:40:01 +0530
Message-Id: <20261228191001.19030-4-surajsonawane0215@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228191001.19030-1-surajsonawane0215@gmail.com>
References: <20261228191001.19030-1-surajsonawane0215@gmail.com>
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

Add a V4L2 subdevice driver for the SmartSens SC2336, a 2 megapixel
CMOS image sensor with a 2-lane MIPI CSI-2 interface.

The driver supports:
 - 1920x1080 at 30 fps, 10-bit RAW Bayer (SBGGR10)
 - 2 data lanes at 405 Mbps per lane, from a 24 MHz input clock
 - exposure, analogue gain, digital gain and vertical blanking controls
 - horizontal and vertical flip
 - test pattern
 - runtime PM with optional reset and powerdown GPIOs

The driver is based on the Rockchip BSP sc2336 driver. Starting from a
version of that driver ported to and tested on an i.MX8MM board, rework
it for current mainline APIs, using the CCI register helpers, the subdev
active state and the enable_streams and disable_streams operations. The
register settings are unchanged from the Rockchip driver.

Signed-off-by: Suraj Sonawane <surajsonawane0215@gmail.com>
---
 MAINTAINERS                |   1 +
 drivers/media/i2c/Kconfig  |  10 +
 drivers/media/i2c/Makefile |   1 +
 drivers/media/i2c/sc2336.c | 901 +++++++++++++++++++++++++++++++++++++
 4 files changed, 913 insertions(+)
 create mode 100644 drivers/media/i2c/sc2336.c

diff --git a/MAINTAINERS b/MAINTAINERS
index fa25a0e39bfe..ffd84b5c083e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25888,6 +25888,7 @@ L:	linux-media@vger.kernel.org
 S:	Maintained
 T:	git git://linuxtv.org/media.git
 F:	Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml
+F:	drivers/media/i2c/sc2336.c
 
 SMBDIRECT (RDMA Stream Transport with Read/Write-Offload, MS-SMBD)
 M:	Namjae Jeon <linkinjeon@kernel.org>
diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
index 25fca08fcaab..2b31ee4c2a2c 100644
--- a/drivers/media/i2c/Kconfig
+++ b/drivers/media/i2c/Kconfig
@@ -912,6 +912,16 @@ config VIDEO_S5KJN5
 	  To compile this driver as a module, choose M here: the
 	  module will be called s5kjn5.
 
+config VIDEO_SC2336
+	tristate "SmartSens SC2336 sensor support"
+	select V4L2_CCI_I2C
+	help
+	  This is a Video4Linux2 sensor driver for the SmartSens
+	  SC2336 2MP 10-bit RAW MIPI CSI-2 camera sensor.
+
+	  To compile this driver as a module, choose M here: the
+	  module will be called sc2336.
+
 config VIDEO_SONY_STARVIS2
 	tristate "Sony Starvis 2 sensor support"
 	depends on GPIOLIB
diff --git a/drivers/media/i2c/Makefile b/drivers/media/i2c/Makefile
index 338b67feb189..55fc52c5bb0a 100644
--- a/drivers/media/i2c/Makefile
+++ b/drivers/media/i2c/Makefile
@@ -148,6 +148,7 @@ obj-$(CONFIG_VIDEO_SAA711X) += saa7115.o
 obj-$(CONFIG_VIDEO_SAA7127) += saa7127.o
 obj-$(CONFIG_VIDEO_SAA717X) += saa717x.o
 obj-$(CONFIG_VIDEO_SAA7185) += saa7185.o
+obj-$(CONFIG_VIDEO_SC2336) += sc2336.o
 obj-$(CONFIG_VIDEO_SONY_BTF_MPX) += sony-btf-mpx.o
 obj-$(CONFIG_VIDEO_SONY_STARVIS2) += sony-starvis2.o
 obj-$(CONFIG_VIDEO_ST_MIPID02) += st-mipid02.o
diff --git a/drivers/media/i2c/sc2336.c b/drivers/media/i2c/sc2336.c
new file mode 100644
index 000000000000..6accd41bb0d1
--- /dev/null
+++ b/drivers/media/i2c/sc2336.c
@@ -0,0 +1,901 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * V4L2 Support for the SC2336
+ *
+ * Copyright (C) 2026 Vicharak Computers Pvt. Ltd.
+ *
+ * Based on Rockchip sc2336 Camera Driver
+ * Copyright (C) 2022 Rockchip Electronics Co., Ltd.
+ */
+
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/pm_runtime.h>
+#include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
+#include <linux/units.h>
+
+#include <media/v4l2-cci.h>
+#include <media/v4l2-common.h>
+#include <media/v4l2-ctrls.h>
+#include <media/v4l2-device.h>
+#include <media/v4l2-fwnode.h>
+#include <media/v4l2-subdev.h>
+
+#define SC2336_XCLK_FREQ		(24 * HZ_PER_MHZ)
+#define SC2336_LINK_FREQ_405MBPS	202500000ULL
+#define SC2336_NUM_LANES		2
+#define SC2336_BITS_PER_SAMPLE		10
+
+#define SC2336_REG_MODE_SELECT		CCI_REG8(0x0100)
+#define SC2336_MODE_STANDBY		0x00
+#define SC2336_MODE_STREAMING		0x01
+
+#define SC2336_REG_SOFTWARE_RESET	CCI_REG8(0x0103)
+#define SC2336_SOFTWARE_RESET		0x01
+
+#define SC2336_REG_CHIP_ID		CCI_REG16(0x3107)
+#define SC2336_CHIP_ID			0xcb3a
+
+#define SC2336_REG_FLIP_MIRROR		CCI_REG8(0x3221)
+#define SC2336_MIRROR_MASK		(BIT(1) | BIT(2))
+#define SC2336_FLIP_MASK		(BIT(5) | BIT(6))
+
+#define SC2336_REG_VTS			CCI_REG16(0x320e)
+#define SC2336_VTS_MAX			0x7fff
+
+/* Exposure in lines, stored in bits [19:4] of a 24-bit register */
+#define SC2336_REG_EXPOSURE		CCI_REG24(0x3e00)
+#define SC2336_EXPOSURE_SHIFT		4
+#define SC2336_EXPOSURE_MIN		1
+#define SC2336_EXPOSURE_STEP		1
+#define SC2336_EXPOSURE_MARGIN		6
+
+#define SC2336_REG_DIG_GAIN		CCI_REG8(0x3e06)
+#define SC2336_REG_DIG_FINE_GAIN	CCI_REG8(0x3e07)
+#define SC2336_REG_ANA_GAIN		CCI_REG8(0x3e09)
+
+/* Digital fine gain in 1/128 steps, must be a multiple of 4 */
+#define SC2336_DGAIN_MIN		0x80
+#define SC2336_DGAIN_MAX		0xfc
+#define SC2336_DGAIN_STEP		4
+#define SC2336_DGAIN_DEFAULT		0x80
+
+#define SC2336_REG_TEST_PATTERN		CCI_REG8(0x4501)
+#define SC2336_TEST_PATTERN_ENABLE	BIT(3)
+
+static const char * const sc2336_supply_names[] = {
+	"avdd",		/* Analog power */
+	"dovdd",	/* Digital I/O power */
+	"dvdd",		/* Digital core power */
+};
+
+#define SC2336_NUM_SUPPLIES ARRAY_SIZE(sc2336_supply_names)
+
+struct sc2336_mode {
+	u32 width;
+	u32 height;
+	u32 hts;
+	u32 vts;
+	const struct cci_reg_sequence *regs;
+	unsigned int num_regs;
+};
+
+struct sc2336 {
+	struct device *dev;
+	struct regmap *regmap;
+	struct clk *xclk;
+	struct gpio_desc *reset_gpio;
+	struct gpio_desc *powerdown_gpio;
+	struct regulator_bulk_data supplies[SC2336_NUM_SUPPLIES];
+
+	struct v4l2_subdev sd;
+	struct media_pad pad;
+
+	struct v4l2_ctrl_handler ctrl_handler;
+	struct v4l2_ctrl *link_freq;
+	struct v4l2_ctrl *pixel_rate;
+	struct v4l2_ctrl *hblank;
+	struct v4l2_ctrl *vblank;
+	struct v4l2_ctrl *exposure;
+
+	unsigned int link_freq_index;
+};
+
+static inline struct sc2336 *to_sc2336(struct v4l2_subdev *sd)
+{
+	return container_of(sd, struct sc2336, sd);
+}
+
+/* 1920x1080 @ 30 fps, RAW10, 24 MHz input clock, 2 lanes @ 405 Mbps */
+static const struct cci_reg_sequence sc2336_1920x1080_regs[] = {
+	{ CCI_REG8(0x36e9), 0x80 },
+	{ CCI_REG8(0x37f9), 0x80 },
+	{ CCI_REG8(0x301f), 0x02 },
+	{ CCI_REG8(0x3106), 0x05 },
+	{ CCI_REG8(0x320c), 0x08 },
+	{ CCI_REG8(0x320d), 0xca },
+	{ CCI_REG8(0x320e), 0x04 },
+	{ CCI_REG8(0x320f), 0xb0 },
+	{ CCI_REG8(0x3248), 0x04 },
+	{ CCI_REG8(0x3249), 0x0b },
+	{ CCI_REG8(0x3253), 0x08 },
+	{ CCI_REG8(0x3301), 0x09 },
+	{ CCI_REG8(0x3302), 0xff },
+	{ CCI_REG8(0x3303), 0x10 },
+	{ CCI_REG8(0x3306), 0x68 },
+	{ CCI_REG8(0x3307), 0x02 },
+	{ CCI_REG8(0x330a), 0x01 },
+	{ CCI_REG8(0x330b), 0x18 },
+	{ CCI_REG8(0x330c), 0x16 },
+	{ CCI_REG8(0x330d), 0xff },
+	{ CCI_REG8(0x3318), 0x02 },
+	{ CCI_REG8(0x3321), 0x0a },
+	{ CCI_REG8(0x3327), 0x0e },
+	{ CCI_REG8(0x332b), 0x12 },
+	{ CCI_REG8(0x3333), 0x10 },
+	{ CCI_REG8(0x3334), 0x40 },
+	{ CCI_REG8(0x335e), 0x06 },
+	{ CCI_REG8(0x335f), 0x0a },
+	{ CCI_REG8(0x3364), 0x1f },
+	{ CCI_REG8(0x337c), 0x02 },
+	{ CCI_REG8(0x337d), 0x0e },
+	{ CCI_REG8(0x3390), 0x09 },
+	{ CCI_REG8(0x3391), 0x0f },
+	{ CCI_REG8(0x3392), 0x1f },
+	{ CCI_REG8(0x3393), 0x20 },
+	{ CCI_REG8(0x3394), 0x20 },
+	{ CCI_REG8(0x3395), 0xff },
+	{ CCI_REG8(0x33a2), 0x04 },
+	{ CCI_REG8(0x33b1), 0x80 },
+	{ CCI_REG8(0x33b2), 0x68 },
+	{ CCI_REG8(0x33b3), 0x42 },
+	{ CCI_REG8(0x33f9), 0x78 },
+	{ CCI_REG8(0x33fb), 0xe0 },
+	{ CCI_REG8(0x33fc), 0x0f },
+	{ CCI_REG8(0x33fd), 0x1f },
+	{ CCI_REG8(0x349f), 0x03 },
+	{ CCI_REG8(0x34a6), 0x0f },
+	{ CCI_REG8(0x34a7), 0x1f },
+	{ CCI_REG8(0x34a8), 0x42 },
+	{ CCI_REG8(0x34a9), 0x06 },
+	{ CCI_REG8(0x34aa), 0x01 },
+	{ CCI_REG8(0x34ab), 0x28 },
+	{ CCI_REG8(0x34ac), 0x01 },
+	{ CCI_REG8(0x34ad), 0x90 },
+	{ CCI_REG8(0x3630), 0xf4 },
+	{ CCI_REG8(0x3633), 0x22 },
+	{ CCI_REG8(0x3639), 0xf4 },
+	{ CCI_REG8(0x363c), 0x47 },
+	{ CCI_REG8(0x3670), 0x09 },
+	{ CCI_REG8(0x3674), 0xf4 },
+	{ CCI_REG8(0x3675), 0xfb },
+	{ CCI_REG8(0x3676), 0xed },
+	{ CCI_REG8(0x367c), 0x09 },
+	{ CCI_REG8(0x367d), 0x0f },
+	{ CCI_REG8(0x3690), 0x22 },
+	{ CCI_REG8(0x3691), 0x22 },
+	{ CCI_REG8(0x3692), 0x22 },
+	{ CCI_REG8(0x3698), 0x89 },
+	{ CCI_REG8(0x3699), 0x96 },
+	{ CCI_REG8(0x369a), 0xd0 },
+	{ CCI_REG8(0x369b), 0xd0 },
+	{ CCI_REG8(0x369c), 0x09 },
+	{ CCI_REG8(0x369d), 0x0f },
+	{ CCI_REG8(0x36a2), 0x09 },
+	{ CCI_REG8(0x36a3), 0x0f },
+	{ CCI_REG8(0x36a4), 0x1f },
+	{ CCI_REG8(0x36d0), 0x01 },
+	{ CCI_REG8(0x36ea), 0x09 },
+	{ CCI_REG8(0x36eb), 0x0c },
+	{ CCI_REG8(0x36ec), 0x1c },
+	{ CCI_REG8(0x36ed), 0x28 },
+	{ CCI_REG8(0x3722), 0xe1 },
+	{ CCI_REG8(0x3724), 0x41 },
+	{ CCI_REG8(0x3725), 0xc1 },
+	{ CCI_REG8(0x3728), 0x20 },
+	{ CCI_REG8(0x37fa), 0x09 },
+	{ CCI_REG8(0x37fb), 0x32 },
+	{ CCI_REG8(0x37fc), 0x11 },
+	{ CCI_REG8(0x37fd), 0x37 },
+	{ CCI_REG8(0x3900), 0x0d },
+	{ CCI_REG8(0x3905), 0x98 },
+	{ CCI_REG8(0x391b), 0x81 },
+	{ CCI_REG8(0x391c), 0x10 },
+	{ CCI_REG8(0x3933), 0x81 },
+	{ CCI_REG8(0x3934), 0xc5 },
+	{ CCI_REG8(0x3940), 0x68 },
+	{ CCI_REG8(0x3941), 0x00 },
+	{ CCI_REG8(0x3942), 0x01 },
+	{ CCI_REG8(0x3943), 0xc6 },
+	{ CCI_REG8(0x3952), 0x02 },
+	{ CCI_REG8(0x3953), 0x0f },
+	{ CCI_REG8(0x3e01), 0x4a },
+	{ CCI_REG8(0x3e02), 0xa0 },
+	{ CCI_REG8(0x3e08), 0x1f },
+	{ CCI_REG8(0x3e1b), 0x14 },
+	{ CCI_REG8(0x440e), 0x02 },
+	{ CCI_REG8(0x4509), 0x38 },
+	{ CCI_REG8(0x4819), 0x06 },
+	{ CCI_REG8(0x481b), 0x03 },
+	{ CCI_REG8(0x481d), 0x0b },
+	{ CCI_REG8(0x481f), 0x03 },
+	{ CCI_REG8(0x4821), 0x08 },
+	{ CCI_REG8(0x4823), 0x03 },
+	{ CCI_REG8(0x4825), 0x03 },
+	{ CCI_REG8(0x4827), 0x03 },
+	{ CCI_REG8(0x4829), 0x05 },
+	{ CCI_REG8(0x5799), 0x06 },
+	{ CCI_REG8(0x5ae0), 0xfe },
+	{ CCI_REG8(0x5ae1), 0x40 },
+	{ CCI_REG8(0x5ae2), 0x30 },
+	{ CCI_REG8(0x5ae3), 0x28 },
+	{ CCI_REG8(0x5ae4), 0x20 },
+	{ CCI_REG8(0x5ae5), 0x30 },
+	{ CCI_REG8(0x5ae6), 0x28 },
+	{ CCI_REG8(0x5ae7), 0x20 },
+	{ CCI_REG8(0x5ae8), 0x3c },
+	{ CCI_REG8(0x5ae9), 0x30 },
+	{ CCI_REG8(0x5aea), 0x28 },
+	{ CCI_REG8(0x5aeb), 0x3c },
+	{ CCI_REG8(0x5aec), 0x30 },
+	{ CCI_REG8(0x5aed), 0x28 },
+	{ CCI_REG8(0x5aee), 0xfe },
+	{ CCI_REG8(0x5aef), 0x40 },
+	{ CCI_REG8(0x5af4), 0x30 },
+	{ CCI_REG8(0x5af5), 0x28 },
+	{ CCI_REG8(0x5af6), 0x20 },
+	{ CCI_REG8(0x5af7), 0x30 },
+	{ CCI_REG8(0x5af8), 0x28 },
+	{ CCI_REG8(0x5af9), 0x20 },
+	{ CCI_REG8(0x5afa), 0x3c },
+	{ CCI_REG8(0x5afb), 0x30 },
+	{ CCI_REG8(0x5afc), 0x28 },
+	{ CCI_REG8(0x5afd), 0x3c },
+	{ CCI_REG8(0x5afe), 0x30 },
+	{ CCI_REG8(0x5aff), 0x28 },
+	{ CCI_REG8(0x36e9), 0x53 },
+	{ CCI_REG8(0x37f9), 0x53 },
+};
+
+static const struct sc2336_mode sc2336_modes[] = {
+	{
+		.width = 1920,
+		.height = 1080,
+		.hts = 2250,
+		.vts = 1200,
+		.regs = sc2336_1920x1080_regs,
+		.num_regs = ARRAY_SIZE(sc2336_1920x1080_regs),
+	},
+};
+
+static const s64 sc2336_link_freq_menu[] = {
+	SC2336_LINK_FREQ_405MBPS,
+};
+
+/* Analogue gain of 2^N for a control value of N */
+static const u8 sc2336_again_regs[] = {
+	0x00, 0x08, 0x09, 0x0b, 0x0f, 0x1f,
+};
+
+static const char * const sc2336_test_pattern_menu[] = {
+	"Disabled",
+	"Horizontal Gradient",
+};
+
+static u64 sc2336_pixel_rate(unsigned int link_freq_index)
+{
+	return div_u64(sc2336_link_freq_menu[link_freq_index] * 2 *
+		       SC2336_NUM_LANES, SC2336_BITS_PER_SAMPLE);
+}
+
+static int sc2336_set_ctrl(struct v4l2_ctrl *ctrl)
+{
+	struct sc2336 *sc2336 = container_of(ctrl->handler, struct sc2336,
+					     ctrl_handler);
+	struct v4l2_subdev_state *state;
+	const struct v4l2_mbus_framefmt *format;
+	s64 exposure_max;
+	int ret = 0;
+
+	state = v4l2_subdev_get_locked_active_state(&sc2336->sd);
+	format = v4l2_subdev_state_get_format(state, 0);
+
+	if (ctrl->id == V4L2_CID_VBLANK) {
+		exposure_max = format->height + ctrl->val -
+			       SC2336_EXPOSURE_MARGIN;
+		ret = __v4l2_ctrl_modify_range(sc2336->exposure,
+					       sc2336->exposure->minimum,
+					       exposure_max,
+					       sc2336->exposure->step,
+					       exposure_max);
+		if (ret)
+			return ret;
+	}
+
+	if (!pm_runtime_get_if_in_use(sc2336->dev))
+		return 0;
+
+	switch (ctrl->id) {
+	case V4L2_CID_EXPOSURE:
+		cci_write(sc2336->regmap, SC2336_REG_EXPOSURE,
+			  ctrl->val << SC2336_EXPOSURE_SHIFT, &ret);
+		break;
+	case V4L2_CID_ANALOGUE_GAIN:
+		cci_write(sc2336->regmap, SC2336_REG_ANA_GAIN,
+			  sc2336_again_regs[ctrl->val], &ret);
+		break;
+	case V4L2_CID_DIGITAL_GAIN:
+		cci_write(sc2336->regmap, SC2336_REG_DIG_FINE_GAIN,
+			  ctrl->val, &ret);
+		break;
+	case V4L2_CID_VBLANK:
+		cci_write(sc2336->regmap, SC2336_REG_VTS,
+			  format->height + ctrl->val, &ret);
+		break;
+	case V4L2_CID_HFLIP:
+		cci_update_bits(sc2336->regmap, SC2336_REG_FLIP_MIRROR,
+				SC2336_MIRROR_MASK,
+				ctrl->val ? SC2336_MIRROR_MASK : 0, &ret);
+		break;
+	case V4L2_CID_VFLIP:
+		cci_update_bits(sc2336->regmap, SC2336_REG_FLIP_MIRROR,
+				SC2336_FLIP_MASK,
+				ctrl->val ? SC2336_FLIP_MASK : 0, &ret);
+		break;
+	case V4L2_CID_TEST_PATTERN:
+		cci_update_bits(sc2336->regmap, SC2336_REG_TEST_PATTERN,
+				SC2336_TEST_PATTERN_ENABLE,
+				ctrl->val ? SC2336_TEST_PATTERN_ENABLE : 0,
+				&ret);
+		break;
+	default:
+		ret = -EINVAL;
+		break;
+	}
+
+	pm_runtime_put_autosuspend(sc2336->dev);
+
+	return ret;
+}
+
+static const struct v4l2_ctrl_ops sc2336_ctrl_ops = {
+	.s_ctrl = sc2336_set_ctrl,
+};
+
+static int sc2336_init_controls(struct sc2336 *sc2336)
+{
+	struct v4l2_ctrl_handler *hdl = &sc2336->ctrl_handler;
+	const struct sc2336_mode *mode = &sc2336_modes[0];
+	struct v4l2_fwnode_device_properties props;
+	s64 vblank_def, hblank, exposure_max;
+	u64 pixel_rate;
+	int ret;
+
+	ret = v4l2_fwnode_device_parse(sc2336->dev, &props);
+	if (ret)
+		return ret;
+
+	v4l2_ctrl_handler_init(hdl, 12);
+
+	sc2336->link_freq = v4l2_ctrl_new_int_menu(hdl, NULL,
+						   V4L2_CID_LINK_FREQ,
+						   ARRAY_SIZE(sc2336_link_freq_menu) - 1,
+						   sc2336->link_freq_index,
+						   sc2336_link_freq_menu);
+	if (sc2336->link_freq)
+		sc2336->link_freq->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+
+	pixel_rate = sc2336_pixel_rate(sc2336->link_freq_index);
+	sc2336->pixel_rate = v4l2_ctrl_new_std(hdl, NULL, V4L2_CID_PIXEL_RATE,
+					       pixel_rate, pixel_rate, 1,
+					       pixel_rate);
+
+	hblank = mode->hts - mode->width;
+	sc2336->hblank = v4l2_ctrl_new_std(hdl, NULL, V4L2_CID_HBLANK,
+					   hblank, hblank, 1, hblank);
+	if (sc2336->hblank)
+		sc2336->hblank->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+
+	vblank_def = mode->vts - mode->height;
+	sc2336->vblank = v4l2_ctrl_new_std(hdl, &sc2336_ctrl_ops,
+					   V4L2_CID_VBLANK, vblank_def,
+					   SC2336_VTS_MAX - mode->height, 1,
+					   vblank_def);
+
+	exposure_max = mode->vts - SC2336_EXPOSURE_MARGIN;
+	sc2336->exposure = v4l2_ctrl_new_std(hdl, &sc2336_ctrl_ops,
+					     V4L2_CID_EXPOSURE,
+					     SC2336_EXPOSURE_MIN, exposure_max,
+					     SC2336_EXPOSURE_STEP,
+					     exposure_max);
+
+	v4l2_ctrl_new_std(hdl, &sc2336_ctrl_ops, V4L2_CID_ANALOGUE_GAIN,
+			  0, ARRAY_SIZE(sc2336_again_regs) - 1, 1, 0);
+
+	v4l2_ctrl_new_std(hdl, &sc2336_ctrl_ops, V4L2_CID_DIGITAL_GAIN,
+			  SC2336_DGAIN_MIN, SC2336_DGAIN_MAX,
+			  SC2336_DGAIN_STEP, SC2336_DGAIN_DEFAULT);
+
+	v4l2_ctrl_new_std(hdl, &sc2336_ctrl_ops, V4L2_CID_HFLIP, 0, 1, 1, 0);
+	v4l2_ctrl_new_std(hdl, &sc2336_ctrl_ops, V4L2_CID_VFLIP, 0, 1, 1, 0);
+
+	v4l2_ctrl_new_std_menu_items(hdl, &sc2336_ctrl_ops,
+				     V4L2_CID_TEST_PATTERN,
+				     ARRAY_SIZE(sc2336_test_pattern_menu) - 1,
+				     0, 0, sc2336_test_pattern_menu);
+
+	v4l2_ctrl_new_fwnode_properties(hdl, &sc2336_ctrl_ops, &props);
+
+	if (hdl->error) {
+		ret = hdl->error;
+		v4l2_ctrl_handler_free(hdl);
+		return ret;
+	}
+
+	sc2336->sd.ctrl_handler = hdl;
+
+	return 0;
+}
+
+static void sc2336_update_pad_format(const struct sc2336_mode *mode,
+				     struct v4l2_mbus_framefmt *fmt)
+{
+	fmt->width = mode->width;
+	fmt->height = mode->height;
+	fmt->code = MEDIA_BUS_FMT_SBGGR10_1X10;
+	fmt->field = V4L2_FIELD_NONE;
+	fmt->colorspace = V4L2_COLORSPACE_RAW;
+	fmt->ycbcr_enc = V4L2_YCBCR_ENC_601;
+	fmt->quantization = V4L2_QUANTIZATION_FULL_RANGE;
+	fmt->xfer_func = V4L2_XFER_FUNC_NONE;
+}
+
+static const struct sc2336_mode *
+sc2336_find_mode(const struct v4l2_mbus_framefmt *fmt)
+{
+	return v4l2_find_nearest_size(sc2336_modes, ARRAY_SIZE(sc2336_modes),
+				      width, height, fmt->width, fmt->height);
+}
+
+static int sc2336_enable_streams(struct v4l2_subdev *sd,
+				 struct v4l2_subdev_state *state, u32 pad,
+				 u64 streams_mask)
+{
+	struct sc2336 *sc2336 = to_sc2336(sd);
+	const struct sc2336_mode *mode;
+	int ret;
+
+	mode = sc2336_find_mode(v4l2_subdev_state_get_format(state, 0));
+
+	ret = pm_runtime_resume_and_get(sc2336->dev);
+	if (ret)
+		return ret;
+
+	ret = cci_write(sc2336->regmap, SC2336_REG_SOFTWARE_RESET,
+			SC2336_SOFTWARE_RESET, NULL);
+	if (ret)
+		goto err_rpm_put;
+
+	usleep_range(5000, 6000);
+
+	ret = cci_multi_reg_write(sc2336->regmap, mode->regs, mode->num_regs,
+				  NULL);
+	if (ret) {
+		dev_err(sc2336->dev, "failed to write mode registers: %d\n",
+			ret);
+		goto err_rpm_put;
+	}
+
+	ret = __v4l2_ctrl_handler_setup(sd->ctrl_handler);
+	if (ret)
+		goto err_rpm_put;
+
+	/* Wait for the PLL to lock after leaving bypass mode */
+	usleep_range(5000, 6000);
+
+	ret = cci_write(sc2336->regmap, SC2336_REG_MODE_SELECT,
+			SC2336_MODE_STREAMING, NULL);
+	if (ret)
+		goto err_rpm_put;
+
+	return 0;
+
+err_rpm_put:
+	pm_runtime_put_autosuspend(sc2336->dev);
+	return ret;
+}
+
+static int sc2336_disable_streams(struct v4l2_subdev *sd,
+				  struct v4l2_subdev_state *state, u32 pad,
+				  u64 streams_mask)
+{
+	struct sc2336 *sc2336 = to_sc2336(sd);
+	int ret;
+
+	ret = cci_write(sc2336->regmap, SC2336_REG_MODE_SELECT,
+			SC2336_MODE_STANDBY, NULL);
+	if (ret)
+		dev_err(sc2336->dev, "failed to stop streaming: %d\n", ret);
+
+	pm_runtime_put_autosuspend(sc2336->dev);
+
+	return ret;
+}
+
+static int sc2336_set_fmt(struct v4l2_subdev *sd,
+			  const struct v4l2_subdev_client_info *ci,
+			  struct v4l2_subdev_state *state,
+			  struct v4l2_subdev_format *fmt)
+{
+	struct sc2336 *sc2336 = to_sc2336(sd);
+	const struct sc2336_mode *mode;
+	s64 hblank, vblank_def;
+	int ret;
+
+	mode = sc2336_find_mode(&fmt->format);
+	sc2336_update_pad_format(mode, &fmt->format);
+	*v4l2_subdev_state_get_format(state, fmt->pad) = fmt->format;
+
+	if (fmt->which == V4L2_SUBDEV_FORMAT_TRY)
+		return 0;
+
+	hblank = mode->hts - mode->width;
+	ret = __v4l2_ctrl_modify_range(sc2336->hblank, hblank, hblank, 1,
+				       hblank);
+	if (ret)
+		return ret;
+
+	vblank_def = mode->vts - mode->height;
+	ret = __v4l2_ctrl_modify_range(sc2336->vblank, vblank_def,
+				       SC2336_VTS_MAX - mode->height, 1,
+				       vblank_def);
+	if (ret)
+		return ret;
+
+	return __v4l2_ctrl_s_ctrl(sc2336->vblank, vblank_def);
+}
+
+static int sc2336_enum_mbus_code(struct v4l2_subdev *sd,
+				 struct v4l2_subdev_state *state,
+				 struct v4l2_subdev_mbus_code_enum *code)
+{
+	if (code->index > 0)
+		return -EINVAL;
+
+	code->code = MEDIA_BUS_FMT_SBGGR10_1X10;
+
+	return 0;
+}
+
+static int sc2336_enum_frame_size(struct v4l2_subdev *sd,
+				  struct v4l2_subdev_state *state,
+				  struct v4l2_subdev_frame_size_enum *fse)
+{
+	if (fse->index >= ARRAY_SIZE(sc2336_modes))
+		return -EINVAL;
+
+	if (fse->code != MEDIA_BUS_FMT_SBGGR10_1X10)
+		return -EINVAL;
+
+	fse->min_width = sc2336_modes[fse->index].width;
+	fse->max_width = fse->min_width;
+	fse->min_height = sc2336_modes[fse->index].height;
+	fse->max_height = fse->min_height;
+
+	return 0;
+}
+
+static int sc2336_init_state(struct v4l2_subdev *sd,
+			     struct v4l2_subdev_state *state)
+{
+	sc2336_update_pad_format(&sc2336_modes[0],
+				 v4l2_subdev_state_get_format(state, 0));
+
+	return 0;
+}
+
+static const struct v4l2_subdev_video_ops sc2336_video_ops = {
+	.s_stream = v4l2_subdev_s_stream_helper,
+};
+
+static const struct v4l2_subdev_pad_ops sc2336_pad_ops = {
+	.enum_mbus_code = sc2336_enum_mbus_code,
+	.enum_frame_size = sc2336_enum_frame_size,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = sc2336_set_fmt,
+	.enable_streams = sc2336_enable_streams,
+	.disable_streams = sc2336_disable_streams,
+};
+
+static const struct v4l2_subdev_ops sc2336_subdev_ops = {
+	.video = &sc2336_video_ops,
+	.pad = &sc2336_pad_ops,
+};
+
+static const struct v4l2_subdev_internal_ops sc2336_internal_ops = {
+	.init_state = sc2336_init_state,
+};
+
+static const struct media_entity_operations sc2336_entity_ops = {
+	.link_validate = v4l2_subdev_link_validate,
+};
+
+static int sc2336_power_on(struct device *dev)
+{
+	struct v4l2_subdev *sd = dev_get_drvdata(dev);
+	struct sc2336 *sc2336 = to_sc2336(sd);
+	int ret;
+
+	ret = regulator_bulk_enable(SC2336_NUM_SUPPLIES, sc2336->supplies);
+	if (ret) {
+		dev_err(dev, "failed to enable regulators: %d\n", ret);
+		return ret;
+	}
+
+	ret = clk_prepare_enable(sc2336->xclk);
+	if (ret) {
+		dev_err(dev, "failed to enable clock: %d\n", ret);
+		goto err_regulators;
+	}
+
+	usleep_range(1000, 2000);
+
+	gpiod_set_value_cansleep(sc2336->powerdown_gpio, 0);
+	gpiod_set_value_cansleep(sc2336->reset_gpio, 0);
+
+	usleep_range(10000, 12000);
+
+	return 0;
+
+err_regulators:
+	regulator_bulk_disable(SC2336_NUM_SUPPLIES, sc2336->supplies);
+	return ret;
+}
+
+static int sc2336_power_off(struct device *dev)
+{
+	struct v4l2_subdev *sd = dev_get_drvdata(dev);
+	struct sc2336 *sc2336 = to_sc2336(sd);
+
+	gpiod_set_value_cansleep(sc2336->reset_gpio, 1);
+	gpiod_set_value_cansleep(sc2336->powerdown_gpio, 1);
+	clk_disable_unprepare(sc2336->xclk);
+	regulator_bulk_disable(SC2336_NUM_SUPPLIES, sc2336->supplies);
+
+	return 0;
+}
+
+static int sc2336_identify_module(struct sc2336 *sc2336)
+{
+	u64 chip_id;
+	int ret;
+
+	ret = cci_read(sc2336->regmap, SC2336_REG_CHIP_ID, &chip_id, NULL);
+	if (ret)
+		return dev_err_probe(sc2336->dev, ret,
+				     "failed to read chip id\n");
+
+	if (chip_id != SC2336_CHIP_ID)
+		return dev_err_probe(sc2336->dev, -ENODEV,
+				     "chip id mismatch: expected 0x%04x, got 0x%04llx\n",
+				     SC2336_CHIP_ID, chip_id);
+
+	return 0;
+}
+
+static int sc2336_parse_fwnode(struct sc2336 *sc2336)
+{
+	struct v4l2_fwnode_endpoint bus_cfg = {
+		.bus_type = V4L2_MBUS_CSI2_DPHY,
+	};
+	struct device *dev = sc2336->dev;
+	struct fwnode_handle *ep;
+	unsigned long link_freq_bitmap;
+	int ret;
+
+	ep = fwnode_graph_get_endpoint_by_id(dev_fwnode(dev), 0, 0, 0);
+	if (!ep)
+		return dev_err_probe(dev, -EPROBE_DEFER,
+				     "waiting for fwnode graph endpoint\n");
+
+	ret = v4l2_fwnode_endpoint_alloc_parse(ep, &bus_cfg);
+	fwnode_handle_put(ep);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to parse endpoint\n");
+
+	if (bus_cfg.bus.mipi_csi2.num_data_lanes != SC2336_NUM_LANES) {
+		ret = dev_err_probe(dev, -EINVAL,
+				    "only %u data lanes are supported, got %u\n",
+				    SC2336_NUM_LANES,
+				    bus_cfg.bus.mipi_csi2.num_data_lanes);
+		goto out_free;
+	}
+
+	ret = v4l2_link_freq_to_bitmap(dev, bus_cfg.link_frequencies,
+				       bus_cfg.nr_of_link_frequencies,
+				       sc2336_link_freq_menu,
+				       ARRAY_SIZE(sc2336_link_freq_menu),
+				       &link_freq_bitmap);
+	if (ret)
+		goto out_free;
+
+	sc2336->link_freq_index = __ffs(link_freq_bitmap);
+
+out_free:
+	v4l2_fwnode_endpoint_free(&bus_cfg);
+	return ret;
+}
+
+static int sc2336_get_resources(struct sc2336 *sc2336)
+{
+	struct device *dev = sc2336->dev;
+	unsigned long rate;
+	unsigned int i;
+	int ret;
+
+	sc2336->xclk = devm_v4l2_sensor_clk_get(dev, NULL);
+	if (IS_ERR(sc2336->xclk))
+		return dev_err_probe(dev, PTR_ERR(sc2336->xclk),
+				     "failed to get clock\n");
+
+	rate = clk_get_rate(sc2336->xclk);
+	if (rate != SC2336_XCLK_FREQ)
+		return dev_err_probe(dev, -EINVAL,
+				     "unsupported clock rate %lu Hz\n", rate);
+
+	for (i = 0; i < SC2336_NUM_SUPPLIES; i++)
+		sc2336->supplies[i].supply = sc2336_supply_names[i];
+
+	ret = devm_regulator_bulk_get(dev, SC2336_NUM_SUPPLIES,
+				      sc2336->supplies);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get regulators\n");
+
+	sc2336->reset_gpio = devm_gpiod_get_optional(dev, "reset",
+						     GPIOD_OUT_HIGH);
+	if (IS_ERR(sc2336->reset_gpio))
+		return dev_err_probe(dev, PTR_ERR(sc2336->reset_gpio),
+				     "failed to get reset gpio\n");
+
+	sc2336->powerdown_gpio = devm_gpiod_get_optional(dev, "powerdown",
+							 GPIOD_OUT_HIGH);
+	if (IS_ERR(sc2336->powerdown_gpio))
+		return dev_err_probe(dev, PTR_ERR(sc2336->powerdown_gpio),
+				     "failed to get powerdown gpio\n");
+
+	return 0;
+}
+
+static int sc2336_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct sc2336 *sc2336;
+	int ret;
+
+	sc2336 = devm_kzalloc_obj(dev, *sc2336);
+	if (!sc2336)
+		return -ENOMEM;
+
+	sc2336->dev = dev;
+
+	ret = sc2336_parse_fwnode(sc2336);
+	if (ret)
+		return ret;
+
+	ret = sc2336_get_resources(sc2336);
+	if (ret)
+		return ret;
+
+	sc2336->regmap = devm_cci_regmap_init_i2c(client, 16);
+	if (IS_ERR(sc2336->regmap))
+		return dev_err_probe(dev, PTR_ERR(sc2336->regmap),
+				     "failed to init CCI\n");
+
+	v4l2_i2c_subdev_init(&sc2336->sd, client, &sc2336_subdev_ops);
+
+	ret = sc2336_power_on(dev);
+	if (ret)
+		return ret;
+
+	ret = sc2336_identify_module(sc2336);
+	if (ret)
+		goto err_power_off;
+
+	ret = sc2336_init_controls(sc2336);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to init controls\n");
+		goto err_power_off;
+	}
+
+	sc2336->sd.internal_ops = &sc2336_internal_ops;
+	sc2336->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
+	sc2336->sd.entity.ops = &sc2336_entity_ops;
+	sc2336->sd.entity.function = MEDIA_ENT_F_CAM_SENSOR;
+	sc2336->pad.flags = MEDIA_PAD_FL_SOURCE;
+
+	ret = media_entity_pads_init(&sc2336->sd.entity, 1, &sc2336->pad);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to init entity pads\n");
+		goto err_ctrl_free;
+	}
+
+	sc2336->sd.state_lock = sc2336->ctrl_handler.lock;
+	ret = v4l2_subdev_init_finalize(&sc2336->sd);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to init subdev\n");
+		goto err_entity_cleanup;
+	}
+
+	pm_runtime_set_active(dev);
+	pm_runtime_enable(dev);
+	pm_runtime_set_autosuspend_delay(dev, 1000);
+	pm_runtime_use_autosuspend(dev);
+
+	ret = v4l2_async_register_subdev_sensor(&sc2336->sd);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to register subdev\n");
+		goto err_rpm;
+	}
+
+	pm_runtime_idle(dev);
+
+	return 0;
+
+err_rpm:
+	pm_runtime_dont_use_autosuspend(dev);
+	pm_runtime_disable(dev);
+	pm_runtime_set_suspended(dev);
+	v4l2_subdev_cleanup(&sc2336->sd);
+err_entity_cleanup:
+	media_entity_cleanup(&sc2336->sd.entity);
+err_ctrl_free:
+	v4l2_ctrl_handler_free(&sc2336->ctrl_handler);
+err_power_off:
+	sc2336_power_off(dev);
+	return ret;
+}
+
+static void sc2336_remove(struct i2c_client *client)
+{
+	struct v4l2_subdev *sd = i2c_get_clientdata(client);
+	struct sc2336 *sc2336 = to_sc2336(sd);
+
+	v4l2_async_unregister_subdev(sd);
+	v4l2_subdev_cleanup(sd);
+	media_entity_cleanup(&sd->entity);
+	v4l2_ctrl_handler_free(&sc2336->ctrl_handler);
+
+	pm_runtime_dont_use_autosuspend(sc2336->dev);
+	pm_runtime_disable(sc2336->dev);
+	if (!pm_runtime_status_suspended(sc2336->dev))
+		sc2336_power_off(sc2336->dev);
+	pm_runtime_set_suspended(sc2336->dev);
+}
+
+static DEFINE_RUNTIME_DEV_PM_OPS(sc2336_pm_ops, sc2336_power_off,
+				 sc2336_power_on, NULL);
+
+static const struct of_device_id sc2336_of_match[] = {
+	{ .compatible = "smartsens,sc2336" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, sc2336_of_match);
+
+static struct i2c_driver sc2336_i2c_driver = {
+	.driver = {
+		.name = "sc2336",
+		.pm = pm_ptr(&sc2336_pm_ops),
+		.of_match_table = sc2336_of_match,
+	},
+	.probe = sc2336_probe,
+	.remove = sc2336_remove,
+};
+module_i2c_driver(sc2336_i2c_driver);
+
+MODULE_AUTHOR("Suraj Sonawane <surajsonawane0215@gmail.com>");
+MODULE_DESCRIPTION("SmartSens SC2336 image sensor driver");
+MODULE_LICENSE("GPL");
-- 
2.34.1

