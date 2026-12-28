Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421181;
	b=P8MQNftrwMqUJSy+3jbrAsBb5qPNeRI29TEf6SPztY5t0G2Yj2CNrgKXhS6rh1T3Fq3M
	 c+/J9co0u60rYnXsdWy4YvtM/FpbwPZ2Bn2fULjKrpq9eVfmsrqFTmJqY3b17XX/Rv+sZ
	 7KmIP2QNm5Awzr84nqsbRly5Gr6c4CI8t9iexYlEDzgXcNP6FP/JjUDegmpuZtjgqPbbp
	 kxGSudrXEI6D4llhKFTdk0u2d5oU9b8aLP+JWOnNAAiepXOB7tYcj6F7kwBDUWkvlEFgy
	 Xakt4l0BN6w6H2p3/ip5J9YrbmuyUnyAR+VVGEDqJb7AfV2oH1MuLL2lqWW3AhP0UHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421181;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=OVk8NchvjS4FxKk8KBb0WJDEmsIS6O2m3/77J72YEoE=;
	b=vMBiYKh0Gt2y2GwGDKG/GQdMoQmFicRoXjFowavqoCnBdaPMDMvCbaoOCTPEgnWcRuKJ
	 sezSLIqfSPXmk6sRSG4xaIWfK2n1BPr8823zqSec+s83M+weSeFCExN7tARGnUQO4Y9W3
	 NPNaTn1QRONgP7IX2+/X0HlgLMZaHxVOkb+z5LlDxxj+EbzgL6a7toJDE1pZjw/L11qLb
	 R8up5ZhWMSyaSh4KT/1PW40dL/aGmSnJRffcTLvctVyJbP3A+Vn9SXBfX5dIxYVEuhZr2
	 L9ipeR07pRqQ1ZhPV6PCYd1D/C/hXI/me4ksKma+pJOVNFzdoRSyigO+TPjTBzzso4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=irfHSeBZ;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DE0606A334;
	Mon, 28 Dec 2026 01:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68DE0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=irfHSeBZ
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jyJZW23Sbz8vKY;
	Mon, 28 Dec 2026 02:26:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798421171;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OVk8NchvjS4FxKk8KBb0WJDEmsIS6O2m3/77J72YEoE=;
	b=irfHSeBZ2tq2DknM6wnL1aSjwRDp70NzsgIFB4Lv0YHXg2Wlm7QVOMLHIacUPfKK19ZiVk
	aTcFB9nT5G0hLTlciCzWIwrrnYGogwzB3+apaKLuuHT47gZLgqli6tyhuMmyX9hZy0vHQo
	PmBrQLNRPCeDKlngvrc6PdAFxCW7Wpp/7YJSBwgqLqVjDab7hBKgpzdTokn3nEyby402Zs
	GNiRSYfQl88QbVWFGmy/0lWpiqxOycrQUkbN7tW4I14FOOZ3pydN74u0Lk4xIPQqmnWgeH
	aIUGt8Ss0VjpCcXmG54E6HcXIz14vB2awC/Y09MWWpw1T6NtvW0FMGmGeoWXQg==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Mon, 28 Dec 2026 09:24:59 +0800
Subject: [PATCH 4/7] media: sophgo: Add SG2000 MIPI CSI-2 receiver driver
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-sg2000-camera-v1-4-f5e7c5b5377e@mailbox.org>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
In-Reply-To: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798421138; l=43389;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=pQTdfTpWeKKBZwBv2KlXpeFAQ37MuCWnxJlDWfdALeI=;
 b=+IpHoJpv7qTnwtwCl0YARNRfV/CupNpY0l7rMwXgTUBOJzIHjTV/iESC+25gpj3FLxD/8B5u7
 fj0PX8m3+YMBOcdZRfr0taJszy+g3UUSU+t6Ex3h9z42hoLa7WRfDom
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: 0a9c8e14207bd770d88
X-MBO-RS-META: m3xraxk8p55oo1ekm8grfzaqhboza569

Add a V4L2 subdevice driver for the dual-MAC MIPI CSI-2 receiver on
Sophgo SG2000 SoCs. The receiver exposes one v4l2_subdev per MAC and
manages the shared six-lane D-PHY internally across 1C4D and 1C2D+1C2D
modes.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 drivers/media/platform/Kconfig                     |   1 +
 drivers/media/platform/Makefile                    |   1 +
 drivers/media/platform/sophgo/Kconfig              |   3 +
 drivers/media/platform/sophgo/Makefile             |   3 +
 drivers/media/platform/sophgo/sg2000/Kconfig       |   3 +
 drivers/media/platform/sophgo/sg2000/Makefile      |   3 +
 drivers/media/platform/sophgo/sg2000/csi2/Kconfig  |  17 +
 drivers/media/platform/sophgo/sg2000/csi2/Makefile |   4 +
 .../platform/sophgo/sg2000/csi2/sg2000-csi2-regs.h | 123 ++++
 .../platform/sophgo/sg2000/csi2/sg2000-csi2.c      | 746 +++++++++++++++++++++
 .../platform/sophgo/sg2000/csi2/sg2000-csi2.h      |  99 +++
 .../platform/sophgo/sg2000/csi2/sg2000-dphy.c      | 303 +++++++++
 12 files changed, 1306 insertions(+)

diff --git a/drivers/media/platform/Kconfig b/drivers/media/platform/Kconfig
index 2c7699b6610b..3bba57c56df8 100644
--- a/drivers/media/platform/Kconfig
+++ b/drivers/media/platform/Kconfig
@@ -86,6 +86,7 @@ source "drivers/media/platform/raspberrypi/Kconfig"
 source "drivers/media/platform/renesas/Kconfig"
 source "drivers/media/platform/rockchip/Kconfig"
 source "drivers/media/platform/samsung/Kconfig"
+source "drivers/media/platform/sophgo/Kconfig"
 source "drivers/media/platform/st/Kconfig"
 source "drivers/media/platform/sunxi/Kconfig"
 source "drivers/media/platform/synopsys/Kconfig"
diff --git a/drivers/media/platform/Makefile b/drivers/media/platform/Makefile
index d47c47d817da..813ece67bc5a 100644
--- a/drivers/media/platform/Makefile
+++ b/drivers/media/platform/Makefile
@@ -29,6 +29,7 @@ obj-y += raspberrypi/
 obj-y += renesas/
 obj-y += rockchip/
 obj-y += samsung/
+obj-y += sophgo/
 obj-y += st/
 obj-y += sunxi/
 obj-y += synopsys/
diff --git a/drivers/media/platform/sophgo/Kconfig b/drivers/media/platform/sophgo/Kconfig
new file mode 100644
index 000000000000..b5f78d238d35
--- /dev/null
+++ b/drivers/media/platform/sophgo/Kconfig
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+source "drivers/media/platform/sophgo/sg2000/Kconfig"
diff --git a/drivers/media/platform/sophgo/Makefile b/drivers/media/platform/sophgo/Makefile
new file mode 100644
index 000000000000..7b2a7c65b6dd
--- /dev/null
+++ b/drivers/media/platform/sophgo/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+obj-y += sg2000/
diff --git a/drivers/media/platform/sophgo/sg2000/Kconfig b/drivers/media/platform/sophgo/sg2000/Kconfig
new file mode 100644
index 000000000000..e455ab782ea5
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/Kconfig
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+source "drivers/media/platform/sophgo/sg2000/csi2/Kconfig"
diff --git a/drivers/media/platform/sophgo/sg2000/Makefile b/drivers/media/platform/sophgo/sg2000/Makefile
new file mode 100644
index 000000000000..4fa53896ab8c
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+obj-y += csi2/
diff --git a/drivers/media/platform/sophgo/sg2000/csi2/Kconfig b/drivers/media/platform/sophgo/sg2000/csi2/Kconfig
new file mode 100644
index 000000000000..ee62f53be798
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/csi2/Kconfig
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config VIDEO_SG2000_CSI2
+	tristate "Sophgo SG2000 MIPI CSI-2 receiver"
+	depends on V4L_PLATFORM_DRIVERS && VIDEO_DEV && OF
+	depends on ARCH_SOPHGO || COMPILE_TEST
+	depends on PM && COMMON_CLK && RESET_CONTROLLER
+	select MEDIA_CONTROLLER
+	select VIDEO_V4L2_SUBDEV_API
+	select V4L2_FWNODE
+	select MFD_SYSCON
+	help
+	  Support the Sophgo SG2000 MIPI CSI-2 receiver and internal
+	  D-PHY path as V4L2 subdevices.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called sophgo-sg2000-csi2.
diff --git a/drivers/media/platform/sophgo/sg2000/csi2/Makefile b/drivers/media/platform/sophgo/sg2000/csi2/Makefile
new file mode 100644
index 000000000000..beea586caf75
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/csi2/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+sophgo-sg2000-csi2-y := sg2000-csi2.o sg2000-dphy.o
+obj-$(CONFIG_VIDEO_SG2000_CSI2) += sophgo-sg2000-csi2.o
diff --git a/drivers/media/platform/sophgo/sg2000/csi2/sg2000-csi2-regs.h b/drivers/media/platform/sophgo/sg2000/csi2/sg2000-csi2-regs.h
new file mode 100644
index 000000000000..18dc866d9786
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/csi2/sg2000-csi2-regs.h
@@ -0,0 +1,123 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Sophgo SG2000 MIPI CSI-2 receiver and D-PHY register definitions
+ *
+ * Copyright (C) 2026 Shuwei Wu <shuwei.wu@mailbox.org>
+ */
+
+#ifndef _SG2000_CSI2_REGS_H_
+#define _SG2000_CSI2_REGS_H_
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+
+/* VIP_SYS CSI MAC resets */
+#define SG2000_VIP_SYS_RESETS				0x00
+#define SG2000_VIP_SYS_RESET_CSI_MAC(id)		BIT(12 + (id))
+
+/* Offsets inside each macN window */
+#define SG2000_MAC_TOP_OFFSET				0x000
+#define SG2000_CSI_CTRL_OFFSET				0x400
+
+/* Offsets inside the D-PHY window */
+#define SG2000_PHY_4L_OFFSET				0x300
+#define SG2000_PHY_2L_OFFSET				0x600
+
+/* MAC top */
+#define SG2000_MAC_MODE_CTRL				0x00
+#define SG2000_MAC_MODE_MASK				GENMASK(2, 0)
+#define SG2000_MAC_MODE_CSI \
+	FIELD_PREP_CONST(SG2000_MAC_MODE_MASK, 1)
+#define SG2000_MAC_CSI_CTRL_MASK			BIT(4)
+#define SG2000_MAC_CSI_CTRL_ENABLE			BIT(4)
+#define SG2000_MAC_CSI_CTRL_DISABLE			0
+#define SG2000_MAC_CSI_VS_INV_MASK			BIT(5)
+#define SG2000_MAC_CSI_VS_INV_ENABLE			BIT(5)
+#define SG2000_MAC_CSI_HS_INV_MASK			BIT(6)
+#define SG2000_MAC_CSI_HS_INV_ENABLE			BIT(6)
+
+/* CSI-2 controller */
+#define SG2000_CSI_MODE_CTRL				0x00
+#define SG2000_CSI_LANE_MODE_MASK			GENMASK(2, 0)
+#define SG2000_CSI_LANE_MODE(lanes) \
+	FIELD_PREP(SG2000_CSI_LANE_MODE_MASK, (lanes) - 1)
+#define SG2000_CSI_IGNORE_ECC_MASK			BIT(3)
+#define SG2000_CSI_ECC_ENABLE				0
+#define SG2000_CSI_VC_CHECK_MASK			BIT(4)
+#define SG2000_CSI_VC_CHECK_DISABLE			0
+#define SG2000_CSI_LINE_START_SENT_MASK			BIT(12)
+#define SG2000_CSI_HS_GEN_AUTO				0
+
+#define SG2000_CSI_CTRL					0x04
+#define SG2000_CSI_INTR_CLR_MASK			GENMASK(15, 8)
+#define SG2000_CSI_INTR_CLR_NONE			0
+#define SG2000_CSI_HDR_MASK				BIT(16)
+#define SG2000_CSI_HDR_DISABLE				0
+
+#define SG2000_CSI_VC_MAP				0x18
+#define SG2000_CSI_VC_MAP_CH_VC(ch, vc)			(((vc) & 0xf) << ((ch) * 4))
+
+#define SG2000_CSI_VS_GEN				0x70
+#define SG2000_CSI_VS_GEN_MODE_MASK			GENMASK(1, 0)
+#define SG2000_CSI_VS_GEN_FS \
+	FIELD_PREP_CONST(SG2000_CSI_VS_GEN_MODE_MASK, 0)
+#define SG2000_CSI_VS_GEN_BY_VCSET_MASK			BIT(4)
+#define SG2000_CSI_VS_GEN_BY_VCSET_DISABLE		0
+
+/* Shared PHY top */
+#define SG2000_PHY_TOP_PWR_CTRL				0x00
+#define SG2000_PHY_TOP_PD_IBIAS_MASK			BIT(14)
+#define SG2000_PHY_TOP_PD_IBIAS_DOWN			BIT(14)
+#define SG2000_PHY_TOP_PD_IBIAS_ON			0
+#define SG2000_PHY_TOP_PD_RXLP_MASK			GENMASK(21, 16)
+#define SG2000_PHY_TOP_PD_RXLP_DOWN			GENMASK(21, 16)
+#define SG2000_PHY_TOP_PD_RXLP_ON			0
+
+#define SG2000_PHY_TOP_CLK_CTRL				0x04
+#define SG2000_PHY_TOP_CLK_DIR_MASK			GENMASK(7, 6)
+#define SG2000_PHY_TOP_CLK_LOCAL			0
+#define SG2000_PHY_TOP_CLK_P0_TO_P1			BIT(6)
+#define SG2000_PHY_TOP_CLK_P1_TO_P0			BIT(7)
+#define SG2000_PHY_TOP_CLK_CHANNEL_MASK			GENMASK(21, 16)
+#define SG2000_PHY_TOP_CLK_CHANNEL(mask) \
+	FIELD_PREP(SG2000_PHY_TOP_CLK_CHANNEL_MASK, (mask))
+
+#define SG2000_PHY_TOP_MODE_CTRL			0x30
+#define SG2000_PHY_TOP_MODE_MASK			GENMASK(2, 0)
+#define SG2000_PHY_TOP_MODE_1C4D \
+	FIELD_PREP_CONST(SG2000_PHY_TOP_MODE_MASK, 0)
+#define SG2000_PHY_TOP_MODE_1C2D_DUAL \
+	FIELD_PREP_CONST(SG2000_PHY_TOP_MODE_MASK, 1)
+
+/* PHY 4L and 2L wrappers */
+#define SG2000_PHY_WRAP_MODE_CTRL			0x00
+#define SG2000_PHY_WRAP_SENSOR_MODE_MASK		GENMASK(1, 0)
+#define SG2000_PHY_WRAP_SENSOR_MODE_DPHY \
+	FIELD_PREP_CONST(SG2000_PHY_WRAP_SENSOR_MODE_MASK, 0)
+
+#define SG2000_PHY_WRAP_DATA_LANE_SEL			0x04
+#define SG2000_PHY_4L_LANE_SEL_MASK			GENMASK(2, 0)
+#define SG2000_PHY_2L_LANE_SEL_MASK			GENMASK(1, 0)
+#define SG2000_PHY_WRAP_D_SEL_MASK(m, i)		((m) << ((i) * 4))
+#define SG2000_PHY_WRAP_D_SEL(i, lane)			((lane) << ((i) * 4))
+
+#define SG2000_PHY_WRAP_CLK_PNSWAP			0x08
+#define SG2000_PHY_WRAP_CK_PNSWAP			BIT(4)
+#define SG2000_PHY_WRAP_D_PNSWAP(i)			BIT(8 + (i))
+
+#define SG2000_PHY_WRAP_DESKEW_EN			0x0c
+#define SG2000_PHY_4L_DESKEW_MASK			GENMASK(3, 0)
+#define SG2000_PHY_2L_DESKEW_MASK			GENMASK(1, 0)
+#define SG2000_PHY_WRAP_DESKEW_LANES(n)			(BIT(n) - 1)
+#define SG2000_PHY_WRAP_DESKEW_NONE			0
+
+#define SG2000_PHY_WRAP_HS_SETTLE_CTRL			0x10
+#define SG2000_PHY_WRAP_HS_SETTLE_MASK			GENMASK(7, 0)
+#define SG2000_PHY_WRAP_HS_SETTLE(v) \
+	FIELD_PREP(SG2000_PHY_WRAP_HS_SETTLE_MASK, (v))
+#define SG2000_PHY_WRAP_AUTO_IGNORE_MASK		BIT(16)
+#define SG2000_PHY_WRAP_AUTO_IGNORE_DISABLE		0
+#define SG2000_PHY_WRAP_AUTO_SYNC_MASK			BIT(17)
+#define SG2000_PHY_WRAP_AUTO_SYNC_DISABLE		0
+
+#endif
diff --git a/drivers/media/platform/sophgo/sg2000/csi2/sg2000-csi2.c b/drivers/media/platform/sophgo/sg2000/csi2/sg2000-csi2.c
new file mode 100644
index 000000000000..e6b90d5fc804
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/csi2/sg2000-csi2.c
@@ -0,0 +1,746 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Sophgo SG2000 dual-MAC MIPI CSI-2 receiver
+ *
+ * Copyright (C) 2026 Shuwei Wu <shuwei.wu@mailbox.org>
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/container_of.h>
+#include <linux/delay.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+
+#include <media/v4l2-mc.h>
+#include <media/v4l2-mediabus.h>
+
+#include "sg2000-csi2.h"
+#include "sg2000-csi2-regs.h"
+
+/*
+ *        PHY 4L wrapper                         PHY 2L wrapper
+ *              |                                      |
+ *              v                                      v
+ *   +------ MAC0 ------+    +---------+    +------ MAC1 ------+
+ *   |    CSI-2 ctrl    |    |         |    |    CSI-2 ctrl    |
+ *   |        |         |....| VIP_SYS |....|        |         |
+ *   |        v         |    |  reset  |    |        v         |
+ *   |     MAC top      |    |         |    |     MAC top      |
+ *   +------------------+    +---------+    +------------------+
+ *              |                                      |
+ *              v                                      v
+ *          ISP port 0                             ISP port 1
+ *
+ * Each MAC registers an independent v4l2_subdev.
+ */
+
+#define SG2000_CSI2_SUBDEV_NAME		"sg2000-csi2"
+
+static const u32 sg2000_csi2_formats[] = {
+	MEDIA_BUS_FMT_SBGGR10_1X10,
+	MEDIA_BUS_FMT_SGBRG10_1X10,
+	MEDIA_BUS_FMT_SGRBG10_1X10,
+	MEDIA_BUS_FMT_SRGGB10_1X10,
+};
+
+static struct sg2000_csi2_mac *to_sg2000_csi2_mac(struct v4l2_subdev *sd)
+{
+	return container_of(sd, struct sg2000_csi2_mac, sd);
+}
+
+static u32 sg2000_csi2_find_format(u32 code)
+{
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(sg2000_csi2_formats); i++)
+		if (sg2000_csi2_formats[i] == code)
+			return code;
+
+	return sg2000_csi2_formats[0];
+}
+
+/* Hardware configuration */
+
+static int sg2000_csi2_mac_reset(struct sg2000_csi2_mac *mac)
+{
+	u32 reset_bit = SG2000_VIP_SYS_RESET_CSI_MAC(mac->id);
+	int ret;
+
+	ret = regmap_set_bits(mac->csi_dev->vip_sys, SG2000_VIP_SYS_RESETS,
+			      reset_bit);
+	if (ret)
+		return ret;
+
+	usleep_range(20, 40);
+
+	return regmap_clear_bits(mac->csi_dev->vip_sys, SG2000_VIP_SYS_RESETS,
+				 reset_bit);
+}
+
+static void sg2000_csi2_mac_enable(struct sg2000_csi2_mac *mac)
+{
+	unsigned int lanes = mac->bus.num_data_lanes;
+
+	sg2000_csi2_update(mac->mac_top, SG2000_MAC_MODE_CTRL,
+			   SG2000_MAC_MODE_MASK |
+			   SG2000_MAC_CSI_VS_INV_MASK |
+			   SG2000_MAC_CSI_HS_INV_MASK,
+			   SG2000_MAC_MODE_CSI |
+			   SG2000_MAC_CSI_VS_INV_ENABLE |
+			   SG2000_MAC_CSI_HS_INV_ENABLE);
+
+	sg2000_csi2_update(mac->csi, SG2000_CSI_MODE_CTRL,
+			   SG2000_CSI_LANE_MODE_MASK |
+			   SG2000_CSI_IGNORE_ECC_MASK |
+			   SG2000_CSI_VC_CHECK_MASK |
+			   SG2000_CSI_LINE_START_SENT_MASK,
+			   SG2000_CSI_LANE_MODE(lanes) |
+			   SG2000_CSI_ECC_ENABLE |
+			   SG2000_CSI_VC_CHECK_DISABLE |
+			   SG2000_CSI_HS_GEN_AUTO);
+
+	sg2000_csi2_update(mac->csi, SG2000_CSI_CTRL,
+			   SG2000_CSI_HDR_MASK |
+			   SG2000_CSI_INTR_CLR_MASK,
+			   SG2000_CSI_HDR_DISABLE |
+			   SG2000_CSI_INTR_CLR_NONE);
+
+	sg2000_csi2_write(mac->csi, SG2000_CSI_VC_MAP,
+			  SG2000_CSI_VC_MAP_CH_VC(0, 0) |
+			  SG2000_CSI_VC_MAP_CH_VC(1, 1) |
+			  SG2000_CSI_VC_MAP_CH_VC(2, 2) |
+			  SG2000_CSI_VC_MAP_CH_VC(3, 3));
+
+	sg2000_csi2_update(mac->csi, SG2000_CSI_VS_GEN,
+			   SG2000_CSI_VS_GEN_MODE_MASK |
+			   SG2000_CSI_VS_GEN_BY_VCSET_MASK,
+			   SG2000_CSI_VS_GEN_FS |
+			   SG2000_CSI_VS_GEN_BY_VCSET_DISABLE);
+
+	sg2000_csi2_update(mac->mac_top, SG2000_MAC_MODE_CTRL,
+			   SG2000_MAC_CSI_CTRL_MASK,
+			   SG2000_MAC_CSI_CTRL_ENABLE);
+
+	dev_dbg(mac->csi_dev->dev, "configured CSI-2 mac%u: lanes=%u\n",
+		mac->id, lanes);
+}
+
+static void sg2000_csi2_mac_disable(struct sg2000_csi2_mac *mac)
+{
+	sg2000_csi2_update(mac->mac_top, SG2000_MAC_MODE_CTRL,
+			   SG2000_MAC_CSI_CTRL_MASK,
+			   SG2000_MAC_CSI_CTRL_DISABLE);
+}
+
+static int sg2000_csi2_start_stream(struct sg2000_csi2_mac *mac)
+{
+	int ret;
+
+	ret = sg2000_csi2_mac_reset(mac);
+	if (ret)
+		return ret;
+
+	sg2000_dphy_enable(&mac->csi_dev->dphy, mac->id, &mac->bus);
+	sg2000_csi2_mac_enable(mac);
+
+	return 0;
+}
+
+static void sg2000_csi2_stop_stream(struct sg2000_csi2_mac *mac)
+{
+	sg2000_csi2_mac_disable(mac);
+	sg2000_dphy_disable(&mac->csi_dev->dphy, mac->id, &mac->bus);
+}
+
+/* V4L2 subdev operations */
+
+static void sg2000_csi2_fill_format(struct v4l2_mbus_framefmt *fmt,
+				    u32 mbus_code, u32 width, u32 height)
+{
+	fmt->width = clamp_t(u32, width, SG2000_CSI2_MIN_WIDTH,
+			     SG2000_CSI2_MAX_WIDTH);
+	fmt->height = clamp_t(u32, height, SG2000_CSI2_MIN_HEIGHT,
+			      SG2000_CSI2_MAX_HEIGHT);
+	fmt->code = sg2000_csi2_find_format(mbus_code);
+	fmt->field = V4L2_FIELD_NONE;
+	fmt->colorspace = V4L2_COLORSPACE_RAW;
+	fmt->ycbcr_enc = V4L2_YCBCR_ENC_DEFAULT;
+	fmt->quantization = V4L2_QUANTIZATION_DEFAULT;
+	fmt->xfer_func = V4L2_XFER_FUNC_NONE;
+}
+
+static int sg2000_csi2_init_state(struct v4l2_subdev *sd,
+				  struct v4l2_subdev_state *state)
+{
+	struct v4l2_mbus_framefmt *sink_fmt;
+	struct v4l2_mbus_framefmt *src_fmt;
+
+	sink_fmt = v4l2_subdev_state_get_format(state, SG2000_CSI2_PAD_SINK);
+	src_fmt = v4l2_subdev_state_get_format(state, SG2000_CSI2_PAD_SOURCE);
+
+	sg2000_csi2_fill_format(sink_fmt, sg2000_csi2_formats[0],
+				SG2000_CSI2_DEFAULT_WIDTH,
+				SG2000_CSI2_DEFAULT_HEIGHT);
+	*src_fmt = *sink_fmt;
+
+	return 0;
+}
+
+static int sg2000_csi2_enum_mbus_code(struct v4l2_subdev *sd,
+				      struct v4l2_subdev_state *state,
+				      struct v4l2_subdev_mbus_code_enum *code)
+{
+	const struct v4l2_mbus_framefmt *fmt;
+
+	switch (code->pad) {
+	case SG2000_CSI2_PAD_SINK:
+		if (code->index >= ARRAY_SIZE(sg2000_csi2_formats))
+			return -EINVAL;
+
+		code->code = sg2000_csi2_formats[code->index];
+		return 0;
+
+	case SG2000_CSI2_PAD_SOURCE:
+		if (code->index)
+			return -EINVAL;
+
+		fmt = v4l2_subdev_state_get_format(state, SG2000_CSI2_PAD_SINK);
+		code->code = fmt->code;
+		return 0;
+
+	default:
+		return -EINVAL;
+	}
+}
+
+static int sg2000_csi2_set_fmt(struct v4l2_subdev *sd,
+			       const struct v4l2_subdev_client_info *ci,
+			       struct v4l2_subdev_state *state,
+			       struct v4l2_subdev_format *format)
+{
+	struct v4l2_mbus_framefmt *sink_fmt;
+	struct v4l2_mbus_framefmt *src_fmt;
+
+	if (format->pad == SG2000_CSI2_PAD_SOURCE)
+		return v4l2_subdev_get_fmt(sd, state, format);
+
+	if (format->which == V4L2_SUBDEV_FORMAT_ACTIVE &&
+	    v4l2_subdev_is_streaming(sd))
+		return -EBUSY;
+
+	sink_fmt = v4l2_subdev_state_get_format(state, SG2000_CSI2_PAD_SINK);
+	src_fmt = v4l2_subdev_state_get_format(state, SG2000_CSI2_PAD_SOURCE);
+
+	sg2000_csi2_fill_format(sink_fmt, format->format.code,
+				format->format.width, format->format.height);
+	*src_fmt = *sink_fmt;
+	format->format = *sink_fmt;
+
+	return 0;
+}
+
+static int sg2000_csi2_enable_streams(struct v4l2_subdev *sd,
+				      struct v4l2_subdev_state *state, u32 pad,
+				      u64 streams_mask)
+{
+	struct sg2000_csi2_mac *mac = to_sg2000_csi2_mac(sd);
+	struct device *dev = mac->csi_dev->dev;
+	struct media_pad *src_pad;
+	struct v4l2_subdev *src_sd;
+	int ret;
+
+	src_pad = media_pad_remote_pad_unique(&mac->pads[SG2000_CSI2_PAD_SINK]);
+	if (IS_ERR(src_pad))
+		return PTR_ERR(src_pad);
+
+	src_sd = media_entity_to_v4l2_subdev(src_pad->entity);
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		return ret;
+
+	ret = sg2000_csi2_start_stream(mac);
+	if (ret)
+		goto err_pm_put;
+
+	ret = v4l2_subdev_enable_streams(src_sd, src_pad->index, BIT_ULL(0));
+	if (ret)
+		goto err_stop;
+
+	return 0;
+
+err_stop:
+	sg2000_csi2_stop_stream(mac);
+err_pm_put:
+	pm_runtime_put(dev);
+	return ret;
+}
+
+static int sg2000_csi2_disable_streams(struct v4l2_subdev *sd,
+				       struct v4l2_subdev_state *state, u32 pad,
+				       u64 streams_mask)
+{
+	struct sg2000_csi2_mac *mac = to_sg2000_csi2_mac(sd);
+	struct device *dev = mac->csi_dev->dev;
+	struct media_pad *src_pad;
+	struct v4l2_subdev *src_sd;
+	int ret;
+
+	src_pad = media_pad_remote_pad_unique(&mac->pads[SG2000_CSI2_PAD_SINK]);
+	if (!IS_ERR(src_pad)) {
+		src_sd = media_entity_to_v4l2_subdev(src_pad->entity);
+		ret = v4l2_subdev_disable_streams(src_sd, src_pad->index,
+						  BIT_ULL(0));
+		if (ret)
+			dev_err(dev, "mac%u sensor stop failed: %d\n",
+				mac->id, ret);
+	}
+
+	sg2000_csi2_stop_stream(mac);
+	pm_runtime_put(dev);
+
+	return 0;
+}
+
+static const struct v4l2_subdev_pad_ops sg2000_csi2_pad_ops = {
+	.enum_mbus_code = sg2000_csi2_enum_mbus_code,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = sg2000_csi2_set_fmt,
+	.enable_streams = sg2000_csi2_enable_streams,
+	.disable_streams = sg2000_csi2_disable_streams,
+};
+
+static const struct v4l2_subdev_ops sg2000_csi2_subdev_ops = {
+	.pad = &sg2000_csi2_pad_ops,
+};
+
+static const struct v4l2_subdev_internal_ops sg2000_csi2_internal_ops = {
+	.init_state = sg2000_csi2_init_state,
+};
+
+/* Media entity and async notifier */
+
+static int sg2000_csi2_get_fwnode_pad(struct media_entity *entity,
+				      struct fwnode_endpoint *endpoint)
+{
+	struct v4l2_subdev *sd = media_entity_to_v4l2_subdev(entity);
+	struct sg2000_csi2_mac *mac = to_sg2000_csi2_mac(sd);
+
+	if (endpoint->port == mac->id)
+		return SG2000_CSI2_PAD_SINK;
+	if (endpoint->port == mac->id + SG2000_CSI2_NUM_MACS)
+		return SG2000_CSI2_PAD_SOURCE;
+
+	return -ENXIO;
+}
+
+static const struct media_entity_operations sg2000_csi2_entity_ops = {
+	.get_fwnode_pad = sg2000_csi2_get_fwnode_pad,
+	.link_validate = v4l2_subdev_link_validate,
+};
+
+static int sg2000_csi2_notify_bound(struct v4l2_async_notifier *notifier,
+				    struct v4l2_subdev *sensor,
+				    struct v4l2_async_connection *asc)
+{
+	struct sg2000_csi2_mac *mac = to_sg2000_csi2_mac(notifier->sd);
+	struct media_pad *sink = &mac->pads[SG2000_CSI2_PAD_SINK];
+
+	return v4l2_create_fwnode_links_to_pad(sensor, sink,
+					       MEDIA_LNK_FL_ENABLED |
+					       MEDIA_LNK_FL_IMMUTABLE);
+}
+
+static const struct v4l2_async_notifier_operations sg2000_csi2_notify_ops = {
+	.bound = sg2000_csi2_notify_bound,
+};
+
+/* Runtime PM */
+
+static int sg2000_csi2_runtime_resume(struct device *dev)
+{
+	struct sg2000_csi2_dev *csi_dev = dev_get_drvdata(dev);
+	int ret;
+
+	ret = clk_bulk_prepare_enable(csi_dev->num_clks, csi_dev->clks);
+	if (ret)
+		return ret;
+
+	ret = reset_control_deassert(csi_dev->resets);
+	if (ret)
+		clk_bulk_disable_unprepare(csi_dev->num_clks, csi_dev->clks);
+
+	return ret;
+}
+
+static int sg2000_csi2_runtime_suspend(struct device *dev)
+{
+	struct sg2000_csi2_dev *csi_dev = dev_get_drvdata(dev);
+
+	reset_control_assert(csi_dev->resets);
+	clk_bulk_disable_unprepare(csi_dev->num_clks, csi_dev->clks);
+
+	return 0;
+}
+
+static const struct dev_pm_ops sg2000_csi2_pm_ops = {
+	RUNTIME_PM_OPS(sg2000_csi2_runtime_suspend,
+		       sg2000_csi2_runtime_resume, NULL)
+};
+
+static void sg2000_csi2_pm_disable(struct device *dev)
+{
+	pm_runtime_disable(dev);
+	if (!pm_runtime_status_suspended(dev))
+		sg2000_csi2_runtime_suspend(dev);
+	pm_runtime_set_suspended(dev);
+}
+
+/* Platform driver */
+
+static int sg2000_csi2_get_resources(struct platform_device *pdev,
+				     struct sg2000_csi2_dev *csi_dev)
+{
+	static const char * const names[SG2000_CSI2_NUM_MACS] = {
+		"mac0", "mac1",
+	};
+	struct device *dev = &pdev->dev;
+	unsigned int i;
+
+	for (i = 0; i < SG2000_CSI2_NUM_MACS; i++) {
+		void __iomem *base;
+
+		base = devm_platform_ioremap_resource_byname(pdev, names[i]);
+		if (IS_ERR(base))
+			return PTR_ERR(base);
+
+		csi_dev->macs[i].mac_top = base + SG2000_MAC_TOP_OFFSET;
+		csi_dev->macs[i].csi = base + SG2000_CSI_CTRL_OFFSET;
+	}
+
+	csi_dev->dphy.base = devm_platform_ioremap_resource_byname(pdev, "dphy");
+	if (IS_ERR(csi_dev->dphy.base))
+		return PTR_ERR(csi_dev->dphy.base);
+
+	csi_dev->vip_sys = syscon_regmap_lookup_by_phandle(dev->of_node,
+							   "sophgo,vip-syscon");
+	if (IS_ERR(csi_dev->vip_sys))
+		return dev_err_probe(dev, PTR_ERR(csi_dev->vip_sys),
+				     "missing VIP syscon\n");
+
+	csi_dev->resets = devm_reset_control_array_get_shared(dev);
+	if (IS_ERR(csi_dev->resets))
+		return dev_err_probe(dev, PTR_ERR(csi_dev->resets),
+				     "failed to get resets\n");
+
+	return 0;
+}
+
+static int sg2000_csi2_subdev_init(struct sg2000_csi2_dev *csi_dev,
+				   unsigned int id)
+{
+	struct sg2000_csi2_mac *mac = &csi_dev->macs[id];
+	struct device *dev = csi_dev->dev;
+	struct v4l2_subdev *sd = &mac->sd;
+	unsigned int out_port = id + SG2000_CSI2_NUM_MACS;
+	struct fwnode_handle *out_ep;
+	int ret;
+
+	mac->csi_dev = csi_dev;
+	mac->id = id;
+
+	v4l2_subdev_init(sd, &sg2000_csi2_subdev_ops);
+	sd->internal_ops = &sg2000_csi2_internal_ops;
+	sd->owner = THIS_MODULE;
+	sd->dev = dev;
+	sd->flags = V4L2_SUBDEV_FL_HAS_DEVNODE;
+	sd->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	sd->entity.ops = &sg2000_csi2_entity_ops;
+	snprintf(sd->name, sizeof(sd->name), "%s-%u %s",
+		 SG2000_CSI2_SUBDEV_NAME, id, dev_name(dev));
+
+	mac->pads[SG2000_CSI2_PAD_SINK].flags = MEDIA_PAD_FL_SINK |
+						MEDIA_PAD_FL_MUST_CONNECT;
+	mac->pads[SG2000_CSI2_PAD_SOURCE].flags = MEDIA_PAD_FL_SOURCE;
+	ret = media_entity_pads_init(&sd->entity, SG2000_CSI2_PAD_MAX,
+				     mac->pads);
+	if (ret)
+		return ret;
+
+	ret = v4l2_subdev_init_finalize(sd);
+	if (ret)
+		goto err_entity_cleanup;
+
+	out_ep = fwnode_graph_get_endpoint_by_id(dev_fwnode(dev), out_port,
+						 0, 0);
+	if (!out_ep) {
+		ret = dev_err_probe(dev, -ENOLINK,
+				    "missing output endpoint on port@%u\n",
+				    out_port);
+		goto err_subdev_cleanup;
+	}
+
+	ret = v4l2_async_subdev_endpoint_add(sd, out_ep);
+	if (ret) {
+		fwnode_handle_put(out_ep);
+		goto err_subdev_cleanup;
+	}
+
+	mac->out_ep = out_ep;
+
+	return 0;
+
+err_subdev_cleanup:
+	v4l2_subdev_cleanup(sd);
+err_entity_cleanup:
+	media_entity_cleanup(&sd->entity);
+	return ret;
+}
+
+static void sg2000_csi2_subdev_deinit(struct sg2000_csi2_mac *mac)
+{
+	v4l2_subdev_cleanup(&mac->sd);
+	fwnode_handle_put(mac->out_ep);
+	mac->out_ep = NULL;
+	media_entity_cleanup(&mac->sd.entity);
+}
+
+static int sg2000_csi2_parse_sensor_ep(struct sg2000_csi2_mac *mac)
+{
+	struct v4l2_fwnode_endpoint vep = {
+		.bus_type = V4L2_MBUS_CSI2_DPHY,
+	};
+	struct device *dev = mac->csi_dev->dev;
+	struct v4l2_async_connection *asc;
+	int ret;
+
+	struct fwnode_handle *ep __free(fwnode_handle) =
+		fwnode_graph_get_endpoint_by_id(dev_fwnode(dev), mac->id, 0, 0);
+	if (!ep)
+		return 0;
+
+	ret = v4l2_fwnode_endpoint_parse(ep, &vep);
+	if (ret)
+		return ret;
+
+	ret = sg2000_dphy_lanes_validate(dev, mac->id, &vep.bus.mipi_csi2);
+	if (ret)
+		return ret;
+
+	mac->bus = vep.bus.mipi_csi2;
+
+	asc = v4l2_async_nf_add_fwnode_remote(&mac->notifier, ep,
+					      struct v4l2_async_connection);
+	if (IS_ERR(asc))
+		return PTR_ERR(asc);
+
+	mac->has_sensor = true;
+	return 0;
+}
+
+static void sg2000_csi2_async_cleanup(struct sg2000_csi2_dev *csi_dev)
+{
+	unsigned int i;
+
+	for (i = 0; i < SG2000_CSI2_NUM_MACS; i++)
+		v4l2_async_nf_cleanup(&csi_dev->macs[i].notifier);
+}
+
+static int sg2000_csi2_parse_sensors(struct sg2000_csi2_dev *csi_dev)
+{
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < SG2000_CSI2_NUM_MACS; i++) {
+		struct sg2000_csi2_mac *mac = &csi_dev->macs[i];
+
+		v4l2_async_subdev_nf_init(&mac->notifier, &mac->sd);
+		mac->notifier.ops = &sg2000_csi2_notify_ops;
+
+		ret = sg2000_csi2_parse_sensor_ep(mac);
+		if (ret) {
+			v4l2_async_nf_cleanup(&mac->notifier);
+			goto err_cleanup;
+		}
+	}
+
+	return 0;
+
+err_cleanup:
+	while (i--)
+		v4l2_async_nf_cleanup(&csi_dev->macs[i].notifier);
+	return ret;
+}
+
+static int sg2000_csi2_get_clocks(struct sg2000_csi2_dev *csi_dev)
+{
+	struct clk_bulk_data *clks = csi_dev->clks;
+	unsigned int n = 0;
+	int ret;
+
+	clks[n++].id = "sys";
+	clks[n++].id = "be";
+	if (csi_dev->macs[0].has_sensor) {
+		clks[n++].id = "mac0";
+		clks[n++].id = "rx0";
+	}
+	if (csi_dev->macs[1].has_sensor) {
+		clks[n++].id = "mac1";
+		clks[n++].id = "rx1";
+	}
+	clks[n++].id = "cfg";
+	csi_dev->num_clks = n;
+
+	ret = devm_clk_bulk_get(csi_dev->dev, n, clks);
+	if (ret)
+		return dev_err_probe(csi_dev->dev, ret,
+				     "failed to get clocks\n");
+
+	return 0;
+}
+
+static int sg2000_csi2_async_register(struct sg2000_csi2_dev *csi_dev)
+{
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < SG2000_CSI2_NUM_MACS; i++) {
+		struct sg2000_csi2_mac *mac = &csi_dev->macs[i];
+
+		if (mac->has_sensor) {
+			ret = v4l2_async_nf_register(&mac->notifier);
+			if (ret)
+				goto err_unregister;
+		}
+
+		ret = v4l2_async_register_subdev(&mac->sd);
+		if (ret) {
+			if (mac->has_sensor)
+				v4l2_async_nf_unregister(&mac->notifier);
+			goto err_unregister;
+		}
+	}
+
+	return 0;
+
+err_unregister:
+	while (i--) {
+		struct sg2000_csi2_mac *mac = &csi_dev->macs[i];
+
+		v4l2_async_unregister_subdev(&mac->sd);
+		if (mac->has_sensor)
+			v4l2_async_nf_unregister(&mac->notifier);
+	}
+	return ret;
+}
+
+static void sg2000_csi2_async_unregister(struct sg2000_csi2_dev *csi_dev)
+{
+	unsigned int i;
+
+	for (i = 0; i < SG2000_CSI2_NUM_MACS; i++) {
+		struct sg2000_csi2_mac *mac = &csi_dev->macs[i];
+
+		v4l2_async_unregister_subdev(&mac->sd);
+		if (mac->has_sensor)
+			v4l2_async_nf_unregister(&mac->notifier);
+	}
+
+	sg2000_csi2_async_cleanup(csi_dev);
+}
+
+static int sg2000_csi2_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct sg2000_csi2_dev *csi_dev;
+	unsigned int i;
+	int ret;
+
+	csi_dev = devm_kzalloc_obj(dev, *csi_dev);
+	if (!csi_dev)
+		return -ENOMEM;
+
+	csi_dev->dev = dev;
+
+	ret = devm_mutex_init(dev, &csi_dev->dphy.lock);
+	if (ret)
+		return ret;
+
+	ret = sg2000_csi2_get_resources(pdev, csi_dev);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < SG2000_CSI2_NUM_MACS; i++) {
+		ret = sg2000_csi2_subdev_init(csi_dev, i);
+		if (ret)
+			goto err_subdev_deinit;
+	}
+
+	ret = sg2000_csi2_parse_sensors(csi_dev);
+	if (ret)
+		goto err_subdev_deinit;
+
+	ret = sg2000_dphy_ports_validate(csi_dev);
+	if (ret)
+		goto err_async_cleanup;
+
+	ret = sg2000_csi2_get_clocks(csi_dev);
+	if (ret)
+		goto err_async_cleanup;
+
+	platform_set_drvdata(pdev, csi_dev);
+	pm_runtime_enable(dev);
+
+	ret = sg2000_csi2_async_register(csi_dev);
+	if (ret)
+		goto err_pm_disable;
+
+	return 0;
+
+err_pm_disable:
+	sg2000_csi2_pm_disable(dev);
+err_async_cleanup:
+	sg2000_csi2_async_cleanup(csi_dev);
+err_subdev_deinit:
+	while (i--)
+		sg2000_csi2_subdev_deinit(&csi_dev->macs[i]);
+	return ret;
+}
+
+static void sg2000_csi2_remove(struct platform_device *pdev)
+{
+	struct sg2000_csi2_dev *csi_dev = platform_get_drvdata(pdev);
+	unsigned int i;
+
+	sg2000_csi2_async_unregister(csi_dev);
+	sg2000_csi2_pm_disable(&pdev->dev);
+
+	for (i = 0; i < SG2000_CSI2_NUM_MACS; i++)
+		sg2000_csi2_subdev_deinit(&csi_dev->macs[i]);
+}
+
+static const struct of_device_id sg2000_csi2_of_match[] = {
+	{ .compatible = "sophgo,sg2000-csi2" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, sg2000_csi2_of_match);
+
+static struct platform_driver sg2000_csi2_driver = {
+	.probe = sg2000_csi2_probe,
+	.remove = sg2000_csi2_remove,
+	.driver = {
+		.name = "sg2000-csi2",
+		.of_match_table = sg2000_csi2_of_match,
+		.pm = pm_ptr(&sg2000_csi2_pm_ops),
+	},
+};
+module_platform_driver(sg2000_csi2_driver);
+
+MODULE_AUTHOR("Shuwei Wu <shuwei.wu@mailbox.org>");
+MODULE_DESCRIPTION("Sophgo SG2000 dual-MAC MIPI CSI-2 receiver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/media/platform/sophgo/sg2000/csi2/sg2000-csi2.h b/drivers/media/platform/sophgo/sg2000/csi2/sg2000-csi2.h
new file mode 100644
index 000000000000..54b9393e822e
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/csi2/sg2000-csi2.h
@@ -0,0 +1,99 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Sophgo SG2000 MIPI CSI-2 receiver internal definitions
+ *
+ * Copyright (C) 2026 Shuwei Wu <shuwei.wu@mailbox.org>
+ */
+
+#ifndef _SG2000_CSI2_H_
+#define _SG2000_CSI2_H_
+
+#include <linux/clk.h>
+#include <linux/io.h>
+#include <linux/mutex.h>
+#include <linux/regmap.h>
+#include <linux/reset.h>
+#include <linux/types.h>
+
+#include <media/v4l2-async.h>
+#include <media/v4l2-fwnode.h>
+#include <media/v4l2-subdev.h>
+
+#define SG2000_CSI2_NUM_MACS		2
+#define SG2000_CSI2_MAX_CLKS		7
+
+#define SG2000_CSI2_MIN_WIDTH		16
+#define SG2000_CSI2_MAX_WIDTH		4096
+#define SG2000_CSI2_MIN_HEIGHT		16
+#define SG2000_CSI2_MAX_HEIGHT		4096
+#define SG2000_CSI2_DEFAULT_WIDTH	1920
+#define SG2000_CSI2_DEFAULT_HEIGHT	1080
+
+enum sg2000_csi2_pad {
+	SG2000_CSI2_PAD_SINK,
+	SG2000_CSI2_PAD_SOURCE,
+	SG2000_CSI2_PAD_MAX,
+};
+
+struct sg2000_csi2_dev;
+struct device;
+
+struct sg2000_dphy {
+	void __iomem *base;
+	struct mutex lock; /* Serializes shared PHY TOP state across MAC0/1 */
+	u32 active_clk_mask;
+	bool split_mode;
+};
+
+struct sg2000_csi2_mac {
+	struct sg2000_csi2_dev *csi_dev;
+	void __iomem *mac_top;
+	void __iomem *csi;
+	unsigned int id;
+	bool has_sensor;
+
+	struct fwnode_handle *out_ep;
+	struct v4l2_subdev sd;
+	struct media_pad pads[SG2000_CSI2_PAD_MAX];
+	struct v4l2_async_notifier notifier;
+	struct v4l2_mbus_config_mipi_csi2 bus;
+};
+
+struct sg2000_csi2_dev {
+	struct device *dev;
+	struct regmap *vip_sys;
+	struct reset_control *resets;
+	struct clk_bulk_data clks[SG2000_CSI2_MAX_CLKS];
+	int num_clks;
+
+	struct sg2000_dphy dphy;
+	struct sg2000_csi2_mac macs[SG2000_CSI2_NUM_MACS];
+};
+
+static inline u32 sg2000_csi2_read(void __iomem *base, u32 reg)
+{
+	return readl(base + reg);
+}
+
+static inline void sg2000_csi2_write(void __iomem *base, u32 reg, u32 val)
+{
+	writel(val, base + reg);
+}
+
+static inline void sg2000_csi2_update(void __iomem *base, u32 reg, u32 mask,
+				      u32 val)
+{
+	u32 orig = sg2000_csi2_read(base, reg);
+
+	sg2000_csi2_write(base, reg, (orig & ~mask) | (val & mask));
+}
+
+int sg2000_dphy_lanes_validate(struct device *dev, unsigned int mac_id,
+			       const struct v4l2_mbus_config_mipi_csi2 *bus);
+int sg2000_dphy_ports_validate(struct sg2000_csi2_dev *csi_dev);
+void sg2000_dphy_enable(struct sg2000_dphy *dphy, unsigned int mac_id,
+			const struct v4l2_mbus_config_mipi_csi2 *bus);
+void sg2000_dphy_disable(struct sg2000_dphy *dphy, unsigned int mac_id,
+			 const struct v4l2_mbus_config_mipi_csi2 *bus);
+
+#endif
diff --git a/drivers/media/platform/sophgo/sg2000/csi2/sg2000-dphy.c b/drivers/media/platform/sophgo/sg2000/csi2/sg2000-dphy.c
new file mode 100644
index 000000000000..27408ea7bd10
--- /dev/null
+++ b/drivers/media/platform/sophgo/sg2000/csi2/sg2000-dphy.c
@@ -0,0 +1,303 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Sophgo SG2000 MIPI RX D-PHY
+ *
+ * Copyright (C) 2026 Shuwei Wu <shuwei.wu@mailbox.org>
+ */
+
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+
+#include "sg2000-csi2.h"
+#include "sg2000-csi2-regs.h"
+
+/*
+ *    Port 0: lanes 0..2                     Port 1: lanes 3..5
+ *             |                                      |
+ *             v                                      v
+ *   +----------------------------------------------------------+
+ *   |                         PHY TOP                          |
+ *   +----------------------------------------------------------+
+ *             |                                      |
+ *             v                                      v
+ *   +-------------------+                  +-------------------+
+ *   |  PHY 4L wrapper   |                  |  PHY 2L wrapper   |
+ *   +-------------------+                  +-------------------+
+ *             |                                      |
+ *             v                                      v
+ *            MAC0                                   MAC1
+ *
+ * - 1C4D mode: MAC0 uses up to 4 data lanes across 0..5, forwarding the
+ *   clock across ports when needed.
+ * - 1C2D_DUAL mode: required whenever MAC1 is populated; Port 0 routes to
+ *   PHY 4L / MAC0 and Port 1 routes to PHY 2L / MAC1.
+ */
+
+#define SG2000_PHY_NUM_LANES		6
+#define SG2000_PHY_LANES_PER_PORT	3
+#define SG2000_PHY_PORT1_FIRST_LANE	SG2000_PHY_LANES_PER_PORT
+#define SG2000_PHY_4L_MAX_LANES		4
+#define SG2000_PHY_2L_MAX_LANES		2
+#define SG2000_PHY_PORT0_MASK		GENMASK(SG2000_PHY_LANES_PER_PORT - 1, 0)
+
+/* Default T_HS_SETTLE count in D-PHY escape clock cycles. */
+#define SG2000_PHY_HS_SETTLE_DEFAULT	8
+
+struct sg2000_dphy_wrap_cfg {
+	u32 offset;
+	u32 lane_sel_mask;
+	u32 deskew_mask;
+	u8 first_lane;
+	u8 max_lanes;
+};
+
+static const struct sg2000_dphy_wrap_cfg
+sg2000_dphy_wraps[SG2000_CSI2_NUM_MACS] = {
+	[0] = {
+		.offset = SG2000_PHY_4L_OFFSET,
+		.lane_sel_mask = SG2000_PHY_4L_LANE_SEL_MASK,
+		.deskew_mask = SG2000_PHY_4L_DESKEW_MASK,
+		.first_lane = 0,
+		.max_lanes = SG2000_PHY_4L_MAX_LANES,
+	},
+	[1] = {
+		.offset = SG2000_PHY_2L_OFFSET,
+		.lane_sel_mask = SG2000_PHY_2L_LANE_SEL_MASK,
+		.deskew_mask = SG2000_PHY_2L_DESKEW_MASK,
+		.first_lane = SG2000_PHY_PORT1_FIRST_LANE,
+		.max_lanes = SG2000_PHY_2L_MAX_LANES,
+	},
+};
+
+static bool sg2000_dphy_lane_in_range(const struct sg2000_dphy_wrap_cfg *cfg,
+				      unsigned int lane)
+{
+	return lane >= cfg->first_lane && lane < SG2000_PHY_NUM_LANES;
+}
+
+static u32 sg2000_dphy_lane_mask(const struct v4l2_mbus_config_mipi_csi2 *bus)
+{
+	u32 mask = BIT(bus->clock_lane);
+	unsigned int i;
+
+	for (i = 0; i < bus->num_data_lanes; i++)
+		mask |= BIT(bus->data_lanes[i]);
+
+	return mask;
+}
+
+int sg2000_dphy_lanes_validate(struct device *dev, unsigned int mac_id,
+			       const struct v4l2_mbus_config_mipi_csi2 *bus)
+{
+	const struct sg2000_dphy_wrap_cfg *cfg = &sg2000_dphy_wraps[mac_id];
+	unsigned int num_lanes = bus->num_data_lanes;
+	unsigned int i;
+
+	if ((num_lanes != 1 && num_lanes != 2 && num_lanes != 4) ||
+	    num_lanes > cfg->max_lanes)
+		return dev_err_probe(dev, -EINVAL,
+				     "mac%u invalid data lane count: %u\n",
+				     mac_id, num_lanes);
+
+	if (!sg2000_dphy_lane_in_range(cfg, bus->clock_lane))
+		return dev_err_probe(dev, -EINVAL,
+				     "mac%u invalid clock lane: %u\n",
+				     mac_id, bus->clock_lane);
+
+	for (i = 0; i < num_lanes; i++) {
+		if (!sg2000_dphy_lane_in_range(cfg, bus->data_lanes[i]))
+			return dev_err_probe(dev, -EINVAL,
+					     "mac%u invalid data lane %u: %u\n",
+					     mac_id, i, bus->data_lanes[i]);
+	}
+
+	return 0;
+}
+
+int sg2000_dphy_ports_validate(struct sg2000_csi2_dev *csi_dev)
+{
+	const struct sg2000_csi2_mac *mac0 = &csi_dev->macs[0];
+	const struct sg2000_csi2_mac *mac1 = &csi_dev->macs[1];
+
+	/*
+	 * Any sensor on MAC1 requires 1C2D+1C2D split mode so Port 1 reaches
+	 * the 2L wrapper, even when MAC0 has no sensor attached.
+	 */
+	csi_dev->dphy.split_mode = mac1->has_sensor;
+	if (!mac0->has_sensor || !mac1->has_sensor)
+		return 0;
+
+	if (sg2000_dphy_lane_mask(&mac0->bus) & ~SG2000_PHY_PORT0_MASK)
+		return dev_err_probe(csi_dev->dev, -EINVAL,
+				     "split mode needs mac0 on lanes 0..2\n");
+
+	return 0;
+}
+
+/* Per-MAC digital PHY wrappers */
+
+static void sg2000_dphy_wrap_lanes_config(void __iomem *wrap,
+					  const struct sg2000_dphy_wrap_cfg *cfg,
+					  const struct v4l2_mbus_config_mipi_csi2 *bus)
+{
+	unsigned int base = cfg->first_lane;
+	u32 mask = 0, val = 0;
+	unsigned int i;
+
+	/* The 2L wrapper numbers physical lanes 3..5 locally as 0..2. */
+	for (i = 0; i < bus->num_data_lanes; i++) {
+		mask |= SG2000_PHY_WRAP_D_SEL_MASK(cfg->lane_sel_mask, i);
+		val |= SG2000_PHY_WRAP_D_SEL(i, bus->data_lanes[i] - base);
+	}
+	sg2000_csi2_update(wrap, SG2000_PHY_WRAP_DATA_LANE_SEL, mask, val);
+
+	mask = cfg->lane_sel_mask | SG2000_PHY_WRAP_CK_PNSWAP;
+	val = bus->clock_lane - base;
+	if (bus->lane_polarities[0])
+		val |= SG2000_PHY_WRAP_CK_PNSWAP;
+
+	for (i = 0; i < bus->num_data_lanes; i++) {
+		mask |= SG2000_PHY_WRAP_D_PNSWAP(i);
+		if (bus->lane_polarities[i + 1])
+			val |= SG2000_PHY_WRAP_D_PNSWAP(i);
+	}
+	sg2000_csi2_update(wrap, SG2000_PHY_WRAP_CLK_PNSWAP, mask, val);
+}
+
+static void sg2000_dphy_wrap_enable(void __iomem *wrap,
+				    const struct sg2000_dphy_wrap_cfg *cfg,
+				    const struct v4l2_mbus_config_mipi_csi2 *bus)
+{
+	sg2000_csi2_update(wrap, SG2000_PHY_WRAP_MODE_CTRL,
+			   SG2000_PHY_WRAP_SENSOR_MODE_MASK,
+			   SG2000_PHY_WRAP_SENSOR_MODE_DPHY);
+
+	sg2000_dphy_wrap_lanes_config(wrap, cfg, bus);
+
+	sg2000_csi2_update(wrap, SG2000_PHY_WRAP_HS_SETTLE_CTRL,
+			   SG2000_PHY_WRAP_HS_SETTLE_MASK |
+			   SG2000_PHY_WRAP_AUTO_IGNORE_MASK |
+			   SG2000_PHY_WRAP_AUTO_SYNC_MASK,
+			   SG2000_PHY_WRAP_HS_SETTLE(SG2000_PHY_HS_SETTLE_DEFAULT) |
+			   SG2000_PHY_WRAP_AUTO_IGNORE_DISABLE |
+			   SG2000_PHY_WRAP_AUTO_SYNC_DISABLE);
+
+	sg2000_csi2_update(wrap, SG2000_PHY_WRAP_DESKEW_EN, cfg->deskew_mask,
+			   SG2000_PHY_WRAP_DESKEW_LANES(bus->num_data_lanes));
+}
+
+static void sg2000_dphy_wrap_disable(void __iomem *wrap,
+				     const struct sg2000_dphy_wrap_cfg *cfg)
+{
+	sg2000_csi2_update(wrap, SG2000_PHY_WRAP_DESKEW_EN, cfg->deskew_mask,
+			   SG2000_PHY_WRAP_DESKEW_NONE);
+}
+
+/* Shared analog PHY top */
+
+static void sg2000_dphy_top_power_on(struct sg2000_dphy *dphy)
+{
+	sg2000_csi2_update(dphy->base, SG2000_PHY_TOP_PWR_CTRL,
+			   SG2000_PHY_TOP_PD_IBIAS_MASK |
+			   SG2000_PHY_TOP_PD_RXLP_MASK,
+			   SG2000_PHY_TOP_PD_IBIAS_ON |
+			   SG2000_PHY_TOP_PD_RXLP_ON);
+}
+
+static void sg2000_dphy_top_power_off(struct sg2000_dphy *dphy)
+{
+	sg2000_csi2_update(dphy->base, SG2000_PHY_TOP_PWR_CTRL,
+			   SG2000_PHY_TOP_PD_IBIAS_MASK |
+			   SG2000_PHY_TOP_PD_RXLP_MASK,
+			   SG2000_PHY_TOP_PD_IBIAS_DOWN |
+			   SG2000_PHY_TOP_PD_RXLP_DOWN);
+}
+
+static u32 sg2000_dphy_top_clk_dir(const struct sg2000_dphy *dphy,
+				   const struct v4l2_mbus_config_mipi_csi2 *bus)
+{
+	if (dphy->split_mode)
+		return SG2000_PHY_TOP_CLK_LOCAL;
+
+	if (bus->clock_lane >= SG2000_PHY_PORT1_FIRST_LANE)
+		return SG2000_PHY_TOP_CLK_P1_TO_P0;
+
+	if (sg2000_dphy_lane_mask(bus) & ~SG2000_PHY_PORT0_MASK)
+		return SG2000_PHY_TOP_CLK_P0_TO_P1;
+
+	return SG2000_PHY_TOP_CLK_LOCAL;
+}
+
+static void sg2000_dphy_top_enable(struct sg2000_dphy *dphy,
+				   const struct v4l2_mbus_config_mipi_csi2 *bus)
+{
+	u32 dir = sg2000_dphy_top_clk_dir(dphy, bus);
+	bool first = !dphy->active_clk_mask;
+
+	if (first) {
+		u32 mode;
+
+		if (dphy->split_mode)
+			mode = SG2000_PHY_TOP_MODE_1C2D_DUAL;
+		else
+			mode = SG2000_PHY_TOP_MODE_1C4D;
+
+		sg2000_dphy_top_power_off(dphy);
+		sg2000_csi2_update(dphy->base, SG2000_PHY_TOP_MODE_CTRL,
+				   SG2000_PHY_TOP_MODE_MASK, mode);
+	}
+
+	dphy->active_clk_mask |= BIT(bus->clock_lane);
+	sg2000_csi2_update(dphy->base, SG2000_PHY_TOP_CLK_CTRL,
+			   SG2000_PHY_TOP_CLK_CHANNEL_MASK |
+			   SG2000_PHY_TOP_CLK_DIR_MASK,
+			   SG2000_PHY_TOP_CLK_CHANNEL(dphy->active_clk_mask) |
+			   dir);
+
+	if (first) {
+		sg2000_dphy_top_power_on(dphy);
+		/* Allow the analog PHY and LP receivers to settle. */
+		usleep_range(20, 40);
+	}
+}
+
+static void sg2000_dphy_top_disable(struct sg2000_dphy *dphy,
+				    const struct v4l2_mbus_config_mipi_csi2 *bus)
+{
+	dphy->active_clk_mask &= ~BIT(bus->clock_lane);
+	sg2000_csi2_update(dphy->base, SG2000_PHY_TOP_CLK_CTRL,
+			   SG2000_PHY_TOP_CLK_CHANNEL_MASK,
+			   SG2000_PHY_TOP_CLK_CHANNEL(dphy->active_clk_mask));
+
+	if (!dphy->active_clk_mask)
+		sg2000_dphy_top_power_off(dphy);
+}
+
+/* Stream control */
+
+void sg2000_dphy_enable(struct sg2000_dphy *dphy, unsigned int mac_id,
+			const struct v4l2_mbus_config_mipi_csi2 *bus)
+{
+	const struct sg2000_dphy_wrap_cfg *cfg = &sg2000_dphy_wraps[mac_id];
+	void __iomem *wrap = dphy->base + cfg->offset;
+
+	guard(mutex)(&dphy->lock);
+
+	sg2000_dphy_wrap_disable(wrap, cfg);
+	sg2000_dphy_top_enable(dphy, bus);
+	sg2000_dphy_wrap_enable(wrap, cfg, bus);
+}
+
+void sg2000_dphy_disable(struct sg2000_dphy *dphy, unsigned int mac_id,
+			 const struct v4l2_mbus_config_mipi_csi2 *bus)
+{
+	const struct sg2000_dphy_wrap_cfg *cfg = &sg2000_dphy_wraps[mac_id];
+	void __iomem *wrap = dphy->base + cfg->offset;
+
+	guard(mutex)(&dphy->lock);
+
+	sg2000_dphy_wrap_disable(wrap, cfg);
+	sg2000_dphy_top_disable(dphy, bus);
+}

-- 
2.55.0

