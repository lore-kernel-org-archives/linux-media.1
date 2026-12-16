Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417607;
	b=LK4QYJ8NI9kF95bsLjMuVTzI4ezDKgk03/6LHMRDrI7kj2VxjeL9T8QE0jTrv612JV9/
	 s/3gvZWea/tgARddRW53JZTS9bbg9qRytCHRD0xNgWWl9Mnkvz4SakXVktZoc7utIHKhE
	 E/l5v+fViE8tlcJR9EERYjOXQCikqBbaFPzNo4JKrJRNJHkELpYsVjTDVnN4/P3BTlYPa
	 QlIkNl923z6j2fDcuHQjheC2rVY+IR9AKK+qbFK/SSTVzgLeJKBnbfvvfKqEnR1NvKhuS
	 D14xwMKmBagj59olROEjn2ailzcEXXHHP/zc95GhVUtX1RfjBPbgOtBw1/XFFO9BiaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417607;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MTK;
	bh=gh6/Pnhb7faCUZq6Vn8AYzBh/egA08J8ZHKI9HIP2LU=;
	b=aNKxhHR/VA/aERaT3XfZs6iOWsfc30D/5JjGyic9JNXXWvOKErq9IhCAt/4ko030RmO5
	 lCZi/G2QUUluHZVYdijED7NpOgtTMQn6FecdLm6Y3+huIJvYACfx7avlFNY6RL0TbxZRY
	 gLTVrgPEfKVkKK/99G0ZNG9taswe3okuGSsTqRGO2Ui1cRpbITXbtU5Bhd+JMquQC6Q5n
	 dlh2ZchlwKWIbapH4deUTmQUNNSq0mlTLl9KBLWSkLy6xCxdpIDBdbuAMZdTTrXiUtdrG
	 mivSxM8HYSMmlipzahrg71b5iyjAqQXs1jAneLqIUn4DgF0ONJmHJfqUzENxiLvvo9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=PtvJgB87;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2966B606A68A;
	Wed, 16 Dec 2026 10:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2966B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=PtvJgB87
X-UUID: 076325faf93d11f1b9cf3d4034dccee2-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=gh6/Pnhb7faCUZq6Vn8AYzBh/egA08J8ZHKI9HIP2LU=;
	b=PtvJgB87k8P+YMv7TPaeNC/3YcWpKPUG04tzimBVWq+/6Iqrl9pWyubvAB1+dUBeUW/LBhmbbsDExG314k149o4S5ZWqMI8fUhgIcZVE7mxTIUNWqyqQU6NiQp42WkWuPDLbxOVqF4FqS9E5xkzhF2/A2dEX+736SJfyLxdP2Qc=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:0f228ee6-7984-41cc-83f7-7f952757cb1e,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:c008dfcc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:1,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 076325faf93d11f1b9cf3d4034dccee2-20261216
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw01.mediatek.com
	(envelope-from <justin.yeh@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 121516593; Wed, 16 Dec 2026 18:39:53 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 18:39:52 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 18:39:52 +0800
From: Justin Yeh <justin.yeh@mediatek.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <Project_Global_Chrome_Upstream_Group@mediatek.com>,
	<linux-media@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Justin Yeh <justin.yeh@mediatek.com>
Subject: [PATCH v8 2/5] media: platform: mediatek: Add MT8188 AIE face detection driver
Date: Wed, 16 Dec 2026 18:39:05 +0800
Message-ID: <20261216103924.1202381-3-justin.yeh@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261216103924.1202381-1-justin.yeh@mediatek.com>
References: <20261216103924.1202381-1-justin.yeh@mediatek.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="y"
Content-Transfer-Encoding: 8bit
X-MTK: N

Add the MediaTek AI Engine (AIE) V4L2 memory-to-memory driver for the
MT8188 SoC, initially supporting face detection.

The AIE hardware accelerator provides face detection, facial landmark
detection and face attribute analysis. Start with face detection so that
the driver can be reviewed one operation mode at a time; the remaining
modes are added by follow-up patches.

The driver is a memory-to-memory device that consumes a raw image on the
output queue and produces a V4L2_META_FMT_MTFD_RESULT metadata buffer on
the capture queue. Because it is a mem2mem driver that uses the request
API, the per-frame parameters are carried by request controls
(V4L2_CID_MTK_AIE_INIT and V4L2_CID_MTK_AIE_PARAM) rather than by the
buffer.

Face detection is pyramid based: the image is rescaled into up to three
levels so that faces of different sizes can be found. The result reports
the detected faces per level.

The hardware is configured through three tables in memory: YUV2RGB, RS
and FD. Each is described by a structure, so a field is set by name
rather than by masking it into a 32-bit word.

Userspace input is validated before it reaches the hardware: the frame
size is limited to what the 11-bit hardware fields can hold, the crop and
the pyramid level are checked against the allocated buffers, and a stream
that fails to start returns its buffers instead of leaving the queue
dangling.

The interrupt is requested after the register window, clocks and the
completion workqueue exist, so an early interrupt cannot dereference a
half-initialised device. Teardown drains the workqueue and unregisters
the media device before releasing the resources.

Signed-off-by: Justin Yeh <justin.yeh@mediatek.com>

---
 MAINTAINERS                                   |   42 +-
 arch/arm64/boot/dts/mediatek/mt8188.dtsi      |   13 +
 drivers/media/platform/mediatek/Kconfig       |    1 +
 drivers/media/platform/mediatek/Makefile      |    1 +
 drivers/media/platform/mediatek/aie/Kconfig   |   20 +
 drivers/media/platform/mediatek/aie/Makefile  |    5 +
 drivers/media/platform/mediatek/aie/mtk_aie.h |  794 ++++++
 .../media/platform/mediatek/aie/mtk_aie_drv.c | 2479 +++++++++++++++++
 .../platform/mediatek/aie/mtk_aie_v4l2.c      | 1663 +++++++++++
 include/uapi/linux/mtk_aie_v4l2_controls.h    |  305 ++
 include/uapi/linux/v4l2-controls.h            |    6 +
 include/uapi/linux/videodev2.h                |    3 +
 12 files changed, 5302 insertions(+), 30 deletions(-)
 create mode 100644 drivers/media/platform/mediatek/aie/Kconfig
 create mode 100644 drivers/media/platform/mediatek/aie/Makefile
 create mode 100644 drivers/media/platform/mediatek/aie/mtk_aie.h
 create mode 100644 drivers/media/platform/mediatek/aie/mtk_aie_drv.c
 create mode 100644 drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
 create mode 100644 include/uapi/linux/mtk_aie_v4l2_controls.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 3166920e959c..8d16bcbe207f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -188,16 +188,6 @@ W:	http://www.adaptec.com/
 F:	Documentation/scsi/aacraid.rst
 F:	drivers/scsi/aacraid/
 
-AAEON SRG-IMX8P CONTROLLER MFD DRIVER
-M:	Thomas Perrot <thomas.perrot@bootlin.com>
-R:	Jérémie Dautheribes <jeremie.dautheribes@bootlin.com>
-S:	Maintained
-F:	Documentation/devicetree/bindings/mfd/aaeon,srg-imx8p-mcu.yaml
-F:	drivers/gpio/gpio-aaeon-mcu.c
-F:	drivers/mfd/aaeon-mcu.c
-F:	drivers/watchdog/aaeon_mcu_wdt.c
-F:	include/linux/mfd/aaeon-mcu.h
-
 AAEON UPBOARD FPGA MFD DRIVER
 M:	Thomas Richard <thomas.richard@bootlin.com>
 S:	Maintained
@@ -7035,7 +7025,6 @@ R:	Muchun Song <muchun.song@linux.dev>
 R:	Harry Yoo <harry@kernel.org>
 L:	cgroups@vger.kernel.org
 L:	linux-mm@kvack.org
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
 S:	Maintained
 F:	Documentation/admin-guide/cgroup-v1/memory.rst
 F:	include/linux/memcontrol.h
@@ -8646,14 +8635,9 @@ F:	Documentation/devicetree/bindings/display/msm/gpu.yaml
 F:	Documentation/devicetree/bindings/display/msm/qcom,adreno-rgmu.yaml
 F:	Documentation/devicetree/bindings/opp/opp-v2-qcom-adreno.yaml
 F:	drivers/gpu/drm/msm/adreno/
-F:	drivers/gpu/drm/msm/msm_fence.*
-F:	drivers/gpu/drm/msm/msm_gem*
-F:	drivers/gpu/drm/msm/msm_gpu*
-F:	drivers/gpu/drm/msm/msm_perfcntr.*
-F:	drivers/gpu/drm/msm/msm_ringbuffer.*
+F:	drivers/gpu/drm/msm/msm_gpu.*
+F:	drivers/gpu/drm/msm/msm_gpu_devfreq.*
 F:	drivers/gpu/drm/msm/msm_ringbuffer.*
-F:	drivers/gpu/drm/msm/msm_submitqueue.*
-F:	drivers/gpu/drm/msm/msm_syncobj.*
 F:	drivers/gpu/drm/msm/registers/adreno/
 F:	include/uapi/drm/msm_drm.h
 
@@ -17450,6 +17434,15 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/i2c/mediatek,mt7621-i2c.yaml
 F:	drivers/i2c/busses/i2c-mt7621.c
 
+MEDIATEK MT8188 AIE DRIVER
+M:	Justin Yeh <justin.yeh@mediatek.com>
+L:	linux-media@vger.kernel.org
+L:	linux-mediatek@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/media/mediatek,mt8188-aie.yaml
+F:	drivers/media/platform/mediatek/aie/
+F:	include/uapi/linux/mtk_aie_v4l2_controls.h
+
 MEDIATEK MTMIPS CLOCK DRIVER
 M:	Sergio Paracuellos <sergio.paracuellos@gmail.com>
 S:	Maintained
@@ -20811,7 +20804,6 @@ S:	Supported
 F:	include/linux/objpool.h
 F:	lib/objpool.c
 F:	lib/test_objpool.c
-F:	lib/tests/objpool_kunit.c
 
 OBJTOOL
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
@@ -21390,7 +21382,6 @@ F:	include/linux/oa_tc6.h
 OPEN FIRMWARE AND FLATTENED DEVICE TREE
 M:	Rob Herring <robh@kernel.org>
 M:	Saravana Kannan <saravanak@kernel.org>
-R:	Marek Szyprowski <m.szyprowski@samsung.com>
 L:	devicetree@vger.kernel.org
 S:	Maintained
 Q:	http://patchwork.kernel.org/project/devicetree/list/
@@ -24536,14 +24527,6 @@ F:	include/linux/rhashtable.h
 F:	lib/rhashtable.c
 F:	lib/test_rhashtable.c
 
-RICHTEK RTQ2886B HARDWARE MONITOR DRIVER
-M:	ChiYuan Huang <cy_huang@richtek.com>
-L:	linux-hwmon@vger.kernel.org
-S:	Maintained
-F:	Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml
-F:	Documentation/hwmon/rtq2886b.rst
-F:	drivers/hwmon/pmbus/rtq2886b.c
-
 RICOH R5C592 MEMORYSTICK DRIVER
 M:	Maxim Levitsky <maximlevitsky@gmail.com>
 S:	Maintained
@@ -25413,7 +25396,7 @@ F:	drivers/clk/samsung/clk-exynos2200.c
 F:	include/dt-bindings/clock/samsung,exynos2200-cmu.h
 
 SAMSUNG EXYNOS850 SoC SUPPORT
-M:	Sam Protsenko <joe.skb7@gmail.com>
+M:	Sam Protsenko <semen.protsenko@linaro.org>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained
@@ -26033,7 +26016,6 @@ L:	linux-serial@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/serial/serial.yaml
 F:	drivers/tty/serdev/
-F:	include/linux/device-id/serdev.h
 F:	include/linux/serdev.h
 F:	rust/helpers/serdev.c
 F:	rust/kernel/serdev.rs
diff --git a/arch/arm64/boot/dts/mediatek/mt8188.dtsi b/arch/arm64/boot/dts/mediatek/mt8188.dtsi
index d7ab1ab56286..69b45f5d0900 100644
--- a/arch/arm64/boot/dts/mediatek/mt8188.dtsi
+++ b/arch/arm64/boot/dts/mediatek/mt8188.dtsi
@@ -2697,6 +2697,19 @@ imgsys_wpe1: clock-controller@15220000 {
 			#reset-cells = <1>;
 		};
 
+		aie@15310000 {
+			compatible = "mediatek,mt8188-aie";
+			reg = <0 0x15310000 0 0x1000>;
+			interrupts = <GIC_SPI 787 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&imgsys CLK_IMGSYS_MAIN_IPE>,
+				 <&ipesys CLK_IPE_FDVT>,
+				 <&ipesys CLK_IPE_SMI_LARB12>,
+				 <&ipesys CLK_IPESYS_TOP>;
+			clock-names = "img-ipe", "ipe-fdvt",
+				      "ipe-smi-larb12", "ipe-top";
+			power-domains = <&spm MT8188_POWER_DOMAIN_IPE>;
+		};
+
 		ipesys: clock-controller@15330000 {
 			compatible = "mediatek,mt8188-ipesys";
 			reg = <0 0x15330000 0 0x1000>;
diff --git a/drivers/media/platform/mediatek/Kconfig b/drivers/media/platform/mediatek/Kconfig
index 84104e2cd024..987c754a76b7 100644
--- a/drivers/media/platform/mediatek/Kconfig
+++ b/drivers/media/platform/mediatek/Kconfig
@@ -7,3 +7,4 @@ source "drivers/media/platform/mediatek/mdp/Kconfig"
 source "drivers/media/platform/mediatek/vcodec/Kconfig"
 source "drivers/media/platform/mediatek/vpu/Kconfig"
 source "drivers/media/platform/mediatek/mdp3/Kconfig"
+source "drivers/media/platform/mediatek/aie/Kconfig"
diff --git a/drivers/media/platform/mediatek/Makefile b/drivers/media/platform/mediatek/Makefile
index 38e6ba917fe5..fc4fc500d691 100644
--- a/drivers/media/platform/mediatek/Makefile
+++ b/drivers/media/platform/mediatek/Makefile
@@ -4,3 +4,4 @@ obj-y += mdp/
 obj-y += vcodec/
 obj-y += vpu/
 obj-y += mdp3/
+obj-$(CONFIG_VIDEO_MTK_AIE) += aie/
diff --git a/drivers/media/platform/mediatek/aie/Kconfig b/drivers/media/platform/mediatek/aie/Kconfig
new file mode 100644
index 000000000000..ffe751019722
--- /dev/null
+++ b/drivers/media/platform/mediatek/aie/Kconfig
@@ -0,0 +1,20 @@
+config VIDEO_MTK_AIE
+	tristate "MediaTek AI Engine (AIE) driver"
+	depends on VIDEO_DEV
+	depends on OF
+	select V4L2_MEM2MEM_DEV
+	select VIDEOBUF2_DMA_CONTIG
+	select MEDIA_CONTROLLER
+	help
+	  Enable support for the MediaTek AI Engine (AIE) hardware
+	  accelerator for face detection and analysis.
+
+	  The AIE driver is a V4L2 memory-to-memory device driver that
+	  provides hardware-accelerated face detection, facial landmark
+	  detection, and attribute analysis (age, gender, ethnicity)
+	  functions. It can detect multiple faces of various sizes in
+	  raw image data.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called mtk-aie.
+
diff --git a/drivers/media/platform/mediatek/aie/Makefile b/drivers/media/platform/mediatek/aie/Makefile
new file mode 100644
index 000000000000..75d346682459
--- /dev/null
+++ b/drivers/media/platform/mediatek/aie/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0
+
+mtk-aie-y := mtk_aie_v4l2.o mtk_aie_drv.o
+
+obj-$(CONFIG_VIDEO_MTK_AIE) += mtk-aie.o
diff --git a/drivers/media/platform/mediatek/aie/mtk_aie.h b/drivers/media/platform/mediatek/aie/mtk_aie.h
new file mode 100644
index 000000000000..7fd403208d57
--- /dev/null
+++ b/drivers/media/platform/mediatek/aie/mtk_aie.h
@@ -0,0 +1,794 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (c) 2018 MediaTek Inc.
+ */
+
+#ifndef __MTK_AIE_H__
+#define __MTK_AIE_H__
+
+#include <linux/completion.h>
+#include <linux/io.h>
+#include <linux/platform_device.h>
+#include <linux/types.h>
+#include <linux/videodev2.h>
+#include <media/v4l2-ctrls.h>
+#include <media/v4l2-device.h>
+#include <media/videobuf2-v4l2.h>
+
+/* AIE 3.X specific features */
+
+/* AIE 3.X DVFS and clock management */
+#define MTK_AIE_OPP_SET 1
+#define MTK_AIE_CLK_LEVEL_CNT 4
+
+#define FD_VERSION 1946050
+#define ATTR_VERSION 1929401
+
+/* The resizer step is a 15-bit fraction, so the ratio is shifted by this. */
+#define SRZ_STEP_FRAC_BITS 15
+
+#define Y2R_SRC_DST_FORMAT 0
+#define Y2R_IN_W_H 1
+#define Y2R_OUT_W_H 2
+#define Y2R_RA0_RA1_EN 3
+#define Y2R_IN_X_Y_SIZE0 4
+#define Y2R_IN_STRIDE0_BUS_SIZE0 5
+#define Y2R_IN_X_Y_SIZE1 6
+#define Y2R_IN_STRIDE1_BUS_SIZE1 7
+#define Y2R_OUT_X_Y_SIZE0 8
+#define Y2R_OUT_STRIDE0_BUS_SIZE0 9
+#define Y2R_OUT_X_Y_SIZE1 10
+#define Y2R_OUT_STRIDE1_BUS_SIZE1 11
+#define Y2R_OUT_X_Y_SIZE2 12
+#define Y2R_OUT_STRIDE2_BUS_SIZE2 13
+#define Y2R_IN_0 14
+#define Y2R_IN_1 15
+#define Y2R_OUT_0 16
+#define Y2R_OUT_1 17
+#define Y2R_OUT_2 18
+#define Y2R_RS_SEL_SRZ_EN 19
+#define Y2R_X_Y_MAG 20
+#define Y2R_SRZ_HORI_STEP 22
+#define Y2R_SRZ_VERT_STEP 23
+#define Y2R_PADDING_EN_UP_DOWN 26
+#define Y2R_PADDING_RIGHT_LEFT 27
+#define Y2R_CO2_FMT_MODE_EN 28 /* AIE3.0 new */
+#define Y2R_CO2_CROP_X 29 /* AIE3.0 new */
+#define Y2R_CO2_CROP_Y 30 /* AIE3.0 new */
+#define Y2R_CON_IN_BA_MSB 31
+#define Y2R_CON_OUT_BA_MSB 32
+
+#define RS_IN_0 22
+#define RS_IN_1 23
+#define RS_IN_2 24
+#define RS_OUT_0 25
+#define RS_OUT_1 26
+#define RS_OUT_2 27
+#define RS_X_Y_MAG 1
+#define RS_SRZ_HORI_STEP 3
+#define RS_SRZ_VERT_STEP 4
+#define RS_INPUT_W_H 7
+#define RS_OUTPUT_W_H 8
+#define RS_IN_X_Y_SIZE0 10
+#define RS_IN_STRIDE0 11
+#define RS_IN_X_Y_SIZE1 12
+#define RS_IN_STRIDE1 13
+#define RS_IN_X_Y_SIZE2 14
+#define RS_IN_STRIDE2 15
+#define RS_OUT_X_Y_SIZE0 16
+#define RS_OUT_STRIDE0 17
+#define RS_OUT_X_Y_SIZE1 18
+#define RS_OUT_STRIDE1 19
+#define RS_OUT_X_Y_SIZE2 20
+#define RS_OUT_STRIDE2 21
+/* AIE 3.X RS configuration for MSB addresses */
+#define RS_CON_IN_BA_MSB 28
+#define RS_CON_OUT_BA_MSB 29
+
+#define FD_INPUT_ROTATE 1
+#define FD_CONV_WIDTH_MOD6 2
+#define FD_CONV_IMG_W_H 4
+
+#define FD_IN_IMG_W_H 5
+#define FD_OUT_IMG_W_H 6
+
+#define FD_IN_X_Y_SIZE0 9
+#define FD_IN_X_Y_SIZE1 11
+#define FD_IN_X_Y_SIZE2 13
+#define FD_IN_X_Y_SIZE3 15
+
+#define FD_IN_STRIDE0_BUS_SIZE0 10
+#define FD_IN_STRIDE1_BUS_SIZE1 12
+#define FD_IN_STRIDE2_BUS_SIZE2 14
+#define FD_IN_STRIDE3_BUS_SIZE3 16
+
+#define FD_OUT_X_Y_SIZE0 17
+#define FD_OUT_X_Y_SIZE1 19
+#define FD_OUT_X_Y_SIZE2 21
+#define FD_OUT_X_Y_SIZE3 23
+
+#define FD_OUT_STRIDE0_BUS_SIZE0 18
+#define FD_OUT_STRIDE1_BUS_SIZE1 20
+#define FD_OUT_STRIDE2_BUS_SIZE2 22
+#define FD_OUT_STRIDE3_BUS_SIZE3 24
+
+#define FD_IN_0 27
+#define FD_IN_1 28
+#define FD_IN_2 29
+#define FD_IN_3 30
+
+#define FD_OUT_0 31
+#define FD_OUT_1 32
+#define FD_OUT_2 33
+#define FD_OUT_3 34
+
+#define FD_KERNEL_0 35
+#define FD_KERNEL_1 36
+
+#define FD_RPN_SET 37
+#define FD_IMAGE_COORD 38
+#define FD_IMAGE_COORD_XY_OFST 39 /* AIE3.0 new */
+#define FD_BIAS_ACCU 47 /* AIE3.0 new */
+#define FD_SRZ_FDRZ_RS 48 /* AIE3.0 new */
+#define FD_SRZ_HORI_STEP 49 /* AIE3.0 new */
+#define FD_SRZ_VERT_STEP 50 /* AIE3.0 new */
+#define FD_SRZ_HORI_SUB_INT_OFST 51 /* AIE3.0 new */
+#define FD_SRZ_VERT_SUB_INT_OFST 52 /* AIE3.0 new */
+/* AIE 3.X FD configuration for MSB addresses */
+#define FD_CON_IN_BA_MSB 53
+#define FD_CON_OUT_BA_MSB 54
+#define FD_CON_KERNEL_BA_MSB 55
+
+#define SRZ_BIT (BIT_MASK(16) | BIT_MASK(12) | BIT_MASK(8) | BIT_MASK(0))
+
+#define FD_LOOP_NUM 87
+#define RPN0_LOOP_NUM 86
+#define RPN1_LOOP_NUM 57
+#define RPN2_LOOP_NUM 28
+
+#define PYM0_START_LOOP 58
+#define PYM1_START_LOOP 29
+#define PYM2_START_LOOP 0
+
+#define INPUT_WDMA_WRA_NUM 4
+#define OUTPUT_WDMA_WRA_NUM 4
+#define KERNEL_RDMA_RA_NUM 2
+
+#define PYM_NUM 3
+#define COLOR_NUM 3
+
+/* AIE 2.0 3.X register offset */
+#define AIE_START_REG 0x000
+#define AIE_ENABLE_REG 0x004
+#define AIE_LOOP_REG 0x008
+#define AIE_YUV2RGB_CON_BASE_ADR_REG 0x00c
+#define AIE_RS_CON_BASE_ADR_REG 0x010
+#define AIE_FD_CON_BASE_ADR_REG 0x014
+#define AIE_INT_EN_REG 0x018
+#define AIE_INT_REG 0x01c
+#define AIE_RESULT_0_REG 0x08c
+#define AIE_RESULT_1_REG 0x090
+#define AIE_DMA_CTL_REG 0x094
+
+/* AIE 3.0 register offset */
+#define AIE_YUV2RGB_CON_BASE_ADR_MSB 0x14C
+#define AIE_RS_CON_BASE_ADR_MSB 0x150
+#define AIE_FD_CON_BASE_ADR_MSB 0x154
+
+#define MTK_FD_OUTPUT_MIN_WIDTH 16U
+#define MTK_FD_OUTPUT_MIN_HEIGHT 16U
+/*
+ * The image and pyramid size fields in the configuration tables are 11 bits
+ * wide, so the driver cannot describe anything larger.
+ */
+#define MTK_FD_OUTPUT_MAX_WIDTH 2047U
+#define MTK_FD_OUTPUT_MAX_HEIGHT 2047U
+
+#define MTK_FD_HW_TIMEOUT_IN_MSEC 2000
+#define MAX_FACE_NUM 1024
+#define RLT_NUM 48
+#define GENDER_OUT 32
+
+#define RACE_RST_X_NUM 4
+#define RACE_RST_Y_NUM 64
+#define GENDER_RST_X_NUM 2
+#define GENDER_RST_Y_NUM 64
+#define MRACE_RST_NUM 4
+#define MGENDER_RST_NUM 2
+#define MAGE_RST_NUM 2
+#define MINDIAN_RST_NUM 2
+
+#define RESULT_SIZE (RLT_NUM * MAX_FACE_NUM)
+
+#include <linux/mtk_aie_v4l2_controls.h>
+
+struct aie_static_info_element {
+	unsigned int fd_wdma_size[OUTPUT_WDMA_WRA_NUM];
+	unsigned int out_xsize_plus_1;
+	unsigned int out_height;
+	unsigned int out_ysize_plus_1_stride2;
+	unsigned int out_stride;
+	unsigned int out_stride_stride2;
+	unsigned int out_width;
+	unsigned int img_width;
+	unsigned int img_height;
+	unsigned int stride2_out_width;
+	unsigned int stride2_out_height;
+	unsigned int out_xsize_plus_1_stride2;
+	unsigned int input_xsize_plus_1;
+};
+
+enum aie_state { STATE_NA = 0x0, STATE_INIT = 0x1, STATE_OPEN = 0x2 };
+
+/* AIE 3.1 operation modes, shared with user space */
+enum aie_mode {
+	FDMODE = V4L2_MTK_AIE_MODE_FD,
+};
+
+enum aie_format {
+	FMT_NA = 0,
+	FMT_YUV_2P = 1,
+	FMT_YVU_2P = 2,
+	FMT_YUYV = 3,
+	FMT_YVYU = 4,
+	FMT_UYVY = 5,
+	FMT_VYUY = 6,
+	FMT_MONO = 7,
+	/* AIE 3.X additional formats */
+	FMT_YUV420_2P = 8,
+	FMT_YUV420_1P = 9
+};
+
+/* One request, as seen by the driver: control values plus the image buffers. */
+struct aie_enq_info {
+	u32 sel_mode;
+	u32 src_img_fmt;
+	u32 src_img_width;
+	u32 src_img_height;
+	u32 src_img_stride;
+	u32 pyramid_base_width;
+	u32 pyramid_base_height;
+	u32 number_of_pyramid;
+	u32 rotate_degree;
+	int en_roi;
+	struct v4l2_mtk_aie_roi src_roi;
+	int en_padding;
+	struct v4l2_mtk_aie_padding src_padding;
+	u32 freq_level;
+	u32 src_img_addr;
+	u32 src_img_addr_uv;
+};
+
+/*
+ * Layout of the RS configuration table. Field positions are given as the bit
+ * offset inside the 32-bit word. The two words past the described ones carry
+ * the MSB of the base addresses and are kept unnamed.
+ */
+/*
+ * Layout of the YUV2RGB configuration table. Field positions are given as
+ * the bit offset inside the 32-bit word.
+ */
+/*
+ * Layout of the FD configuration table, one block of 56 words per loop. Fields
+ * the driver does not program are kept as unnamed members so the words stay
+ * aligned.
+ */
+struct aie_fd_config {
+	/* word 0 */
+	u32 reserved_00;
+	/* word 1 */
+	u32:12;
+	u32 input_rotate:2;
+	u32:18;
+	/* word 2 */
+	u32:20;
+	u32 conv_width_mod6:3;
+	u32:9;
+	/* word 3 */
+	u32 reserved_03;
+	/* word 4: aie_cmb_u16(conv_height, conv_width) */
+	u32 conv_img_ht:16;
+	u32 conv_img_wd:16;
+	/* word 5: aie_cmb_u16(input_height, img_width) */
+	u32 input_img_ht:16;
+	u32 input_img_wd:16;
+	/* word 6: aie_cmb_u16(out_height, out_width) */
+	u32 output_img_ht:16;
+	u32 output_img_wd:16;
+	/* word 7 */
+	u32 reserved_07;
+	/* word 8: bus enables, one bit every four */
+	u32 ra_0_en:1;
+	u32:3;
+	u32 ra_1_en:1;
+	u32:3;
+	u32 rb_0_en:1;
+	u32:3;
+	u32 rb_1_en:1;
+	u32:3;
+	u32 wra_0_en:1;
+	u32:3;
+	u32 wra_1_en:1;
+	u32:3;
+	u32 wrb_0_en:1;
+	u32:3;
+	u32 wrb_1_en:1;
+	u32:3;
+	/* words 9..16: four inputs, size and stride interleaved */
+	struct {
+		struct {
+			u32 xsize:16;
+			u32 ysize:16;
+		} size;
+		struct {
+			u32 bus_size:4;
+			u32:12;
+			u32 stride:16;
+		} stride;
+	} in[4];
+	/* words 17..24: four outputs, size and stride interleaved */
+	struct {
+		struct {
+			u32 xsize:16;
+			u32 ysize:16;
+		} size;
+		struct {
+			u32 bus_size:4;
+			u32:12;
+			u32 stride:16;
+		} stride;
+	} out[4];
+	/* words 25, 26 */
+	u32 reserved_25[2];
+	/* words 27..30: input frame buffers */
+	u32 in_fm_base_adr[4];
+	/* words 31..34: output frame buffers */
+	u32 out_fm_base_adr[4];
+	/* words 35, 36: kernel base addresses */
+	u32 kernel_base_adr[2];
+	/* word 37: rpn_anchor_thrd sits in the upper half */
+	u32:16;
+	u32 rpn_anchor_thrd:16;
+	/* word 38: image_coord_scale occupies bits 4..18 */
+	u32:4;
+	u32 image_coord_scale:15;
+	u32:13;
+	/* word 39 */
+	u32 image_coord_x_ofst:16;
+	u32 image_coord_y_ofst:16;
+	/* words 40..47 */
+	u32 reserved_40[8];
+	/* word 48: resizer control */
+	u32 rs_sel:1;
+	u32:3;
+	u32 fdrz_scaling_coeff:3;
+	u32:1;
+	u32 srz_hori_en:1;
+	u32:3;
+	u32 srz_vert_en:1;
+	u32:3;
+	u32 srz_output_wait_en:1;
+	u32:3;
+	u32 srz_vert_first:1;
+	u32:11;
+	/* word 49 */
+	u32 srz_hori_step;
+	/* word 50 */
+	u32 srz_vert_step;
+	/* words 51, 52 */
+	u32 srz_hori_sub_int_ofst;
+	u32 srz_vert_sub_int_ofst;
+	/* words 53..55: base address MSBs */
+	u32 con_in_ba_msb;
+	u32 con_out_ba_msb;
+	u32 con_kernel_ba_msb;
+};
+
+struct aie_yuv2rgb_config {
+	/* word 0: source/destination pixel format */
+	u32 src_format:3;
+	u32:3;
+	u32 dst_format:3;
+	u32:23;
+	/* word 1: input image size */
+	u32 input_img_ht:11;
+	u32:5;
+	u32 input_img_wd:11;
+	u32:5;
+	/* word 2: output image size */
+	u32 output_img_ht:11;
+	u32:5;
+	u32 output_img_wd:11;
+	u32:5;
+	/* word 3: output bus enables */
+	u32 ra_0_en:1;
+	u32:3;
+	u32 ra_1_en:1;
+	u32:3;
+	u32 rb_0_en:1;
+	u32:3;
+	u32 rb_1_en:1;
+	u32:3;
+	u32 wra_0_en:1;
+	u32:3;
+	u32 wra_1_en:1;
+	u32:3;
+	u32 wrb_0_en:1;
+	u32:3;
+	u32 wrb_1_en:1;
+	u32:3;
+	/* word 4: input 0 size */
+	u32 in0_xsize:16;
+	u32 in0_ysize:16;
+	/* word 5: input 0 bus size and stride */
+	u32 in0_bus_size:4;
+	u32:12;
+	u32 in0_stride:16;
+	/* word 6: input 1 size */
+	u32 in1_xsize:16;
+	u32 in1_ysize:16;
+	/* word 7: input 1 bus size and stride */
+	u32 in1_bus_size:4;
+	u32:12;
+	u32 in1_stride:16;
+	/* word 8: output 0 size */
+	u32 out0_xsize:16;
+	u32 out0_ysize:16;
+	/* word 9: output 0 bus size and stride */
+	u32 out0_bus_size:4;
+	u32:12;
+	u32 out0_stride:16;
+	/* word 10: output 1 size */
+	u32 out1_xsize:16;
+	u32 out1_ysize:16;
+	/* word 11: output 1 bus size and stride */
+	u32 out1_bus_size:4;
+	u32:12;
+	u32 out1_stride:16;
+	/* word 12: output 2 size */
+	u32 out2_xsize:16;
+	u32 out2_ysize:16;
+	/* word 13: output 2 bus size and stride */
+	u32 out2_bus_size:4;
+	u32:12;
+	u32 out2_stride:16;
+	/* word 14..15: input frame buffer addresses */
+	u32 in_fm_base_adr[2];
+	/* word 16..18: output frame buffer addresses */
+	u32 out_fm_base_adr[3];
+	/* word 19: resizer control */
+	u32 rs_sel:1;
+	u32:3;
+	u32 fdrz_scaling_coeff:3;
+	u32:1;
+	u32 srz_hori_en:1;
+	u32:3;
+	u32 srz_vert_en:1;
+	u32:3;
+	u32 srz_output_wait_en:1;
+	u32:3;
+	u32 srz_vert_first:1;
+	u32:11;
+	/* word 20: scaling ratio */
+	u32 fdrz_x_mag:14;
+	u32:2;
+	u32 fdrz_y_mag:14;
+	u32:2;
+	/* word 21: scaling offset */
+	u32 fdrz_xoffset:9;
+	u32:7;
+	u32 fdrz_yoffset:9;
+	u32:7;
+	/* word 22: horizontal step */
+	u32 srz_hori_step:32;
+	/* word 23: vertical step */
+	u32 srz_vert_step:32;
+	/* word 24: horizontal offset */
+	u32 srz_hori_sub_ofst:15;
+	u32:1;
+	u32 srz_hori_int_ofst:16;
+	/* word 25: vertical offset */
+	u32 srz_vert_sub_ofst:15;
+	u32:1;
+	u32 srz_vert_int_ofst:16;
+	/* word 26: padding enable, up and down */
+	u32 padding_en:1;
+	u32:3;
+	u32 padding_up:9;
+	u32:3;
+	u32 padding_down:9;
+	u32:7;
+	/* word 27: padding left and right */
+	u32 padding_right:9;
+	u32:7;
+	u32 padding_left:9;
+	u32:7;
+	/* word 28: colour conversion control */
+	u32 c02_en:1;
+	u32:3;
+	u32 c02_interp_mode:5;
+	u32:3;
+	u32 c02_fmt:7;
+	u32:1;
+	u32 c02_tpipe_edge:12;
+	/* word 29: colour conversion crop, horizontal */
+	u32 c02_crop_xstart:16;
+	u32 c02_crop_xend:16;
+	/* word 30: colour conversion crop, vertical */
+	u32 c02_crop_ystart:16;
+	u32 c02_crop_yend:16;
+	/* words 31..33 */
+	u32 reserved[3];
+};
+
+struct aie_rs_config {
+	/* word 0 */
+	u32 srz_vert_first:1;
+	u32 srz_output_wait_en:1;
+	u32 srz_vert_en:1;
+	u32 srz_hori_en:1;
+	u32 fdrz_scaling_coeff:2;
+	u32 rs_sel:1;
+	u32:25;
+	/* word 1 */
+	u32 fdrz_x_mag:14;
+	u32:2;
+	u32 fdrz_y_mag:14;
+	u32:2;
+	/* word 2 */
+	u32 fdrz_xoffset:9;
+	u32:7;
+	u32 fdrz_yoffset:9;
+	u32:7;
+	/* word 3 */
+	u32 srz_hori_step;
+	/* word 4 */
+	u32 srz_vert_step;
+	/*
+	 * words 5 and 6: the resizer offsets keep the values the firmware
+	 * loads; the driver leaves them untouched.
+	 */
+	/* word 5 */
+	u32 srz_hori_sub_ofst:15;
+	u32:1;
+	u32 srz_hori_int_ofst:16;
+	/* word 6 */
+	u32 srz_vert_sub_ofst:15;
+	u32:1;
+	u32 srz_vert_int_ofst:16;
+	/* word 7 */
+	u32 input_img_ht:11;
+	u32:5;
+	u32 input_img_wd:11;
+	u32:5;
+	/* word 8 */
+	u32 output_img_ht:11;
+	u32:5;
+	u32 output_img_wd:11;
+	u32:5;
+	/* word 9: output enable, one bit per bus */
+	u32 ra_0_en:1;
+	u32:3;
+	u32 ra_1_en:1;
+	u32:3;
+	u32 rb_0_en:1;
+	u32:3;
+	u32 rb_1_en:1;
+	u32:3;
+	u32 wra_0_en:1;
+	u32:3;
+	u32 wra_1_en:1;
+	u32:3;
+	u32 wrb_0_en:1;
+	u32:3;
+	u32 wrb_1_en:1;
+	u32:3;
+	/* words 10..15: size and stride of the three inputs, interleaved */
+	struct {
+		struct {
+			u32 xsize:16;
+			u32 ysize:16;
+		} size;
+		struct {
+			u32 bus_size:4;
+			u32:12;
+			u32 stride:16;
+		} stride;
+	} in[3];
+	/* words 16..21: size and stride of the three outputs, interleaved */
+	struct {
+		struct {
+			u32 xsize:16;
+			u32 ysize:16;
+		} size;
+		struct {
+			u32 bus_size:4;
+			u32:12;
+			u32 stride:16;
+		} stride;
+	} out[3];
+	/* words 22..27: framebuffer base addresses */
+	u32 in_fm_base_adr[3];
+	u32 out_fm_base_adr[3];
+	/* words 28, 29 */
+	u32 reserved[2];
+};
+
+struct aie_reg_cfg {
+	dma_addr_t rs_adr;
+	dma_addr_t yuv2rgb_adr;
+	dma_addr_t fd_adr;
+	u32 fd_mode;
+	u32 hw_result;
+	u32 hw_result1;
+};
+
+struct aie_para {
+	struct aie_fd_config *fd_fd_cfg_va;
+	struct aie_rs_config *fd_rs_cfg_va;
+	struct aie_yuv2rgb_config *fd_yuv2rgb_cfg_va;
+
+	void *rs_pym_rst_va[PYM_NUM][COLOR_NUM];
+
+	dma_addr_t fd_fd_cfg_pa;
+	dma_addr_t fd_rs_cfg_pa;
+	dma_addr_t fd_yuv2rgb_cfg_pa;
+
+	dma_addr_t rs_pym_rst_pa[PYM_NUM][COLOR_NUM];
+
+	u32 sel_mode;
+	u32 max_img_width;
+	u32 max_img_height;
+	u32 img_width;
+	u32 img_height;
+	u32 crop_width;
+	u32 crop_height;
+	u32 src_img_fmt;
+	u32 rotate_degree;
+	s16 rpn_anchor_thrd;
+	u16 pyramid_width;
+	u16 pyramid_height;
+	u16 max_pyramid_width;
+	u16 max_pyramid_height;
+	u16 number_of_pyramid;
+	u32 src_img_addr;
+	u32 src_img_addr_uv;
+};
+
+struct aie_fd_dma_para {
+	void *fd_out_hw_va[FD_LOOP_NUM][OUTPUT_WDMA_WRA_NUM];
+	void *fd_kernel_va[FD_LOOP_NUM][KERNEL_RDMA_RA_NUM];
+
+	dma_addr_t fd_out_hw_pa[FD_LOOP_NUM][OUTPUT_WDMA_WRA_NUM];
+	dma_addr_t fd_kernel_pa[FD_LOOP_NUM][KERNEL_RDMA_RA_NUM];
+
+};
+
+struct imem_buf_info {
+	void *va;
+	dma_addr_t pa;
+	unsigned int size;
+};
+
+struct aie_clocks {
+	struct clk_bulk_data *clks;
+	unsigned int clk_num;
+};
+
+struct mtk_aie_req_work {
+	struct work_struct work;
+	struct mtk_aie_dev *fd_dev;
+};
+
+#ifdef CONFIG_DEBUG_FS
+struct aie_trace_info {
+	/* Protects dump_buffer/dump_offset against a concurrent read. */
+	struct mutex lock;
+	char *dump_buffer;
+	unsigned int dump_size;
+	unsigned int dump_offset;
+	char trigger_dump[3];
+	char *srcdata_buf;
+	unsigned int srcdata_size;
+	char *dstdata_buf;
+	unsigned int dstdata_size;
+};
+#endif
+
+struct mtk_aie_variant {
+	unsigned int hw_version;
+	unsigned int y2r_cfg_size;
+	unsigned int rs_cfg_size;
+	unsigned int fd_cfg_size;
+};
+
+struct mtk_aie_dev {
+	struct device *dev;
+	struct mtk_aie_ctx *ctx;
+	struct v4l2_m2m_dev *m2m_dev;
+	struct aie_para *base_para;
+	struct aie_fd_dma_para *dma_para;
+
+	struct aie_enq_info cfg;
+	struct aie_enq_info *aie_cfg;
+	struct v4l2_mtk_aie_result *result;
+	struct workqueue_struct *frame_done_wq;
+	void __iomem *fd_base;
+	const struct mtk_aie_variant *variant;
+	/* Runtime FLD availability; cleared if the firmware is missing. */
+	bool fld_available;
+
+	/* Input Buffer Pointer */
+	struct imem_buf_info rs_cfg_data;
+	struct imem_buf_info fd_cfg_data;
+	struct imem_buf_info yuv2rgb_cfg_data;
+	/* HW Output Buffer Pointer */
+	struct imem_buf_info rs_output_hw;
+	struct imem_buf_info fd_dma_hw;
+	struct imem_buf_info fd_dma_result_hw;
+	struct imem_buf_info fd_kernel_hw;
+	struct aie_static_info_element st_info[FD_LOOP_NUM];
+
+	struct aie_reg_cfg reg_cfg;
+
+	struct media_device mdev;
+	struct video_device vfd;
+	struct aie_clocks aie_clk;
+	struct v4l2_device v4l2_dev;
+
+	/* Serializes V4L2 ioctls and vb2 queue operations */
+	struct mutex vfd_lock;
+	/* Protects fd_state and the open/release of the single context */
+	struct mutex dev_lock;
+	/* Protects the per-request configuration and the result buffers */
+	struct mutex fd_lock;
+
+	int irq;
+	struct completion fd_job_finished;
+	struct delayed_work job_timeout_work;
+
+	/* DRAM Buffer Size */
+	unsigned int fd_rs_cfg_size;
+	unsigned int fd_fd_cfg_size;
+	unsigned int fd_yuv2rgb_cfg_size;
+
+	/* HW Output Buffer Size */
+	unsigned int rs_pym_out_size[PYM_NUM];
+	unsigned int fd_dma_max_size;
+	unsigned int fd_dma_rst_max_size;
+	unsigned int fd_fd_kernel_size;
+
+	wait_queue_head_t flushing_waitq;
+	atomic_t num_composing;
+	struct mtk_aie_req_work req_work;
+	unsigned int fd_state;
+	unsigned int fd_mem_size;
+	u32 fd_stream_count;
+
+#ifdef CONFIG_DEBUG_FS
+	struct aie_trace_info tr_info;
+#endif
+};
+
+struct mtk_aie_ctx {
+	struct mtk_aie_dev *fd_dev;
+	struct device *dev;
+	struct v4l2_fh fh;
+	struct v4l2_ctrl_handler hdl;
+	struct v4l2_pix_format_mplane src_fmt;
+	struct v4l2_meta_format dst_fmt;
+};
+
+/**************************************************************************/
+/*                   C L A S S    D E C L A R A T I O N                   */
+/**************************************************************************/
+
+void aie_reset(struct mtk_aie_dev *fd);
+int aie_init(struct mtk_aie_dev *fd, struct v4l2_mtk_aie_init *user_init);
+void aie_uninit(struct mtk_aie_dev *fd);
+int aie_prepare(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg);
+void aie_execute(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg);
+void aie_irqhandle(struct mtk_aie_dev *fd);
+void aie_get_fd_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
+		       struct v4l2_mtk_aie_result *res);
+#endif /*__MTK_AIE_H__*/
diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c b/drivers/media/platform/mediatek/aie/mtk_aie_drv.c
new file mode 100644
index 000000000000..596a5609edcc
--- /dev/null
+++ b/drivers/media/platform/mediatek/aie/mtk_aie_drv.c
@@ -0,0 +1,2479 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2020 MediaTek Inc.
+ *
+ * Author: Fish Wu <fish.wu@mediatek.com>
+ *
+ */
+
+#include "mtk_aie.h"
+#include <linux/delay.h>
+#include <linux/firmware.h>
+
+static const unsigned int fd_wdma_en[FD_LOOP_NUM][OUTPUT_WDMA_WRA_NUM] = {
+	{ 1, 0, 0, 0 }, { 1, 0, 1, 0 }, { 1, 0, 1, 0 }, { 1, 0, 0, 0 },
+	{ 1, 1, 1, 1 }, { 1, 1, 1, 1 }, { 1, 0, 0, 0 }, { 1, 0, 1, 0 },
+	{ 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 1, 0 }, { 1, 1, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 1, 0, 0 }, { 1, 1, 0, 0 },
+	{ 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 1, 1, 1 }, { 1, 1, 1, 1 },
+	{ 1, 1, 0, 0 }, { 1, 1, 0, 0 }, { 1, 1, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 1, 0 }, { 1, 0, 1, 0 },
+	{ 1, 0, 0, 0 }, { 1, 1, 1, 1 }, { 1, 1, 1, 1 }, { 1, 0, 0, 0 },
+	{ 1, 0, 1, 0 }, { 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 1, 0 },
+	{ 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 1, 0, 0 },
+	{ 1, 1, 0, 0 }, { 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 1, 1, 1 },
+	{ 1, 1, 1, 1 }, { 1, 1, 0, 0 }, { 1, 1, 0, 0 }, { 1, 1, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 1, 0 },
+	{ 1, 0, 1, 0 }, { 1, 0, 0, 0 }, { 1, 1, 1, 1 }, { 1, 1, 1, 1 },
+	{ 1, 0, 0, 0 }, { 1, 0, 1, 0 }, { 1, 1, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 0, 1, 0 }, { 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 1, 0, 0 }, { 1, 1, 0, 0 }, { 1, 1, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 1, 1, 1 }, { 1, 1, 1, 1 }, { 1, 1, 0, 0 }, { 1, 1, 0, 0 },
+	{ 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }
+};
+
+static const unsigned int out_stride_size[FD_LOOP_NUM][OUTPUT_WDMA_WRA_NUM] = {
+	{ 1, 0, 0, 0 }, { 1, 0, 2, 0 }, { 1, 0, 2, 0 }, { 1, 0, 0, 0 },
+	{ 1, 1, 2, 2 }, { 1, 1, 2, 2 }, { 1, 0, 0, 0 }, { 1, 0, 2, 0 },
+	{ 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 2, 0 }, { 1, 1, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 1, 0, 0 }, { 1, 1, 0, 0 },
+	{ 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 1, 1, 1 }, { 1, 1, 1, 1 },
+	{ 1, 1, 0, 0 }, { 1, 1, 0, 0 }, { 1, 1, 0, 0 }, { 1, 0, 0, 0 },
+	{ 3, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 2, 0 }, { 1, 0, 2, 0 },
+	{ 1, 0, 0, 0 }, { 1, 1, 2, 2 }, { 1, 1, 2, 2 }, { 1, 0, 0, 0 },
+	{ 1, 0, 2, 0 }, { 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 2, 0 },
+	{ 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 1, 0, 0 },
+	{ 1, 1, 0, 0 }, { 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 1, 1, 1 },
+	{ 1, 1, 1, 1 }, { 1, 1, 0, 0 }, { 1, 1, 0, 0 }, { 1, 1, 0, 0 },
+	{ 1, 0, 0, 0 }, { 3, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 2, 0 },
+	{ 1, 0, 2, 0 }, { 1, 0, 0, 0 }, { 1, 1, 2, 2 }, { 1, 1, 2, 2 },
+	{ 1, 0, 0, 0 }, { 1, 0, 2, 0 }, { 1, 1, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 0, 2, 0 }, { 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 1, 0, 0 }, { 1, 1, 0, 0 }, { 1, 1, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 1, 1, 1 }, { 1, 1, 1, 1 }, { 1, 1, 0, 0 }, { 1, 1, 0, 0 },
+	{ 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 3, 0, 0, 0 }
+};
+
+static const unsigned int fd_ker_rdma_size[FD_LOOP_NUM][KERNEL_RDMA_RA_NUM] = {
+	{ 240, 240 },	{ 1168, 1168 }, { 1168, 1168 }, { 272, 272 },
+	{ 2320, 2320 }, { 2080, 2080 }, { 1040, 1040 }, { 4624, 4624 },
+	{ 3104, 3104 }, { 9232, 9232 }, { 4624, 4624 }, { 4128, 4128 },
+	{ 1040, 1040 }, { 4624, 4624 }, { 4624, 4624 }, { 1552, 1552 },
+	{ 4624, 4624 }, { 4624, 4624 }, { 4128, 4128 }, { 1040, 1040 },
+	{ 1040, 1040 }, { 528, 528 },	{ 4160, 4160 }, { 4160, 4160 },
+	{ 2080, 2080 }, { 2080, 2080 }, { 2080, 2080 }, { 1040, 1040 },
+	{ 0, 0 },	{ 240, 240 },	{ 1168, 1168 }, { 1168, 1168 },
+	{ 272, 272 },	{ 2320, 2320 }, { 2080, 2080 }, { 1040, 1040 },
+	{ 4624, 4624 }, { 3104, 3104 }, { 9232, 9232 }, { 4624, 4624 },
+	{ 4128, 4128 }, { 1040, 1040 }, { 4624, 4624 }, { 4624, 4624 },
+	{ 1552, 1552 }, { 4624, 4624 }, { 4624, 4624 }, { 4128, 4128 },
+	{ 1040, 1040 }, { 1040, 1040 }, { 528, 528 },	{ 4160, 4160 },
+	{ 4160, 4160 }, { 2080, 2080 }, { 2080, 2080 }, { 2080, 2080 },
+	{ 1040, 1040 }, { 0, 0 },	{ 240, 240 },	{ 1168, 1168 },
+	{ 1168, 1168 }, { 272, 272 },	{ 2320, 2320 }, { 2080, 2080 },
+	{ 1040, 1040 }, { 4624, 4624 }, { 3104, 3104 }, { 9232, 9232 },
+	{ 4624, 4624 }, { 4128, 4128 }, { 1040, 1040 }, { 4624, 4624 },
+	{ 4624, 4624 }, { 1552, 1552 }, { 4624, 4624 }, { 4624, 4624 },
+	{ 4128, 4128 }, { 1040, 1040 }, { 1040, 1040 }, { 528, 528 },
+	{ 4160, 4160 }, { 4160, 4160 }, { 2080, 2080 }, { 2080, 2080 },
+	{ 2080, 2080 }, { 1040, 1040 }, { 0, 0 }
+};
+
+static const unsigned int fd_out_stride2_in[FD_LOOP_NUM] = {
+	0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
+	0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0,
+	0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0,
+	0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
+};
+
+static const unsigned int fd_stride[FD_LOOP_NUM] = {
+	2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
+	1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
+	1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1,
+	1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
+};
+
+static const unsigned int fd_maxpool[FD_LOOP_NUM] = {
+	0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
+	0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
+	0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0,
+	0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
+};
+
+static const unsigned int out_2size[FD_LOOP_NUM] = {
+	0, 1, 1, 0, 1, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
+	0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 1, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0,
+	0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 1, 1, 0, 1,
+	0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
+};
+
+static const unsigned int in_ch_pack[FD_LOOP_NUM] = {
+	1,  16, 16, 16, 16, 16, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32,
+	32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 0,  1,	16, 16, 16, 16, 16, 32,
+	32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32,
+	32, 32, 32, 0,	1,  16, 16, 16, 16, 16, 32, 32, 32, 32, 32, 32, 32, 32,
+	32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 0
+};
+
+static const unsigned int outlayer[FD_LOOP_NUM] = {
+	0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1,
+	1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
+	0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0,
+	0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0
+};
+
+static const unsigned int out_ch_pack[FD_LOOP_NUM] = {
+	16, 16, 16, 16, 16, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32,
+	32, 16, 16, 16, 32, 32, 32, 32, 32, 32, 0,  16, 16, 16, 16, 16, 32, 32,
+	32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 16, 16, 16, 32, 32, 32,
+	32, 32, 32, 0,	16, 16, 16, 16, 16, 32, 32, 32, 32, 32, 32, 32, 32, 32,
+	32, 32, 32, 32, 32, 16, 16, 16, 32, 32, 32, 32, 32, 32, 0
+};
+
+static const unsigned int anchor_en_num[FD_LOOP_NUM] = {
+	5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5,
+	5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5,
+	5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5,
+	5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5
+};
+
+/* [loop][ch][output_index] */
+static const signed int fd_rdma_en[FD_LOOP_NUM][INPUT_WDMA_WRA_NUM][2] = {
+	{ { 99, 99 }, { 99, 99 }, { 99, 99 }, { -1, -1 } },
+	{ { 0, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 1, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 1, 0 }, { 2, 0 }, { -1, -1 }, { -1, -1 } },
+	{ { 3, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 1, 2 }, { 2, 2 }, { 4, 2 }, { 4, 3 } },
+	{ { 5, 0 }, { 5, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 6, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 5, 0 }, { 5, 1 }, { 7, 0 }, { -1, -1 } },
+	{ { 8, 0 }, { 8, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 9, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 5, 2 }, { 5, 3 }, { 7, 2 }, { 10, 2 } },
+	{ { 11, 0 }, { 11, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 12, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 13, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 11, 0 }, { 11, 1 }, { 14, 0 }, { -1, -1 } },
+	{ { 15, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 16, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 11, 0 }, { 11, 1 }, { 14, 0 }, { 17, 0 } },
+	{ { 18, 0 }, { 18, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 18, 0 }, { 18, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 18, 0 }, { 18, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 18, 0 }, { 18, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 18, 0 }, { 18, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 18, 0 }, { 18, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 18, 0 }, { 18, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 18, 0 }, { 18, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 18, 0 }, { 18, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 19, 0 }, { 22, 0 }, { 22, 1 }, { 25, 0 } },
+	{ { 99, 99 }, { 99, 99 }, { 99, 99 }, { -1, -1 } },
+	{ { 29, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 30, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 30, 0 }, { 31, 0 }, { -1, -1 }, { -1, -1 } },
+	{ { 32, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 30, 2 }, { 31, 2 }, { 33, 2 }, { 33, 3 } },
+	{ { 34, 0 }, { 34, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 35, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 34, 0 }, { 34, 1 }, { 36, 0 }, { -1, -1 } },
+	{ { 37, 0 }, { 37, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 38, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 34, 2 }, { 34, 3 }, { 36, 2 }, { 39, 2 } },
+	{ { 40, 0 }, { 40, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 41, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 42, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 40, 0 }, { 40, 1 }, { 43, 0 }, { -1, -1 } },
+	{ { 44, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 45, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 40, 0 }, { 40, 1 }, { 43, 0 }, { 46, 0 } },
+	{ { 47, 0 }, { 47, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 47, 0 }, { 47, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 47, 0 }, { 47, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 47, 0 }, { 47, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 47, 0 }, { 47, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 47, 0 }, { 47, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 47, 0 }, { 47, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 47, 0 }, { 47, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 47, 0 }, { 47, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 48, 0 }, { 51, 0 }, { 51, 1 }, { 54, 0 } },
+	{ { 99, 99 }, { 99, 99 }, { 99, 99 }, { -1, -1 } },
+	{ { 58, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 59, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 59, 0 }, { 60, 0 }, { -1, -1 }, { -1, -1 } },
+	{ { 61, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 59, 2 }, { 60, 2 }, { 62, 2 }, { 62, 3 } },
+	{ { 63, 0 }, { 63, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 64, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 63, 0 }, { 63, 1 }, { 65, 0 }, { -1, -1 } },
+	{ { 66, 0 }, { 66, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 67, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 63, 2 }, { 63, 3 }, { 65, 2 }, { 68, 2 } },
+	{ { 69, 0 }, { 69, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 70, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 71, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 69, 0 }, { 69, 1 }, { 72, 0 }, { -1, -1 } },
+	{ { 73, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 74, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 69, 0 }, { 69, 1 }, { 72, 0 }, { 75, 0 } },
+	{ { 76, 0 }, { 76, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 76, 0 }, { 76, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 76, 0 }, { 76, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 76, 0 }, { 76, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 76, 0 }, { 76, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 76, 0 }, { 76, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 76, 0 }, { 76, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 76, 0 }, { 76, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 76, 0 }, { 76, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 77, 0 }, { 80, 0 }, { 80, 1 }, { 83, 0 } }
+};
+
+/* [loop][ch][output_index] */
+static u32 aie_cmb_u16(u16 low, u16 high)
+{
+	return ((u32)high << 16) | low;
+}
+
+static inline u16 dif_x(const struct aie_enq_info *aie_cfg)
+{
+	return (u16)(aie_cfg->src_roi.x2 - aie_cfg->src_roi.x1);
+}
+
+static inline u16 dif_y(const struct aie_enq_info *aie_cfg)
+{
+	return (u16)(aie_cfg->src_roi.y2 - aie_cfg->src_roi.y1);
+}
+
+static inline void set_cmb_cfg(u32 *tbl, u16 index, u16 stride)
+{
+	if (tbl)
+		tbl[index] = aie_cmb_u16(tbl[index], stride);
+}
+
+static int aie_imem_alloc(struct mtk_aie_dev *fd, u32 size,
+			  struct imem_buf_info *bufinfo)
+{
+	struct device *dev = fd->dev;
+	void *va = NULL;
+	dma_addr_t dma_handle = 0;
+
+	if (size == 0) {
+		dev_dbg(fd->dev, "%s: size(%d)\n", __func__, size);
+		return -EINVAL;
+	}
+
+	fd->fd_mem_size += size;
+
+	va = dma_alloc_coherent(dev, size, &dma_handle, GFP_KERNEL);
+	if (!va)
+		return -ENOMEM;
+
+	bufinfo->va = va;
+	bufinfo->pa = dma_handle;
+	bufinfo->size = size;
+
+	dev_dbg(fd->dev,
+		"%s: vAddr(0x%p) pAddr(0x%pad) size(%d)\n",
+		__func__,
+		va,
+		&dma_handle,
+		size
+	);
+
+	return 0;
+}
+
+static void aie_imem_free(struct mtk_aie_dev *fd, struct imem_buf_info *bufinfo)
+{
+	dev_dbg(fd->dev,
+		"%s: vAddr(0x%p) pAddr(0x%pad) size(%d)\n",
+		__func__,
+		bufinfo->va,
+		&bufinfo->pa,
+		bufinfo->size
+	);
+
+	if (bufinfo->va)
+		dma_free_coherent(fd->dev,
+				  bufinfo->size,
+				  bufinfo->va,
+				  bufinfo->pa
+		);
+}
+
+static void aie_init_table(struct mtk_aie_dev *fd, u16 pym_width,
+			   u16 pym_height)
+{
+	int i = 0;
+	struct aie_static_info_element *pstv = fd->st_info;
+
+	pstv[PYM2_START_LOOP].img_width = pym_width / 4;
+	pstv[PYM2_START_LOOP].img_height = pym_height / 4;
+
+	pstv[PYM1_START_LOOP].img_width = pym_width / 2;
+	pstv[PYM1_START_LOOP].img_height = pym_height / 2;
+
+	pstv[PYM0_START_LOOP].img_width = pym_width;
+	pstv[PYM0_START_LOOP].img_height = pym_height;
+
+	for (i = 0; i < FD_LOOP_NUM; i++) {
+		if (i != PYM2_START_LOOP && i != PYM1_START_LOOP && i != PYM0_START_LOOP) {
+			if (fd_out_stride2_in[i] == 1) {
+				pstv[i].img_width =
+					pstv[i - 1].stride2_out_width;
+				pstv[i].img_height =
+					pstv[i - 1].stride2_out_height;
+			} else {
+				pstv[i].img_width =
+					pstv[i - 1].out_width;
+				pstv[i].img_height =
+					pstv[i - 1].out_height;
+			}
+		}
+
+		if (fd_maxpool[i] == 1 && fd_stride[i] == 1) {
+			pstv[i].out_width =
+				(pstv[i].img_width - 1) / (2 * fd_maxpool[i]) + 1;
+			pstv[i].out_height =
+				(pstv[i].img_height - 1) / (2 * fd_maxpool[i]) + 1;
+		} else {
+			pstv[i].out_width =
+				(pstv[i].img_width - 1) /
+					(fd_stride[i] + 2 * fd_maxpool[i]) + 1;
+			pstv[i].out_height =
+				(pstv[i].img_height - 1) /
+					(fd_stride[i] + 2 * fd_maxpool[i]) + 1;
+		}
+
+		pstv[i].stride2_out_width =
+			((pstv[i].out_width - 1) / 2 + 1) * out_2size[i];
+		pstv[i].stride2_out_height =
+			((pstv[i].out_height - 1) / 2 + 1) * out_2size[i];
+
+		if (outlayer[i] == 1) {
+			pstv[i].out_xsize_plus_1 =
+				pstv[i].out_width * out_ch_pack[i] * 2;
+			pstv[i].out_stride =
+				round_up(pstv[i].out_xsize_plus_1 * anchor_en_num[i], 16);
+			pstv[i].out_xsize_plus_1_stride2 =
+				((pstv[i].out_width - 1) / 2 + 1) *
+				out_ch_pack[i] * 2 * out_2size[i];
+		} else {
+			pstv[i].out_xsize_plus_1 =
+				pstv[i].out_width * out_ch_pack[i];
+			pstv[i].out_stride =
+				round_up(pstv[i].out_xsize_plus_1, 16);
+			pstv[i].out_xsize_plus_1_stride2 =
+				((pstv[i].out_width - 1) / 2 + 1) *
+				out_ch_pack[i] * out_2size[i];
+		}
+
+		pstv[i].out_stride_stride2 =
+				round_up(pstv[i].out_xsize_plus_1_stride2, 16);
+
+		if (out_2size[i] == 1)
+			pstv[i].out_ysize_plus_1_stride2 =
+				(pstv[i].out_height - 1) / 2 + 1;
+		else
+			pstv[i].out_ysize_plus_1_stride2 =
+				pstv[i].out_height;
+
+		if (fd_wdma_en[i][0]) {
+			if (i == RPN2_LOOP_NUM || i == RPN1_LOOP_NUM || i == RPN0_LOOP_NUM)
+				pstv[i].fd_wdma_size[0] =
+					RESULT_SIZE;
+			else
+				pstv[i].fd_wdma_size[0] =
+					pstv[i].out_height *
+					pstv[i].out_stride;
+		}
+
+		if (outlayer[i] == 1) {
+			if (fd_wdma_en[i][1])
+				pstv[i].fd_wdma_size[1] =
+					pstv[i].fd_wdma_size[0];
+			if (fd_wdma_en[i][2])
+				pstv[i].fd_wdma_size[2] =
+					pstv[i].fd_wdma_size[0];
+			if (fd_wdma_en[i][3])
+				pstv[i].fd_wdma_size[3] =
+					pstv[i].fd_wdma_size[0];
+		} else if (i == RPN2_LOOP_NUM || i == RPN1_LOOP_NUM || i == RPN0_LOOP_NUM) {
+			pstv[i].fd_wdma_size[0] = RESULT_SIZE;
+		} else {
+			if (fd_wdma_en[i][1])
+				pstv[i].fd_wdma_size[1] =
+					pstv[i].out_height *
+					pstv[i].out_stride;
+			if (fd_wdma_en[i][2])
+				pstv[i].fd_wdma_size[2] =
+					pstv[i].out_ysize_plus_1_stride2 *
+					pstv[i].out_stride_stride2;
+			if (fd_wdma_en[i][3])
+				pstv[i].fd_wdma_size[3] =
+					pstv[i].out_ysize_plus_1_stride2 *
+					pstv[i].out_stride_stride2;
+		}
+
+		if (in_ch_pack[i] == 1)
+			pstv[i].input_xsize_plus_1 =
+				round_up(pstv[i].img_width, 8);
+		else
+			pstv[i].input_xsize_plus_1 =
+				pstv[i].img_width * in_ch_pack[i];
+	}
+}
+
+static void aie_update_table(struct mtk_aie_dev *fd, u16 pym_width,
+			     u16 pym_height)
+{
+	int i = 0;
+	struct aie_static_info_element *pstv = fd->st_info;
+
+	pstv[PYM2_START_LOOP].img_width = pym_width / 4;
+	pstv[PYM2_START_LOOP].img_height = pym_height / 4;
+
+	pstv[PYM1_START_LOOP].img_width = pym_width / 2;
+	pstv[PYM1_START_LOOP].img_height = pym_height / 2;
+
+	pstv[PYM0_START_LOOP].img_width = pym_width;
+	pstv[PYM0_START_LOOP].img_height = pym_height;
+
+	for (i = 0; i < FD_LOOP_NUM; i++) {
+		if (i != PYM2_START_LOOP && i != PYM1_START_LOOP &&
+		    i != PYM0_START_LOOP) {
+			if (fd_out_stride2_in[i] == 1) {
+				pstv[i].img_width =
+					pstv[i - 1].stride2_out_width;
+				pstv[i].img_height =
+					pstv[i - 1].stride2_out_height;
+			} else {
+				pstv[i].img_width =
+					pstv[i - 1].out_width;
+				pstv[i].img_height =
+					pstv[i - 1].out_height;
+			}
+		}
+
+		if (fd_maxpool[i] == 1 && fd_stride[i] == 1) {
+			pstv[i].out_width =
+				(pstv[i].img_width - 1) /
+					(2 * fd_maxpool[i]) +
+				1;
+			pstv[i].out_height =
+				(pstv[i].img_height - 1) /
+					(2 * fd_maxpool[i]) +
+				1;
+		} else {
+			pstv[i].out_width =
+				(pstv[i].img_width - 1) /
+					(fd_stride[i] + 2 * fd_maxpool[i]) +
+				1;
+			pstv[i].out_height =
+				(pstv[i].img_height - 1) /
+					(fd_stride[i] + 2 * fd_maxpool[i]) +
+				1;
+		}
+
+		pstv[i].stride2_out_width =
+			((pstv[i].out_width - 1) / 2 + 1) *
+			out_2size[i];
+		pstv[i].stride2_out_height =
+			((pstv[i].out_height - 1) / 2 + 1) *
+			out_2size[i];
+
+		if (outlayer[i] == 1) {
+			pstv[i].out_xsize_plus_1 =
+				pstv[i].out_width *
+				out_ch_pack[i] * 2;
+			pstv[i].out_stride =
+				round_up(pstv[i].out_xsize_plus_1 * anchor_en_num[i], 16);
+			pstv[i].out_xsize_plus_1_stride2 =
+				((pstv[i].out_width - 1) / 2 +
+				 1) *
+				out_ch_pack[i] * 2 * out_2size[i];
+		} else {
+			pstv[i].out_xsize_plus_1 =
+				pstv[i].out_width *
+				out_ch_pack[i];
+			pstv[i].out_stride =
+				round_up(pstv[i].out_xsize_plus_1, 16);
+			pstv[i].out_xsize_plus_1_stride2 =
+				((pstv[i].out_width - 1) / 2 +
+				 1) *
+				out_ch_pack[i] * out_2size[i];
+		}
+
+		pstv[i].out_stride_stride2 =
+			round_up(pstv[i].out_xsize_plus_1_stride2, 16);
+
+		if (out_2size[i] == 1)
+			pstv[i].out_ysize_plus_1_stride2 =
+				(pstv[i].out_height - 1) / 2 + 1;
+		else
+			pstv[i].out_ysize_plus_1_stride2 =
+				pstv[i].out_height;
+
+		if (in_ch_pack[i] == 1)
+			pstv[i].input_xsize_plus_1 =
+				round_up(pstv[i].img_width, 8);
+		else
+			pstv[i].input_xsize_plus_1 =
+				pstv[i].img_width * in_ch_pack[i];
+	}
+}
+
+static void aie_update_buf_params(struct mtk_aie_dev *fd, u16 max_img_width,
+				  u16 max_img_height)
+{
+	u8 i = 0, j = 0;
+	struct aie_static_info_element *pstv = fd->st_info;
+
+	fd->base_para->max_img_width = max_img_width;
+	fd->base_para->max_img_height = max_img_height;
+	fd->fd_dma_max_size = 0;
+	fd->fd_dma_rst_max_size = 0;
+	fd->fd_fd_kernel_size = 0;
+
+	/* FDMODE Dram Buffer Size */
+	fd->fd_rs_cfg_size = 4 * fd->variant->rs_cfg_size * 2;
+	fd->fd_fd_cfg_size = 4 * fd->variant->fd_cfg_size * FD_LOOP_NUM;
+	fd->fd_yuv2rgb_cfg_size = 4 * fd->variant->y2r_cfg_size;
+
+	/* HW Output Buffer Size */
+	fd->rs_pym_out_size[0] = fd->base_para->max_pyramid_width *
+				 fd->base_para->max_pyramid_height;
+	fd->rs_pym_out_size[1] = fd->rs_pym_out_size[0] / 2;
+	fd->rs_pym_out_size[2] = fd->rs_pym_out_size[0] / 4;
+
+	/* FDMODE Dram Buffer Size */
+	for (i = 0; i < FD_LOOP_NUM; i++) {
+		for (j = 0; j < OUTPUT_WDMA_WRA_NUM; j++) {
+			if (fd_wdma_en[i][j]) {
+				if ((i == RPN2_LOOP_NUM || i == RPN1_LOOP_NUM ||
+				     i == RPN0_LOOP_NUM) && j == 0) {
+					fd->fd_dma_rst_max_size +=
+						pstv[i]
+							.fd_wdma_size[j];
+				} else {
+					fd->fd_dma_max_size +=
+						pstv[i]
+							.fd_wdma_size[j];
+				}
+			}
+		}
+	}
+
+	for (i = 0; i < FD_LOOP_NUM; i++) {
+		for (j = 0; j < KERNEL_RDMA_RA_NUM; j++) {
+			if (fd_ker_rdma_size[i][j])
+				fd->fd_fd_kernel_size += fd_ker_rdma_size[i][j];
+		}
+	}
+
+	/* FD Pose secure result output buffer: result size * 3 loops */
+	fd->fd_dma_rst_max_size += RESULT_SIZE * 3;
+}
+
+static int aie_alloc_dram_buf(struct mtk_aie_dev *fd)
+{
+	int ret = -EINVAL;
+	u32 alloc_size = 0;
+
+	/* RS DRAM */
+	alloc_size = fd->fd_rs_cfg_size;
+	dev_dbg(fd->dev, "RS CFG:");
+	ret = aie_imem_alloc(fd, alloc_size, &fd->rs_cfg_data);
+	if (ret)
+		goto dma_alloc_fail;
+	/* FD MODE */
+	fd->base_para->fd_rs_cfg_pa = fd->rs_cfg_data.pa;
+	fd->base_para->fd_rs_cfg_va = fd->rs_cfg_data.va;
+
+	/* FD DRAM */
+	alloc_size = fd->fd_fd_cfg_size;
+	dev_dbg(fd->dev, "FD CFG:");
+	ret = aie_imem_alloc(fd, alloc_size, &fd->fd_cfg_data);
+	if (ret)
+		goto dma_alloc_fail;
+	/* FD MODE */
+	fd->base_para->fd_fd_cfg_pa = fd->fd_cfg_data.pa;
+	fd->base_para->fd_fd_cfg_va = fd->fd_cfg_data.va;
+
+	/* YUV2RGB DRAM */
+	alloc_size = fd->fd_yuv2rgb_cfg_size;
+	dev_dbg(fd->dev, "YUV2RGB CFG:");
+	ret = aie_imem_alloc(fd, alloc_size, &fd->yuv2rgb_cfg_data);
+	if (ret)
+		goto dma_alloc_fail;
+	/* FD MODE */
+	fd->base_para->fd_yuv2rgb_cfg_pa = fd->yuv2rgb_cfg_data.pa;
+	fd->base_para->fd_yuv2rgb_cfg_va = fd->yuv2rgb_cfg_data.va;
+
+	return ret;
+dma_alloc_fail:
+	aie_imem_free(fd, &fd->fd_cfg_data);
+	aie_imem_free(fd, &fd->rs_cfg_data);
+
+	return ret;
+}
+
+static int aie_alloc_output_buf(struct mtk_aie_dev *fd)
+{
+	int ret = -EINVAL;
+	u32 alloc_size = 0;
+	int i, j, pa_off = 0, va_off = 0;
+
+	for (i = 0; i < PYM_NUM; i++)
+		alloc_size += fd->rs_pym_out_size[i] * 3;
+	dev_dbg(fd->dev, "RS OUT:");
+	ret = aie_imem_alloc(fd, alloc_size, &fd->rs_output_hw);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < PYM_NUM; i++) {
+		for (j = 0; j < COLOR_NUM; j++) {
+			fd->base_para->rs_pym_rst_pa[i][j] =
+				fd->rs_output_hw.pa + pa_off;
+			pa_off += fd->rs_pym_out_size[i];
+
+			fd->base_para->rs_pym_rst_va[i][j] =
+				fd->rs_output_hw.va + va_off;
+			va_off += fd->rs_pym_out_size[i];
+		}
+	}
+
+	return ret;
+}
+
+static void aie_alloc_normal(struct mtk_aie_dev *fd, int start, int end)
+{
+	int i = 0, j = 0;
+	int pi = 0, pj = 0;
+	struct aie_static_info_element *pstv = fd->st_info;
+
+	if (start <= 0 || end <= start) {
+		dev_err(fd->dev, "%s: start = %d, end = %d\n", __func__, start, end);
+		return;
+	}
+
+	pi = start - 1;
+	pj = 0;
+	for (i = start; i < end + 1; i++) {
+		for (j = 0; j < OUTPUT_WDMA_WRA_NUM; j++) {
+			if (fd_wdma_en[i][j]) {
+				fd->dma_para->fd_out_hw_pa[i][j] =
+					fd->dma_para->fd_out_hw_pa[pi][pj] +
+					pstv[pi].fd_wdma_size[pj];
+				pi = i;
+				pj = j;
+			}
+		}
+	}
+}
+
+static int aie_alloc_fddma_buf(struct mtk_aie_dev *fd)
+{
+	int ret = -EINVAL;
+	u32 alloc_size = 0;
+
+	alloc_size = fd->fd_dma_max_size;
+	dev_dbg(fd->dev, "FD DMA:");
+	ret = aie_imem_alloc(fd, alloc_size, &fd->fd_dma_hw);
+	if (ret)
+		goto dma_alloc_fail;
+	alloc_size = fd->fd_fd_kernel_size;
+	dev_dbg(fd->dev, "FD KERNEL:");
+	ret = aie_imem_alloc(fd, alloc_size, &fd->fd_kernel_hw);
+	if (ret)
+		goto dma_alloc_fail;
+
+	alloc_size = fd->fd_dma_rst_max_size;
+	dev_dbg(fd->dev, "RESULT DMA:");
+	ret = aie_imem_alloc(fd, alloc_size, &fd->fd_dma_result_hw);
+	if (ret)
+		goto dma_alloc_fail;
+
+	return 0;
+
+dma_alloc_fail:
+	aie_imem_free(fd, &fd->fd_kernel_hw);
+	aie_imem_free(fd, &fd->fd_dma_hw);
+
+	return ret;
+}
+
+static void aie_arrange_fddma_buf(struct mtk_aie_dev *fd)
+{
+	void *current_va = NULL;
+	dma_addr_t current_pa = 0;
+	struct aie_static_info_element *pstv = fd->st_info;
+	u8 i = 0, j = 0;
+
+	/* 0~18 */
+	fd->dma_para->fd_out_hw_pa[0][0] = fd->fd_dma_hw.pa;
+	aie_alloc_normal(fd, 1, 18);
+
+	/* 19~27 */
+	fd->dma_para->fd_out_hw_pa[19][0] =
+		fd->dma_para->fd_out_hw_pa[18][1] +
+		pstv[18].fd_wdma_size[1];
+	fd->dma_para->fd_out_hw_pa[19][1] =
+		fd->dma_para->fd_out_hw_pa[19][0] +
+		pstv[19].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[20][0] =
+		fd->dma_para->fd_out_hw_pa[19][0] +
+		2 * pstv[20].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[20][1] =
+		fd->dma_para->fd_out_hw_pa[19][0] +
+		3 * pstv[20].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[21][0] =
+		fd->dma_para->fd_out_hw_pa[19][0] +
+		4 * pstv[21].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[22][0] =
+		fd->dma_para->fd_out_hw_pa[19][0] +
+		pstv[19].fd_wdma_size[0] +
+		pstv[19].fd_wdma_size[1] +
+		pstv[20].fd_wdma_size[0] +
+		pstv[20].fd_wdma_size[1] +
+		pstv[21].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[22][1] =
+		fd->dma_para->fd_out_hw_pa[22][0] +
+		pstv[22].fd_wdma_size[0] +
+		pstv[22].fd_wdma_size[2] +
+		pstv[23].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[22][2] =
+		fd->dma_para->fd_out_hw_pa[22][0] +
+		pstv[22].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[22][3] =
+		fd->dma_para->fd_out_hw_pa[22][1] +
+		pstv[22].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[23][0] =
+		fd->dma_para->fd_out_hw_pa[22][0] +
+		2 * pstv[23].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[23][1] =
+		fd->dma_para->fd_out_hw_pa[22][1] +
+		2 * pstv[23].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[23][2] =
+		fd->dma_para->fd_out_hw_pa[22][0] +
+		3 * pstv[23].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[23][3] =
+		fd->dma_para->fd_out_hw_pa[22][1] +
+		3 * pstv[23].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[24][0] =
+		fd->dma_para->fd_out_hw_pa[22][0] +
+		4 * pstv[24].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[24][1] =
+		fd->dma_para->fd_out_hw_pa[22][1] +
+		4 * pstv[24].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[25][0] =
+		fd->dma_para->fd_out_hw_pa[22][1] +
+		pstv[22].fd_wdma_size[1] +
+		pstv[22].fd_wdma_size[3] +
+		pstv[23].fd_wdma_size[1] +
+		pstv[23].fd_wdma_size[3] +
+		pstv[24].fd_wdma_size[1];
+	fd->dma_para->fd_out_hw_pa[25][1] =
+		fd->dma_para->fd_out_hw_pa[25][0] +
+		pstv[25].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[26][0] =
+		fd->dma_para->fd_out_hw_pa[25][0] +
+		2 * pstv[26].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[26][1] =
+		fd->dma_para->fd_out_hw_pa[25][0] +
+		3 * pstv[26].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[27][0] =
+		fd->dma_para->fd_out_hw_pa[25][0] +
+		4 * pstv[27].out_xsize_plus_1;
+
+	/* 29~47 */
+	fd->dma_para->fd_out_hw_pa[29][0] =
+		fd->dma_para->fd_out_hw_pa[25][0] +
+		pstv[25].fd_wdma_size[0] +
+		pstv[25].fd_wdma_size[1] +
+		pstv[26].fd_wdma_size[0] +
+		pstv[26].fd_wdma_size[1] +
+		pstv[27].fd_wdma_size[0];
+	aie_alloc_normal(fd, 30, 47);
+
+	/* 48~56 */
+	fd->dma_para->fd_out_hw_pa[48][0] =
+		fd->dma_para->fd_out_hw_pa[47][1] +
+		pstv[47].fd_wdma_size[1];
+	fd->dma_para->fd_out_hw_pa[48][1] =
+		fd->dma_para->fd_out_hw_pa[48][0] +
+		pstv[48].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[49][0] =
+		fd->dma_para->fd_out_hw_pa[48][0] +
+		2 * pstv[49].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[49][1] =
+		fd->dma_para->fd_out_hw_pa[48][0] +
+		3 * pstv[49].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[50][0] =
+		fd->dma_para->fd_out_hw_pa[48][0] +
+		4 * pstv[50].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[51][0] =
+		fd->dma_para->fd_out_hw_pa[48][0] +
+		pstv[48].fd_wdma_size[0] +
+		pstv[48].fd_wdma_size[1] +
+		pstv[49].fd_wdma_size[0] +
+		pstv[49].fd_wdma_size[1] +
+		pstv[50].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[51][1] =
+		fd->dma_para->fd_out_hw_pa[51][0] +
+		pstv[51].fd_wdma_size[0] +
+		pstv[51].fd_wdma_size[2] +
+		pstv[52].fd_wdma_size[0] +
+		pstv[52].fd_wdma_size[2] +
+		pstv[53].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[51][2] =
+		fd->dma_para->fd_out_hw_pa[51][0] +
+		pstv[51].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[51][3] =
+		fd->dma_para->fd_out_hw_pa[51][1] +
+		pstv[51].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[52][0] =
+		fd->dma_para->fd_out_hw_pa[51][0] +
+		2 * pstv[52].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[52][1] =
+		fd->dma_para->fd_out_hw_pa[51][1] +
+		2 * pstv[52].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[52][2] =
+		fd->dma_para->fd_out_hw_pa[51][0] +
+		3 * pstv[52].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[52][3] =
+		fd->dma_para->fd_out_hw_pa[51][1] +
+		3 * pstv[52].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[53][0] =
+		fd->dma_para->fd_out_hw_pa[51][0] +
+		4 * pstv[53].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[53][1] =
+		fd->dma_para->fd_out_hw_pa[51][1] +
+		4 * pstv[53].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[54][0] =
+		fd->dma_para->fd_out_hw_pa[51][1] +
+		pstv[51].fd_wdma_size[1] +
+		pstv[51].fd_wdma_size[3] +
+		pstv[52].fd_wdma_size[1] +
+		pstv[52].fd_wdma_size[3] +
+		pstv[53].fd_wdma_size[1];
+	fd->dma_para->fd_out_hw_pa[54][1] =
+		fd->dma_para->fd_out_hw_pa[54][0] +
+		pstv[54].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[55][0] =
+		fd->dma_para->fd_out_hw_pa[54][0] +
+		2 * pstv[55].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[55][1] =
+		fd->dma_para->fd_out_hw_pa[54][0] +
+		3 * pstv[55].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[56][0] =
+		fd->dma_para->fd_out_hw_pa[54][0] +
+		4 * pstv[56].out_xsize_plus_1;
+
+	/* 58~76 */
+	fd->dma_para->fd_out_hw_pa[58][0] =
+		fd->dma_para->fd_out_hw_pa[54][0] +
+		pstv[54].fd_wdma_size[0] +
+		pstv[54].fd_wdma_size[1] +
+		pstv[55].fd_wdma_size[0] +
+		pstv[55].fd_wdma_size[1] +
+		pstv[56].fd_wdma_size[0];
+	aie_alloc_normal(fd, 59, 76);
+
+	/* 77~85 */
+	fd->dma_para->fd_out_hw_pa[77][0] =
+		fd->dma_para->fd_out_hw_pa[76][1] +
+		pstv[76].fd_wdma_size[1];
+	fd->dma_para->fd_out_hw_pa[77][1] =
+		fd->dma_para->fd_out_hw_pa[77][0] +
+		pstv[77].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[78][0] =
+		fd->dma_para->fd_out_hw_pa[77][0] +
+		2 * pstv[78].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[78][1] =
+		fd->dma_para->fd_out_hw_pa[77][0] +
+		3 * pstv[78].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[79][0] =
+		fd->dma_para->fd_out_hw_pa[77][0] +
+		4 * pstv[79].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[80][0] =
+		fd->dma_para->fd_out_hw_pa[77][0] +
+		pstv[77].fd_wdma_size[0] +
+		pstv[77].fd_wdma_size[1] +
+		pstv[78].fd_wdma_size[0] +
+		pstv[78].fd_wdma_size[1] +
+		pstv[79].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[80][1] =
+		fd->dma_para->fd_out_hw_pa[80][0] +
+		pstv[80].fd_wdma_size[0] +
+		pstv[80].fd_wdma_size[2] +
+		pstv[81].fd_wdma_size[0] +
+		pstv[81].fd_wdma_size[2] +
+		pstv[82].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[80][2] =
+		fd->dma_para->fd_out_hw_pa[80][0] +
+		pstv[80].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[80][3] =
+		fd->dma_para->fd_out_hw_pa[80][1] +
+		pstv[80].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[81][0] =
+		fd->dma_para->fd_out_hw_pa[80][0] +
+		2 * pstv[81].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[81][1] =
+		fd->dma_para->fd_out_hw_pa[80][1] +
+		2 * pstv[81].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[81][2] =
+		fd->dma_para->fd_out_hw_pa[80][0] +
+		3 * pstv[81].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[81][3] =
+		fd->dma_para->fd_out_hw_pa[80][1] +
+		3 * pstv[81].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[82][0] =
+		fd->dma_para->fd_out_hw_pa[80][0] +
+		4 * pstv[82].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[82][1] =
+		fd->dma_para->fd_out_hw_pa[80][1] +
+		4 * pstv[82].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[83][0] =
+		fd->dma_para->fd_out_hw_pa[80][1] +
+		pstv[80].fd_wdma_size[1] +
+		pstv[80].fd_wdma_size[3] +
+		pstv[81].fd_wdma_size[1] +
+		pstv[81].fd_wdma_size[3] +
+		pstv[82].fd_wdma_size[1];
+	fd->dma_para->fd_out_hw_pa[83][1] =
+		fd->dma_para->fd_out_hw_pa[83][0] +
+		pstv[83].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[84][0] =
+		fd->dma_para->fd_out_hw_pa[83][0] +
+		2 * pstv[84].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[84][1] =
+		fd->dma_para->fd_out_hw_pa[83][0] +
+		3 * pstv[84].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[85][0] =
+		fd->dma_para->fd_out_hw_pa[83][0] +
+		4 * pstv[85].out_xsize_plus_1;
+
+	/* VA : except 28, 57, 86 */
+	/* 0~86 */
+	fd->dma_para->fd_out_hw_va[0][0] = fd->fd_dma_hw.va;
+	for (i = 1; i < FD_LOOP_NUM; i++) {
+		if (i == RPN2_LOOP_NUM || i == RPN1_LOOP_NUM ||
+		    i == RPN0_LOOP_NUM)
+			continue;
+		for (j = 0; j < 4; j++) {
+			if (fd_wdma_en[i][j]) {
+				fd->dma_para->fd_out_hw_va[i][j] =
+					fd->fd_dma_hw.va +
+					fd->dma_para->fd_out_hw_pa[i][j] -
+					fd->fd_dma_hw.pa;
+			}
+		}
+	}
+
+	current_pa = fd->dma_para->fd_out_hw_pa[83][0] +
+		    pstv[83].fd_wdma_size[0] +
+		    pstv[83].fd_wdma_size[1] +
+		    pstv[84].fd_wdma_size[0] +
+		    pstv[84].fd_wdma_size[1] +
+		    pstv[85].fd_wdma_size[0];
+	current_va = fd->dma_para->fd_out_hw_va[83][0] +
+		    pstv[83].fd_wdma_size[0] +
+		    pstv[83].fd_wdma_size[1] +
+		    pstv[84].fd_wdma_size[0] +
+		    pstv[84].fd_wdma_size[1] +
+		    pstv[85].fd_wdma_size[0];
+
+	dev_dbg(fd->dev,
+		"%s: current VA = %p PA = 0x%pad\n",
+		__func__,
+		current_va,
+		&current_pa
+	);
+}
+
+static void aie_arrange_kernel_buf(struct mtk_aie_dev *fd)
+{
+	void *current_va = NULL;
+	dma_addr_t current_pa = 0;
+	u8 i = 0, j = 0;
+
+	current_pa = fd->fd_kernel_hw.pa;
+	current_va = fd->fd_kernel_hw.va;
+
+	for (i = 0; i < FD_LOOP_NUM; i++) {
+		for (j = 0; j < KERNEL_RDMA_RA_NUM; j++) {
+			if (fd_ker_rdma_size[i][j]) {
+				fd->dma_para->fd_kernel_pa[i][j] = current_pa;
+				fd->dma_para->fd_kernel_va[i][j] = current_va;
+				current_pa += fd_ker_rdma_size[i][j];
+				current_va += fd_ker_rdma_size[i][j];
+			}
+		}
+	}
+
+	dev_dbg(fd->dev,
+		"%s: current VA = %p PA = 0x%pad\n",
+		__func__,
+		current_va,
+		&current_pa
+	);
+}
+
+static void aie_arrange_result_dma_buf(struct mtk_aie_dev *fd)
+{
+	void *currentresult_va = NULL;
+	dma_addr_t currentresult_pa = 0;
+	struct aie_static_info_element *pstv = fd->st_info;
+
+	currentresult_pa = fd->fd_dma_result_hw.pa;
+	currentresult_va = fd->fd_dma_result_hw.va;
+
+	fd->dma_para->fd_out_hw_pa[RPN2_LOOP_NUM][0] = currentresult_pa;
+	fd->dma_para->fd_out_hw_va[RPN2_LOOP_NUM][0] = currentresult_va;
+	currentresult_pa += pstv[RPN2_LOOP_NUM].fd_wdma_size[0];
+	currentresult_va += pstv[RPN2_LOOP_NUM].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[RPN1_LOOP_NUM][0] = currentresult_pa;
+	fd->dma_para->fd_out_hw_va[RPN1_LOOP_NUM][0] = currentresult_va;
+	currentresult_pa += pstv[RPN1_LOOP_NUM].fd_wdma_size[0];
+	currentresult_va += pstv[RPN1_LOOP_NUM].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[RPN0_LOOP_NUM][0] = currentresult_pa;
+	fd->dma_para->fd_out_hw_va[RPN0_LOOP_NUM][0] = currentresult_va;
+	currentresult_pa += pstv[RPN0_LOOP_NUM].fd_wdma_size[0];
+	currentresult_va += pstv[RPN0_LOOP_NUM].fd_wdma_size[0];
+
+	memset(fd->fd_dma_result_hw.va, 0, fd->fd_dma_result_hw.size);
+
+	dev_dbg(fd->dev,
+		"%s: current VA = %p PA = 0x%pad\n",
+		__func__,
+		currentresult_va,
+		&currentresult_pa
+	);
+}
+
+static void aie_update_fddma_buf(struct mtk_aie_dev *fd)
+{
+	struct aie_static_info_element *pstv = fd->st_info;
+	u8 i = 0, j = 0;
+
+	/* 19~27 */
+	fd->dma_para->fd_out_hw_pa[19][0] =
+		fd->dma_para->fd_out_hw_pa[18][1] +
+		pstv[18].fd_wdma_size[1];
+	fd->dma_para->fd_out_hw_pa[19][1] =
+		fd->dma_para->fd_out_hw_pa[19][0] +
+		pstv[19].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[20][0] =
+		fd->dma_para->fd_out_hw_pa[19][0] +
+		2 * pstv[20].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[20][1] =
+		fd->dma_para->fd_out_hw_pa[19][0] +
+		3 * pstv[20].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[21][0] =
+		fd->dma_para->fd_out_hw_pa[19][0] +
+		4 * pstv[21].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[22][0] =
+		fd->dma_para->fd_out_hw_pa[19][0] +
+		pstv[19].fd_wdma_size[0] +
+		pstv[19].fd_wdma_size[1] +
+		pstv[20].fd_wdma_size[0] +
+		pstv[20].fd_wdma_size[1] +
+		pstv[21].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[22][1] =
+		fd->dma_para->fd_out_hw_pa[22][0] +
+		pstv[22].fd_wdma_size[0] +
+		pstv[22].fd_wdma_size[2] +
+		pstv[23].fd_wdma_size[0] +
+		pstv[23].fd_wdma_size[2] +
+		pstv[24].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[22][2] =
+		fd->dma_para->fd_out_hw_pa[22][0] +
+		pstv[22].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[22][3] =
+		fd->dma_para->fd_out_hw_pa[22][1] +
+		pstv[22].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[23][0] =
+		fd->dma_para->fd_out_hw_pa[22][0] +
+		2 * pstv[23].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[23][1] =
+		fd->dma_para->fd_out_hw_pa[22][1] +
+		2 * pstv[23].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[23][2] =
+		fd->dma_para->fd_out_hw_pa[22][0] +
+		3 * pstv[23].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[23][3] =
+		fd->dma_para->fd_out_hw_pa[22][1] +
+		3 * pstv[23].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[24][0] =
+		fd->dma_para->fd_out_hw_pa[22][0] +
+		4 * pstv[24].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[24][1] =
+		fd->dma_para->fd_out_hw_pa[22][1] +
+		4 * pstv[24].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[25][0] =
+		fd->dma_para->fd_out_hw_pa[22][1] +
+		pstv[22].fd_wdma_size[1] +
+		pstv[22].fd_wdma_size[3] +
+		pstv[23].fd_wdma_size[1] +
+		pstv[23].fd_wdma_size[3] +
+		pstv[24].fd_wdma_size[1];
+	fd->dma_para->fd_out_hw_pa[25][1] =
+		fd->dma_para->fd_out_hw_pa[25][0] +
+		pstv[25].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[26][0] =
+		fd->dma_para->fd_out_hw_pa[25][0] +
+		2 * pstv[26].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[26][1] =
+		fd->dma_para->fd_out_hw_pa[25][0] +
+		3 * pstv[26].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[27][0] =
+		fd->dma_para->fd_out_hw_pa[25][0] +
+		4 * pstv[27].out_xsize_plus_1;
+
+	/* 48~56 */
+	fd->dma_para->fd_out_hw_pa[48][0] =
+		fd->dma_para->fd_out_hw_pa[47][1] +
+		pstv[47].fd_wdma_size[1];
+	fd->dma_para->fd_out_hw_pa[48][1] =
+		fd->dma_para->fd_out_hw_pa[48][0] +
+		pstv[48].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[49][0] =
+		fd->dma_para->fd_out_hw_pa[48][0] +
+		2 * pstv[49].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[49][1] =
+		fd->dma_para->fd_out_hw_pa[48][0] +
+		3 * pstv[49].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[50][0] =
+		fd->dma_para->fd_out_hw_pa[48][0] +
+		4 * pstv[50].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[51][0] =
+		fd->dma_para->fd_out_hw_pa[48][0] +
+		pstv[48].fd_wdma_size[0] +
+		pstv[48].fd_wdma_size[1] +
+		pstv[49].fd_wdma_size[0] +
+		pstv[49].fd_wdma_size[1] +
+		pstv[50].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[51][1] =
+		fd->dma_para->fd_out_hw_pa[51][0] +
+		pstv[51].fd_wdma_size[0] +
+		pstv[51].fd_wdma_size[2] +
+		pstv[52].fd_wdma_size[0] +
+		pstv[52].fd_wdma_size[2] +
+		pstv[53].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[51][2] =
+		fd->dma_para->fd_out_hw_pa[51][0] +
+		pstv[51].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[51][3] =
+		fd->dma_para->fd_out_hw_pa[51][1] +
+		pstv[51].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[52][0] =
+		fd->dma_para->fd_out_hw_pa[51][0] +
+		2 * pstv[52].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[52][1] =
+		fd->dma_para->fd_out_hw_pa[51][1] +
+		2 * pstv[52].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[52][2] =
+		fd->dma_para->fd_out_hw_pa[51][0] +
+		3 * pstv[52].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[52][3] =
+		fd->dma_para->fd_out_hw_pa[51][1] +
+		3 * pstv[52].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[53][0] =
+		fd->dma_para->fd_out_hw_pa[51][0] +
+		4 * pstv[53].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[53][1] =
+		fd->dma_para->fd_out_hw_pa[51][1] +
+		4 * pstv[53].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[54][0] =
+		fd->dma_para->fd_out_hw_pa[51][1] +
+		pstv[51].fd_wdma_size[1] +
+		pstv[51].fd_wdma_size[3] +
+		pstv[52].fd_wdma_size[1] +
+		pstv[52].fd_wdma_size[3] +
+		pstv[53].fd_wdma_size[1];
+	fd->dma_para->fd_out_hw_pa[54][1] =
+		fd->dma_para->fd_out_hw_pa[54][0] +
+		pstv[54].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[55][0] =
+		fd->dma_para->fd_out_hw_pa[54][0] +
+		2 * pstv[55].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[55][1] =
+		fd->dma_para->fd_out_hw_pa[54][0] +
+		3 * pstv[55].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[56][0] =
+		fd->dma_para->fd_out_hw_pa[54][0] +
+		4 * pstv[56].out_xsize_plus_1;
+	/* 77~85 */
+	fd->dma_para->fd_out_hw_pa[77][0] =
+		fd->dma_para->fd_out_hw_pa[76][1] +
+		pstv[76].fd_wdma_size[1];
+	fd->dma_para->fd_out_hw_pa[77][1] =
+		fd->dma_para->fd_out_hw_pa[77][0] +
+		pstv[77].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[78][0] =
+		fd->dma_para->fd_out_hw_pa[77][0] +
+		2 * pstv[78].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[78][1] =
+		fd->dma_para->fd_out_hw_pa[77][0] +
+		3 * pstv[78].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[79][0] =
+		fd->dma_para->fd_out_hw_pa[77][0] +
+		4 * pstv[79].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[80][0] =
+		fd->dma_para->fd_out_hw_pa[77][0] +
+		pstv[77].fd_wdma_size[0] +
+		pstv[77].fd_wdma_size[1] +
+		pstv[78].fd_wdma_size[0] +
+		pstv[78].fd_wdma_size[1] +
+		pstv[79].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[80][1] =
+		fd->dma_para->fd_out_hw_pa[80][0] +
+		pstv[80].fd_wdma_size[0] +
+		pstv[80].fd_wdma_size[2] +
+		pstv[81].fd_wdma_size[0] +
+		pstv[81].fd_wdma_size[2] +
+		pstv[82].fd_wdma_size[0];
+	fd->dma_para->fd_out_hw_pa[80][2] =
+		fd->dma_para->fd_out_hw_pa[80][0] +
+		pstv[80].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[80][3] =
+		fd->dma_para->fd_out_hw_pa[80][1] +
+		pstv[80].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[81][0] =
+		fd->dma_para->fd_out_hw_pa[80][0] +
+		2 * pstv[81].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[81][1] =
+		fd->dma_para->fd_out_hw_pa[80][1] +
+		2 * pstv[81].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[81][2] =
+		fd->dma_para->fd_out_hw_pa[80][0] +
+		3 * pstv[81].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[81][3] =
+		fd->dma_para->fd_out_hw_pa[80][1] +
+		3 * pstv[81].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[82][0] =
+		fd->dma_para->fd_out_hw_pa[80][0] +
+		4 * pstv[82].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[82][1] =
+		fd->dma_para->fd_out_hw_pa[80][1] +
+		4 * pstv[82].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[83][0] =
+		fd->dma_para->fd_out_hw_pa[80][1] +
+		pstv[80].fd_wdma_size[1] +
+		pstv[80].fd_wdma_size[3] +
+		pstv[81].fd_wdma_size[1] +
+		pstv[81].fd_wdma_size[3] +
+		pstv[82].fd_wdma_size[1];
+	fd->dma_para->fd_out_hw_pa[83][1] =
+		fd->dma_para->fd_out_hw_pa[83][0] +
+		pstv[83].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[84][0] =
+		fd->dma_para->fd_out_hw_pa[83][0] +
+		2 * pstv[84].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[84][1] =
+		fd->dma_para->fd_out_hw_pa[83][0] +
+		3 * pstv[84].out_xsize_plus_1;
+	fd->dma_para->fd_out_hw_pa[85][0] =
+		fd->dma_para->fd_out_hw_pa[83][0] +
+		4 * pstv[85].out_xsize_plus_1;
+
+	/* VA : except 28, 57, 86 */
+	/* 0~86 */
+	fd->dma_para->fd_out_hw_va[0][0] = fd->fd_dma_hw.va;
+	for (i = 1; i < FD_LOOP_NUM; i++) {
+		if (i == RPN2_LOOP_NUM || i == RPN1_LOOP_NUM ||
+		    i == RPN0_LOOP_NUM)
+			continue;
+		for (j = 0; j < 4; j++) {
+			if (fd_wdma_en[i][j]) {
+				fd->dma_para->fd_out_hw_va[i][j] =
+					fd->fd_dma_hw.va +
+					fd->dma_para->fd_out_hw_pa[i][j] -
+					fd->fd_dma_hw.pa;
+			}
+		}
+	}
+}
+
+static void aie_free_dram_buf(struct mtk_aie_dev *fd)
+{
+	aie_imem_free(fd, &fd->rs_cfg_data);
+	aie_imem_free(fd, &fd->fd_cfg_data);
+	aie_imem_free(fd, &fd->yuv2rgb_cfg_data);
+}
+
+static void aie_free_output_buf(struct mtk_aie_dev *fd)
+{
+	aie_imem_free(fd, &fd->rs_output_hw);
+}
+
+static void aie_free_fddma_buf(struct mtk_aie_dev *fd)
+{
+	aie_imem_free(fd, &fd->fd_dma_hw);
+	aie_imem_free(fd, &fd->fd_kernel_hw);
+	aie_imem_free(fd, &fd->fd_dma_result_hw);
+}
+
+static int aie_copy_fw(struct mtk_aie_dev *fd, const char *name, void *buf,
+		       unsigned int size)
+{
+	int ret = -EINVAL;
+	const struct firmware *fw = NULL;
+
+	ret = request_firmware(&fw, name, fd->dev);
+	if (ret == 0) {
+		if (size >= fw->size)
+			memcpy(buf, fw->data, fw->size);
+		else
+			ret = -EINVAL;
+	}
+
+	release_firmware(fw);
+
+	return ret;
+}
+
+static int aie_load_fw(struct mtk_aie_dev *fd)
+{
+	u8 i = 0, j = 0;
+	int ret = -EINVAL;
+	char name[128] = {};
+	char *sel_folder = NULL;
+	char *mp_fw30_folder = "aie_mp_fw";
+	char *mp_fw31_folder = "aie_mp_fw31";
+
+	if (fd->variant->hw_version == 30)
+		sel_folder = mp_fw30_folder;
+	else if (fd->variant->hw_version == 31)
+		sel_folder = mp_fw31_folder;
+	else
+		return -EINVAL;
+
+	ret = sprintf(name, "%s/config/aie_fd_fd_config.bin", sel_folder);
+	if (ret < 0)
+		return ret;
+
+	ret = aie_copy_fw(fd,
+			  name,
+			  fd->base_para->fd_fd_cfg_va,
+			  fd->fd_fd_cfg_size
+		);
+	if (ret)
+		return ret;
+
+	ret = sprintf(name, "%s/config/aie_fd_rs_config.bin", sel_folder);
+	if (ret < 0)
+		return ret;
+
+	ret = aie_copy_fw(fd,
+			  name,
+			  fd->base_para->fd_rs_cfg_va,
+			  fd->fd_rs_cfg_size
+		);
+	if (ret)
+		return ret;
+
+	ret = sprintf(name, "%s/config/aie_fd_yuv2rgb_config.bin", sel_folder);
+	if (ret < 0)
+		return ret;
+
+	ret = aie_copy_fw(fd,
+			  name,
+			  fd->base_para->fd_yuv2rgb_cfg_va,
+			  fd->fd_yuv2rgb_cfg_size
+		);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < FD_LOOP_NUM; i++) {
+		for (j = 0; j < KERNEL_RDMA_RA_NUM; j++) {
+			if (fd_ker_rdma_size[i][j]) {
+				ret = sprintf(name,
+					      "%s/kernel/aie_fd_kernel_bias_loop%02d_%d.bin",
+					      sel_folder,
+					      i,
+					      j
+					);
+				if (ret < 0)
+					return ret;
+
+				ret = aie_copy_fw(fd,
+						  name,
+						  fd->dma_para->fd_kernel_va[i][j],
+						  fd_ker_rdma_size[i][j]
+					);
+				if (ret)
+					return ret;
+			}
+		}
+	}
+
+	return ret;
+}
+
+static void aie_reset_output_buf(struct mtk_aie_dev *fd,
+				 struct aie_enq_info *aie_cfg)
+{
+	u8 i;
+
+	if (aie_cfg->sel_mode == FDMODE) {
+		/* Only the three planes of level 0 are written by this mode. */
+		for (i = 0; i < COLOR_NUM; i++)
+			memset(fd->base_para->rs_pym_rst_va[0][i], 0,
+			       fd->rs_pym_out_size[0]);
+		memset(fd->dma_para->fd_out_hw_va[RPN0_LOOP_NUM][0], 0,
+		       RESULT_SIZE);
+		memset(fd->dma_para->fd_out_hw_va[RPN1_LOOP_NUM][0], 0,
+		       RESULT_SIZE);
+		memset(fd->dma_para->fd_out_hw_va[RPN2_LOOP_NUM][0], 0,
+		       RESULT_SIZE);
+	}
+}
+
+static int aie_update_cfg(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
+{
+	int crop_width = 0;
+	int crop_height = 0;
+
+	crop_width = aie_cfg->src_img_width;
+	crop_height = aie_cfg->src_img_height;
+
+	if (aie_cfg->en_roi) {
+		crop_width = dif_x(aie_cfg) + 1;
+		crop_height = dif_y(aie_cfg) + 1;
+	}
+
+	if (crop_width == 0 || crop_height == 0) {
+		dev_err(fd->dev, "AIE error:crop size is wrong");
+		return -EINVAL;
+	}
+
+	if (aie_cfg->en_padding) {
+		crop_width = crop_width + aie_cfg->src_padding.right +
+			     aie_cfg->src_padding.left;
+		crop_height = crop_height + aie_cfg->src_padding.up +
+			      aie_cfg->src_padding.down;
+	}
+
+	if (aie_cfg->sel_mode == FDMODE) {
+		fd->base_para->sel_mode = aie_cfg->sel_mode;
+		fd->base_para->crop_width = crop_width;
+		fd->base_para->crop_height = crop_height;
+		fd->base_para->src_img_addr = aie_cfg->src_img_addr;
+		fd->base_para->src_img_addr_uv = aie_cfg->src_img_addr_uv;
+		fd->base_para->img_width = aie_cfg->src_img_width;
+		fd->base_para->img_height = aie_cfg->src_img_height;
+		fd->base_para->src_img_fmt = aie_cfg->src_img_fmt;
+		fd->base_para->rotate_degree = aie_cfg->rotate_degree;
+	}
+
+	return 0;
+}
+
+static int aie_config_y2r(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
+			  int mode)
+{
+	struct aie_yuv2rgb_config *cfg = NULL;
+	u32 img_addr = 0;
+	u32 img_addr_UV = 0;
+	u32 img_off = 0;
+	u32 img_off_uv = 0;
+	u32 srcbuf, srcbuf_UV = 0;
+	u16 xmag_0 = 0, ymag_0 = 0;
+	u16 pym0_out_w = 0;
+	u16 pym0_out_h = 0;
+	u16 stride_pym0_out_w = 0;
+	u16 sr_crp_w = 0;
+	u16 sr_crp_h = 0;
+	u32 y1_stride = 0;
+	bool co2 = false;
+
+	if (!aie_cfg->en_roi) {
+		img_off = 0;
+		img_off_uv = 0;
+	} else {
+		switch (aie_cfg->src_img_fmt) {
+		case FMT_MONO:
+		case FMT_YUV_2P:
+		case FMT_YVU_2P:
+			y1_stride = aie_cfg->src_img_stride * aie_cfg->src_roi.y1;
+			img_off = y1_stride + aie_cfg->src_roi.x1;
+			img_off_uv = img_off;
+			break;
+		case FMT_YUV420_2P:
+		case FMT_YUV420_1P:
+			y1_stride = aie_cfg->src_img_stride * aie_cfg->src_roi.y1;
+			img_off = y1_stride + aie_cfg->src_roi.x1;
+			img_off_uv = y1_stride / 2 + aie_cfg->src_roi.x1;
+			break;
+		case FMT_YUYV:
+		case FMT_YVYU:
+		case FMT_UYVY:
+		case FMT_VYUY:
+			y1_stride = aie_cfg->src_img_stride * aie_cfg->src_roi.y1;
+			img_off = y1_stride + aie_cfg->src_roi.x1 * 2;
+			img_off_uv = img_off;
+			break;
+		default:
+			dev_err(fd->dev, "AIE error: Unsupport input format %d",
+				aie_cfg->src_img_fmt);
+			return -EINVAL;
+		}
+	}
+
+	img_addr = aie_cfg->src_img_addr + img_off;
+	img_addr_UV = aie_cfg->src_img_addr_uv + img_off_uv;
+
+	srcbuf = img_addr;
+	if (aie_cfg->src_img_fmt == FMT_YUV420_2P ||
+	    aie_cfg->src_img_fmt == FMT_YUV420_1P ||
+	    aie_cfg->src_img_fmt == FMT_YUV_2P ||
+	    aie_cfg->src_img_fmt == FMT_YVU_2P)
+		srcbuf_UV = img_addr_UV;
+	else
+		srcbuf_UV = 0;
+
+	if (mode == FDMODE) {
+		sr_crp_w = fd->base_para->crop_width;
+		sr_crp_h = fd->base_para->crop_height;
+		cfg = fd->base_para->fd_yuv2rgb_cfg_va;
+		pym0_out_w = fd->base_para->pyramid_width;
+	}
+
+	pym0_out_h = pym0_out_w * sr_crp_h / sr_crp_w;
+
+	if (pym0_out_w != 0) {
+		xmag_0 = 512 * sr_crp_w / pym0_out_w;
+		ymag_0 = xmag_0;
+	}
+
+	cfg->src_format = aie_cfg->src_img_fmt;
+	if (aie_cfg->src_img_fmt == FMT_YUV420_2P ||
+	    aie_cfg->src_img_fmt == FMT_YUV420_1P)
+		cfg->src_format = 0x3;
+
+	cfg->input_img_ht = sr_crp_h;
+	cfg->input_img_wd = sr_crp_w;
+	cfg->output_img_ht = pym0_out_h;
+	cfg->output_img_wd = pym0_out_w;
+
+	switch (aie_cfg->src_img_fmt) {
+	case FMT_YUV_2P:
+	case FMT_YVU_2P:
+		cfg->ra_0_en = 1;
+		cfg->ra_1_en = 1;
+		cfg->in0_bus_size = 1;
+		cfg->in1_bus_size = 1;
+		break;
+	case FMT_MONO:
+		cfg->ra_0_en = 1;
+		cfg->ra_1_en = 0;
+		cfg->in0_bus_size = 0;
+		cfg->in1_bus_size = 0;
+		break;
+	case FMT_YUYV:
+	case FMT_YVYU:
+	case FMT_UYVY:
+	case FMT_VYUY:
+		cfg->ra_0_en = 1;
+		cfg->ra_1_en = 0;
+		cfg->in0_bus_size = 3;
+		cfg->in1_bus_size = 3;
+		break;
+	}
+
+	if (aie_cfg->src_img_fmt == FMT_YUV420_2P ||
+	    aie_cfg->src_img_fmt == FMT_YUV420_1P) {
+		co2 = true;
+		cfg->ra_0_en = 1;
+		cfg->ra_1_en = 1;
+		cfg->in0_bus_size = 0;
+		cfg->in1_bus_size = 0;
+	}
+
+	if (aie_cfg->en_roi) {
+		cfg->in0_xsize = dif_x(aie_cfg);
+		cfg->in0_ysize = dif_y(aie_cfg);
+		if (co2) {
+			cfg->in1_xsize = dif_x(aie_cfg);
+			cfg->in1_ysize = dif_y(aie_cfg) / 2;
+		} else {
+			cfg->in1_xsize = dif_x(aie_cfg);
+			cfg->in1_ysize = dif_y(aie_cfg);
+		}
+	} else {
+		cfg->in0_xsize = sr_crp_w - 1;
+		cfg->in0_ysize = sr_crp_h - 1;
+		cfg->in1_xsize = sr_crp_w - 1;
+		cfg->in1_ysize = co2 ? sr_crp_h / 2 - 1 : sr_crp_h - 1;
+	}
+	if (aie_cfg->src_img_fmt == FMT_YUYV ||
+	    aie_cfg->src_img_fmt == FMT_YVYU ||
+	    aie_cfg->src_img_fmt == FMT_UYVY ||
+	    aie_cfg->src_img_fmt == FMT_VYUY) {
+		if (aie_cfg->en_roi) {
+			cfg->in0_xsize = 2 * (dif_x(aie_cfg) + 1) - 1;
+			cfg->in1_xsize = 2 * (dif_x(aie_cfg) + 1) - 1;
+		} else {
+			cfg->in0_xsize = 2 * sr_crp_w - 1;
+			cfg->in1_xsize = 2 * sr_crp_w - 1;
+		}
+	}
+
+	cfg->in0_stride = aie_cfg->src_img_stride;
+	cfg->in1_stride = aie_cfg->src_img_stride;
+
+	cfg->c02_en = co2;
+	cfg->c02_crop_xstart = 0;
+	cfg->c02_crop_ystart = 0;
+	cfg->c02_crop_xend = aie_cfg->en_roi ? dif_x(aie_cfg) : sr_crp_w - 1;
+	cfg->c02_crop_yend = aie_cfg->en_roi ? dif_y(aie_cfg) : sr_crp_h - 1;
+
+	stride_pym0_out_w = round_up(pym0_out_w, 8);
+
+	cfg->out0_xsize = pym0_out_w - 1;
+	cfg->out0_ysize = pym0_out_h - 1;
+	cfg->out1_xsize = pym0_out_w - 1;
+	cfg->out1_ysize = pym0_out_h - 1;
+	cfg->out2_xsize = pym0_out_w - 1;
+	cfg->out2_ysize = pym0_out_h - 1;
+	cfg->out0_stride = stride_pym0_out_w;
+	cfg->out1_stride = stride_pym0_out_w;
+	cfg->out2_stride = stride_pym0_out_w;
+
+	if (aie_cfg->en_padding) {
+		cfg->padding_en = 1;
+		cfg->padding_up = aie_cfg->src_padding.up;
+		cfg->padding_down = aie_cfg->src_padding.down;
+		cfg->padding_left = aie_cfg->src_padding.left;
+		cfg->padding_right = aie_cfg->src_padding.right;
+	} else {
+		cfg->padding_en = 0;
+		cfg->padding_up = 0;
+		cfg->padding_down = 0;
+		cfg->padding_left = 0;
+		cfg->padding_right = 0;
+	}
+
+	cfg->in_fm_base_adr[0] = srcbuf;
+	cfg->in_fm_base_adr[1] = srcbuf_UV;
+
+	cfg->out_fm_base_adr[0] = (u32)fd->base_para->rs_pym_rst_pa[0][0];
+	cfg->out_fm_base_adr[1] = (u32)fd->base_para->rs_pym_rst_pa[0][1];
+	cfg->out_fm_base_adr[2] = (u32)fd->base_para->rs_pym_rst_pa[0][2];
+
+	cfg->fdrz_x_mag = xmag_0;
+	cfg->fdrz_y_mag = ymag_0;
+
+	if (sr_crp_w >= pym0_out_w) {
+		cfg->rs_sel = 0;
+		cfg->srz_hori_en = 0;
+		cfg->srz_vert_en = 0;
+		cfg->srz_output_wait_en = 0;
+		cfg->srz_hori_step = 0;
+		cfg->srz_vert_step = 0;
+	} else {
+		cfg->rs_sel = 1;
+		cfg->srz_hori_en = 1;
+		cfg->srz_vert_en = 1;
+		cfg->srz_output_wait_en = 1;
+		cfg->srz_hori_step = ((sr_crp_w - 1) << SRZ_STEP_FRAC_BITS) /
+				     (pym0_out_w - 1);
+		cfg->srz_vert_step = ((sr_crp_h - 1) << SRZ_STEP_FRAC_BITS) /
+				     (pym0_out_h - 1);
+	}
+
+	if (fd->variant->hw_version == 31) {
+		cfg->reserved[0] = 0x02020202;
+		cfg->reserved[1] = 0x02020202;
+	}
+
+	return 0;
+}
+
+static int aie_config_rs(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
+{
+	struct aie_rs_config *rs_tbl[2] = { NULL, NULL };
+	u16 xmag_0 = 0, ymag_0 = 0;
+	u16 pym_out_w[3] = { 0, 0, 0 };
+	u16 pym_out_h[3] = { 0, 0, 0 };
+	u16 round_w = 0;
+	u16 sr_crp_w = 0;
+	u16 sr_crp_h = 0;
+	int i = 0;
+
+	if (aie_cfg->sel_mode == FDMODE) {
+		sr_crp_w = fd->base_para->crop_width;
+		sr_crp_h = fd->base_para->crop_height;
+	}
+
+	pym_out_w[0] = fd->base_para->pyramid_width;
+	pym_out_w[1] = pym_out_w[0] >> 1;
+	pym_out_w[2] = pym_out_w[1] >> 1;
+
+	pym_out_h[0] = pym_out_w[0] * sr_crp_h / sr_crp_w;
+	pym_out_h[1] = pym_out_h[0] >> 1;
+	pym_out_h[2] = pym_out_h[1] >> 1;
+
+	for (i = 0; i < 2; i++) {
+		int k;
+
+		rs_tbl[i] = &fd->base_para->fd_rs_cfg_va[i];
+
+		for (k = 0; k < 3; k++) {
+			rs_tbl[i]->in_fm_base_adr[k] =
+				(u32)fd->base_para->rs_pym_rst_pa[i][k];
+			rs_tbl[i]->out_fm_base_adr[k] =
+				(u32)fd->base_para->rs_pym_rst_pa[i + 1][k];
+		}
+
+		rs_tbl[i]->input_img_ht = pym_out_h[i];
+		rs_tbl[i]->input_img_wd = pym_out_w[i];
+		rs_tbl[i]->output_img_ht = pym_out_h[i + 1];
+		rs_tbl[i]->output_img_wd = pym_out_w[i + 1];
+
+		for (k = 0; k < 3; k++) {
+			rs_tbl[i]->in[k].size.xsize = pym_out_w[i] - 1;
+			rs_tbl[i]->in[k].size.ysize = pym_out_h[i] - 1;
+			rs_tbl[i]->out[k].size.xsize = pym_out_w[i + 1] - 1;
+			rs_tbl[i]->out[k].size.ysize = pym_out_h[i + 1] - 1;
+			rs_tbl[i]->in[k].stride.stride = pym_out_w[i];
+		}
+
+		if (i == 0)
+			round_w = pym_out_w[i + 1];
+		else
+			round_w = round_up(pym_out_w[i + 1], 8);
+
+		for (k = 0; k < 3; k++)
+			rs_tbl[i]->out[k].stride.stride = round_w;
+
+		xmag_0 = 512 * pym_out_w[i] / pym_out_w[i + 1];
+		ymag_0 = xmag_0;
+
+		rs_tbl[i]->fdrz_x_mag = xmag_0;
+		rs_tbl[i]->fdrz_y_mag = ymag_0;
+
+		if (fd->variant->hw_version == 31) {
+			rs_tbl[i]->reserved[0] = 0x02020202;
+			rs_tbl[i]->reserved[1] = 0x02020202;
+		}
+	}
+
+	return 0;
+}
+
+static int aie_config_network(struct mtk_aie_dev *fd,
+			      struct aie_enq_info *aie_cfg)
+{
+	struct aie_fd_config *fd_cfg = NULL;
+	struct aie_fd_config *fd_cur_cfg = NULL;
+	u16 conv_width = 0;
+	u16 conv_height = 0;
+	u16 fd_xsize[4] = { 0, 0, 0, 0 };
+	u8 i = 0;
+	u8 j = 0;
+	u8 uch = 0;
+	u8 uloop = 0;
+	u16 pyramid0_out_w = 0;
+	u16 pyramid0_out_h = 0;
+	u16 pyramid1_out_h = 0;
+	u16 pyramid2_out_h = 0;
+	u16 input_height = 0;
+	u16 out_height = 0;
+	u16 out_ysize_plus_1 = 0;
+	u16 out_ysize_plus_1_stride2 = 0;
+	u32 sr_crp_w = 0;
+	u32 sr_crp_h = 0;
+	struct aie_static_info_element *pstv = fd->st_info;
+	u32 cal_x = 0;
+	u32 cal_y = 0;
+
+	if (aie_cfg->sel_mode == FDMODE) {
+		sr_crp_w = fd->base_para->crop_width;
+		sr_crp_h = fd->base_para->crop_height;
+	}
+
+	pyramid0_out_w = fd->base_para->pyramid_width;
+	pyramid0_out_h = pyramid0_out_w * sr_crp_h / sr_crp_w;
+
+	pyramid1_out_h = pyramid0_out_h / 2;
+	pyramid2_out_h = pyramid1_out_h / 2;
+
+	fd_cfg = fd->base_para->fd_fd_cfg_va;
+
+	for (i = 0; i < FD_LOOP_NUM; i++) {
+		fd_cur_cfg = &fd_cfg[i];
+		fd_cur_cfg->input_rotate = aie_cfg->rotate_degree;
+
+		if (i == 0)
+			input_height = pyramid2_out_h;
+		else if (i == (RPN2_LOOP_NUM + 1))
+			input_height = pyramid1_out_h;
+		else if (i == (RPN1_LOOP_NUM + 1))
+			input_height = pyramid0_out_h;
+		else if (fd_out_stride2_in[i] == 0)
+			input_height = out_height;
+		else
+			input_height = (out_height + 1) / 2;
+
+		if (fd_maxpool[i] == 1 && fd_stride[i] == 1)
+			out_height = DIV_ROUND_UP(input_height, 2 * fd_maxpool[i]);
+		else
+			out_height = DIV_ROUND_UP(input_height,
+						  fd_stride[i] + 2 * fd_maxpool[i]);
+
+		if (i == RPN0_LOOP_NUM || i == RPN1_LOOP_NUM ||
+		    i == RPN2_LOOP_NUM) {
+			conv_width = fd->base_para->img_width;
+			conv_height = fd->base_para->img_height;
+			fd_xsize[0] = pstv[i].img_width * 2 * 16 *
+				      anchor_en_num[i] - 1;
+			fd_xsize[3] = pstv[i].img_width * 2 * 32 *
+				      anchor_en_num[i] - 1;
+			fd_xsize[2] = fd_xsize[3];
+			fd_xsize[1] = fd_xsize[2];
+		} else {
+			conv_width = DIV_ROUND_UP(pstv[i].img_width, fd_stride[i]);
+			conv_height = DIV_ROUND_UP(input_height, fd_stride[i]);
+
+			fd_xsize[3] = pstv[i].input_xsize_plus_1 - 1;
+			fd_xsize[2] = fd_xsize[3];
+			fd_xsize[1] = fd_xsize[2];
+			fd_xsize[0] = fd_xsize[1];
+		}
+
+		fd_cur_cfg->conv_width_mod6 = conv_width % 6;
+		fd_cur_cfg->conv_img_ht = conv_height;
+		fd_cur_cfg->conv_img_wd = conv_width;
+		fd_cur_cfg->input_img_ht = input_height;
+		fd_cur_cfg->input_img_wd = pstv[i].img_width;
+		fd_cur_cfg->output_img_ht = out_height;
+		fd_cur_cfg->output_img_wd = pstv[i].out_width;
+
+		if (fd_rdma_en[i][0][0] != -1) {
+			for (j = 0; j < 4; j++) {
+				fd_cur_cfg->in[j].size.xsize = fd_xsize[j];
+				fd_cur_cfg->in[j].size.ysize = input_height - 1;
+				fd_cur_cfg->in[j].stride.stride = fd_xsize[j] + 1;
+			}
+		}
+
+		out_ysize_plus_1 = out_height - 1;
+		out_ysize_plus_1_stride2 = (out_height + 1) / 2 - 1;
+
+		for (j = 0; j < OUTPUT_WDMA_WRA_NUM; j++) {
+			if (!fd_wdma_en[i][j])
+				continue;
+
+			if (out_stride_size[i][j] == 1) {
+				fd_cur_cfg->out[j].size.xsize =
+					pstv[i].out_xsize_plus_1 - 1;
+				fd_cur_cfg->out[j].size.ysize = out_ysize_plus_1;
+				fd_cur_cfg->out[j].stride.stride =
+					pstv[i].out_stride;
+			} else if (out_stride_size[i][j] == 2) {
+				fd_cur_cfg->out[j].size.xsize =
+					pstv[i].out_xsize_plus_1_stride2 - 1;
+				fd_cur_cfg->out[j].size.ysize =
+					out_ysize_plus_1_stride2;
+				fd_cur_cfg->out[j].stride.stride =
+					pstv[i].out_stride_stride2;
+			}
+		}
+
+		if (i == RPN0_LOOP_NUM || i == RPN1_LOOP_NUM ||
+		    i == RPN2_LOOP_NUM)
+			fd_cur_cfg->rpn_anchor_thrd =
+				fd->base_para->rpn_anchor_thrd;
+
+		if (i == RPN0_LOOP_NUM) {
+			cal_x = ((sr_crp_w << 10) * 100 /
+				 (int)fd->base_para->pyramid_width) >> 10;
+			cal_y = cal_x * 512 / 100;
+			fd_cur_cfg->image_coord_scale = cal_y;
+			fd_cur_cfg->image_coord_x_ofst = 0;
+			fd_cur_cfg->image_coord_y_ofst = 0;
+			if (aie_cfg->en_roi) {
+				fd_cur_cfg->image_coord_x_ofst =
+					aie_cfg->src_roi.x1 -
+					aie_cfg->src_padding.left;
+				fd_cur_cfg->image_coord_y_ofst =
+					aie_cfg->src_roi.y1 -
+					aie_cfg->src_padding.up;
+			}
+		} else if (i == RPN1_LOOP_NUM) {
+			cal_x = ((sr_crp_w << 10) * 100 /
+				 (int)fd->base_para->pyramid_width) >> 10;
+			cal_y = cal_x * 2 * 512 / 100;
+			fd_cur_cfg->image_coord_scale = cal_y;
+			fd_cur_cfg->image_coord_x_ofst = 0;
+			fd_cur_cfg->image_coord_y_ofst = 0;
+			if (aie_cfg->en_roi) {
+				fd_cur_cfg->image_coord_x_ofst =
+					aie_cfg->src_roi.x1 -
+					aie_cfg->src_padding.left;
+				fd_cur_cfg->image_coord_y_ofst =
+					aie_cfg->src_roi.y1 -
+					aie_cfg->src_padding.up;
+			}
+		} else if (i == RPN2_LOOP_NUM) {
+			cal_x = ((sr_crp_w << 10) * 100 /
+				 (int)fd->base_para->pyramid_width) >> 10;
+			cal_y = cal_x * 4 * 512 / 100;
+			fd_cur_cfg->image_coord_scale = cal_y;
+			fd_cur_cfg->image_coord_x_ofst = 0;
+			fd_cur_cfg->image_coord_y_ofst = 0;
+			if (aie_cfg->en_roi) {
+				fd_cur_cfg->image_coord_x_ofst =
+					aie_cfg->src_roi.x1 -
+					aie_cfg->src_padding.left;
+				fd_cur_cfg->image_coord_y_ofst =
+					aie_cfg->src_roi.y1 -
+					aie_cfg->src_padding.up;
+			}
+		}
+
+		/* IN_FM_BASE_ADR */
+		if (i == 0) {
+			for (j = 0; j < 3; j++)
+				fd_cur_cfg->in_fm_base_adr[j] =
+					(u32)fd->base_para->rs_pym_rst_pa[2][j];
+		} else if (i == (RPN2_LOOP_NUM + 1)) {
+			for (j = 0; j < 3; j++)
+				fd_cur_cfg->in_fm_base_adr[j] =
+					(u32)fd->base_para->rs_pym_rst_pa[1][j];
+		} else if (i == (RPN1_LOOP_NUM + 1)) {
+			for (j = 0; j < 3; j++)
+				fd_cur_cfg->in_fm_base_adr[j] =
+					(u32)fd->base_para->rs_pym_rst_pa[0][j];
+		} else {
+			for (j = 0; j < INPUT_WDMA_WRA_NUM; j++) {
+				if (fd_rdma_en[i][j][0] == -1)
+					continue;
+				uloop = fd_rdma_en[i][j][0];
+				uch = fd_rdma_en[i][j][1];
+				fd_cur_cfg->in_fm_base_adr[j] =
+					(u32)fd->dma_para->fd_out_hw_pa[uloop][uch];
+			}
+		}
+
+		/* OUT_FM_BASE_ADR */
+		for (j = 0; j < OUTPUT_WDMA_WRA_NUM; j++) {
+			if (fd_wdma_en[i][j])
+				fd_cur_cfg->out_fm_base_adr[j] =
+					(u32)fd->dma_para->fd_out_hw_pa[i][j];
+		}
+
+		/* KERNEL_BASE_ADR */
+		for (j = 0; j < KERNEL_RDMA_RA_NUM; j++) {
+			if (fd_ker_rdma_size[i][j])
+				fd_cur_cfg->kernel_base_adr[j] =
+					(u32)fd->dma_para->fd_kernel_pa[i][j];
+		}
+
+		if (fd->variant->hw_version == 31) {
+			fd_cur_cfg->con_in_ba_msb = 0x02020202;
+			fd_cur_cfg->con_out_ba_msb = 0x02020202;
+			fd_cur_cfg->con_kernel_ba_msb = 0x00000202;
+		}
+	}
+
+	return 0;
+}
+
+static int aie_config_dram(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
+{
+	int ret = -EINVAL;
+
+	if (aie_cfg->sel_mode == FDMODE) {
+		ret = aie_config_y2r(fd, aie_cfg, aie_cfg->sel_mode);
+		if (ret)
+			return ret;
+
+		ret = aie_config_rs(fd, aie_cfg);
+		if (ret)
+			return ret;
+
+		ret = aie_config_network(fd, aie_cfg);
+		if (ret)
+			return ret;
+	}
+
+	return ret;
+}
+
+void aie_reset(struct mtk_aie_dev *fd)
+{
+	writel(0x30000, fd->fd_base + AIE_START_REG);
+	writel(0x0, fd->fd_base + AIE_START_REG);
+}
+
+int aie_init(struct mtk_aie_dev *fd, struct v4l2_mtk_aie_init *user_init)
+{
+	int ret = -ENOMEM;
+	int i = 0, j = 0;
+
+	if (!user_init->pyramid_width || !user_init->pyramid_height ||
+	    user_init->pyramid_width > MTK_FD_OUTPUT_MAX_WIDTH ||
+	    user_init->pyramid_height > MTK_FD_OUTPUT_MAX_HEIGHT) {
+		dev_err(fd->dev, "invalid pyramid size %ux%u\n",
+			user_init->pyramid_width, user_init->pyramid_height);
+		return -EINVAL;
+	}
+
+	/* Already set up: nothing to do, the buffers are still allocated. */
+	if (fd->fd_state & STATE_INIT)
+		return 0;
+
+	fd->fd_state &= ~STATE_INIT;
+	fd->fd_mem_size = 0;
+
+	fd->base_para = kmalloc_obj(*fd->base_para);
+	if (!fd->base_para)
+		goto kmalloc_fail;
+
+	fd->dma_para = kmalloc_obj(*fd->dma_para);
+	if (!fd->dma_para)
+		goto kmalloc_fail;
+
+	fd->base_para->rpn_anchor_thrd =
+		(signed short)(user_init->feature_threshold & 0x0000FFFF);
+	fd->base_para->pyramid_width = user_init->pyramid_width;
+	fd->base_para->pyramid_height = user_init->pyramid_height;
+	fd->base_para->max_pyramid_width = user_init->pyramid_width;
+	fd->base_para->max_pyramid_height = user_init->pyramid_height;
+
+	fd->base_para->fd_fd_cfg_va = NULL;
+	fd->base_para->fd_rs_cfg_va = NULL;
+	fd->base_para->fd_yuv2rgb_cfg_va = NULL;
+	for (i = 0; i < PYM_NUM; i++)
+		for (j = 0; j < COLOR_NUM; j++)
+			fd->base_para->rs_pym_rst_va[i][j] = NULL;
+
+	memset(fd->st_info, 0, sizeof(fd->st_info));
+	aie_init_table(fd, fd->base_para->max_pyramid_width,
+		       fd->base_para->max_pyramid_height);
+	aie_update_buf_params(fd,
+			      user_init->max_img_width ?: MTK_FD_OUTPUT_MAX_WIDTH,
+			      user_init->max_img_height ?: MTK_FD_OUTPUT_MAX_HEIGHT);
+	ret = aie_alloc_dram_buf(fd);
+	if (ret)
+		goto free_all;
+
+	ret = aie_alloc_output_buf(fd);
+	if (ret)
+		goto free_all;
+
+	ret = aie_alloc_fddma_buf(fd);
+	if (ret)
+		goto free_all;
+
+	aie_arrange_fddma_buf(fd);
+	aie_arrange_kernel_buf(fd);
+	aie_arrange_result_dma_buf(fd);
+
+	ret = aie_load_fw(fd);
+	if (ret) {
+		dev_err(fd->dev, "Failed to load aie fw\n");
+		goto free_all;
+	}
+
+	fd->fd_state |= STATE_INIT;
+
+	dev_info(fd->dev, "%s: fd_mem_size(%d)\n", __func__, fd->fd_mem_size);
+
+	return ret;
+
+free_all:
+	aie_free_dram_buf(fd);
+	aie_free_output_buf(fd);
+	aie_free_fddma_buf(fd);
+
+kmalloc_fail:
+	kfree(fd->base_para);
+	kfree(fd->dma_para);
+	fd->base_para = NULL;
+	fd->dma_para = NULL;
+
+	dev_err(fd->dev, "Failed to init aie\n");
+
+	return ret;
+}
+
+void aie_uninit(struct mtk_aie_dev *fd)
+{
+	fd->fd_state &= ~STATE_INIT;
+
+	aie_free_dram_buf(fd);
+	aie_free_output_buf(fd);
+	aie_free_fddma_buf(fd);
+
+	kfree(fd->base_para);
+	kfree(fd->dma_para);
+	fd->base_para = NULL;
+	fd->dma_para = NULL;
+}
+
+/* Validate everything user space controls before it is used as an index. */
+static int aie_check_cfg(struct mtk_aie_dev *fd, const struct aie_enq_info *cfg)
+{
+	const struct v4l2_mtk_aie_roi *roi = &cfg->src_roi;
+	u32 crop_w, crop_h, pym_w, pym_h;
+
+	if (cfg->sel_mode != FDMODE)
+		return -EINVAL;
+
+	if (cfg->rotate_degree > V4L2_MTK_AIE_ROT_180)
+		return -EINVAL;
+
+	/* The hardware image and pyramid size fields are 11 bits wide. */
+	if (cfg->src_img_width > MTK_FD_OUTPUT_MAX_WIDTH ||
+	    cfg->src_img_height > MTK_FD_OUTPUT_MAX_HEIGHT)
+		return -EINVAL;
+
+	if (cfg->en_roi) {
+		if (roi->x1 > roi->x2 || roi->y1 > roi->y2 ||
+		    roi->x2 >= cfg->src_img_width ||
+		    roi->y2 >= cfg->src_img_height)
+			return -EINVAL;
+	}
+
+	if (cfg->en_padding &&
+	    (cfg->src_padding.left > 0x1FF || cfg->src_padding.right > 0x1FF ||
+	     cfg->src_padding.up > 0x1FF || cfg->src_padding.down > 0x1FF))
+		return -EINVAL;
+
+	/*
+	 * The resizer step divides by the output size minus one, so an up-scaled
+	 * pyramid level of a single line would divide by zero. Reject it here.
+	 */
+	crop_w = cfg->en_roi ? dif_x(cfg) + 1 : cfg->src_img_width;
+	crop_h = cfg->en_roi ? dif_y(cfg) + 1 : cfg->src_img_height;
+	if (cfg->en_padding) {
+		crop_w += cfg->src_padding.left + cfg->src_padding.right;
+		crop_h += cfg->src_padding.up + cfg->src_padding.down;
+	}
+	if (!crop_w || !crop_h ||
+	    crop_w > MTK_FD_OUTPUT_MAX_WIDTH ||
+	    crop_h > MTK_FD_OUTPUT_MAX_HEIGHT)
+		return -EINVAL;
+
+	if (cfg->pyramid_base_width)
+		pym_w = cfg->pyramid_base_width;
+	else
+		pym_w = fd->base_para->max_pyramid_width;
+	pym_h = (u32)pym_w * crop_h / crop_w;
+	if (pym_w < 2 || pym_h < 2)
+		return -EINVAL;
+	/*
+	 * The whole pyramid level is written into the first RS buffer, so it
+	 * has to fit there. A narrow but tall crop makes it much taller.
+	 */
+	if (pym_h > fd->base_para->max_pyramid_height ||
+	    (u32)pym_w * pym_h > fd->rs_pym_out_size[0])
+		return -EINVAL;
+
+	return 0;
+}
+
+int aie_prepare(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
+{
+	int ret = -EINVAL;
+
+	if (aie_check_cfg(fd, aie_cfg)) {
+		dev_err(fd->dev, "invalid AIE parameters\n");
+		return ret;
+	}
+
+	memset(&fd->reg_cfg, 0, sizeof(struct aie_reg_cfg));
+
+	/*
+	 * The pyramid layout belongs to face detection; the attribute engine
+	 * uses a fixed one and must not disturb the FD state.
+	 */
+	if (aie_cfg->sel_mode != FDMODE)
+		goto skip_pyramid;
+
+	if (aie_cfg->pyramid_base_width == 0) {
+		fd->base_para->pyramid_width = fd->base_para->max_pyramid_width;
+		fd->base_para->pyramid_height =
+			fd->base_para->max_pyramid_height;
+		fd->base_para->number_of_pyramid = 3;
+		/* The rest of the path reads this field, keep them in step. */
+		aie_cfg->number_of_pyramid = 3;
+	} else {
+		if (aie_cfg->pyramid_base_width >
+			    fd->base_para->max_pyramid_width ||
+		    aie_cfg->pyramid_base_height >
+			    fd->base_para->max_pyramid_height ||
+		    aie_cfg->number_of_pyramid > 3 ||
+		    aie_cfg->number_of_pyramid <= 0) {
+			dev_err(fd->dev,
+				"err: base w: %d h: %d num: %d\n",
+				aie_cfg->pyramid_base_width,
+				aie_cfg->pyramid_base_height,
+				aie_cfg->number_of_pyramid
+			);
+			dev_err(fd->dev,
+				"err: max w: %d h: %d\n",
+				fd->base_para->max_pyramid_width,
+				fd->base_para->max_pyramid_height
+			);
+
+			return ret;
+		}
+
+		fd->base_para->pyramid_height =
+			fd->base_para->max_pyramid_height;
+		fd->base_para->number_of_pyramid = aie_cfg->number_of_pyramid;
+		if (aie_cfg->pyramid_base_width !=
+		    fd->base_para->pyramid_width) {
+			dev_dbg(fd->dev,
+				"pre: %d cur: %d num: %d\n",
+				fd->base_para->pyramid_width,
+				aie_cfg->pyramid_base_width,
+				fd->base_para->number_of_pyramid
+			);
+			fd->base_para->pyramid_width =
+				aie_cfg->pyramid_base_width;
+			aie_update_table(fd, fd->base_para->pyramid_width,
+					 fd->base_para->pyramid_height);
+			aie_update_fddma_buf(fd);
+		}
+	}
+
+skip_pyramid:
+	if (aie_cfg->src_img_width > fd->base_para->max_img_width ||
+	    aie_cfg->src_img_height > fd->base_para->max_img_height) {
+		dev_err(fd->dev,
+			"AIE error: Enque Size error Src_WD: %d Src_HT: %d\n",
+			aie_cfg->src_img_width,
+			aie_cfg->src_img_height
+		);
+
+		dev_err(fd->dev,
+			"AIE error: MAX_Src_WD: %d MAX_Src_HT: %d\n",
+			fd->base_para->max_img_width,
+			fd->base_para->max_img_height
+		);
+		return ret;
+	}
+
+	aie_reset_output_buf(fd, aie_cfg);
+
+	fd->reg_cfg.fd_mode = aie_cfg->sel_mode;
+	if (aie_cfg->sel_mode == FDMODE) {
+		fd->reg_cfg.rs_adr = fd->base_para->fd_rs_cfg_pa;
+		fd->reg_cfg.yuv2rgb_adr = fd->base_para->fd_yuv2rgb_cfg_pa;
+		fd->reg_cfg.fd_adr = fd->base_para->fd_fd_cfg_pa +
+							 fd->variant->fd_cfg_size * 4 *
+							 FD_LOOP_NUM / 3 *
+							 (3 - aie_cfg->number_of_pyramid);
+
+	} else {
+		dev_err(fd->dev, "AIE error, Mode: %d", aie_cfg->sel_mode);
+		return ret;
+	}
+
+	ret = aie_update_cfg(fd, aie_cfg);
+	if (ret)
+		return ret;
+
+	ret = aie_config_dram(fd, aie_cfg);
+	if (ret)
+		return ret;
+
+	return ret;
+}
+
+/*
+ * Start the FD or the attribute engine. Both modes program the same set of
+ * registers; attribute mode is selected by passing nr_pyramid == 0.
+ */
+static void aie_execute_face_attr(struct mtk_aie_dev *fd, u32 nr_pyramid)
+{
+	u32 loop_num, loop_reg_val;
+
+	writel(0x0, fd->fd_base + AIE_START_REG);
+	if (nr_pyramid) {
+		writel(0x00000111, fd->fd_base + AIE_ENABLE_REG);
+		loop_num = FD_LOOP_NUM / 3 * nr_pyramid;
+		loop_reg_val = (loop_num << 8) | (nr_pyramid - 1);
+		writel(loop_reg_val, fd->fd_base + AIE_LOOP_REG);
+	} else {
+		writel(0x00000101, fd->fd_base + AIE_ENABLE_REG);
+		writel(0x00001A00, fd->fd_base + AIE_LOOP_REG);
+	}
+	writel(0x1, fd->fd_base + AIE_INT_EN_REG);
+	writel((u32)fd->reg_cfg.rs_adr, fd->fd_base + AIE_RS_CON_BASE_ADR_REG);
+	writel((u32)fd->reg_cfg.fd_adr, fd->fd_base + AIE_FD_CON_BASE_ADR_REG);
+	writel((u32)fd->reg_cfg.yuv2rgb_adr,
+	       fd->fd_base + AIE_YUV2RGB_CON_BASE_ADR_REG);
+
+	if (fd->variant->hw_version == 31) {
+		/* The base address registers only hold the low 32 bits. */
+		writel((u32)(fd->reg_cfg.yuv2rgb_adr >> 32),
+		       fd->fd_base + AIE_YUV2RGB_CON_BASE_ADR_MSB);
+		writel((u32)(fd->reg_cfg.rs_adr >> 32),
+		       fd->fd_base + AIE_RS_CON_BASE_ADR_MSB);
+		writel((u32)(fd->reg_cfg.fd_adr >> 32),
+		       fd->fd_base + AIE_FD_CON_BASE_ADR_MSB);
+	}
+
+	writel(0x1, fd->fd_base + AIE_START_REG);
+}
+
+void aie_execute(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
+{
+	if (aie_cfg->sel_mode == FDMODE)
+		aie_execute_face_attr(fd, aie_cfg->number_of_pyramid);
+}
+
+void aie_irqhandle(struct mtk_aie_dev *fd)
+{
+	writel(0x0, fd->fd_base + AIE_START_REG);
+
+	/* interrupt read clear */
+	readl(fd->fd_base + AIE_INT_REG);
+}
+
+static u16 aie_get_hi16(unsigned int value)
+{
+	return (value & 0xFFFF0000) >> 16;
+}
+
+static u16 aie_get_lo16(unsigned int value)
+{
+	return value & 0xFFFF;
+}
+
+static signed short aie_refine_s16_value(signed short value)
+{
+	s16 result = 0;
+
+	if ((value & 0x200) >> 9)
+		result = (value | 0xFE00);
+	else
+		result = value;
+
+	return result;
+}
+
+/* return aie_cfg to user space */
+void aie_get_fd_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
+		       struct v4l2_mtk_aie_result *res)
+{
+	void *fd_pym_result[PYM_NUM] = { NULL, NULL, NULL };
+	struct v4l2_mtk_aie_fd_result *out = &res->fd;
+	struct v4l2_mtk_aie_face *face;
+	unsigned int *pto12 = NULL;
+	unsigned int i = 0, j = 0;
+	signed short landmark = 0;
+	u32 fd_result_hw = 0, fd_result_1_hw = 0;
+	u32 fd_total_num = 0;
+	u32 fd_pyramid_num[PYM_NUM] = { 0, 0, 0 };
+
+	fd_result_hw = fd->reg_cfg.hw_result;
+	fd_result_1_hw = fd->reg_cfg.hw_result1;
+	fd_total_num = fd_result_hw & 0xFFF;
+	fd_pyramid_num[0] = (fd_result_hw & 0xFFF0000) >> 16;
+	fd_pyramid_num[1] = fd_result_1_hw & 0xFFF;
+	fd_pyramid_num[2] = (fd_result_1_hw & 0xFFF0000) >> 16;
+
+	if (fd_total_num == 0)
+		goto nothing_out;
+
+	/* The result buffer of a pyramid level only holds this many faces */
+	for (i = 0; i < PYM_NUM; i++)
+		fd_pyramid_num[i] = min_t(u32, fd_pyramid_num[i],
+					  V4L2_MTK_AIE_FD_MAX_FACES);
+
+	switch (aie_cfg->number_of_pyramid) {
+	case 1:
+		fd_pym_result[2] = fd->dma_para->fd_out_hw_va[RPN0_LOOP_NUM][0];
+		break;
+	case 2:
+		fd_pym_result[1] = fd->dma_para->fd_out_hw_va[RPN0_LOOP_NUM][0];
+		fd_pym_result[2] = fd->dma_para->fd_out_hw_va[RPN1_LOOP_NUM][0];
+		break;
+	case 3:
+		fd_pym_result[0] = fd->dma_para->fd_out_hw_va[RPN0_LOOP_NUM][0];
+		fd_pym_result[1] = fd->dma_para->fd_out_hw_va[RPN1_LOOP_NUM][0];
+		fd_pym_result[2] = fd->dma_para->fd_out_hw_va[RPN2_LOOP_NUM][0];
+		break;
+	default:
+		dev_err(fd->dev, "Wrong number_of_pyramid\n");
+		goto nothing_out;
+	}
+
+	for (i = 0; i < PYM_NUM; i++) {
+		if (fd_pyramid_num[i] && !fd_pym_result[i]) {
+			dev_err(fd->dev, "faces reported for unused pyramid %u\n", i);
+			goto nothing_out;
+		}
+		out->num_faces[i] = fd_pyramid_num[i];
+	}
+
+	for (i = 0; i < PYM_NUM; i++) {
+		for (j = 0; j < fd_pyramid_num[i]; j++) {
+			face = &out->faces[i][j];
+			pto12 = (unsigned int *)fd_pym_result[i] + 12 * j;
+
+			face->x0 = aie_get_lo16(*(pto12 + 0));
+			face->y0 = aie_get_hi16(*(pto12 + 0));
+			face->x1 = aie_get_lo16(*(pto12 + 1));
+			face->y1 = aie_get_hi16(*(pto12 + 1));
+
+			if (face->x1 == 0 || face->y1 == 0) {
+				dev_err(fd->dev,
+					"wrong coordinate: i=%d j=%d M:%d %d %d %d\n",
+					i, j, face->x0, face->x1, face->y0,
+					face->y1);
+				goto nothing_out;
+			}
+
+			/* ROP result at 1st run */
+			landmark = (*(pto12 + 2) & 0x3FF);
+			face->rop_score[0] = aie_refine_s16_value(landmark);
+			landmark = ((*(pto12 + 2) & 0xFFC00) >> 10);
+			face->rop_score[1] = aie_refine_s16_value(landmark);
+			landmark = ((*(pto12 + 2) & 0x3FF00000) >> 20);
+			face->rop_score[2] = aie_refine_s16_value(landmark);
+
+			face->score = aie_refine_s16_value(*(pto12 + 9) & 0x3FF);
+
+			/* RIP result at 1st run */
+			landmark = ((*(pto12 + 9) & 0xFFC00) >> 10);
+			face->rip_score[0] = aie_refine_s16_value(landmark);
+			landmark = ((*(pto12 + 9) & 0x3FF00000) >> 20);
+			face->rip_score[1] = aie_refine_s16_value(landmark);
+			landmark = ((*(pto12 + 9) & 0xC0000000) >> 30) |
+				   ((*(pto12 + 10) & 0xFF) << 2);
+			face->rip_score[2] = aie_refine_s16_value(landmark);
+			landmark = ((*(pto12 + 10) & 0x3FF00) >> 8);
+			face->rip_score[3] = aie_refine_s16_value(landmark);
+			landmark = ((*(pto12 + 10) & 0xFFC0000) >> 18);
+			face->rip_score[4] = aie_refine_s16_value(landmark);
+			landmark = ((*(pto12 + 10) & 0xF0000000) >> 28) |
+				   ((*(pto12 + 11) & 0x3F) << 4);
+			face->rip_score[5] = aie_refine_s16_value(landmark);
+			landmark = ((*(pto12 + 11) & 0xFFC0) >> 6);
+			face->rip_score[6] = aie_refine_s16_value(landmark);
+			face->result_index = ((*(pto12 + 11) & 0xFFF0000) >> 16);
+			face->anchor_index = ((*(pto12 + 11) & 0x70000000) >> 28);
+		}
+	}
+	return;
+nothing_out:
+	/* Ensure that user mode does not receive a partial result */
+	memset(out, 0, sizeof(*out));
+}
+
diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c b/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
new file mode 100644
index 000000000000..cd66f3a545b0
--- /dev/null
+++ b/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
@@ -0,0 +1,1663 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2020 MediaTek Inc.
+ *
+ * Author: Fish Wu <fish.wu@mediatek.com>
+ *
+ */
+
+#include <linux/clk.h>
+#include <linux/debugfs.h>
+#include <linux/dma-mapping.h>
+#include <linux/interrupt.h>
+#include <linux/iopoll.h>
+#include <linux/jiffies.h>
+#include <linux/module.h>
+#include <linux/of_address.h>
+#include <linux/of_irq.h>
+#include <linux/of_platform.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/types.h>
+
+#include <media/v4l2-event.h>
+#include <media/v4l2-ioctl.h>
+#include <media/v4l2-mem2mem.h>
+#include <media/videobuf2-core.h>
+#include <media/videobuf2-dma-contig.h>
+
+#include "mtk_aie.h"
+
+static const struct mtk_aie_variant *mtk_aie_get_variant(struct device *dev);
+
+static struct clk_bulk_data aie_clks[] = {
+	{ .id = "img-ipe" },
+	{ .id = "ipe-fdvt" },
+	{ .id = "ipe-smi-larb12" },
+	{ .id = "ipe-top" },
+};
+
+#ifdef CONFIG_DEBUG_FS
+#define AIE_DUMP_BUFFER_SIZE (1 * 1024 * 1024)
+#define AIE_DEBUG_RAW_DATA_SIZE (1 * 640 * 480)
+static unsigned char srcrawdata[AIE_DEBUG_RAW_DATA_SIZE];
+static unsigned char dstrawdata[AIE_DEBUG_RAW_DATA_SIZE];
+static struct debugfs_blob_wrapper srcdata, dstdata;
+#endif
+
+#define V4L2_CID_MTK_AIE_MAX 2
+
+static const struct v4l2_pix_format_mplane mtk_aie_img_fmts[] = {
+	{
+		.pixelformat = V4L2_PIX_FMT_NV16M,
+		.num_planes = 2,
+	},
+	{
+		.pixelformat = V4L2_PIX_FMT_NV61M,
+		.num_planes = 2,
+	},
+	{
+		.pixelformat = V4L2_PIX_FMT_YUYV,
+		.num_planes = 1,
+	},
+	{
+		.pixelformat = V4L2_PIX_FMT_YVYU,
+		.num_planes = 1,
+	},
+	{
+		.pixelformat = V4L2_PIX_FMT_UYVY,
+		.num_planes = 1,
+	},
+	{
+		.pixelformat = V4L2_PIX_FMT_VYUY,
+		.num_planes = 1,
+	},
+	{
+		.pixelformat = V4L2_PIX_FMT_GREY,
+		.num_planes = 1,
+	},
+	{
+		.pixelformat = V4L2_PIX_FMT_NV12M,
+		.num_planes = 2,
+	},
+	{
+		.pixelformat = V4L2_PIX_FMT_NV12,
+		.num_planes = 1,
+	},
+};
+
+#define NUM_FORMATS ARRAY_SIZE(mtk_aie_img_fmts)
+
+static inline struct mtk_aie_ctx *fh_to_ctx(struct v4l2_fh *fh)
+{
+	return container_of(fh, struct mtk_aie_ctx, fh);
+}
+
+static int mtk_aie_fill_init_param(struct mtk_aie_dev *fd,
+				   struct v4l2_mtk_aie_init *user_init,
+				   struct v4l2_ctrl_handler *hdl)
+{
+	struct v4l2_ctrl *ctrl;
+
+	ctrl = v4l2_ctrl_find(hdl, V4L2_CID_MTK_AIE_INIT);
+	if (!ctrl) {
+		dev_err(fd->dev, "NO V4L2_CID_MTK_AIE_INIT!\n");
+		return -EINVAL;
+	}
+
+	v4l2_ctrl_lock(ctrl);
+	memcpy(user_init, ctrl->p_cur.p_u32, sizeof(*user_init));
+	v4l2_ctrl_unlock(ctrl);
+	dev_dbg(fd->dev, "init param: pyramid %ux%u, feature threshold %d\n",
+		user_init->pyramid_width, user_init->pyramid_height,
+		user_init->feature_threshold);
+
+	return 0;
+}
+
+static int mtk_aie_hw_enable(struct mtk_aie_dev *fd)
+{
+	struct mtk_aie_ctx *ctx = fd->ctx;
+	struct v4l2_mtk_aie_init user_init;
+	int ret = -EINVAL;
+
+	memset(&user_init, 0, sizeof(user_init));
+
+	/* initial value */
+	ret = mtk_aie_fill_init_param(fd, &user_init, &ctx->hdl);
+	if (ret != 0)
+		goto init_fail;
+
+	ret = aie_init(fd, &user_init);
+
+init_fail:
+	return ret;
+}
+
+static void mtk_aie_hw_job_finish(struct mtk_aie_dev *fd,
+				  enum vb2_buffer_state vb_state)
+{
+	struct mtk_aie_ctx *ctx = NULL;
+	struct vb2_v4l2_buffer *src_vbuf = NULL, *dst_vbuf = NULL;
+
+	pm_runtime_put_autosuspend(fd->dev);
+	ctx = v4l2_m2m_get_curr_priv(fd->m2m_dev);
+	if (!ctx) {
+		dev_err(fd->dev, "Failed to do v4l2_m2m_get_curr_priv!\n");
+	} else {
+		src_vbuf = v4l2_m2m_src_buf_remove(ctx->fh.m2m_ctx);
+		dst_vbuf = v4l2_m2m_dst_buf_remove(ctx->fh.m2m_ctx);
+		if (src_vbuf && dst_vbuf)
+			v4l2_m2m_buf_copy_metadata(src_vbuf, dst_vbuf);
+		if (src_vbuf)
+			v4l2_m2m_buf_done(src_vbuf, vb_state);
+		if (dst_vbuf)
+			v4l2_m2m_buf_done(dst_vbuf, vb_state);
+		if (src_vbuf && dst_vbuf)
+			v4l2_m2m_job_finish(fd->m2m_dev, ctx->fh.m2m_ctx);
+	}
+	complete_all(&fd->fd_job_finished);
+}
+
+static int mtk_aie_hw_connect(struct mtk_aie_dev *fd)
+{
+	if (mtk_aie_hw_enable(fd))
+		return -EINVAL;
+
+	return 0;
+}
+
+static void mtk_aie_hw_disconnect(struct mtk_aie_dev *fd)
+{
+	aie_uninit(fd);
+}
+
+static int mtk_aie_hw_job_exec(struct mtk_aie_dev *fd)
+{
+	int ret;
+
+	ret = pm_runtime_get_sync(fd->dev);
+	if (ret < 0) {
+		pm_runtime_put_noidle(fd->dev);
+		dev_err(fd->dev, "failed to enable power: %d\n", ret);
+		return ret;
+	}
+
+	reinit_completion(&fd->fd_job_finished);
+	schedule_delayed_work(&fd->job_timeout_work,
+			      msecs_to_jiffies(MTK_FD_HW_TIMEOUT_IN_MSEC)
+	);
+
+	return 0;
+}
+
+static int mtk_aie_vb2_buf_out_validate(struct vb2_buffer *vb)
+{
+	struct vb2_v4l2_buffer *v4l2_buf = to_vb2_v4l2_buffer(vb);
+
+	if (v4l2_buf->field == V4L2_FIELD_ANY)
+		v4l2_buf->field = V4L2_FIELD_NONE;
+	if (v4l2_buf->field != V4L2_FIELD_NONE)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int mtk_aie_vb2_buf_prepare(struct vb2_buffer *vb)
+{
+	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
+	struct vb2_queue *vq = vb->vb2_queue;
+	struct mtk_aie_ctx *ctx = vb2_get_drv_priv(vq);
+	struct device *dev = ctx->dev;
+	struct v4l2_pix_format_mplane *pixfmt = NULL;
+	int ret = 0;
+
+	switch (vq->type) {
+	case V4L2_BUF_TYPE_META_CAPTURE:
+		if (vb2_plane_size(vb, 0) < ctx->dst_fmt.buffersize) {
+			dev_err(dev, "meta size %lu is too small\n", vb2_plane_size(vb, 0));
+			ret = -EINVAL;
+		} else {
+			vb2_set_plane_payload(vb, 0, ctx->dst_fmt.buffersize);
+		}
+		break;
+	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
+		pixfmt = &ctx->src_fmt;
+
+		if (vbuf->field == V4L2_FIELD_ANY)
+			vbuf->field = V4L2_FIELD_NONE;
+
+		if (vb->num_planes > 2 || vbuf->field != V4L2_FIELD_NONE) {
+			dev_dbg(dev,
+				"plane %d or field %d not supported\n",
+				vb->num_planes,
+				vbuf->field
+			);
+			ret = -EINVAL;
+		}
+
+		if (vb2_plane_size(vb, 0) < pixfmt->plane_fmt[0].sizeimage) {
+			dev_dbg(dev,
+				"plane 0 %lu is too small than %x\n",
+				vb2_plane_size(vb, 0),
+				pixfmt->plane_fmt[0].sizeimage
+			);
+			ret = -EINVAL;
+		} else {
+			vb2_set_plane_payload(vb, 0, pixfmt->plane_fmt[0].sizeimage);
+		}
+
+		if (pixfmt->num_planes == 2 &&
+		    vb2_plane_size(vb, 1) < pixfmt->plane_fmt[1].sizeimage) {
+			dev_dbg(dev,
+				"plane 1 %lu is too small than %x\n",
+				vb2_plane_size(vb, 1),
+				pixfmt->plane_fmt[1].sizeimage
+			);
+			ret = -EINVAL;
+		} else {
+			vb2_set_plane_payload(vb, 1, pixfmt->plane_fmt[1].sizeimage);
+		}
+		break;
+	}
+
+	return ret;
+}
+
+static void mtk_aie_vb2_buf_queue(struct vb2_buffer *vb)
+{
+	struct mtk_aie_ctx *ctx = vb2_get_drv_priv(vb->vb2_queue);
+	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
+
+	v4l2_m2m_buf_queue(ctx->fh.m2m_ctx, vbuf);
+}
+
+static int mtk_aie_vb2_queue_setup(struct vb2_queue *vq,
+				   unsigned int *num_buffers,
+				   unsigned int *num_planes,
+				   unsigned int sizes[],
+				   struct device *alloc_devs[])
+{
+	struct mtk_aie_ctx *ctx = vb2_get_drv_priv(vq);
+	struct device *dev = ctx->dev;
+	unsigned int size[2] = { 0, 0 };
+	unsigned int plane = 0;
+
+	switch (vq->type) {
+	case V4L2_BUF_TYPE_META_CAPTURE:
+		size[0] = ctx->dst_fmt.buffersize;
+		break;
+	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
+		size[0] = ctx->src_fmt.plane_fmt[0].sizeimage;
+		size[1] = ctx->src_fmt.plane_fmt[1].sizeimage;
+		break;
+	}
+
+	dev_dbg(dev, "vq type =%d, size[0]=%d, size[1]=%d\n",
+		vq->type, size[0], size[1]);
+
+	if (*num_planes > 2)
+		return -EINVAL;
+
+	*num_buffers = clamp_val(*num_buffers, 1, VB2_MAX_FRAME);
+
+	if (*num_planes == 0) {
+		if (vq->type == V4L2_BUF_TYPE_META_CAPTURE) {
+			sizes[0] = ctx->dst_fmt.buffersize;
+			*num_planes = 1;
+			return 0;
+		}
+
+		*num_planes = ctx->src_fmt.num_planes;
+		if (*num_planes > 2)
+			return -EINVAL;
+		for (plane = 0; plane < *num_planes; plane++)
+			sizes[plane] = ctx->src_fmt.plane_fmt[plane].sizeimage;
+
+		return 0;
+	}
+
+	/*
+	 * VIDIOC_CREATE_BUFS passes the plane count it intends to use, so the
+	 * sizes have to be checked against the negotiated format here too.
+	 */
+	if (vq->type == V4L2_BUF_TYPE_META_CAPTURE) {
+		if (*num_planes != 1 || sizes[0] < ctx->dst_fmt.buffersize)
+			return -EINVAL;
+		return 0;
+	}
+
+	if (*num_planes != ctx->src_fmt.num_planes)
+		return -EINVAL;
+	for (plane = 0; plane < *num_planes; plane++) {
+		if (sizes[plane] < ctx->src_fmt.plane_fmt[plane].sizeimage)
+			return -EINVAL;
+	}
+
+	return 0;
+}
+
+/* Return every buffer queued before streaming could start. */
+static void mtk_aie_return_all_buffers(struct mtk_aie_ctx *ctx,
+				       enum vb2_buffer_state state)
+{
+	struct vb2_v4l2_buffer *vbuf;
+
+	vbuf = v4l2_m2m_src_buf_remove(ctx->fh.m2m_ctx);
+	while (vbuf) {
+		v4l2_m2m_buf_done(vbuf, state);
+		vbuf = v4l2_m2m_src_buf_remove(ctx->fh.m2m_ctx);
+	}
+
+	vbuf = v4l2_m2m_dst_buf_remove(ctx->fh.m2m_ctx);
+	while (vbuf) {
+		v4l2_m2m_buf_done(vbuf, state);
+		vbuf = v4l2_m2m_dst_buf_remove(ctx->fh.m2m_ctx);
+	}
+}
+
+static int mtk_aie_vb2_start_streaming(struct vb2_queue *vq, unsigned int count)
+{
+	struct mtk_aie_ctx *ctx = vb2_get_drv_priv(vq);
+	struct mtk_aie_dev *fd = NULL;
+	int ret;
+
+	if (!ctx)
+		return -EINVAL;
+
+	fd = ctx->fd_dev;
+
+	if (vq->type != V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
+		return 0;
+
+	fd->fd_stream_count++;
+	if (fd->fd_stream_count > 1)
+		return 0;
+
+	ret = mtk_aie_hw_connect(fd);
+	if (ret) {
+		fd->fd_stream_count--;
+		mtk_aie_return_all_buffers(ctx, VB2_BUF_STATE_QUEUED);
+	}
+
+	return ret;
+}
+
+#ifdef CONFIG_DEBUG_FS
+static void aie_dumpinfo(struct mtk_aie_dev *fd)
+{
+	unsigned int i = 0;
+	u32 *cfg_value = NULL;
+
+	mutex_lock(&fd->tr_info.lock);
+	fd->tr_info.dump_offset = 0;
+
+	for (i = 0; i < 0x158; i = i + 4) {
+		fd->tr_info.dump_offset +=
+			scnprintf(fd->tr_info.dump_buffer + fd->tr_info.dump_offset,
+				  fd->tr_info.dump_size - fd->tr_info.dump_offset,
+				  "Reg: %x %x\n",
+				  i,
+				  readl(fd->fd_base + i)
+			);
+	}
+	for (i = 0x200; i < 0x3F8; i = i + 4) {
+		fd->tr_info.dump_offset +=
+			scnprintf(fd->tr_info.dump_buffer + fd->tr_info.dump_offset,
+				  fd->tr_info.dump_size - fd->tr_info.dump_offset,
+				  "Dma Reg: %x %x\n",
+				  i,
+				  readl(fd->fd_base + i)
+			);
+	}
+	if (fd->aie_cfg->sel_mode == FDMODE) {
+		cfg_value = (u32 *)fd->base_para->fd_yuv2rgb_cfg_va;
+		for (i = 0; i < fd->fd_yuv2rgb_cfg_size / 4; i++) {
+			fd->tr_info.dump_offset +=
+				scnprintf(fd->tr_info.dump_buffer + fd->tr_info.dump_offset,
+					  fd->tr_info.dump_size - fd->tr_info.dump_offset,
+					  "YUV config: %x, %x\n",
+					  i,
+					  cfg_value[i]
+				);
+		}
+		cfg_value = (u32 *)fd->base_para->fd_rs_cfg_va;
+		for (i = 0; i < fd->fd_rs_cfg_size / 4; i++) {
+			fd->tr_info.dump_offset +=
+				scnprintf(fd->tr_info.dump_buffer + fd->tr_info.dump_offset,
+					  fd->tr_info.dump_size - fd->tr_info.dump_offset,
+					  "RS config: %x, %x\n",
+					  i,
+					  cfg_value[i]
+				);
+		}
+		cfg_value = (u32 *)fd->base_para->fd_fd_cfg_va;
+		for (i = 0; i < fd->fd_fd_cfg_size / 4; i++) {
+			fd->tr_info.dump_offset +=
+				scnprintf(fd->tr_info.dump_buffer + fd->tr_info.dump_offset,
+					  fd->tr_info.dump_size - fd->tr_info.dump_offset,
+					  "FD config: %x, %x\n",
+					  i,
+					  cfg_value[i]
+				);
+		}
+	}
+
+	if (fd->tr_info.srcdata_size <= AIE_DEBUG_RAW_DATA_SIZE)
+		memcpy(srcrawdata, fd->tr_info.srcdata_buf, fd->tr_info.srcdata_size);
+
+	if (fd->tr_info.dstdata_size <= AIE_DEBUG_RAW_DATA_SIZE)
+		memcpy(dstrawdata, fd->tr_info.dstdata_buf, fd->tr_info.dstdata_size);
+}
+#endif
+
+static void mtk_aie_job_timeout_work(struct work_struct *work)
+{
+	struct mtk_aie_dev *fd =
+		container_of(work, struct mtk_aie_dev, job_timeout_work.work);
+	u32 __maybe_unused irq_status;
+
+	dev_err(fd->dev, "FD Job timeout!");
+
+	dev_dbg(fd->dev,
+		"%s result result1: %x, %x, %x",
+		__func__,
+		readl(fd->fd_base + AIE_RESULT_0_REG),
+		readl(fd->fd_base + AIE_RESULT_1_REG),
+		readl(fd->fd_base + AIE_DMA_CTL_REG)
+	);
+
+#ifdef CONFIG_DEBUG_FS
+	irq_status = readl(fd->fd_base + AIE_INT_EN_REG);
+	if (irq_status & 0x00010000 || irq_status & 0x00100000 ||
+	    irq_status & 0x01000000)
+		aie_dumpinfo(fd);
+#endif
+
+	aie_irqhandle(fd);
+	aie_reset(fd);
+	/* The completion worker may have finished the job first. */
+	if (atomic_dec_if_positive(&fd->num_composing) < 0)
+		return;
+	mtk_aie_hw_job_finish(fd, VB2_BUF_STATE_ERROR);
+	wake_up(&fd->flushing_waitq);
+}
+
+static int mtk_aie_job_wait_finish(struct mtk_aie_dev *fd)
+{
+	return wait_for_completion_timeout(&fd->fd_job_finished, msecs_to_jiffies(1000));
+}
+
+static void mtk_aie_vb2_stop_streaming(struct vb2_queue *vq)
+{
+	struct mtk_aie_ctx *ctx = vb2_get_drv_priv(vq);
+	struct mtk_aie_dev *fd = ctx->fd_dev;
+	struct vb2_v4l2_buffer *vb = NULL;
+	struct v4l2_m2m_ctx *m2m_ctx = ctx->fh.m2m_ctx;
+	struct v4l2_m2m_queue_ctx *queue_ctx;
+
+	/*
+	 * The hardware may still be reading the buffers; wait for it to stop
+	 * before they are returned and the clocks are dropped.
+	 */
+	if (!mtk_aie_job_wait_finish(fd))
+		dev_warn(fd->dev, "job still running on stream off\n");
+
+	/* The completion worker must be done before the buffers are freed. */
+	if (fd->frame_done_wq)
+		drain_workqueue(fd->frame_done_wq);
+
+	if (vq->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
+		fd->fd_stream_count--;
+		if (fd->fd_stream_count > 0)
+			dev_dbg(fd->dev, "stop: fd_stream_count = %d\n",
+				fd->fd_stream_count);
+		else
+			mtk_aie_hw_disconnect(fd);
+	}
+
+	queue_ctx = V4L2_TYPE_IS_OUTPUT(vq->type) ? &m2m_ctx->out_q_ctx :
+						    &m2m_ctx->cap_q_ctx;
+	while ((vb = v4l2_m2m_buf_remove(queue_ctx)))
+		v4l2_m2m_buf_done(vb, VB2_BUF_STATE_ERROR);
+}
+
+static void mtk_aie_vb2_request_complete(struct vb2_buffer *vb)
+{
+	struct mtk_aie_ctx *ctx = vb2_get_drv_priv(vb->vb2_queue);
+
+	v4l2_ctrl_request_complete(vb->req_obj.req, &ctx->hdl);
+}
+
+static int mtk_aie_querycap(struct file *file, void *fh,
+			    struct v4l2_capability *cap)
+{
+	struct mtk_aie_dev *fd = video_drvdata(file);
+	struct device *dev = fd->dev;
+
+	strscpy(cap->driver, dev_driver_string(dev), sizeof(cap->driver));
+	strscpy(cap->card, dev_driver_string(dev), sizeof(cap->card));
+
+	cap->device_caps = V4L2_CAP_VIDEO_OUTPUT_MPLANE |
+			   V4L2_CAP_STREAMING | V4L2_CAP_META_CAPTURE;
+	cap->capabilities = V4L2_CAP_DEVICE_CAPS | cap->device_caps;
+
+	return 0;
+}
+
+static int mtk_aie_enum_fmt_out_mp(struct file *file, void *fh,
+				   struct v4l2_fmtdesc *f)
+{
+	if (f->index >= NUM_FORMATS)
+		return -EINVAL;
+
+	f->pixelformat = mtk_aie_img_fmts[f->index].pixelformat;
+	return 0;
+}
+
+static void mtk_aie_fill_pixfmt_mp(struct v4l2_pix_format_mplane *dfmt,
+				   const struct v4l2_pix_format_mplane *sfmt)
+{
+	dfmt->field = V4L2_FIELD_NONE;
+	dfmt->colorspace = V4L2_COLORSPACE_BT2020;
+	dfmt->num_planes = sfmt->num_planes;
+	dfmt->ycbcr_enc = V4L2_YCBCR_ENC_DEFAULT;
+	dfmt->quantization = V4L2_QUANTIZATION_DEFAULT;
+	dfmt->xfer_func = V4L2_MAP_XFER_FUNC_DEFAULT(dfmt->colorspace);
+	dfmt->pixelformat = sfmt->pixelformat;
+
+	/* Keep user setting as possible */
+	dfmt->width = clamp(dfmt->width, MTK_FD_OUTPUT_MIN_WIDTH,
+			    MTK_FD_OUTPUT_MAX_WIDTH);
+	dfmt->height = clamp(dfmt->height, MTK_FD_OUTPUT_MIN_HEIGHT,
+			     MTK_FD_OUTPUT_MAX_HEIGHT);
+
+	dfmt->plane_fmt[0].bytesperline = ALIGN(dfmt->width, 16);
+	dfmt->plane_fmt[1].bytesperline = ALIGN(dfmt->width, 16);
+
+	if (sfmt->num_planes == 2) {
+		dfmt->plane_fmt[0].sizeimage =
+			dfmt->height * dfmt->plane_fmt[0].bytesperline;
+		if (sfmt->pixelformat == V4L2_PIX_FMT_NV12M)
+			dfmt->plane_fmt[1].sizeimage =
+				dfmt->height * dfmt->plane_fmt[1].bytesperline /
+				2;
+		else
+			dfmt->plane_fmt[1].sizeimage =
+				dfmt->height * dfmt->plane_fmt[1].bytesperline;
+	} else {
+		if (sfmt->pixelformat == V4L2_PIX_FMT_NV12)
+			dfmt->plane_fmt[0].sizeimage =
+				dfmt->height * dfmt->plane_fmt[0].bytesperline *
+				3 / 2;
+		else
+			dfmt->plane_fmt[0].sizeimage =
+				dfmt->height * dfmt->plane_fmt[0].bytesperline;
+	}
+}
+
+static const struct v4l2_pix_format_mplane *mtk_aie_find_fmt(u32 format)
+{
+	unsigned int i = 0;
+
+	for (i = 0; i < NUM_FORMATS; i++) {
+		if (mtk_aie_img_fmts[i].pixelformat == format)
+			return &mtk_aie_img_fmts[i];
+	}
+
+	return NULL;
+}
+
+static int mtk_aie_try_fmt_out_mp(struct file *file, void *fh,
+				  struct v4l2_format *f)
+{
+	struct v4l2_pix_format_mplane *pix_mp = &f->fmt.pix_mp;
+	const struct v4l2_pix_format_mplane *fmt = NULL;
+
+	fmt = mtk_aie_find_fmt(pix_mp->pixelformat);
+	if (!fmt)
+		fmt = &mtk_aie_img_fmts[0]; /* Get default img fmt */
+
+	mtk_aie_fill_pixfmt_mp(pix_mp, fmt);
+	return 0;
+}
+
+static int mtk_aie_g_fmt_out_mp(struct file *file, void *fh,
+				struct v4l2_format *f)
+{
+	struct mtk_aie_ctx *ctx = fh_to_ctx(fh);
+
+	f->fmt.pix_mp = ctx->src_fmt;
+
+	return 0;
+}
+
+static int mtk_aie_s_fmt_out_mp(struct file *file, void *fh,
+				struct v4l2_format *f)
+{
+	struct mtk_aie_ctx *ctx = fh_to_ctx(fh);
+	struct vb2_queue *vq = v4l2_m2m_get_vq(ctx->fh.m2m_ctx, f->type);
+	struct mtk_aie_dev *fd = NULL;
+	const struct v4l2_pix_format_mplane *fmt = NULL;
+
+	if (!ctx)
+		return -EINVAL;
+
+	fd = ctx->fd_dev;
+
+	/* Not allowed once buffers are allocated or streaming. */
+	if (vb2_is_busy(vq))
+		return -EBUSY;
+
+	fmt = mtk_aie_find_fmt(f->fmt.pix_mp.pixelformat);
+	if (!fmt)
+		fmt = &mtk_aie_img_fmts[0]; /* Get default img fmt */
+	else if (&fd->ctx->fh != file->private_data)
+		return -EBUSY;
+	if (fd->ctx != ctx)
+		fd->ctx = ctx;
+
+	mtk_aie_fill_pixfmt_mp(&f->fmt.pix_mp, fmt);
+	ctx->src_fmt = f->fmt.pix_mp;
+
+	return 0;
+}
+
+static int mtk_aie_enum_fmt_meta_cap(struct file *file, void *fh,
+				     struct v4l2_fmtdesc *f)
+{
+	if (f->index)
+		return -EINVAL;
+
+	strscpy(f->description, "Face detection result",
+		sizeof(f->description));
+
+	f->pixelformat = V4L2_META_FMT_MTFD_RESULT;
+	f->flags = 0;
+
+	return 0;
+}
+
+static int mtk_aie_g_fmt_meta_cap(struct file *file, void *fh,
+				  struct v4l2_format *f)
+{
+	f->fmt.meta.dataformat = V4L2_META_FMT_MTFD_RESULT;
+	f->fmt.meta.buffersize = sizeof(struct v4l2_mtk_aie_result);
+
+	return 0;
+}
+
+static const struct vb2_ops mtk_aie_vb2_ops = {
+	.queue_setup = mtk_aie_vb2_queue_setup,
+	.buf_out_validate = mtk_aie_vb2_buf_out_validate,
+	.buf_prepare = mtk_aie_vb2_buf_prepare,
+	.buf_queue = mtk_aie_vb2_buf_queue,
+	.start_streaming = mtk_aie_vb2_start_streaming,
+	.stop_streaming = mtk_aie_vb2_stop_streaming,
+	.buf_request_complete = mtk_aie_vb2_request_complete,
+};
+
+static const struct v4l2_ioctl_ops mtk_aie_v4l2_video_out_ioctl_ops = {
+	.vidioc_querycap = mtk_aie_querycap,
+	.vidioc_enum_fmt_vid_out = mtk_aie_enum_fmt_out_mp,
+	.vidioc_g_fmt_vid_out_mplane = mtk_aie_g_fmt_out_mp,
+	.vidioc_s_fmt_vid_out_mplane = mtk_aie_s_fmt_out_mp,
+	.vidioc_try_fmt_vid_out_mplane = mtk_aie_try_fmt_out_mp,
+	.vidioc_enum_fmt_meta_cap = mtk_aie_enum_fmt_meta_cap,
+	.vidioc_g_fmt_meta_cap = mtk_aie_g_fmt_meta_cap,
+	.vidioc_s_fmt_meta_cap = mtk_aie_g_fmt_meta_cap,
+	.vidioc_try_fmt_meta_cap = mtk_aie_g_fmt_meta_cap,
+	.vidioc_reqbufs = v4l2_m2m_ioctl_reqbufs,
+	.vidioc_create_bufs = v4l2_m2m_ioctl_create_bufs,
+	.vidioc_expbuf = v4l2_m2m_ioctl_expbuf,
+	.vidioc_prepare_buf = v4l2_m2m_ioctl_prepare_buf,
+	.vidioc_querybuf = v4l2_m2m_ioctl_querybuf,
+	.vidioc_qbuf = v4l2_m2m_ioctl_qbuf,
+	.vidioc_dqbuf = v4l2_m2m_ioctl_dqbuf,
+	.vidioc_streamon = v4l2_m2m_ioctl_streamon,
+	.vidioc_streamoff = v4l2_m2m_ioctl_streamoff,
+	.vidioc_subscribe_event = v4l2_ctrl_subscribe_event,
+	.vidioc_unsubscribe_event = v4l2_event_unsubscribe,
+};
+
+static int mtk_aie_queue_init(void *priv, struct vb2_queue *src_vq,
+			      struct vb2_queue *dst_vq)
+{
+	struct mtk_aie_ctx *ctx = priv;
+	int ret = -EINVAL;
+
+	src_vq->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
+	src_vq->io_modes = VB2_MMAP | VB2_DMABUF;
+	src_vq->supports_requests = true;
+	src_vq->drv_priv = ctx;
+	src_vq->ops = &mtk_aie_vb2_ops;
+	src_vq->mem_ops = &vb2_dma_contig_memops;
+	src_vq->buf_struct_size = sizeof(struct v4l2_m2m_buffer);
+	src_vq->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_COPY;
+	src_vq->lock = &ctx->fd_dev->vfd_lock;
+	src_vq->dev = ctx->fd_dev->v4l2_dev.dev;
+
+	ret = vb2_queue_init(src_vq);
+	if (ret)
+		return ret;
+
+	dst_vq->type = V4L2_BUF_TYPE_META_CAPTURE;
+	dst_vq->io_modes = VB2_MMAP | VB2_DMABUF;
+	dst_vq->drv_priv = ctx;
+	dst_vq->ops = &mtk_aie_vb2_ops;
+	dst_vq->mem_ops = &vb2_dma_contig_memops;
+	dst_vq->buf_struct_size = sizeof(struct v4l2_m2m_buffer);
+	dst_vq->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_COPY;
+	dst_vq->lock = &ctx->fd_dev->vfd_lock;
+	dst_vq->dev = ctx->fd_dev->v4l2_dev.dev;
+
+	return vb2_queue_init(dst_vq);
+}
+
+static struct v4l2_ctrl_config mtk_aie_controls[] = {
+	{
+		.id = V4L2_CID_MTK_AIE_INIT,
+		.name = "FD detection init",
+		.type = V4L2_CTRL_TYPE_U32,
+		.min = 0,
+		.max = 0xffffffff,
+		.step = 1,
+		.def = 0,
+		.dims = { sizeof(struct v4l2_mtk_aie_init) / 4 },
+	},
+	{
+		.id = V4L2_CID_MTK_AIE_PARAM,
+		.name = "FD detection param",
+		.type = V4L2_CTRL_TYPE_U32,
+		.min = 0,
+		.max = 0xffffffff,
+		.step = 1,
+		.def = 0,
+		.dims = { sizeof(struct v4l2_mtk_aie_param) / 4 },
+	},
+};
+
+static int mtk_aie_ctrls_setup(struct mtk_aie_ctx *ctx)
+{
+	struct v4l2_ctrl_handler *hdl = &ctx->hdl;
+	int i;
+
+	v4l2_ctrl_handler_init(hdl, V4L2_CID_MTK_AIE_MAX);
+	if (hdl->error)
+		return hdl->error;
+
+	for (i = 0; i < ARRAY_SIZE(mtk_aie_controls); i++) {
+		v4l2_ctrl_new_custom(hdl, &mtk_aie_controls[i], ctx);
+		if (hdl->error) {
+			v4l2_ctrl_handler_free(hdl);
+			dev_err(ctx->dev, "Failed to register controls:%d", i);
+			return hdl->error;
+		}
+	}
+
+	ctx->fh.ctrl_handler = &ctx->hdl;
+	v4l2_ctrl_handler_setup(hdl);
+
+	return 0;
+}
+
+static void init_ctx_fmt(struct mtk_aie_ctx *ctx)
+{
+	struct v4l2_pix_format_mplane *src_fmt = &ctx->src_fmt;
+	struct v4l2_meta_format *dst_fmt = &ctx->dst_fmt;
+
+	/* Initialize M2M source fmt */
+	src_fmt->width = MTK_FD_OUTPUT_MAX_WIDTH;
+	src_fmt->height = MTK_FD_OUTPUT_MAX_HEIGHT;
+	mtk_aie_fill_pixfmt_mp(src_fmt, &mtk_aie_img_fmts[0]);
+
+	/* Initialize M2M destination fmt */
+	dst_fmt->buffersize = sizeof(struct v4l2_mtk_aie_result);
+	dst_fmt->dataformat = V4L2_META_FMT_MTFD_RESULT;
+}
+
+/*
+ * V4L2 file operations.
+ */
+static int mtk_vfd_open(struct file *filp)
+{
+	struct mtk_aie_dev *fd = video_drvdata(filp);
+	struct video_device *vdev = video_devdata(filp);
+	struct mtk_aie_ctx *ctx = NULL;
+	int ret = -EINVAL;
+
+	mutex_lock(&fd->dev_lock);
+
+	if (fd->fd_state & STATE_OPEN) {
+		dev_info(fd->dev, "vfd_open again");
+		ret =  -EBUSY;
+		goto err_unlock;
+	}
+
+	ctx = kzalloc(sizeof(*ctx), GFP_KERNEL);
+	if (!ctx) {
+		ret =  -ENOMEM;
+		goto err_unlock;
+	}
+
+	ctx->fd_dev = fd;
+	ctx->dev = fd->dev;
+	fd->ctx = ctx;
+
+	v4l2_fh_init(&ctx->fh, vdev);
+	filp->private_data = &ctx->fh;
+
+	init_ctx_fmt(ctx);
+
+	ret = mtk_aie_ctrls_setup(ctx);
+	if (ret) {
+		dev_err(ctx->dev, "Failed to set up controls:%d\n", ret);
+		goto err_fh_exit;
+	}
+	ctx->fh.m2m_ctx =
+		v4l2_m2m_ctx_init(fd->m2m_dev, ctx, &mtk_aie_queue_init);
+	if (IS_ERR(ctx->fh.m2m_ctx)) {
+		ret = PTR_ERR(ctx->fh.m2m_ctx);
+		goto err_free_ctrl_handler;
+	}
+	v4l2_fh_add(&ctx->fh, filp);
+	fd->fd_state |= STATE_OPEN;
+
+	mutex_unlock(&fd->dev_lock);
+
+	return 0;
+err_free_ctrl_handler:
+	v4l2_ctrl_handler_free(&ctx->hdl);
+err_fh_exit:
+	v4l2_fh_exit(&ctx->fh);
+	kfree(ctx);
+err_unlock:
+	mutex_unlock(&fd->dev_lock);
+
+	return ret;
+}
+
+static int mtk_vfd_release(struct file *filp)
+{
+	struct mtk_aie_ctx *ctx =
+		container_of(filp->private_data, struct mtk_aie_ctx, fh);
+	struct mtk_aie_dev *fd = video_drvdata(filp);
+
+	mutex_lock(&fd->dev_lock);
+
+	fd->fd_state &= ~STATE_OPEN;
+
+	v4l2_m2m_ctx_release(ctx->fh.m2m_ctx);
+	v4l2_ctrl_handler_free(&ctx->hdl);
+	v4l2_fh_del(&ctx->fh, filp);
+	v4l2_fh_exit(&ctx->fh);
+
+	kfree(ctx);
+
+	mutex_unlock(&fd->dev_lock);
+
+	return 0;
+}
+
+static __poll_t mtk_vfd_fop_poll(struct file *file, poll_table *wait)
+{
+	/*
+	 * poll() must not sleep; completion is reported through the queue's
+	 * own wait queue by v4l2_m2m_fop_poll().
+	 */
+	return v4l2_m2m_fop_poll(file, wait);
+}
+
+static const struct v4l2_file_operations fd_video_fops = {
+	.owner = THIS_MODULE,
+	.open = mtk_vfd_open,
+	.release = mtk_vfd_release,
+	.poll = mtk_vfd_fop_poll,
+	.unlocked_ioctl = video_ioctl2,
+	.mmap = v4l2_m2m_fop_mmap,
+};
+
+static int mtk_aie_fill_user_param(struct mtk_aie_dev *fd,
+				   struct v4l2_mtk_aie_param *user_param,
+				   struct v4l2_ctrl_handler *hdl)
+{
+	struct v4l2_ctrl *ctrl;
+
+	ctrl = v4l2_ctrl_find(hdl, V4L2_CID_MTK_AIE_PARAM);
+	if (!ctrl) {
+		dev_err(fd->dev, "NO V4L2_CID_MTK_AIE_PARAM!\n");
+		return -EINVAL;
+	}
+
+	v4l2_ctrl_lock(ctrl);
+	memcpy(user_param, ctrl->p_cur.p_u32, sizeof(*user_param));
+	v4l2_ctrl_unlock(ctrl);
+
+	return 0;
+}
+
+/* Hardware code of the source image format negotiated on the output queue */
+static int mtk_aie_hw_src_fmt(u32 pixelformat)
+{
+	switch (pixelformat) {
+	case V4L2_PIX_FMT_NV16M:
+		return FMT_YUV_2P;
+	case V4L2_PIX_FMT_NV61M:
+		return FMT_YVU_2P;
+	case V4L2_PIX_FMT_YUYV:
+		return FMT_YUYV;
+	case V4L2_PIX_FMT_YVYU:
+		return FMT_YVYU;
+	case V4L2_PIX_FMT_UYVY:
+		return FMT_UYVY;
+	case V4L2_PIX_FMT_VYUY:
+		return FMT_VYUY;
+	case V4L2_PIX_FMT_GREY:
+		return FMT_MONO;
+	case V4L2_PIX_FMT_NV12M:
+		return FMT_YUV420_2P;
+	case V4L2_PIX_FMT_NV12:
+		return FMT_YUV420_1P;
+	default:
+		return -EINVAL;
+	}
+}
+
+/*
+ * Build the driver's view of one request from the control values and the
+ * format of the output queue. Called from device_run() with the controls of
+ * the request already applied.
+ */
+static int mtk_aie_prepare_job(struct mtk_aie_ctx *ctx,
+			       struct vb2_v4l2_buffer *src_buf,
+			       struct v4l2_mtk_aie_result **result)
+{
+	struct mtk_aie_dev *fd = ctx->fd_dev;
+	struct v4l2_pix_format_mplane *sfmt = &ctx->src_fmt;
+	struct v4l2_mtk_aie_param param;
+	struct aie_enq_info *cfg = &fd->cfg;
+	struct vb2_v4l2_buffer *dst_buf;
+	int hw_fmt, ret;
+
+	ret = mtk_aie_fill_user_param(fd, &param, &ctx->hdl);
+	if (ret)
+		return ret;
+
+	hw_fmt = mtk_aie_hw_src_fmt(sfmt->pixelformat);
+	if (hw_fmt < 0)
+		return hw_fmt;
+
+	dst_buf = v4l2_m2m_next_dst_buf(ctx->fh.m2m_ctx);
+	*result = vb2_plane_vaddr(&dst_buf->vb2_buf, 0);
+	if (!*result) {
+		dev_err(fd->dev, "Failed to get result buffer address\n");
+		return -EINVAL;
+	}
+	/* The metadata buffer is sized for the whole result union. */
+	memset(*result, 0, sizeof(**result));
+
+	memset(cfg, 0, sizeof(*cfg));
+	cfg->sel_mode = param.mode;
+	/*
+	 * The parameters carry the source image description, which is how the
+	 * existing userspace drives the device. Fall back to the format
+	 * negotiated on the output queue when userspace leaves them unset.
+	 */
+	cfg->src_img_fmt = param.src_img_fmt ? param.src_img_fmt : hw_fmt;
+	cfg->src_img_width = param.src_img_width ? param.src_img_width :
+						   sfmt->width;
+	cfg->src_img_height = param.src_img_height ? param.src_img_height :
+						     sfmt->height;
+	cfg->src_img_stride = param.src_img_stride ? param.src_img_stride :
+						     sfmt->plane_fmt[0].bytesperline;
+	cfg->pyramid_base_width = param.pyramid_base_width;
+	cfg->pyramid_base_height = param.pyramid_base_height;
+	cfg->number_of_pyramid = param.number_of_pyramid;
+	cfg->rotate_degree = param.rotate_degree;
+	cfg->en_roi = param.en_roi;
+	cfg->src_roi = param.src_roi;
+	cfg->en_padding = param.en_padding;
+	cfg->src_padding = param.src_padding;
+	cfg->freq_level = param.freq_level;
+
+	cfg->src_img_addr = vb2_dma_contig_plane_dma_addr(&src_buf->vb2_buf, 0);
+	if (sfmt->num_planes == 2)
+		cfg->src_img_addr_uv =
+			vb2_dma_contig_plane_dma_addr(&src_buf->vb2_buf, 1);
+	else if (hw_fmt == FMT_YUV420_1P)
+		cfg->src_img_addr_uv = cfg->src_img_addr +
+				       cfg->src_img_stride * cfg->src_img_height;
+
+	fd->aie_cfg = cfg;
+
+	return aie_prepare(fd, cfg);
+}
+
+static void mtk_aie_device_run(void *priv)
+{
+	struct mtk_aie_ctx *ctx = priv;
+	struct mtk_aie_dev *fd = ctx->fd_dev;
+	struct vb2_v4l2_buffer *src_vbuf, *dst_vbuf;
+	int ret;
+
+	if (!(fd->fd_state & (STATE_INIT | STATE_OPEN))) {
+		dev_err(fd->dev, "%s fd state fail: %d\n", __func__,
+			fd->fd_state);
+		goto err_job_finish;
+	}
+
+	src_vbuf = v4l2_m2m_next_src_buf(ctx->fh.m2m_ctx);
+
+	/* Apply the controls of the request this job belongs to */
+	v4l2_ctrl_request_setup(src_vbuf->vb2_buf.req_obj.req, &ctx->hdl);
+
+	mutex_lock(&fd->fd_lock);
+	ret = mtk_aie_prepare_job(ctx, src_vbuf, &fd->result);
+	mutex_unlock(&fd->fd_lock);
+
+	v4l2_ctrl_request_complete(src_vbuf->vb2_buf.req_obj.req, &ctx->hdl);
+
+	if (ret) {
+		dev_err(fd->dev, "Failed to prepare aie setting: %d\n", ret);
+		goto err_job_finish;
+	}
+
+	atomic_inc(&fd->num_composing);
+	ret = mtk_aie_hw_job_exec(fd);
+	if (ret) {
+		atomic_dec(&fd->num_composing);
+		goto err_job_finish;
+	}
+	aie_execute(fd, fd->aie_cfg);
+	return;
+
+err_job_finish:
+	src_vbuf = v4l2_m2m_src_buf_remove(ctx->fh.m2m_ctx);
+	dst_vbuf = v4l2_m2m_dst_buf_remove(ctx->fh.m2m_ctx);
+	if (src_vbuf)
+		v4l2_m2m_buf_done(src_vbuf, VB2_BUF_STATE_ERROR);
+	if (dst_vbuf)
+		v4l2_m2m_buf_done(dst_vbuf, VB2_BUF_STATE_ERROR);
+	v4l2_m2m_job_finish(fd->m2m_dev, ctx->fh.m2m_ctx);
+}
+
+static struct v4l2_m2m_ops fd_m2m_ops = {
+	.device_run = mtk_aie_device_run,
+};
+
+static const struct media_device_ops fd_m2m_media_ops = {
+	.req_validate = vb2_request_validate,
+	.req_queue = v4l2_m2m_request_queue,
+};
+
+static int mtk_aie_video_device_register(struct mtk_aie_dev *fd)
+{
+	struct video_device *vfd = &fd->vfd;
+	struct v4l2_m2m_dev *m2m_dev = fd->m2m_dev;
+	struct device *dev = fd->dev;
+	int ret = -EINVAL;
+
+	vfd->fops = &fd_video_fops;
+	vfd->release = video_device_release_empty;
+	vfd->lock = &fd->vfd_lock;
+	vfd->v4l2_dev = &fd->v4l2_dev;
+	vfd->vfl_dir = VFL_DIR_M2M;
+	vfd->device_caps = V4L2_CAP_STREAMING | V4L2_CAP_VIDEO_OUTPUT_MPLANE |
+			   V4L2_CAP_META_CAPTURE;
+	vfd->ioctl_ops = &mtk_aie_v4l2_video_out_ioctl_ops;
+
+	strscpy(vfd->name, dev_driver_string(dev), sizeof(vfd->name));
+
+	video_set_drvdata(vfd, fd);
+
+	ret = video_register_device(vfd, VFL_TYPE_VIDEO, 0);
+	if (ret) {
+		dev_err(dev, "Failed to register video device\n");
+		goto err_free_dev;
+	}
+#ifdef CONFIG_MEDIA_CONTROLLER
+	ret = v4l2_m2m_register_media_controller(m2m_dev, vfd, MEDIA_ENT_F_PROC_VIDEO_STATISTICS);
+	if (ret) {
+		dev_err(dev, "Failed to init mem2mem media controller\n");
+		goto err_unreg_video;
+	}
+#endif
+	return 0;
+#ifdef CONFIG_MEDIA_CONTROLLER
+err_unreg_video:
+	video_unregister_device(vfd);
+#endif
+err_free_dev:
+	return ret;
+}
+
+static int mtk_aie_dev_v4l2_init(struct mtk_aie_dev *fd)
+{
+#ifdef CONFIG_MEDIA_CONTROLLER
+	struct media_device *mdev = &fd->mdev;
+#endif
+	struct device *dev = fd->dev;
+	int ret = -EINVAL;
+
+	ret = v4l2_device_register(dev, &fd->v4l2_dev);
+	if (ret) {
+		dev_err(dev, "Failed to register v4l2 device\n");
+		return ret;
+	}
+
+	fd->m2m_dev = v4l2_m2m_init(&fd_m2m_ops);
+	if (IS_ERR(fd->m2m_dev)) {
+		dev_err(dev, "Failed to init mem2mem device\n");
+		ret = PTR_ERR(fd->m2m_dev);
+		goto err_unreg_v4l2_dev;
+	}
+#ifdef CONFIG_MEDIA_CONTROLLER
+	mdev->dev = dev;
+	strscpy(mdev->model, dev_driver_string(dev), sizeof(mdev->model));
+	media_device_init(mdev);
+	mdev->ops = &fd_m2m_media_ops;
+	fd->v4l2_dev.mdev = mdev;
+#endif
+
+	ret = mtk_aie_video_device_register(fd);
+	if (ret)
+		goto err_cleanup_mdev;
+
+#ifdef CONFIG_MEDIA_CONTROLLER
+	ret = media_device_register(mdev);
+	if (ret) {
+		dev_err(dev, "Failed to register mem2mem media device\n");
+		goto err_unreg_vdev;
+	}
+#endif
+	return 0;
+
+#ifdef CONFIG_MEDIA_CONTROLLER
+err_unreg_vdev:
+	v4l2_m2m_unregister_media_controller(fd->m2m_dev);
+	video_unregister_device(&fd->vfd);
+#endif
+err_cleanup_mdev:
+#ifdef CONFIG_MEDIA_CONTROLLER
+	media_device_cleanup(mdev);
+#endif
+	v4l2_m2m_release(fd->m2m_dev);
+err_unreg_v4l2_dev:
+	v4l2_device_unregister(&fd->v4l2_dev);
+	return ret;
+}
+
+static void mtk_aie_video_device_unregister(struct mtk_aie_dev *fd)
+{
+#ifdef CONFIG_MEDIA_CONTROLLER
+	v4l2_m2m_unregister_media_controller(fd->m2m_dev);
+#endif
+	video_unregister_device(&fd->vfd);
+#ifdef CONFIG_MEDIA_CONTROLLER
+	media_device_unregister(&fd->mdev);
+	media_device_cleanup(&fd->mdev);
+#endif
+	v4l2_m2m_release(fd->m2m_dev);
+	v4l2_device_unregister(&fd->v4l2_dev);
+}
+
+static void mtk_aie_frame_done_worker(struct work_struct *work)
+{
+	struct mtk_aie_req_work *req_work = (struct mtk_aie_req_work *)work;
+	struct mtk_aie_dev *fd = (struct mtk_aie_dev *)req_work->fd_dev;
+
+	if (fd->reg_cfg.fd_mode == FDMODE) {
+		fd->reg_cfg.hw_result = readl(fd->fd_base + AIE_RESULT_0_REG);
+		fd->reg_cfg.hw_result1 = readl(fd->fd_base + AIE_RESULT_1_REG);
+	}
+
+	mutex_lock(&fd->fd_lock);
+
+	switch (fd->aie_cfg->sel_mode) {
+	case FDMODE:
+		aie_get_fd_result(fd, fd->aie_cfg, fd->result);
+		break;
+	default:
+		dev_dbg(fd->dev, "Wrong sel_mode\n");
+		break;
+	}
+
+	mutex_unlock(&fd->fd_lock);
+
+#ifdef CONFIG_DEBUG_FS
+	if (fd->tr_info.trigger_dump[0] != '0') {
+		cancel_delayed_work(&fd->job_timeout_work);
+		aie_irqhandle(fd);
+		aie_reset(fd);
+		if (atomic_dec_if_positive(&fd->num_composing) < 0)
+			return;
+		/* Dump while the hardware is still powered. */
+		aie_dumpinfo(fd);
+		fd->tr_info.trigger_dump[0] = '0';
+		mtk_aie_hw_job_finish(fd, VB2_BUF_STATE_ERROR);
+		wake_up(&fd->flushing_waitq);
+		return;
+	}
+#endif
+	if (!cancel_delayed_work(&fd->job_timeout_work))
+		return;
+
+	/*
+	 * The timeout work may have won the race before the cancel above
+	 * took effect; only the first of the two may finish the job.
+	 */
+	if (atomic_dec_if_positive(&fd->num_composing) < 0)
+		return;
+
+	mtk_aie_hw_job_finish(fd, VB2_BUF_STATE_DONE);
+	wake_up(&fd->flushing_waitq);
+}
+
+#ifdef CONFIG_DEBUG_FS
+static ssize_t aie_dbg_dump_read(struct file *file, char __user *buf,
+				 size_t len, loff_t *ppos)
+{
+	struct mtk_aie_dev *fd = file->private_data;
+	ssize_t ret_size = 0;
+
+	mutex_lock(&fd->tr_info.lock);
+	ret_size = simple_read_from_buffer(buf, len, ppos,
+					   fd->tr_info.dump_buffer,
+					   fd->tr_info.dump_offset);
+	mutex_unlock(&fd->tr_info.lock);
+
+	return ret_size;
+}
+
+static const struct file_operations aie_debug_dump_fops = {
+	.owner = THIS_MODULE,
+	.open = simple_open,
+	.read = aie_dbg_dump_read,
+};
+
+static ssize_t aie_dbg_trigger_write(struct file *file, const char __user *buf,
+				     size_t len, loff_t *ppos)
+{
+	struct mtk_aie_dev *fd = file->private_data;
+	size_t ret = -EINVAL;
+
+	if (*ppos > sizeof(fd->tr_info.trigger_dump))
+		return -EINVAL;
+
+	ret = simple_write_to_buffer(fd->tr_info.trigger_dump,
+				     sizeof(fd->tr_info.trigger_dump), ppos,
+				     buf, len);
+
+	return ret;
+}
+
+static ssize_t aie_dbg_trigger_read(struct file *file, char __user *buf,
+				    size_t len, loff_t *ppos)
+{
+	struct mtk_aie_dev *fd = file->private_data;
+
+	return simple_read_from_buffer(buf, len, ppos,
+				       fd->tr_info.trigger_dump,
+				       sizeof(fd->tr_info.trigger_dump));
+}
+
+static const struct file_operations aie_debug_trigger_fops = {
+	.owner = THIS_MODULE,
+	.open = simple_open,
+	.write = aie_dbg_trigger_write,
+	.read = aie_dbg_trigger_read,
+};
+
+/*
+ * Only the root is needed: debugfs_remove_recursive() below tears down
+ * everything created under it.
+ */
+static struct dentry *aie_debugfs_root;
+#endif
+
+#ifdef CONFIG_DEBUG_FS
+static int mtk_aie_debugfs_init(struct mtk_aie_dev *fd)
+{
+	aie_debugfs_root = debugfs_create_dir("mtk_aie", NULL);
+
+	/* No need to check return value - debugfs is designed to gracefully handle errors */
+	debugfs_create_file("dumpinfo", 0444, aie_debugfs_root, fd,
+			    &aie_debug_dump_fops);
+
+	debugfs_create_file("trigger_dump", 0444, aie_debugfs_root, fd,
+			    &aie_debug_trigger_fops);
+
+	srcdata.data = (void *)srcrawdata;
+	srcdata.size = AIE_DEBUG_RAW_DATA_SIZE;
+
+	debugfs_create_blob("srcdata.raw", 0444, aie_debugfs_root, &srcdata);
+
+	dstdata.data = (void *)dstrawdata;
+	dstdata.size = AIE_DEBUG_RAW_DATA_SIZE;
+
+	debugfs_create_blob("dstdata.raw", 0444, aie_debugfs_root, &dstdata);
+
+	fd->tr_info.dump_size = AIE_DUMP_BUFFER_SIZE;
+	mutex_init(&fd->tr_info.lock);
+	fd->tr_info.dump_buffer = kvmalloc(fd->tr_info.dump_size, GFP_KERNEL);
+	if (!fd->tr_info.dump_buffer) {
+		debugfs_remove_recursive(aie_debugfs_root);
+		aie_debugfs_root = NULL;
+		return -ENOMEM;
+	}
+
+	fd->tr_info.trigger_dump[0] = '0';
+	fd->tr_info.trigger_dump[1] = '\n';
+	fd->tr_info.trigger_dump[2] = '\0';
+
+	return 0;
+}
+
+static void mtk_aie_debugfs_free(struct platform_device *pdev)
+{
+	struct mtk_aie_dev *fd = dev_get_drvdata(&pdev->dev);
+
+	debugfs_remove_recursive(aie_debugfs_root);
+	aie_debugfs_root = NULL;
+
+	kvfree(fd->tr_info.dump_buffer);
+	fd->tr_info.dump_buffer = NULL;
+	mutex_destroy(&fd->tr_info.lock);
+}
+#else
+static int mtk_aie_debugfs_init(struct mtk_aie_dev *fd)
+{
+	return 0;
+}
+
+static void mtk_aie_debugfs_free(struct platform_device *pdev)
+{
+}
+#endif
+
+static int mtk_aie_resource_init(struct mtk_aie_dev *fd)
+{
+	mutex_init(&fd->vfd_lock);
+	mutex_init(&fd->dev_lock);
+	mutex_init(&fd->fd_lock);
+
+	init_completion(&fd->fd_job_finished);
+	complete_all(&fd->fd_job_finished);
+	INIT_DELAYED_WORK(&fd->job_timeout_work, mtk_aie_job_timeout_work);
+	init_waitqueue_head(&fd->flushing_waitq);
+	atomic_set(&fd->num_composing, 0);
+	fd->fd_stream_count = 0;
+
+	/*
+	 * Not WQ_FREEZABLE: mtk_aie_suspend() waits for the completion worker
+	 * to finish, and a frozen worker would never get there.
+	 */
+	fd->frame_done_wq = alloc_ordered_workqueue(dev_name(fd->dev),
+						    WQ_HIGHPRI);
+	if (!fd->frame_done_wq) {
+		dev_err(fd->dev, "failed to alloc frame_done workqueue\n");
+		mutex_destroy(&fd->vfd_lock);
+		mutex_destroy(&fd->dev_lock);
+		mutex_destroy(&fd->fd_lock);
+		return -ENOMEM;
+	}
+
+	INIT_WORK(&fd->req_work.work, mtk_aie_frame_done_worker);
+	fd->req_work.fd_dev = fd;
+
+	return 0;
+}
+
+static void mtk_aie_resource_free(struct platform_device *pdev)
+{
+	struct mtk_aie_dev *fd = dev_get_drvdata(&pdev->dev);
+
+	if (fd->frame_done_wq)
+		destroy_workqueue(fd->frame_done_wq);
+	fd->frame_done_wq = NULL;
+	mutex_destroy(&fd->vfd_lock);
+	mutex_destroy(&fd->dev_lock);
+	mutex_destroy(&fd->fd_lock);
+}
+
+static irqreturn_t mtk_aie_irq(int irq, void *data)
+{
+	struct mtk_aie_dev *fd = (struct mtk_aie_dev *)data;
+	u32 status;
+
+	status = readl(fd->fd_base + AIE_INT_REG);
+	if (!status)
+		return IRQ_NONE;
+
+	aie_irqhandle(fd);
+
+	queue_work(fd->frame_done_wq, &fd->req_work.work);
+
+	return IRQ_HANDLED;
+}
+
+static int mtk_aie_probe(struct platform_device *pdev)
+{
+	struct mtk_aie_dev *fd = NULL;
+	struct device *dev = &pdev->dev;
+
+	int irq = -1;
+	int ret = -EINVAL;
+
+	fd = devm_kzalloc(&pdev->dev, sizeof(struct mtk_aie_dev), GFP_KERNEL);
+	if (!fd)
+		return -ENOMEM;
+
+	fd->variant = mtk_aie_get_variant(dev);
+	if (!fd->variant)
+		return -ENODEV;
+
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(34));
+	if (ret) {
+		dev_err(dev, "%s: No suitable DMA available\n", __func__);
+		return ret;
+	}
+
+	dev_set_drvdata(dev, fd);
+	fd->dev = dev;
+
+	fd->fd_base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(fd->fd_base)) {
+		dev_err(dev, "Failed to get fd reg base\n");
+		return PTR_ERR(fd->fd_base);
+	}
+
+	fd->aie_clk.clk_num = ARRAY_SIZE(aie_clks);
+	fd->aie_clk.clks = aie_clks;
+	ret = devm_clk_bulk_get(&pdev->dev, fd->aie_clk.clk_num, fd->aie_clk.clks);
+	if (ret) {
+		dev_err(dev, "failed to get raw clock:%d\n", ret);
+		return ret;
+	}
+
+	ret = mtk_aie_debugfs_init(fd);
+	if (ret)
+		return ret;
+
+	ret = mtk_aie_resource_init(fd);
+	if (ret)
+		goto err_debugfs_free;
+
+	/* The handler touches fd_base and the workqueue, so map and set up first. */
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0) {
+		ret = irq;
+		goto err_resource_free;
+	}
+
+	ret = devm_request_irq(dev, irq, mtk_aie_irq, IRQF_SHARED,
+			       dev_driver_string(dev), fd);
+	if (ret) {
+		dev_err(dev, "Failed to request irq\n");
+		goto err_resource_free;
+	}
+	fd->irq = irq;
+
+	pm_runtime_set_autosuspend_delay(dev, 100);
+	pm_runtime_use_autosuspend(dev);
+	pm_runtime_enable(dev);
+
+	ret = mtk_aie_dev_v4l2_init(fd);
+	if (ret)
+		goto err_pm_disable;
+
+	dev_info(dev, "AIE : Success to %s\n", __func__);
+
+	return 0;
+
+err_pm_disable:
+	pm_runtime_disable(&pdev->dev);
+	goto err_resource_free;
+err_resource_free:
+	mtk_aie_resource_free(pdev);
+	goto err_debugfs_free;
+err_debugfs_free:
+	mtk_aie_debugfs_free(pdev);
+
+	return ret;
+}
+
+static void mtk_aie_remove(struct platform_device *pdev)
+{
+	struct mtk_aie_dev *fd = dev_get_drvdata(&pdev->dev);
+
+	disable_irq(fd->irq);
+	cancel_delayed_work_sync(&fd->job_timeout_work);
+	if (fd->frame_done_wq)
+		drain_workqueue(fd->frame_done_wq);
+	mtk_aie_video_device_unregister(fd);
+	pm_runtime_disable(&pdev->dev);
+	mtk_aie_debugfs_free(pdev);
+	mtk_aie_resource_free(pdev);
+}
+
+static int mtk_aie_suspend(struct device *dev)
+{
+	struct mtk_aie_dev *fd = dev_get_drvdata(dev);
+	int ret = -EINVAL, num = 0;
+
+	if (pm_runtime_suspended(dev))
+		return 0;
+
+	num = atomic_read(&fd->num_composing);
+	dev_info(dev, "%s: suspend aie job start, num(%d)\n", __func__, num);
+
+	ret = wait_event_timeout(fd->flushing_waitq,
+				 !(num = atomic_read(&fd->num_composing)),
+				 msecs_to_jiffies(MTK_FD_HW_TIMEOUT_IN_MSEC)
+		);
+	if (!ret && num) {
+		dev_dbg(dev,
+			"%s: flushing aie job timeout num %d\n",
+			__func__,
+			num
+		);
+
+		return -EBUSY;
+	}
+
+	dev_info(dev, "%s: suspend aie job end num(%d)\n", __func__, num);
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
+static int mtk_aie_resume(struct device *dev)
+{
+	int ret = -EINVAL;
+
+	dev_info(dev, "%s: resume aie job start)\n", __func__);
+
+	if (pm_runtime_suspended(dev)) {
+		dev_info(dev,
+			 "%s: pm_runtime_suspended is true, no action\n",
+			 __func__
+		);
+		return 0;
+	}
+
+	ret = pm_runtime_force_resume(dev);
+	if (ret)
+		return ret;
+
+	dev_info(dev, "%s: resume aie job end)\n", __func__);
+	return 0;
+}
+
+static int mtk_aie_runtime_suspend(struct device *dev)
+{
+	struct mtk_aie_dev *fd = dev_get_drvdata(dev);
+
+	clk_bulk_disable_unprepare(fd->aie_clk.clk_num, fd->aie_clk.clks);
+
+	return 0;
+}
+
+static int mtk_aie_runtime_resume(struct device *dev)
+{
+	struct mtk_aie_dev *fd = dev_get_drvdata(dev);
+	int ret = -EINVAL;
+
+	ret = clk_bulk_prepare_enable(fd->aie_clk.clk_num, fd->aie_clk.clks);
+	if (ret) {
+		dev_err(dev, "failed to enable clock:%d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static const struct dev_pm_ops mtk_aie_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(mtk_aie_suspend, mtk_aie_resume)
+	RUNTIME_PM_OPS(mtk_aie_runtime_suspend, mtk_aie_runtime_resume, NULL)
+};
+
+static const struct mtk_aie_variant aie_31_drvdata = {
+	.hw_version = 31,
+	.y2r_cfg_size = 34,
+	.rs_cfg_size = 30,
+	.fd_cfg_size = 56,
+};
+
+static const struct of_device_id mtk_aie_of_ids[] = {
+	{
+		.compatible = "mediatek,mt8188-aie",
+		.data = &aie_31_drvdata,
+	},
+	{ /* end of list */ },
+};
+MODULE_DEVICE_TABLE(of, mtk_aie_of_ids);
+
+static const struct mtk_aie_variant *mtk_aie_get_variant(struct device *dev)
+{
+	const struct of_device_id *match;
+
+	match = of_match_node(mtk_aie_of_ids, dev->of_node);
+	if (match)
+		return (const struct mtk_aie_variant *)match->data;
+
+	return &aie_31_drvdata;
+}
+
+static struct platform_driver mtk_aie_driver = {
+	.probe = mtk_aie_probe,
+	.remove = mtk_aie_remove,
+	.driver = {
+			.name = "mtk-aie",
+			.of_match_table = mtk_aie_of_ids,
+			.pm = pm_ptr(&mtk_aie_pm_ops),
+	}
+};
+
+module_platform_driver(mtk_aie_driver);
+MODULE_AUTHOR("Fish Wu <fish.wu@mediatek.com>");
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Mediatek AIE driver");
diff --git a/include/uapi/linux/mtk_aie_v4l2_controls.h b/include/uapi/linux/mtk_aie_v4l2_controls.h
new file mode 100644
index 000000000000..5d8e7e4b4ecd
--- /dev/null
+++ b/include/uapi/linux/mtk_aie_v4l2_controls.h
@@ -0,0 +1,305 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+/*
+ * MediaTek AI Engine (AIE) V4L2 control definitions
+ *
+ * Copyright (c) 2020 MediaTek Inc.
+ */
+
+#ifndef __UAPI_MTK_AIE_V4L2_CONTROLS_H__
+#define __UAPI_MTK_AIE_V4L2_CONTROLS_H__
+
+#include <linux/types.h>
+#include <linux/v4l2-controls.h>
+
+/*
+ * V4L2_CID_MTK_AIE_INIT: &struct v4l2_mtk_aie_init, set once before streaming.
+ * V4L2_CID_MTK_AIE_PARAM: &struct v4l2_mtk_aie_param, set per request.
+ *
+ * Both are compound U32 controls; the payload is the structure itself.
+ */
+#define V4L2_CID_MTK_AIE_INIT		(V4L2_CID_USER_MTK_AIE_BASE + 1)
+#define V4L2_CID_MTK_AIE_PARAM		(V4L2_CID_USER_MTK_AIE_BASE + 2)
+
+/* Maximum number of faces handled by the facial landmark engine per frame. */
+#define V4L2_MTK_AIE_FLD_MAX_FACES	15
+
+/**
+ * enum v4l2_mtk_aie_mode - operation mode of the AIE
+ * @V4L2_MTK_AIE_MODE_FD:	Face detection. Locates faces in the image.
+ * @V4L2_MTK_AIE_MODE_ATTR:	Face attribute analysis (age, gender, race).
+ * @V4L2_MTK_AIE_MODE_FLD:	Facial landmark detection. Uses the faces found
+ *				by a previous face detection run.
+ */
+enum v4l2_mtk_aie_mode {
+	V4L2_MTK_AIE_MODE_FD = 0,
+	V4L2_MTK_AIE_MODE_ATTR = 1,
+	V4L2_MTK_AIE_MODE_FLD = 2,
+};
+
+/**
+ * enum v4l2_mtk_aie_rotation - rotation applied to the input image
+ * @V4L2_MTK_AIE_ROT_0:		No rotation.
+ * @V4L2_MTK_AIE_ROT_90:	90 degrees.
+ * @V4L2_MTK_AIE_ROT_270:	270 degrees.
+ * @V4L2_MTK_AIE_ROT_180:	180 degrees.
+ *
+ * Note that the numeric order is not monotonic; it matches the hardware
+ * encoding.
+ * TODO(owner): document the rotation direction.
+ */
+enum v4l2_mtk_aie_rotation {
+	V4L2_MTK_AIE_ROT_0 = 0,
+	V4L2_MTK_AIE_ROT_90 = 1,
+	V4L2_MTK_AIE_ROT_270 = 2,
+	V4L2_MTK_AIE_ROT_180 = 3,
+};
+
+/**
+ * struct v4l2_mtk_aie_init - one-time engine setup
+ * @max_img_width:	Largest source image width that will be queued, in
+ *			pixels. Queued images larger than this are rejected.
+ *			TODO(owner): document whether this is a hardware limit
+ *			that the driver should enforce on its own.
+ * @max_img_height:	Largest source image height, in pixels.
+ * @pyramid_width:	Upper bound for the width of the first (largest) pyramid
+ *			level, in pixels. Internal buffers are sized from this
+ *			value, so it trades memory for the largest usable
+ *			pyramid. Must be in the range 1 to 4096.
+ * @pyramid_height:	Upper bound for the height of the first pyramid level,
+ *			in pixels. Must be in the range 1 to 4096.
+ * @feature_threshold:	Face detection score threshold. Only the lower 16 bits
+ *			are used and are interpreted as a signed value.
+ *			TODO(owner): document the meaning, range and default.
+ *
+ * The source image size is not part of this structure: it is taken from the
+ * format set on the output queue, which the driver limits to 16x16 up to
+ * 4096x4096 pixels.
+ */
+struct v4l2_mtk_aie_init {
+	__u32 max_img_width;
+	__u32 max_img_height;
+	__u32 pyramid_width;
+	__u32 pyramid_height;
+	__s32 feature_threshold;
+};
+
+/**
+ * struct v4l2_mtk_aie_roi - region of interest, in source image pixels
+ * @x1: left edge (inclusive)
+ * @y1: top edge (inclusive)
+ * @x2: right edge (inclusive)
+ * @y2: bottom edge (inclusive)
+ */
+struct v4l2_mtk_aie_roi {
+	__u32 x1;
+	__u32 y1;
+	__u32 x2;
+	__u32 y2;
+};
+
+/**
+ * struct v4l2_mtk_aie_padding - padding added around the (cropped) source
+ * @left:	pixels added on the left
+ * @right:	pixels added on the right
+ * @down:	pixels added at the bottom
+ * @up:		pixels added at the top
+ *
+ * TODO(owner): document the fill value and when padding is useful.
+ */
+struct v4l2_mtk_aie_padding {
+	__u32 left;
+	__u32 right;
+	__u32 down;
+	__u32 up;
+};
+
+/**
+ * struct v4l2_mtk_aie_fld_face - one face for facial landmark detection
+ * @crop_x1:	left edge of the face box, in source image pixels
+ * @crop_y1:	top edge of the face box
+ * @crop_x2:	right edge of the face box
+ * @crop_y2:	bottom edge of the face box
+ * @rip:	rotation-in-plane of the face
+ * @rop:	rotation-out-of-plane of the face
+ *
+ * TODO(owner): document the unit and range of @rip and @rop.
+ */
+struct v4l2_mtk_aie_fld_face {
+	__u32 crop_x1;
+	__u32 crop_y1;
+	__u32 crop_x2;
+	__u32 crop_y2;
+	__u32 rip;
+	__u32 rop;
+};
+
+/**
+ * struct v4l2_mtk_aie_param - per-frame parameters
+ * @mode:		One of &enum v4l2_mtk_aie_mode.
+ * @src_img_fmt:	Hardware source format code.
+ *			TODO(owner): the values are the hardware format
+ *			codes, not V4L2 pixel formats; document the mapping.
+ * @src_img_width:	Source image width in pixels. Must not exceed
+ *			&v4l2_mtk_aie_init.max_img_width.
+ * @src_img_height:	Source image height in pixels. Must not exceed
+ *			&v4l2_mtk_aie_init.max_img_height.
+ * @src_img_stride:	Source image line stride in bytes.
+ * @pyramid_base_width:	Width of the first pyramid level, in pixels. 0 selects
+ *			the width from &v4l2_mtk_aie_init and three pyramid
+ *			levels. Otherwise it must not exceed
+ *			&v4l2_mtk_aie_init.pyramid_width. Face detection mode
+ *			only.
+ * @pyramid_base_height: Height of the first pyramid level, in pixels. Must not
+ *			exceed &v4l2_mtk_aie_init.pyramid_height. Face detection
+ *			mode only.
+ * @number_of_pyramid:	Number of pyramid levels, 1 to 3. Face detection runs
+ *			on a scaled-down copy of the image per level so that
+ *			faces of different sizes can be found. Used only when
+ *			@pyramid_base_width is not 0. Face detection mode only.
+ *			TODO(owner): confirm the scaling factor between levels.
+ * @rotate_degree:	One of &enum v4l2_mtk_aie_rotation.
+ * @en_roi:		Non-zero to crop the source image to @src_roi.
+ * @src_roi:		Region of interest, used when @en_roi is set. It must lie
+ *			inside the source image and x1 <= x2, y1 <= y2.
+ * @en_padding:		Non-zero to add @src_padding around the source.
+ * @src_padding:	Padding, used when @en_padding is set.
+ * @freq_level:		Requested performance level, 0 being the lowest.
+ *			The hardware trades frame rate for power with this
+ *			value.
+ * @fld_face_num:	Number of valid entries in @fld_input, 1 to
+ *			%V4L2_MTK_AIE_FLD_MAX_FACES. Facial landmark mode only.
+ * @fld_input:		Faces to analyse. Facial landmark mode only.
+ */
+struct v4l2_mtk_aie_param {
+	__u32 mode;
+	__u32 src_img_fmt;
+	__u32 src_img_width;
+	__u32 src_img_height;
+	__u32 src_img_stride;
+	__u32 pyramid_base_width;
+	__u32 pyramid_base_height;
+	__u32 number_of_pyramid;
+	__u32 rotate_degree;
+	__s32 en_roi;
+	struct v4l2_mtk_aie_roi src_roi;
+	__s32 en_padding;
+	struct v4l2_mtk_aie_padding src_padding;
+	__u32 freq_level;
+	__u32 fld_face_num;
+	struct v4l2_mtk_aie_fld_face fld_input[V4L2_MTK_AIE_FLD_MAX_FACES];
+};
+
+/* Face detection results. */
+#define V4L2_MTK_AIE_FD_MAX_FACES	1024
+#define V4L2_MTK_AIE_FD_PYRAMIDS	3
+
+/**
+ * struct v4l2_mtk_aie_face - one detected face
+ * @x0:		left edge of the face box
+ * @y0:		top edge of the face box
+ * @x1:		right edge of the face box
+ * @y1:		bottom edge of the face box
+ * @score:	detection score
+ * @rop_score:	rotation-out-of-plane scores
+ * @rip_score:	rotation-in-plane scores
+ * @result_index: raw hardware result index
+ * @anchor_index: raw hardware anchor index
+ *
+ * The box coordinates are in the coordinate system of the pyramid level the
+ * face was found in.
+ * TODO(owner): document the unit and origin of the coordinates, the meaning of
+ * the scores and of the two indices.
+ */
+struct v4l2_mtk_aie_face {
+	__u16 x0;
+	__u16 y0;
+	__u16 x1;
+	__u16 y1;
+	__s16 score;
+	__s16 rop_score[3];
+	__s16 rip_score[7];
+	__u16 result_index;
+	__u16 anchor_index;
+};
+
+/**
+ * struct v4l2_mtk_aie_fd_result - face detection result
+ * @num_faces:	number of valid entries in @faces for each pyramid level
+ * @faces:	detected faces, indexed by pyramid level and then by face
+ * @reserved:	pad to a 4 byte boundary, must be 0
+ */
+struct v4l2_mtk_aie_fd_result {
+	__u16 num_faces[V4L2_MTK_AIE_FD_PYRAMIDS];
+	__u16 reserved;
+	struct v4l2_mtk_aie_face faces[V4L2_MTK_AIE_FD_PYRAMIDS][V4L2_MTK_AIE_FD_MAX_FACES];
+};
+
+/**
+ * struct v4l2_mtk_aie_attr_result - face attribute result
+ * @age:	raw age result
+ * @gender:	raw gender result
+ * @is_indian:	raw "is indian" result
+ * @race:	raw race result
+ * @reserved:	pad to a 4 byte boundary, must be 0
+ *
+ * The values are raw hardware outputs, one entry per output channel.
+ * TODO(owner): document the channels of each value and how to interpret them.
+ */
+struct v4l2_mtk_aie_attr_result {
+	__s16 age[2];
+	__s16 gender[2];
+	__s16 is_indian[2];
+	__s16 race[3];
+	__u16 reserved;
+};
+
+#define V4L2_MTK_AIE_FLD_LANDMARKS	11
+
+/**
+ * struct v4l2_mtk_aie_fld_point - one facial landmark
+ * @x: horizontal position
+ * @y: vertical position
+ */
+struct v4l2_mtk_aie_fld_point {
+	__u16 x;
+	__u16 y;
+};
+
+/**
+ * struct v4l2_mtk_aie_fld_result - landmarks of one face
+ * @landmark:	the landmarks
+ * @rip:	rotation-in-plane of the face
+ * @rop:	rotation-out-of-plane of the face
+ * @confidence:	confidence of the result
+ * @blink_score: eye blink score
+ *
+ * TODO(owner): document which points the landmarks are and the unit and range
+ * of the remaining values.
+ */
+struct v4l2_mtk_aie_fld_result {
+	struct v4l2_mtk_aie_fld_point landmark[V4L2_MTK_AIE_FLD_LANDMARKS];
+	__u16 rip;
+	__u16 rop;
+	__u16 confidence;
+	__s16 blink_score;
+};
+
+/**
+ * struct v4l2_mtk_aie_result - contents of a %V4L2_META_FMT_MTFD_RESULT buffer
+ * @fd:		valid after a face detection run
+ * @attr:	valid after a face attribute run
+ * @fld:	valid after a facial landmark run, one entry for each of the
+ *		&v4l2_mtk_aie_param.fld_face_num faces
+ *
+ * The hardware works in one mode at a time, so the result of the mode set in
+ * the request is the only valid member. The other members are not meaningful.
+ */
+struct v4l2_mtk_aie_result {
+	union {
+		struct v4l2_mtk_aie_fd_result fd;
+		struct v4l2_mtk_aie_attr_result attr;
+		struct v4l2_mtk_aie_fld_result fld[V4L2_MTK_AIE_FLD_MAX_FACES];
+	};
+};
+
+#endif /* __UAPI_MTK_AIE_V4L2_CONTROLS_H__ */
diff --git a/include/uapi/linux/v4l2-controls.h b/include/uapi/linux/v4l2-controls.h
index aa53fb822a56..e3db32938cc5 100644
--- a/include/uapi/linux/v4l2-controls.h
+++ b/include/uapi/linux/v4l2-controls.h
@@ -249,6 +249,12 @@ enum v4l2_colorfx {
  */
 #define V4L2_CID_USER_DCMIPP_BASE		(V4L2_CID_USER_BASE + 0x1240)
 
+/*
+ * The base for the MediaTek AIE driver controls.
+ * We reserve 16 controls for this driver.
+ */
+#define V4L2_CID_USER_MTK_AIE_BASE		(V4L2_CID_USER_BASE + 0x1250)
+
 /* MPEG-class control IDs */
 /* The MPEG controls are applicable to all codec controls
  * and the 'MPEG' part of the define is historical */
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index 5373dba640fa..2bb93e890a3a 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -907,6 +907,9 @@ struct v4l2_pix_format {
 #define V4L2_META_FMT_GENERIC_CSI2_24	v4l2_fourcc('M', 'C', '1', 'O') /* 24-bit CSI-2 packed 8-bit metadata */
 #endif
 
+/* MediaTek face detection result, a plain metadata buffer for userspace. */
+#define V4L2_META_FMT_MTFD_RESULT	v4l2_fourcc('M', 'T', 'f', 'd') /* MTK face detection */
+
 /* priv field value to indicates that subsequent fields are valid. */
 #define V4L2_PIX_FMT_PRIV_MAGIC		0xfeedcafe
 
-- 
2.45.2

